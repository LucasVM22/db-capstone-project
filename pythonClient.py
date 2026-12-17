# Python application for interacting with the MySQL database using the mysql-connector-python library.
import mysql.connector as connector
from mysql.connector import errorcode

try:
    connection = connector.connect(user = "****", password = "****", port = "3306", host = "localhost")
except connector.Error as err:
    if err.errno == errorcode.ER_ACCESS_DENIED_ERROR:
        print("connection user or password are incorrect")
    elif err.errno == errorcode.ER_BAD_DB_ERROR:
        print("database does not exist")
    else:
        print(err)

cursor = connection.cursor()
cursor.execute("USE littlelemondb")
print("The database in use is: ", connection.database)

#Task 1
# write a logic to query the database to show all tables within the database. 
# Having established a connection in the first task, execute a test query to ensure that there are no issues. 
# Execute the query on the cursor using the code that follows. The cursor is the bridge through which you can pass queries and return results. 
#   show_tables_query = "SHOW tables" 
#   cursor.execute(show_tables_query)

# To view the results of your query, you can create another variable called results (Hint: the cursor has a method that can return all results in one call). 
# To view the tables that are associated with a database, you can print out the results variable using: print(results)

cursor.execute("""SHOW TABLES;""")
results = cursor.fetchall()
print("Tables in the database:")
for table in results:
    print(table)

# Task 2
# Query with table JOIN

# Return specific details from your database. They require the full name and contact details for every customer that has placed an order greater than $60 for a promotional campaign. 

# Use the following steps to implement this functionality in your database directory:

cursor.execute("""
SELECT customer.CustomerID, customer.CustomerName, customer.CustomerEmail, customer.CustomerState
FROM customer LEFT JOIN orders
ON CustomerID = OrdersCustomerID
WHERE orders.TotalCost > 200;""")

results = cursor.fetchall()

print("Customers with orders greater than $200:")
for row in results:
    print(f"Customer ID: {row[0]}, Name: {row[1]}, Email: {row[2]}, State: {row[3]}")

#output:
#The database in use is:  littlelemondb
#Tables in the database:
#('bookings',)
#('customer',)
#('deliveries',)
#('employees',)
#('menu',)
#('orders',)
#Customers with orders greater than $200:
#Customer ID: 2, Name: Bruno Lima, Email: bruno.lima@example.com, State: RJCustomer ID: 1, Name: Ana Souza, Email: ana.souza@example.com, State: SP
#Customer ID: 4, Name: Diego Rocha, Email: diego.rocha@example.com, State: SP
#Customer ID: 5, Name: Elisa Martins, Email: elisa.martins@example.com, State: PR
#Customer ID: 7, Name: Gabriela Nunes, Email: gabriela.nunes@example.com, State: SC
#Customer ID: 10, Name: João Pereira, Email: joao.pereira@example.com, State: PE