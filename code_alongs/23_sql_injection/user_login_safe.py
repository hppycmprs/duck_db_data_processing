import duckdb
from constants import DB_PATH 

username = "alice"
password = "supersecret1"

with duckdb.connect(DB_PATH) as conn:
    #results = conn.sql("FROM users;").df()
    #print(results)
    
    results = conn.sql("""--sql
        SELECT * FROM users 
        WHERE username = ? AND password = ?
    """)
    
    print(results)

    if results:
        print("You have logged in")
        print("Eat all the ice creams you want!")
    else: 
        print("FAILED log in")