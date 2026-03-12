<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="questionPaperListAdmin.aspx.cs" Inherits="paper_generator.admin.questionPaperListAdmin" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ADMIN All Question Paper - AQPG</title>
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
            <h2 class="mb-4">All Question Papers</h2>
            <asp:GridView ID="gvQuestionPapers" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False" OnRowCommand="gvQuestionPapers_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="title" HeaderText="Title" />
                    <asp:BoundField DataField="description" HeaderText="Description" />
                    <asp:BoundField DataField="class_id" HeaderText="Class ID" />
                    <asp:BoundField DataField="user_id" HeaderText="User ID" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnDelete" runat="server" CommandName="DeleteRecord" CommandArgument='<%# Eval("Id") %>' Text="Delete" CssClass="btn btn-danger btn-sm" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
