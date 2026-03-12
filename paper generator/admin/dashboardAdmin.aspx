<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboardAdmin.aspx.cs" Inherits="paper_generator.admin.dashboardAdmin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <title>ADMIN Dashboard - AQPG</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
        }
        .content {
            margin-left: 260px;
            padding: 20px;
            width: calc(100% -300px);
        }
        .card {
            background: white;
            padding: 20px;
            margin: 10px 0;
            border-radius: 5px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        .logout-btn {
            background: #dc3545;
            color: white;
            padding: 10px 15px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }
        .logout-btn:hover {
            background: #c82333;
        }
    </style>
</head>
<body>
    <form runat="server">
        <!-- Include Navigation -->
        <asp:PlaceHolder runat="server" ID="phNavigation"></asp:PlaceHolder>

        <!-- Include Sidebar -->
        <asp:PlaceHolder runat="server" ID="phSidebar"></asp:PlaceHolder>

        <div class="content">
            <h1>Admin Dashboard</h1>
            <div class="card">
                <h3>Total Courses:
                    <asp:Label ID="lblTotalCourses" runat="server" /></h3>
            </div>
            <div class="card">
                <h3>Total Classes: <asp:Label ID="lblTotalClasses" runat="server" /></h3>
            </div>
            <div class="card">
                <h3>Total Question Papers: <asp:Label ID="lblTotalPapers" runat="server" /></h3>
            </div>
            <div class="card">
                <h3>Total Registered Users: <asp:Label ID="lblTotalRUsers" runat="server" /></h3>
            </div>

            <!-- Logout Button -->
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>
