<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="paper_generator.users.registration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-image: url("home.jpg");
            background-size: cover;
            background-repeat: no-repeat;
            backdrop-filter: brightness(0.85);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .register-box {
            width: 450px;
            background: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
            text-align: center;
        }
        .logo-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 50%;
            margin-bottom: 10px;
        }
        .form-control {
            font-size: 14px;
            padding: 6px;
        }
        .form-group {
            margin-bottom: 10px;
        }
        .btn-primary {
            padding: 6px;
        }
    </style>

    <script>
        function validateForm() {
            var firstName = document.getElementById('<%= txtFirstName.ClientID %>').value.trim();
            var lastName = document.getElementById('<%= txtLastName.ClientID %>').value.trim();
            var dob = document.getElementById('<%= txtDOB.ClientID %>').value.trim();
            var contact = document.getElementById('<%= txtContact.ClientID %>').value.trim();
            var email = document.getElementById('<%= txtEmail.ClientID %>').value.trim();
            var password = document.getElementById('<%= txtPassword.ClientID %>').value;
            var confirmPassword = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;

            if (firstName === "" || lastName === "" || dob === "" || contact === "" || email === "" || password === "" || confirmPassword === "") {
                alert("All fields are required!");
                return false;
            }

            if (password.length < 6) {
                alert("Password must be at least 6 characters long!");
                return false;
            }

            if (password !== confirmPassword) {
                alert("Passwords do not match!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <form id="uregisterForm" runat="server" onsubmit="return validateForm();">
        <div class="register-box">
            <img src="logo.png" alt="Logo" class="logo-img">
            <h5 class="mb-3">Create a New Account</h5>

            <div class="row">
                <div class="col-md-6 form-group">
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="First Name" required="required"></asp:TextBox>
                </div>
                <div class="col-md-6 form-group">
                    <asp:TextBox ID="txtMiddleName" runat="server" CssClass="form-control" placeholder="Middle Name"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Last Name" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" placeholder="Contact #" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" TextMode="Email" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Password" TextMode="Password" required="required"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Confirm Password" TextMode="Password" required="required"></asp:TextBox>
            </div>

            <div class="d-grid">
                <asp:Label ID="lblMessage" runat="server" CssClass="text-danger" EnableViewState="false"></asp:Label>
                <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-primary" Text="Register" OnClick="btnRegister_Click" />
            </div>

            <div class="text-center mt-2">
                <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="login.aspx">Already have an account? Login</asp:HyperLink>
            </div>
        </div>
    </form>
</body>
</html>
