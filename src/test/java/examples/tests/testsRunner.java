package examples.tests;

import com.intuit.karate.junit5.Karate;

public class testsRunner {
    
    @Karate.Test
    Karate testUsers() {
        return Karate.run("tests").relativeTo(getClass());
    }    
}
