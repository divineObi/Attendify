
package core;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Set;


@WebServlet(name = "AttendBackend", urlPatterns = {"/AttendBackend"})
public class AttendBackend extends HttpServlet {
   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
     String source = request.getParameter("source");
    String url = "/index.jsp";
    // Moved these to non-static as static might cause concurrency issues in servlet context
    String cc;
    long allowedDurationInMinutes;
    long startLectureTime;
    long startStudentTime;
    String courseID;
    String time;
    String userReg;
    String userPsw;
    String currentTime;

    switch (source) {
        case "lecturer" -> {
            startLectureTime = System.currentTimeMillis();
            cc = request.getParameter("cc");
            time = request.getParameter("time");
            courseID = dirtywork.createID(cc, time); // Ensure createID is reliable
            try {
                long number = Long.parseLong(time);
                allowedDurationInMinutes = number * 60 * 1000; // Correct calculation to minutes
            } catch (NumberFormatException e) {
                System.out.println("Invalid number format: " + e.getMessage());
                // Handle the error appropriately
            }
            request.getSession().setAttribute("courseID", courseID); // Store in session
            request.setAttribute("cid", courseID);
            url = "/lecturer.jsp";
        }
        case "student" -> {
            startStudentTime = System.currentTimeMillis();
            userReg = request.getParameter("reg");
            userPsw = request.getParameter("psw");
            courseID = (String) request.getSession().getAttribute("courseID"); // Retrieve from session
            if (courseID != null && userPsw.equals(courseID)) {
                url = "/attend.jsp";
            } else {
                url = "/index.jsp"; // Handle incorrect password case
            }
        }
    }
    
    getServletContext().getRequestDispatcher(url).forward(request, response);
    }
}
