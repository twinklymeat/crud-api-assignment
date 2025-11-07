package csc._0.crud_api_assignment.Animal;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Controller
public class AnimalController {
    
    @Autowired
    private AnimalService animalService;

    @GetMapping("/animals")
    public Object getAllBirds(Model model) {
        model.addAttribute("animalList", animalService.getAllBirds());
        model.addAttribute("title", "All Animals");
        return "animal-list";
    }

    @GetMapping("/animals/{id}")
    public Animal getAnimalById(@PathVariable long id) {
        return animalService.getBirdsByID(id);
    }

    @GetMapping("/animals/search")
    public Object getAnimalsByName(Model model, @RequestParam String name) {
        if (name != null) {
            model.addAttribute("animalList", animalService.getBirdsByName(name));
            model.addAttribute("title", "Animals by name: " + name);
            return "animal-list";
            // return animalService.getBirdsByName(name);
        } else {
            model.addAttribute("animalList", animalService.getAllBirds());
            model.addAttribute("title", "All Animals");
            return "animal-list";
        }
    }

    @GetMapping("/animals/color/{color}")
    public Object getAnimalsByColor(@PathVariable String color) {
        return animalService.getBirdsByColor(color);
    }

    @GetMapping("/animals/minWingspan/{wingspan}")
    public Object getAnimalsByMinWingspan(@PathVariable double wingspan) {
        return new ResponseEntity<>(animalService.getBirdsByMinWingspan(wingspan), HttpStatus.OK);
    }

    @PostMapping("/animals")
    public Object addAnimal(@RequestBody Animal animal) {
        return animalService.addAnimal(animal);
    }

    @PutMapping("/animals/{id}")
    public Animal updateAnimal(@PathVariable long id, @RequestBody Animal animal) {
        animalService.updateAnimal(id, animal);
        return animalService.getBirdsByID(id);
    }

    @DeleteMapping("/animals/{id}")
    public Object deleteAnimal(@PathVariable long id) {
        animalService.deleteBird(id);
        return animalService.getAllBirds();
    }

    @PostMapping("/animals/writeJson")
    public Object writeJson(@RequestBody Animal animal) {
        return animalService.writeJson(animal);
    }



}
