package config;

import com.intuit.karate.junit5.Karate;

public class Runner {

    @Karate.Test
    Karate main(){
        return  Karate.run("classpath:features").tags("@Anadir,@ConsultarPorID,@Actualizar,@ConsultarPorStatus");
    }

}
