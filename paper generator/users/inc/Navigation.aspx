<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Navigation.ascx.cs" Inherits="paper_generator.users.inc.Navigation" %>

<asp:Panel runat="server" ID="navPanel" CssClass="nav-container">
    <div class="nav-left">
        <h2>Admin Panel</h2>
    </div>
    <div class="nav-right">
        <asp:Label ID="lblUser" runat="server" CssClass="user-info"></asp:Label>
        <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
    </div>
</asp:Panel>

<style>
    .nav-container {
        background: #343a40;
        color: white;
        display: flex;
        justify-content: space-between;
        padding: 15px;
    }
</style>
