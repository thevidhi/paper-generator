<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="Automatic_Paper_Generator.about" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us - AQPG</title>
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

        .content {
            display: flex;
            justify-content: space-around;
            padding: 40px 20px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 68%;
        }

            .card h2 {
                text-align: center;
                color: #333;
                margin-bottom: 20px;
            }

        .contact-form input,
        .contact-form textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }

        .contact-info p {
            text-align: center;
            margin: 10px 0;
            color: #555;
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
    <div class="content">
        <div class="card">
            <h2>About Us</h2>
            <div class="contact-info">
                <p style="margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam non ultrices tortor. Sed at ligula non lectus tempor bibendum a nec ante. Maecenas iaculis vitae nisi eu dictum. Duis sit amet enim arcu. Etiam blandit vulputate magna, non lobortis velit pharetra vel. Morbi sollicitudin lorem sed augue suscipit, eu commodo tortor vulputate. Interdum et malesuada fames ac ante ipsum primis in faucibus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Praesent eleifend interdum est, at gravida erat molestie in. Vestibulum et consectetur dui, ac luctus arcu. Curabitur et viverra elit. Cras ac eleifend ipsum, ac suscipit leo. Vivamus porttitor ac risus eu ultricies. Morbi malesuada mi vel luctus sagittis. Ut vestibulum porttitor est, id rutrum libero. Mauris at lacus vehicula, aliquam purus quis, pharetra lorem.</p>
                <p style="margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;">Sample About Us Update</p>
            </div>
            <hr />
            <div>
                <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum vehicula velit sagittis, bibendum eros id, aliquam ex. Proin rutrum quis nibh mattis auctor. In hac habitasse platea dictumst. Praesent rhoncus scelerisque est, a ornare diam auctor et. Ut bibendum, tortor quis fermentum rutrum, tortor arcu lacinia massa, at posuere massa nisi vel sapien. Mauris vehicula orci sed viverra cursus. Nullam nec pharetra arcu, a fermentum ante. Quisque nec posuere lorem. Mauris dignissim venenatis lorem, eu vulputate quam. Nullam lacinia condimentum justo, sed blandit dui finibus sed.</p>
                <p>Nullam porta velit non ex varius finibus. In ac mi sed ligula porttitor consectetur vitae sed justo. Vivamus eget nibh at ligula ultrices imperdiet eget quis metus. Aliquam in mattis justo. Nam et imperdiet enim. Morbi massa elit, viverra vel vestibulum sed, euismod ac risus. Integer pulvinar, sem ut tristique vulputate, velit mi vestibulum turpis, in mattis eros lacus et nulla. Vestibulum malesuada fringilla feugiat. Vivamus eget cursus magna. In hac habitasse platea dictumst. Nunc dignissim ipsum id dignissim semper. Nunc eu justo id sapien lobortis aliquet et nec nisl. Nunc rutrum interdum iaculis.</p>
                

            </div>
        </div>
    </div>
    <footer>
        &copy; 2025 AQPG. All rights reserved.
    </footer>
</body>
</html>
