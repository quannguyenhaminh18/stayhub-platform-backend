package app.stayhubplatformbackend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

@SpringBootApplication
@EnableJpaAuditing
public class StayhubPlatformBackendApplication {

	public static void main(String[] args) {
		SpringApplication.run(StayhubPlatformBackendApplication.class, args);
	}

}
