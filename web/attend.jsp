<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Student ViewPage</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
<!--                  <li class="d-flex align-items-center gap-0">
                    <p class="me-md-5 text-white mt-3">Credits:</p>
                    <input class="form-control text-white" type="text" placeholder="0" disabled id="cred" name="cred" style="width: 3rem; height: 1.5rem;">
                  </li>-->
                </ul>
              </div>
            </div>
          </nav>
        
        <div class="container-fluid container-md px-5 px-md-0" id="studentAttend">
            <div class="d-flex flex-column align-items-center gap-2 gap-md-4 justify-content-md-between flex-md-row">
                <div class="image col-6 col-md-5">
                    <img src="images/Confirmed attendance-rafiki.png" alt="alt" class="img-fluid"/>
                </div>
                <div class="pitch col-6 col-md-5 text-center">
                    <div class="form border rounded-4 border-primary p-4">
                        <h3 class="fw-semibold my-4 text-primary text-center">Take Attendance</h3>
                            <input class="form-control inputs text-dark" type="text" placeholder="IFT309" id="ccr" name="ccr" disabled>
                            <div class="d-flex my-4 justify-content-end">
                              <button class="btn btn-primary buttonEffect" onclick="shout();">
                                  Attend
                              </button>
                          </div>
                     </div>
                </div>
            </div>
        </div>
        
        <script>
            
            function shout() {
                swal("Successful!", "Attendance Recorded", "success");
            }
        </script>
        
        <script>
// Check if the attendance success flag is set
<% if (request.getAttribute("attendanceSuccess") != null) { %>
    Swal.fire({
        title: 'Attendance Confirmed',
        text: 'Your attendance has been successfully recorded.',
        icon: 'success',
        confirmButtonText: 'OK'
    });
<% } %>
</script>

        
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
        <script src="js/app.js"></script>
        <script src="js/bootstrap.min.js"></script>
    </body>
</html>


