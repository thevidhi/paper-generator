<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="NavigationAdmin.ascx.cs" Inherits="paper_generator.DynamicData.FieldTemplates.NavigationAdmin" %>

<asp:Panel runat="server" ID="navPanel" CssClass="nav-container"> 
    <div class="nav-left">
        <img src="logo.png" alt="Logo" class="logo" />
        <h2>AQPG -<span class="site-name">  ADMIN PANEL</span></h2>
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
</style>