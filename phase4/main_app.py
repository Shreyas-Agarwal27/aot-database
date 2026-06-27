import mysql.connector
from mysql.connector import Error, IntegrityError
import sys
from getpass import getpass

def get_db_connection(db_user, db_pass, db_host='localhost', db_name='aot_db'):
    try:
        connection = mysql.connector.connect(
            host=db_host,
            user=db_user,
            password=db_pass,
            database=db_name,
            autocommit=True 
        )
        print("Database connection successful.")
        return connection
    except Error as e:
        print(f"Error connecting to MySQL Database: {e}", file=sys.stderr)
        return None

def list_soldiers_by_regiment(connection):
    regiment = input("Enter Regiment Name (e.g., Survey Corps): ").strip()
    sql = "SELECT * FROM Soldier WHERE Regiment = %s"
    try:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute(sql, (regiment,))
            results = cursor.fetchall()
            if not results:
                print(f"No soldiers found in '{regiment}'.")
            else:
                print(f"\n--- Soldiers in {regiment} ---")
                for row in results:
                    dist = row['Stationed_District'] if row['Stationed_District'] else "Unassigned"
                    print(f"ID: {row['SoldierID']} | Name: {row['First_Name']} {row['Last_Name']} | Rank: {row['Rank']} | Loc: {dist}")
    except Error as e:
        print(f"Query failed: {e}")

def view_titan_shifter_details(connection):
    t_name = input("Enter Titan Name (e.g., Armored Titan): ").strip()
    sql_details = """
        SELECT t.TitanID, ts.Titan_Name, t.Height, t.First_Name as Human_Name 
        FROM Titan t
        JOIN Titan_Shifters ts ON t.TitanID = ts.TitanID
        WHERE ts.Titan_Name LIKE %s
    """
    sql_abilities = "SELECT Ability FROM Shifter_Ability WHERE TitanID = %s"
    try:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute(sql_details, (f"%{t_name}%",))
            titans = cursor.fetchall()
            if not titans:
                print("No matching Titan Shifter found.")
            else:
                print(f"\n--- Titan Details ---")
                for titan in titans:
                    t_id = titan['TitanID']
                    cursor.execute(sql_abilities, (t_id,))
                    abilities = [r['Ability'] for r in cursor.fetchall()]
                    abilities_str = ", ".join(abilities) if abilities else "None"
                    print(f"ID: {titan['TitanID']} | Type: {titan['Titan_Name']}")
                    print(f"Height: {titan['Height']}m | Host: {titan['Human_Name']}")
                    print(f"Abilities: {abilities_str}")
                    print("-" * 30)
    except Error as e:
        print(f"Query failed: {e}")

def list_expedition_encounters(connection):
    try:
        exp_id = int(input("Enter Expedition ID (e.g., 57): ").strip())
    except ValueError:
        print("Invalid ID format.")
        return

    sql = """
        SELECT e.ExpeditionID, t.Type, t.TitanID, ts.Titan_Name
        FROM Encounters en
        JOIN Titan t ON en.TitanId = t.TitanID
        LEFT JOIN Titan_Shifters ts ON t.TitanID = ts.TitanID
        JOIN Expedition e ON en.ExpeditionID = e.ExpeditionID
        WHERE e.ExpeditionID = %s
    """
    try:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute(sql, (exp_id,))
            results = cursor.fetchall()
            if not results:
                print("No encounters recorded for this expedition.")
            else:
                print(f"\n--- Encounters for Expedition {exp_id} ---")
                for row in results:
                    name = row['Titan_Name'] if row['Titan_Name'] else row['Type']
                    print(f"Titan ID: {row['TitanID']} | Description: {name}")
    except Error as e:
        print(f"Query failed: {e}")

def check_district_capacity(connection):
    try:
        min_pop = int(input("Enter minimum population: ").strip())
    except ValueError:
        print("Invalid input.")
        return

    sql = "SELECT District_Name, Population, Wall_Name FROM Wall_District WHERE Population > %s"
    try:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute(sql, (min_pop,))
            results = cursor.fetchall()
            if not results:
                print("No districts found matching criteria.")
            else:
                print(f"\n--- Districts with Population > {min_pop} ---")
                for row in results:
                    print(f"District: {row['District_Name']} | Wall: {row['Wall_Name']} | Population: {row['Population']}")
    except Error as e:
        print(f"Query failed: {e}")

def view_soldier_equipment(connection):
    try:
        s_id = int(input("Enter Soldier ID (e.g., 101): ").strip())
    except ValueError:
        print("Invalid ID format.")
        return

    sql = """
        SELECT s.First_Name, s.Last_Name, e.Type, e.Item_Condition 
        FROM Equipment e
        JOIN Soldier s ON e.Assigned_SID = s.SoldierID
        WHERE s.SoldierID = %s
    """
    try:
        with connection.cursor(dictionary=True) as cursor:
            cursor.execute(sql, (s_id,))
            results = cursor.fetchall()
            if not results:
                print("No equipment assigned to this soldier.")
            else:
                print(f"\n--- Equipment for Soldier {s_id} ---")
                for row in results:
                    print(f"Soldier: {row['First_Name']} {row['Last_Name']} | Gear: {row['Type']} | Condition: {row['Item_Condition']}")
    except Error as e:
        print(f"Query failed: {e}")

