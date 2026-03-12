<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="paper_generator.login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
       <title>User - Login</title>
    <style>
    body {
      background-image: url("home.jpg");
      background-size: cover;
      background-repeat: no-repeat;
      backdrop-filter: brightness(.85);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
    }
    #page-title {
      color: #fff4f4;
      text-shadow: 3px 3px 7px #000;
    }
    #sys-logo {
      height: 6rem;
      width: 6rem;
      object-fit: cover;
      object-position: center center;
    }
    .login-box {
      width: 100%;
      max-width: 400px;
      background: rgba(255, 255, 255, 0.9);
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.5);
      text-align: center;
    }
    .error-msg {
      color: red;
      margin-top: 5px;
    }
  </style>
</head>
<body>
   <img src="logo.png" alt="System Logo" id="sys-logo" class="img-thumbnail img-circle rounded-circle border border-4">
   <h1 id="page-title"><b>Automatic Question Paper Generator</b></h1>

<div class="login-box">
  <div class="card card-outline card-primary my-2 rounded-0 shadow">
    <div class="card-body">
      <p class="login-box-msg">Please enter your credentials</p>

      <form id="Form1" runat="server">
        <div class="input-group mb-3">
          <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email"></asp:TextBox>
        </div>
        
        <div class="input-group mb-3" style="margin:5px">
          <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Password"></asp:TextBox>
        </div>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="error-msg"  style="margin:5px"></asp:Label>

        <div class="row">
          <div class="col-12 text-center" style="margin:9px">
            <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary btn-block btn-flat btn-sm" Text="Sign In" OnClick="btnLogin_Click" />
          </div>
        
          <div class="col-12 text-center mt-2" style="margin:9px">
            <asp:Button ID="btncrtAcc" runat="server" CssClass="btn btn-secondary btn-sm" Text="Create an Account" PostBackUrl="registration.aspx" />
          </div>
          <div class="col-12 text-center mt-2" style="margin:9px">
            <asp:Button ID="btnHome" runat="server" CssClass="btn btn-link btn-sm" Text="Home" PostBackUrl="~/index.aspx" />
          </div>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
