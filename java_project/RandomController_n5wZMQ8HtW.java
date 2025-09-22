import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomController_n5wZMQ8HtW {

    @GetMapping("/greeting")
    public String greeting() {
        return "Hello, World! This is a Spring Boot REST controller.";
    }
    
    @GetMapping("/status")
    public String status() {
        return "Server is running!";
    }
}