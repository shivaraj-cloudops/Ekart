package com.reljicd;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

@RunWith(SpringRunner.class)
@SpringBootTest(properties = "spring.admin.password=unit-test-only-not-for-deployment")
public class ShoppingCartApplicationTests {

	@Test
	public void contextLoads() {
	}

}
