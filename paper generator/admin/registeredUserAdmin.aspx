<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registeredUserAdmin.aspx.cs" Inherits="paper_generator.admin.registeredUserAdmin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ADMIN All Users - AQPG</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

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
            width: calc(100% - 300px);
        }

        .logout-btn, .Add-btn {
            float: right;
            padding: 10px 15px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        .logout-btn {
            background: #dc3545;
            color: white;
        }

        .Add-btn {
            background: #6CB4EE;
            color: white;
            margin-right: 5px;
        }

        .logout-btn:hover {
            background: #c82333;
        }
    </style>
</head>

<body>
    <form runat="server" id="mainForm">
        <asp:PlaceHolder runat="server" ID="phNavigation"></asp:PlaceHolder>
        <asp:PlaceHolder runat="server" ID="phSidebar"></asp:PlaceHolder>

        <div class="content">
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" UseSubmitBehavior="false" />
            <h2 class="mb-4">All Registerd User List</h2>
            <asp:GridView ID="gvUsers" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False"
                DataKeyNames="Id" OnRowDeleting="gvUsers_RowDeleting">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="firstname" HeaderText="First Name" />
                    <asp:BoundField DataField="middlename" HeaderText="Middle Name" />
                    <asp:BoundField DataField="lastname" HeaderText="Last Name" />
                    <asp:BoundField DataField="gender" HeaderText="Gender" />
                    <asp:BoundField DataField="dob" HeaderText="Date of Birth" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="contact" HeaderText="Contact" />
                    <asp:BoundField DataField="email" HeaderText="Email" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger"
                                CommandName="Delete" CommandArgument='<%# Eval("Id") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
