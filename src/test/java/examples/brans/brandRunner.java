package examples.brans;

import com.intuit.karate.junit5.Karate;

public class brandRunner {
    @Karate.Test
    Karate testUsers() {
        return Karate.run("brand").relativeTo(getClass());
    }   
    
}
