<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Automatic_Paper_Generator.index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home - AQPG</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: floralwhite;
        }

        header {
            background-color: #495057;
            color: white;
            padding: 10px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            header .logo {
                font-size: 24px;
                font-weight: bold;
            }

            header .login-buttons a {
                color: white;
                text-decoration: none;
                margin-left: 10px;
                padding: 5px 10px;
                border: 1px solid white;
                border-radius: 5px;
            }

        .navbar {
            background-color: #333;
            padding: 10px 0;
            text-align: center;
            display: flex;
            justify-content: center;
            align-items: center;
        }

            .navbar a {
                color: white;
                padding: 10px 20px;
                text-decoration: none;
                margin: 0 10px;
                font-size: 16px;
            }

                .navbar a:hover {
                    background-color: #ddd;
                    color: black;
                }

        .container {
            width: 80%;
            margin: 0px auto;
            background-color: white;
            padding: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Slider Styles */
        .slider {
            width: 100%;
            position: relative;
            margin: 0px 0;
        }

        .slides {
            display: flex;
            overflow: hidden;
            position: relative;
        }

        .slide {
            min-width: 50%;
            transition: transform 1s ease;
        }

            .slide img {
                width: 1520px;
                height: 454px;
            }

        footer {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 10px;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
    </style>
</head>
<body>
    <header>
        <div class="logo">AQPG</div>
        <div class="login-buttons">
            <a href="users/login.aspx">User Login</a>
            <a href="admin/login.aspx">Admin Login</a>
        </div>
    </header>
    <div class="navbar">
        <a href="index.aspx">Home</a>
        <a href="about.aspx">About Us</a>
        <a href="contact.aspx">Contact </a>
    </div>
    <!-- Slider Section -->
    <div class="slider">
        <div class="slides">
            <div class="slide fade">
                <img src="img/1.png" alt="Slide 1">
            </div>
            <div class="slide fade">
                <img src="img/2.jpg" alt="Slide 2">
            </div>
            <div class="slide fade">
                <img src="img/3.jpg" alt="Slide 3">
            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <h1>Welcome to the Automatic Question Paper Generator</h1>
        <p>This platform helps educators and students to generate question papers automatically based on selected subjects and question types.</p>
        <p>Explore the website using the navigation links above to learn more or generate a question paper.</p>
    </div>

    <footer>
        &copy; 2025 AQPG. All rights reserved.
    </footer>
    <script>
        let slideIndex = 0;
        showSlides();

        function showSlides() {
            let slides = document.getElementsByClassName("slide");
            for (let i = 0; i < slides.length; i++) {
                slides[i].style.display = "none";
            }
            slideIndex++;
            if (slideIndex > slides.length) {
                slideIndex = 1;
            }
            slides[slideIndex - 1].style.display = "block";
            setTimeout(showSlides, 3000); // Change slide every 3 seconds
        }

    </script>
</body>
</html>
