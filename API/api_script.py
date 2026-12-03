
import urllib.request
import json

url = "https://jsonplaceholder.typicode.com/users/1"

response = urllib.request.urlopen(url)
data = json.loads(response.read().decode())

print("===== API USER DETAILS =====")
print("ID:", data["id"])
print("Name:", data["name"])
print("Username:", data["username"])
print("Email:", data["email"])
print("City:", data["address"]["city"])
print("Company:", data["company"]["name"])
