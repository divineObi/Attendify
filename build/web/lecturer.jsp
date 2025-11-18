<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
     <head>
        <title>Lecturer ViewPage</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/app.css"/>
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
         href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap"
         rel="stylesheet"/>
    </head>
    <body>
        <nav class="navbar navbar-expand-md navbar-dark bg-primary mb-3">
            <div class="container-fluid container-md">
              <a class="navbar-brand align-middle" href="index.jsp">
                  <p class="fw-semibold fs-3">  AttendiFy </p>
              </a>
              <button
                class="navbar-toggler fs-1 border-white"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarSupportedContent"
                aria-controls="navbarSupportedContent"
                aria-expanded="false"
                aria-label="Toggle navigation"
              >
                <span class="navbar-toggler-icon"></span>
              </button>
              <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav mb-2 mb-md-0 nav-margin">
                  <li class="nav-item">
                    <a href="lecturer.jsp" class="me-md-5 mt-2 btn text-white">Lecturer</a>
                  </li>
                  <li class="nav-item">
                    <a href="student.jsp" class="me-md-5 mt-2 btn text-white">Student</a>
                  </li>
                </ul>
              </div>
            </div>
          </nav>
        
        <div class="container-fluid container-md px-5 px-md-0">
            <div class="d-flex flex-column align-items-center gap-2 gap-md-4 justify-content-md-between flex-md-row">
                <div class="image col-6 col-md-5">
                    <img src="images/Confirmed attendance-pana.png" alt="alt" class="img-fluid"/>
                </div>
                <div class="pitch col-6 col-md-5 text-center">
                    <div class="form border rounded-4 border-primary p-4">
                        <form action="AttendBackend" method="post">
                            <h3 class="fw-semibold my-4 text-primary text-center">Start Attendance</h3>
                            <input class="form-control inputs text-dark" type="text" placeholder="Course Code" id="cc" name="cc">
                            <input class="form-control my-4 inputs text-dark" type="text" placeholder="Attendance Duration in minutes" id="time" name="time">
                            <input class="form-control inputs text-dark" type="text" placeholder="" disabled id="cid" name="cid" value="${cid}">
                            <input type="text" name="source" value="lecturer" hidden>
                            <div class="d-flex my-4 justify-content-end">
                              <button class="btn btn-primary buttonEffect">
                                  Generate Code
                              </button>
                          </div>
                        </form>
                     </div>
                </div>
            </div>
        </div>
        
        
        
        <script src="js/app.js"></script>
        <script src="js/bootstrap.min.js"></script>
    </body>
</html>
