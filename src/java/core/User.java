package core;

import java.util.Arrays;
import java.util.List;

public class User {
    String username;
    String regNum;
    
    public User(String username, String regNum) {
        this.username = username;
        this.regNum = regNum;
    }

    public String getUsername() {
        return username;
    }

    public String getRegNum() {
        return regNum;
    }
    
        public static List<User> usersList = Arrays.asList(
                new User("Ezema Princewill", "20191173552"),
                new User("Nkwocha Cornelius", "20191181282"),
                new User("Onyeogubalu Christian", " 20191163872"),
                new User("Anaeche Ifeanyi", "20191168312")
            );
        
        public static User getUser(String regNum) {
           for(User users: usersList){
               if (regNum.equals(users.regNum)){
                return users;
            }
           }
           return null;
        }
}
