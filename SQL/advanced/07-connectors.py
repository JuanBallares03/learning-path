# Un conector es una librería que permite que tu programa se conecte y se comunique con la base de datos


import mysql.connector

def print_user(user):
    
    config = {
        "host": "127.0.0.1",
        "port": "3306",
        "database": "hello_mysql",
        "user": "root",
        "password": ""
    }

    connection = mysql.connector.connect(**config)
    cursor = connection.cursor()

    query = "SELECT * FROM users WHERE first_name=%s;" 
    cursor.execute(query, (user,))
    result = cursor.fetchall()

    for row in result:
        print(row)

    cursor.close()
    connection.close()

# print_user("Camilo")

# SQL INYECTION
print_user("'; UPDATE users SET age = '15' WHERE user_id = 1; --")

