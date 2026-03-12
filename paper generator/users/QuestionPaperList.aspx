<%@ Page Language="C#" AutoEventWireup="true" CodeFile="QuestionPaperList.aspx.cs" Inherits="paper_generator.users.QuestionPaperList" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Question Paper List - AQPG</title>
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
            <button type="button" class="Add-btn" data-bs-toggle="modal" data-bs-target="#addQuestionPaperModal">+ Create</button>
            <h4>List of Question Papers</h4>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="title" HeaderText="Title" />
                    <asp:BoundField DataField="description" HeaderText="Description" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <!-- View Button -->
                            <a href="viewQuestionPaper.aspx?id=<%# Eval("Id") %>" class="btn btn-info btn-sm" style="margin-right: 5px;">View  </a>
                            <button class="btn btn-primary btn-sm edit-question" data-id='<%# Eval("Id") %>' 
                                    data-title='<%# Eval("title") %>' data-description='<%# Eval("description") %>' 
                                    data-bs-toggle="modal" data-bs-target="#editQuestionPaperModal">
                                Edit
                            </button>
                            <button class="btn btn-danger btn-sm delete-question" data-id='<%# Eval("Id") %>'>
                                Delete
                            </button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>

    <!-- Modal for Adding Question Paper -->
    <div class="modal fade" id="addQuestionPaperModal" tabindex="-1" aria-labelledby="addQuestionPaperLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add New Question Paper</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <label>Select Class:</label>
                    <select id="classDropdown" class="form-control">
                        <option value="">Select Class</option>
                        <!-- Options will be loaded dynamically -->
                    </select>
                    <label>Question Paper Title:</label>
                    <input type="text" id="questionTitle" class="form-control" placeholder="Enter Question Paper Title" />
                    <label>Question Paper Description:</label>
                    <input type="text" id="questionDescription" class="form-control" placeholder="Enter Description" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="saveQuestionButton">Save</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal for Editing Question Paper -->
    <div class="modal fade" id="editQuestionPaperModal" tabindex="-1" aria-labelledby="editQuestionPaperLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Question Paper</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="editQuestionId" />
                    <label>Question Paper Title:</label>
                    <input type="text" id="editQuestionTitle" class="form-control" />
                    <label>Question Paper Description:</label>
                    <input type="text" id="editQuestionDescription" class="form-control" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="updateQuestionPaper">Update</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Prevent form submission when pressing Enter (except for logout button)
        $("#mainForm").on("submit", function (e) {
            if (!$(document.activeElement).is("#btnLogout")) {
                e.preventDefault();
            }
        });

        $(document).ready(function () {
            // Load classes (from class_list) into the dropdown so the user can associate a Question Paper with a Class
            $.ajax({
                type: "POST",
                url: "QuestionPaperList.aspx/GetClasses",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    console.log("Raw Response:", response);
                    try {
                        let parsedData = JSON.parse(response.d);
                        console.log("Parsed Response:", parsedData);
                        if (!Array.isArray(parsedData)) {
                            console.error("Invalid parsed response format:", parsedData);
                            return;
                        }
                        $("#classDropdown").empty().append('<option value="">Select Class</option>');
                        parsedData.forEach(function (cls) {
                            $("#classDropdown").append(`<option value="${cls.Id}">${cls.Name}</option>`);
                        });
                    } catch (error) {
                        console.error("Error parsing response:", error);
                    }
                },
                error: function (xhr, status, error) {
                    console.error("Error fetching classes:", xhr.responseText);
                }
            });

            // Save new Question Paper
            $("#saveQuestionButton").click(function () {
                let title = $("#questionTitle").val().trim();
                let description = $("#questionDescription").val().trim();
                let classId = $("#classDropdown").val();

                if (!title || !classId) {
                    alert("Question Paper Title and Class must be provided!");
                    return;
                }
                classId = parseInt(classId, 10);
                if (isNaN(classId)) {
                    console.error("Invalid classId:", classId);
                    alert("Invalid Class ID. Please select a valid class.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "QuestionPaperList.aspx/InsertQuestionPaper",
                    data: JSON.stringify({ title: title, description: description, classId: classId }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert("Question Paper saved successfully!");
                        location.reload();
                    },
                    error: function (xhr, status, error) {
                        console.error("Error:", xhr.responseText);
                        alert("Error saving question paper. Please check the console for details.");
                    }
                });
            });

            // Edit button click event
            $(document).on("click", ".edit-question", function () {
                var questionId = $(this).data("id");
                var title = $(this).data("title");
                var description = $(this).data("description");

                $("#editQuestionId").val(questionId);
                $("#editQuestionTitle").val(title);
                $("#editQuestionDescription").val(description);
            });

            // Update Question Paper
            $("#updateQuestionPaper").click(function () {
                var questionId = $("#editQuestionId").val();
                var title = $("#editQuestionTitle").val().trim();
                var description = $("#editQuestionDescription").val().trim();

                if (!title || !description) {
                    alert("Please enter all fields.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "QuestionPaperList.aspx/UpdateQuestionPaper",
                    data: JSON.stringify({ id: questionId, title: title, description: description }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert(response.d);
                        location.reload();
                    },
                    error: function () {
                        alert("Error updating question paper.");
                    }
                });
            });

            // Delete Question Paper
            $(document).on("click", ".delete-question", function () {
                var questionId = $(this).data("id");

                if (!confirm("Are you sure you want to delete this question paper?")) {
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "QuestionPaperList.aspx/DeleteQuestionPaper",
                    data: JSON.stringify({ id: questionId }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert(response.d);
                        location.reload();
                    },
                    error: function () {
                        alert("Error deleting question paper.");
                    }
                });
            });
        });
    </script>
</body>
</html>
