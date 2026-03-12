<%@ Control Language="C#" CodeBehind="Navigation.ascx.cs" Inherits="paper_generator.DynamicData.FieldTemplates.Navigation1" %>
<asp:Panel runat="server" ID="navPanel" CssClass="nav-container"> 
    <div class="nav-left">
        <img src="logo.png" alt="Logo" class="logo" />
        <h2>AQPG <span class="site-name">- Advanced Question Paper Generator</span></h2>
    </div>
    <div class="nav-right">
        <asp:Label ID="lblUser" runat="server" CssClass="user-info"></asp:Label>
    </div>
</asp:Panel>
<style>
    .nav-container {
        background: #495057;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 0.5%;
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        z-index: 1000;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .nav-left {
        display: flex;
        align-items: center;
    }
    .nav-right {
        float: right;
        align-items: center;
    }
    .logo {
        width: 40px; /* Adjust size as needed */
        height: 40px;
        margin-right: 10px; /* Space between logo and text */
    }
    .site-name {
        margin-left: 15px; /* Space between AQPG and full name */
        font-size: 16px;
        font-weight: normal;
        opacity: 0.8;
    }
    .user-info {
        font-size: 14px;
        font-weight: bold;
    }
    /* Add this to create space for the fixed header */
    body {
        padding-top: 60px; /* Adjust this value to match your header height */
    }
</style>