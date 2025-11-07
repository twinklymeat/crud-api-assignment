package csc._0.crud_api_assignment;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppController {

    @GetMapping({"", "/", "/home"})
    public String redirectToStudents() {
        return "redirect:/animals";
    }
}