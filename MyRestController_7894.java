import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class MyRestController_7894 {

    public static void main(String[] args) {
        SpringApplication.run(MyRestController_7894.class, args);
    }

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "Sample data from Spring Boot REST controller";
    }
}