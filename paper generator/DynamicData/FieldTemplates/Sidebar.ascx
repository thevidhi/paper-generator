<%@ Control Language="C#" CodeBehind="Sidebar.ascx.cs" Inherits="paper_generator.DynamicData.FieldTemplates.Sidebar1" %>

<div class="sidebar">
    <h2>Menu</h2>
    <ul>
        <li><a href="dashboard.aspx">📊 Dashboard</a></li>
        <li><a href="courseList.aspx">📚 Course List</a></li>
        <li><a href="classList.aspx">🏫 Class List</a></li>
        <li><a href="QuestionPaperList.aspx">📄 Question Paper List</a></li>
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
