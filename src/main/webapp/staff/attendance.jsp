
<%@ page import="com.college.model.User" %>

<%
    User loggedUser = (User) session.getAttribute("user");

    if (loggedUser == null ||
        !"STAFF".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Staff Attendance</title>

    <script src="https://unpkg.com/html5-qrcode"></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 25px;
        }

        .container {
            max-width: 600px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,.08);
            text-align: center;
        }

        h2 {
            color: #183b70;
        }

        #reader {
            width: 100%;
            margin: 20px auto;
        }

        button {
            background: #1769aa;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:disabled {
            opacity: .5;
            cursor: not-allowed;
        }

        #result {
            margin-top: 20px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="card">

        <h2>Staff Attendance</h2>

        <p>Scan the QR code displayed by Admin to mark your attendance.</p>

        <div id="reader"></div>

        <button type="button" id="startButton" onclick="startScanner()">
            Start QR Scanner
        </button>

        <p id="result"></p>

    </div>

</div>

<script>

    let html5QrCode = null;
    let attendanceSubmitted = false;

    function startScanner() {

        if (html5QrCode !== null) {
            return;
        }

        document.getElementById("result").innerText =
            "Starting camera...";

        html5QrCode = new Html5Qrcode("reader");

        html5QrCode.start(
            { facingMode: "environment" },
            {
                fps: 10,
                qrbox: { width: 250, height: 250 }
            },

            function(decodedText) {

                if (attendanceSubmitted) {
                    return;
                }

                attendanceSubmitted = true;

                html5QrCode.stop().catch(function(error) {
                    console.error(error);
                });

                document.getElementById("result").innerText =
                    "Verifying attendance...";

                fetch("<%= request.getContextPath() %>/staff-attendance", {
                    method: "POST",

                    headers: {
                        "Content-Type":
                            "application/x-www-form-urlencoded"
                    },

                    body:
                        "action=mark&token=" +
                        encodeURIComponent(decodedText)

                })

                .then(function(response) {

                    if (!response.ok) {
                        throw new Error("Request failed");
                    }

                    return response.text();
                })

                .then(function(result) {

                    const output =
                        document.getElementById("result");

                    if (result === "SUCCESS") {

                        output.innerText =
                            "Attendance marked successfully!";

                        output.style.color = "green";

                    } else if (result === "ALREADY_MARKED") {

                        output.innerText =
                            "Your attendance is already marked today.";

                        output.style.color = "orange";

                    } else if (result === "INVALID") {

                        output.innerText =
                            "Invalid or expired QR code.";

                        output.style.color = "red";

                    } else {

                        output.innerText =
                            "Unable to mark attendance. Please try again.";

                        output.style.color = "red";
                    }

                })

                .catch(function(error) {

                    document.getElementById("result").innerText =
                        "Server error. Please try again.";

                    console.error(error);
                });

            },

            function(errorMessage) {
                // Ignore normal QR scanning errors.
            }

        ).catch(function(error) {

            html5QrCode = null;

            document.getElementById("result").innerText =
                "Unable to access camera. Check camera permission.";

            console.error(error);
        });
    }

</script>

</body>
</html>
