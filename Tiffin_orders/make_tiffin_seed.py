
import random
from datetime import date, timedelta

random.seed(42)

areas = [
    "Bopal", "Satellite", "Gota", "Naroda",
    "Maninagar", "Vastrapur", "Chandkheda", "Thaltej"
]

first_names = [
    "Manish", "Meera", "Mihir", "Maya",
    "Amit", "Priya", "Rahul", "Neha",
    "Rohan", "Kiran", "Anjali", "Vikas"
]

surnames = [
    "Shah", "Patel", "Mehta",
    "Desai", "Joshi", "Trivedi"
]

meal_types = ["Veg", "Jain", "Diet", "Regular"]

start_date = date(2026, 1, 1)

with open("tiffin_seed.sql", "w", encoding="utf-8") as file:

    file.write("DROP TABLE IF EXISTS tiffin_orders;\n\n")

    file.write("""
      CREATE TABLE tiffin_orders (
      order_id INT PRIMARY KEY,
      customer_name VARCHAR(100),
      area VARCHAR(50),
      meal_type VARCHAR(20),
      quantity INT,
      price_inr INT,
      order_date DATE,
      delivery_minutes INT,
      rating INT
      );

    """)

    for i in range(1, 301):

        customer_name = (
            random.choice(first_names) + " " +
            random.choice(surnames)
        )

        area = random.choice(areas)
        meal_type = random.choice(meal_types)
        quantity = random.randint(1, 5)
        price_inr = random.randint(60, 250)
        order_date = start_date + timedelta(
            days=random.randint(0, 89)
        )
        delivery_minutes = random.randint(15, 70)
        rating = random.randint(1, 5)

        file.write(
            f"INSERT INTO tiffin_orders VALUES "
            f"({i}, '{customer_name}', '{area}', "
            f"'{meal_type}', {quantity}, {price_inr}, "
            f"'{order_date}', {delivery_minutes}, {rating});\n"
        )

print("tiffin_seed.sql created successfully!")
print("Total INSERT rows: 300")
