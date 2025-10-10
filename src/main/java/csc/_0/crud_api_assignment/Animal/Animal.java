package csc._0.crud_api_assignment.Animal;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "animals")
public class Animal {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private long animalID;

    @Column(nullable = false)
    private String name;

    private String description;
    private String color;
    private double wingspan;

    public Animal() {
    }

    public Animal(long animalID, String name, String description, String color, double wingspan) {
        this.animalID = animalID;
        this.name = name;
        this.description = description;
        this.color = color;
        this.wingspan = wingspan;
    }

    public Animal(String name, String description, String color, double wingspan) {
        this.name = name;
        this.description = description;
        this.color = color;
        this.wingspan = wingspan;
    }

    public long getAnimalID() {
        return animalID;
    }

    public void setAnimalID(long id) {
        this.animalID = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public double getWingspan() {
        return wingspan;
    }

    public void setWingSpan(double wingspan) {
        this.wingspan = wingspan;
    }

    

}