def recruit_soldier(connection):
    print("\n--- Recruit New Soldier ---")
    try:
        sid = int(input("Enter New ID: ").strip())
        fname = input("First Name: ").strip()
        lname = input("Last Name: ").strip()
        regiment = input("Regiment: ").strip()
        rank = input("Rank: ").strip()
        # District can be empty now based on 0..1 logic
        district_in = input("Stationed District (Leave empty if none): ").strip()
        district = district_in if district_in else None

        sql = """
            INSERT INTO Soldier (SoldierID, First_Name, Last_Name, Regiment, Status, `Rank`, Stationed_District)
            VALUES (%s, %s, %s, %s, 'Alive', %s, %s)
        """
        with connection.cursor() as cursor:
            cursor.execute(sql, (sid, fname, lname, regiment, rank, district))
        print("Soldier recruited successfully!")
    except IntegrityError as e:
        print(f"Failed: {e}. Check ID uniqueness or District validity.")
    except ValueError:
        print("ID must be a number.")
    except Error as e:
        print(f"Error: {e}")

def add_expedition(connection):
    print("\n--- Add New Expedition ---")
    try:
        e_id = int(input("Enter Expedition ID: ").strip())
        obj = input("Objective: ").strip()
        start = input("Start Date (YYYY-MM-DD): ").strip()
        end = input("End Date (YYYY-MM-DD): ").strip()

        sql = "INSERT INTO Expedition (ExpeditionID, Objective, Start_Date, End_Date) VALUES (%s, %s, %s, %s)"
        with connection.cursor() as cursor:
            cursor.execute(sql, (e_id, obj, start, end))
        print("Expedition added successfully.")
    except IntegrityError as e:
        print(f"Failed: {e}. Check constraints (Dates/ID).")
    except Error as e:
        print(f"Error: {e}")

def update_soldier_status(connection):
    print("\n--- Update Soldier Status ---")
    try:
        s_id = int(input("Enter Soldier ID: ").strip())
        new_status = input("Enter new status (Alive, Deceased, MIA, Unknown, Retired): ").strip()
        
        sql = "UPDATE Soldier SET Status = %s WHERE SoldierID = %s"
        with connection.cursor() as cursor:
            cursor.execute(sql, (new_status, s_id))
            if cursor.rowcount > 0:
                print("Status updated.")
            else:
                print("Soldier not found.")
    except Error as e:
        print(f"Error: {e}. Check valid status values.")

def update_district_population(connection):
    print("\n--- Update Census Data ---")
    try:
        dist = input("Enter District Name: ").strip()
        pop = int(input("Enter New Population: ").strip())

        sql = "UPDATE Wall_District SET Population = %s WHERE District_Name = %s"
        with connection.cursor() as cursor:
            cursor.execute(sql, (pop, dist))
            if cursor.rowcount > 0:
                print("Population updated.")
            else:
                print("District not found.")
    except Error as e:
        print(f"Error: {e}. Population cannot be negative.")

def discharge_soldier(connection):
    print("\n--- Discharge Soldier ---")
    try:
        sid = int(input("Enter Soldier ID: ").strip())
        sql = "DELETE FROM Soldier WHERE SoldierID = %s"
        with connection.cursor() as cursor:
            cursor.execute(sql, (sid,))
            if cursor.rowcount > 0:
                print("Soldier record deleted.")
            else:
                print("ID not found.")
    except Error as e:
        print(f"Error: {e}")

def delete_expedition(connection):
    print("\n--- Delete Expedition ---")
    try:
        eid = int(input("Enter Expedition ID: ").strip())
        sql = "DELETE FROM Expedition WHERE ExpeditionID = %s"
        with connection.cursor() as cursor:
            cursor.execute(sql, (eid,))
            if cursor.rowcount > 0:
                print("Expedition deleted.")
            else:
                print("ID not found.")
    except Error as e:
        print(f"Error: {e}")


def main_cli(connection):
    while True:
        print("\n----------- AoT Database Interface -----------")
        print("--- READ OPERATIONS ---")
        print("1. List Soldiers by Regiment")
        print("2. View Titan Shifter Details")
        print("3. List Expedition Encounters")
        print("4. Check District Capacity")
        print("5. View Soldier Equipment")
        
        print("\n--- INSERT OPERATIONS ---")
        print("6. Recruit New Soldier")
        print("7. Add New Expedition")

        print("\n--- UPDATE OPERATIONS ---")
        print("8. Update Soldier Status")
        print("9. Update District Population")

        print("\n--- DELETE OPERATIONS ---")
        print("10. Discharge Soldier")
        print("11. Delete Expedition")
        
        print("\n0. Quit")
        print("-------------------------------------------------")
        
        choice = input("Enter choice: ").strip()
        
        if choice == '1': list_soldiers_by_regiment(connection)
        elif choice == '2': view_titan_shifter_details(connection)
        elif choice == '3': list_expedition_encounters(connection)
        elif choice == '4': check_district_capacity(connection)
        elif choice == '5': view_soldier_equipment(connection)
        
        elif choice == '6': recruit_soldier(connection)
        elif choice == '7': add_expedition(connection)
        
        elif choice == '8': update_soldier_status(connection)
        elif choice == '9': update_district_population(connection)

        elif choice == '10': discharge_soldier(connection)
        elif choice == '11': delete_expedition(connection)
        elif choice == '0': 
            print("Exiting...")
            break
        else:
            print("Invalid choice.")

if __name__ == "__main__":
    print("--- AoT Database Login ---")
    user = input("MySQL Username: ")
    pwd = getpass("MySQL Password: ")
    
    conn = get_db_connection(user, pwd)
    if conn:
        main_cli(conn)
        conn.close()