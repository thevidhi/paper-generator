<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="SidebarAdmin.ascx.cs" Inherits="paper_generator.DynamicData.FieldTemplates.SidebarAdmin" %>


<div class="sidebar">
    <h2>Menu</h2>
    <ul>
        <li><a href="dashboardAdmin.aspx">📊 Dashboard</a></li>
        <li><a href="courseListAdmin.aspx">📚 Course List</a></li>
        <li><a href="classListAdmin.aspx">🏫 Class List</a></li>
        <li><a href="questionPaperListAdmin.aspx">📄 Question Paper List</a></li>
        <li><a href="registeredUserAdmin.aspx">👤 Registered Users</a></li>
    </ul>
</div>

<style>
    .sidebar {
        width: 250px;
        background: #495057;
        color: white;
        height: 100vh;
        padding-top: 20px;
        position: fixed;
    }
    .sidebar h2 {
        text-align: center;
        padding-bottom: 20px;
        border-bottom: 1px solid #555;
    }
    .sidebar ul {
        list-style: none;
        padding: 0;
    }
    .sidebar ul li {
        padding: 15px;
        text-align: left;
        border-bottom: 1px solid #555;
    }
    .sidebar ul li a {
        text-decoration: none;
        color: white;
        display: block;
    }
    .sidebar ul li:hover {
        background: #495057;
    }
</style>