package crud_api;

import com.intuit.karate.junit5.Karate;

class CrudTest {
    @Karate.Test
    Karate testCrud() {
        return Karate.run("classpath:crud.feature");
    }
}
