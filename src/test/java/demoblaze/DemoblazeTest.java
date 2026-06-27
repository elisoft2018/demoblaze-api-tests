package demoblaze;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class DemoblazeTest {

    @Test
    void testParallel() {
        Results results = Runner.path("classpath:demoblaze")
                .outputHtmlReport(true)
                .parallel(1);
        
        System.out.println("Reporte generado en: " + results.getReportDir());
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
