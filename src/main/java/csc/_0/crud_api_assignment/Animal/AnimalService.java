package csc._0.crud_api_assignment.Animal;


import java.io.IOException;
import java.io.File;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.PathVariable;

import com.fasterxml.jackson.databind.ObjectMapper;

@Service
public class AnimalService {
    @Autowired
    private AnimalRepository birdRepository;


    public Object getAllBirds() {
        return birdRepository.findAll();
    }

    public Animal getBirdsByID(@PathVariable long animalID) {
        return birdRepository.findById(animalID).orElse(null);
    }

    public Object getBirdsByName(String name) {
        return birdRepository.getBirdsByName(name);
    }

    public Object getBirdsByColor(String color) {
        return birdRepository.getBirdsByColor(color);
    }

    public Object getBirdsByMinWingspan(double wingspan) {
        return birdRepository.getBirdsByWingspan(wingspan);
    }

    public Animal addAnimal(Animal animal) {
        return birdRepository.save(animal);
    }

    public Animal updateAnimal(long animalID, Animal animal) {
        return birdRepository.save(animal);
    }

    public void deleteBird(long animalID) {
        birdRepository.deleteById(animalID);
    }

    public String writeJson(Animal animal) {
        ObjectMapper objectMapper = new ObjectMapper();
        try {
            objectMapper.writeValue(new File("animals.json"), animal);
            return "Animal written to JSON file successfully";
        } catch (IOException e) {
            e.printStackTrace();
            return "Error writing animal to JSON file";
        }
    }
}
