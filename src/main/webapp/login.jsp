
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app-shell.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body.login-screen {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            margin: 0;

            /* Full-screen background image */
            background:
                linear-gradient(
                    rgba(8, 24, 48, 0.48),
                    rgba(8, 24, 48, 0.48)
                ),
                url("<%= request.getContextPath() %>/images/login-background.webp");

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
        }

        body.login-screen > header {
            flex: 0 0 auto;
        }

        body.login-screen > main.login-page {
            display: flex;
            flex: 1 0 auto;
            align-items: center;
            justify-content: center;
            width: 100% !important;
            max-width: none !important;
            margin: 0 !important;
            padding: 45px 20px;
            background: transparent;
        }

        .login-box {
            width: 100%;
            max-width: 440px;
        }

        .login-card {
            padding: 36px;
            border: 1px solid rgba(255,255,255,.65);
            border-radius: 17px;

            /* Slightly transparent login card */
            background: rgba(255,255,255,.94);
            backdrop-filter: blur(10px);

            box-shadow: 0 18px 55px rgba(0,0,0,.25);
        }

        .login-logo {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 65px;
            height: 65px;
            margin: 0 auto 18px;
            border-radius: 17px;
            background: #eaf1ff;
            font-size: 32px;
        }

        .login-title {
            margin-bottom: 25px;
            text-align: center;
        }

        .login-title h2 {
            margin: 0 0 8px;
            color: #17365d;
            font-size: 28px;
        }

        .login-title p,
        .login-note {
            color: #718198;
            font-size: 13px;
        }

        .login-card form {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .login-card label {
            margin-top: 8px;
            color: #34445a;
            font-size: 13px;
            font-weight: 700;
        }

        .login-card input {
            width: 100%;
            min-height: 46px;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            background: white;
            font-size: 14px;
        }

        .login-card button {
            width: 100%;
            min-height: 46px;
            margin-top: 14px;
            border: 0;
            border-radius: 8px;
            background: #2868d7;
            color: white;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
        }

        .login-card button:hover {
            background: #1e54b5;
        }

        .login-note {
            margin-top: 22px;
            line-height: 1.6;
            text-align: center;
        }

        .login-card .error {
            margin-bottom: 16px;
            padding: 12px;
            border: 1px solid #f2c3c3;
            border-radius: 8px;
            background: #fff0f0;
            color: #a61f1f;
            font-size: 13px;
        }

        @media(max-width:600px) {
            body.login-screen {
                background-attachment: scroll;
            }

            body.login-screen > main.login-page {
                padding: 25px 15px;
            }

            .login-card {
                padding: 25px 20px;
            }
        }
    </style>
</head>

<body class="app-shell login-screen">

<header>
    <a class="app-brand"
       href="${pageContext.request.contextPath}/index.jsp">
        <span class="brand-logo">B</span>
        <span>BTVP HIGH SCHOOL</span>
    </a>

    <nav class="app-navigation">
        <a href="${pageContext.request.contextPath}/index.jsp">
            Home
        </a>
    </nav>
</header>

<main class="login-page">

    <div class="login-box">

        <section class="login-card">

            <div class="login-logo">🎓</div>

            <div class="login-title">
                <h2>Welcome Back</h2>
                <p>School Management Portal</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>

                <div class="error" role="alert">
                    <%= request.getAttribute("error") %>
                </div>

            <% } %>

            <form action="${pageContext.request.contextPath}/login"
                  method="post">

                <label for="username">Username</label>

                <input id="username"
                       type="text"
                       name="username"
                       placeholder="Enter username"
                       autocomplete="username"
                       required>

                <label for="password">Password</label>

                <input id="password"
                       type="password"
                       name="password"
                       placeholder="Enter password"
                       autocomplete="current-password"
                       required>

                <button type="submit">Login</button>

            </form>

            <p class="login-note">
                Admin and Staff accounts are provided by the school.
            </p>

        </section>

    </div>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
