
package core;

public class dirtywork {

    static String createID(String cc, String time) {
       String concat = cc + time;
       int hashValue = Math.abs(concat.hashCode() % 1000);
       
        return (String.valueOf(hashValue));
    }
    
}
