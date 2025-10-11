# crud-api-assignment

# Demo: 

https://uncg-my.sharepoint.com/:v:/g/personal/azpeterson_uncg_edu/EYrb3kBxvopMrIg2orr9aEUBn42Ik7U6xjAMFp_fy9w92g?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D&e=RCcV8v

## API DOCUMENTATUION

GET: http://localhost:8080/animals :: returns all birds in the database

GET: animals/{id} :: returns info for animal with specific id

POST: animals/ + bird object :: adds bird in database

PUT: animals/{id} :: replaces bird with ID

DELETE: animals/{id} :: deletes animal with given id

GET: animals/color/{colpr} :: returns all animals with given color

GET: animals/minWingspan/{wingspan} :: returns all animals with a wingspan >= given wingspan

GET: animals/search?name={name} :: searches database for all birds with given name

