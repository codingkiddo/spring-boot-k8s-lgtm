package com.example.hellosvc;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import io.micrometer.observation.annotation.Observed;
import java.time.Instant;
import java.util.*;

@RestController
public class HelloController {
	@Value("${greeting.message:Hello}")
	private String greeting;

	@Observed(name = "http.api.hello")
	@GetMapping("/api/hello")
	public Map<String, Object> hello(@RequestParam(defaultValue = "World") String name) {
		Map<String, Object> body = new HashMap<>();
		body.put("message", greeting + ", " + name + "!!!!!!!");
		body.put("timestamp", Instant.now().toString());
		body.put("service", "hello-service");
		return body;
	}
}