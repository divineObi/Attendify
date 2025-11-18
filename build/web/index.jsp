<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Attendify</title>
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
            <div class="d-flex flex-column align-items-center gap-2 gap-md-4 justify-content-md-center flex-md-row">
                <div class="image col-6 col-md-5">
                    <img src="images/Confirmed attendance-pana.png" alt="alt" class="img-fluid"/>
                </div>
                <div class="pitch col-6 col-md-5 text-center">
                    <h1 class="fs-1 fw-bold">AttendiFy</h1>
                    <p class="mt-0 fw-semibold">The smart way to track attendance.</p>
                    <div class="d-flex justify-content-center gap-3 align-items-center">
                        <a href="lecturer.jsp" class="btn btn-outline-primary buttonEffect">Lecturer</a>
                        <a href="student.jsp" class="btn btn-outline-primary buttonEffect">Student</a>
                    </div>
                  </div>
            </div>
        </div>
        
        <script src="js/app.js"></script>
        <script src="js/bootstrap.min.js"></script>
    </body>
</html5

