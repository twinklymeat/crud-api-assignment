# crud-api-assignment

## API DOCUMENTATUION

GET: http://localhost:8080/animals :: returns all birds in the database

GET: animals/{id} :: returns info for animal with specific id

POST: animals/ + bird object :: adds bird in database

PUT: animals/{id} :: replaces bird with ID

DELETE: animals/{id} :: deletes animal with given id

GET: animals/color/{colpr} :: returns all animals with given color

GET: animals/minWingspan/{wingspan} :: returns all animals with a wingspan >= given wingspan

GET: animals/search?name={name} :: searches database for all birds with given name

