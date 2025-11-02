import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@SpringBootApplication
@RestController
public class RandomController_a1b2c3 {

    public static void main(String[] args) {
        SpringApplication.run(RandomController_a1b2c3.class, args);
    }

    @RequestMapping("/")
    public String home() {
        return "Welcome to the home page!";
    }

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }

    @GetMapping("/api/data")
    public String getData() {
        return "{\"message\": \"This is sample data from the API endpoint\"}";
    }
}