<%@ Page EnableEventValidation="false" Language="C#" AutoEventWireup="true" CodeBehind="viewQuestionPaper.aspx.cs" Inherits="paper_generator.users.viewQuestionPaper" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Question Paper</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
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
            text-decoration: none;
            background: #6CB4EE;
            color: white;
            margin-right: 5px;
        }

        .logout-btn:hover {
            background: #c82333;
        }
        /* Info boxes styling */
        .info-box-single {
            background-color: #e3f2fd;
            border: 1px solid #90caf9;
            color: #0d47a1;
        }

        .info-box-multiple {
            background-color: #e8f5e9;
            border: 1px solid #a5d6a7;
            color: #1b5e20;
        }

        .info-box-text {
            background-color: #fff3e0;
            border: 1px solid #ffcc80;
            color: #e65100;
        }
    </style>
</head>
<body>
    <form runat="server" id="mainForm">
        <!-- Script Manager - this should be at the top of the form -->
        <asp:ScriptManager ID="ScriptManager1" runat="server" />

        <!-- Navigation and Sidebar - Keep outside the UpdatePanel -->
        <asp:PlaceHolder runat="server" ID="phNavigation"></asp:PlaceHolder>
        <asp:PlaceHolder runat="server" ID="phSidebar"></asp:PlaceHolder>

        <div class="content">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4>Question Paper Detail</h4>
                <div>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" UseSubmitBehavior="false" />
                    <a href="QuestionPaperList.aspx" class="Add-btn me-2">Back to List</a>
                </div>
            </div>
            <hr />
            <!-- Question Paper Details Card -->
            <div class="card">
                <div class="card-header">
                    <h5><strong>Title : </strong>
                        <asp:Literal ID="litTitle" runat="server"></asp:Literal></h5>
                </div>
                <div class="card-body">
                    <p>
                        <strong>Class Name:</strong>
                        <asp:Literal ID="litClassName" runat="server"></asp:Literal>
                    </p>
                    <p>
                        <strong>Course Name:</strong>
                        <asp:Literal ID="litCourseName" runat="server"></asp:Literal>
                    </p>
                    <p>
                        <strong>Description:</strong>
                        <asp:Literal ID="litDescription" runat="server"></asp:Literal>
                    </p>
                    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
                </div>
            </div>
            <hr />
            <!-- Top Buttons -->

            <div class="d-flex justify-content-end">
                <button type="button" id="openAddQuestionBtn" class="btn btn-primary me-2">Add Question</button>
                <button type="button" id="openGenerateQuestionBtn" class="btn btn-success">Generate Question Paper</button>
            </div>
            <!-- Info Boxes Row -->
            <div class="row mt-4">
                <div class="col-md-4">
                    <div class="card info-box-single text-center">
                        <div class="card-body">
                            <h5 class="card-title">Single choice Question</h5>
                            <asp:LinkButton ID="lbViewSingle" runat="server" Text="View List"
                                CommandName="ViewQuestions" CommandArgument="Single Line"
                                OnCommand="ViewQuestions_Command" CssClass="btn btn-link"></asp:LinkButton>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card info-box-multiple text-center">
                        <div class="card-body">
                            <h5 class="card-title">Multiple choice Question</h5>
                            <asp:LinkButton ID="lbViewMultiple" runat="server" Text="View List"
                                CommandName="ViewQuestions" CommandArgument="Multiple Line"
                                OnCommand="ViewQuestions_Command" CssClass="btn btn-link"></asp:LinkButton>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card info-box-text text-center">
                        <div class="card-body">
                            <h5 class="card-title">Text Question</h5>
                            <asp:LinkButton ID="lbViewText" runat="server" Text="View List"
                                CommandName="ViewQuestions" CommandArgument="Text Question"
                                OnCommand="ViewQuestions_Command" CssClass="btn btn-link"></asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
            <hr />
            <!-- Questions Grid (inside an UpdatePanel) -->
            <asp:UpdatePanel ID="upQuestions" runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <asp:Label ID="lblSelectedType" runat="server" Text=""></asp:Label>
                    <asp:GridView ID="gvQuestions" runat="server" AutoGenerateColumns="False"
                        OnRowCommand="gvQuestions_RowCommand" CssClass="table table-bordered">
                        <Columns>
                            <asp:BoundField DataField="Id" HeaderText="ID" />
                            <asp:BoundField DataField="Question" HeaderText="Question" />
                            <asp:BoundField DataField="Mark" HeaderText="Mark" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete"
                                        CommandName="DeleteQuestion" CommandArgument='<%# Eval("Id") %>'
                                        CssClass="btn btn-danger"
                                        OnClientClick="return confirm('Are you sure you want to delete this question?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </ContentTemplate>
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="lbViewSingle" EventName="Command" />
                    <asp:AsyncPostBackTrigger ControlID="lbViewMultiple" EventName="Command" />
                    <asp:AsyncPostBackTrigger ControlID="lbViewText" EventName="Command" />
                </Triggers>
            </asp:UpdatePanel>
        </div>

        <!-- Add Question Modal -->
        <div class="modal fade" id="addQuestionModal" tabindex="-1" aria-labelledby="addQuestionModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="addQuestionModalLabel">Add Question</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="questionText" class="form-label">Question</label>
                            <textarea id="questionText" name="questionText" class="form-control"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="questionMark" class="form-label">Mark</label>
                            <input type="number" id="questionMark" name="questionMark" class="form-control" min="0" step="0.5" />
                        </div>
                        <div class="mb-3">
                            <label for="questionType" class="form-label">Question Type</label>
                            <select id="questionType" name="questionType" class="form-select">
                                <option value="">Select Question Type</option>
                                <option value="Single Line">Single Choice</option>
                                <option value="Multiple Line">Multiple Choice</option>
                                <option value="Text Question">Text Question</option>
                            </select>
                        </div>
                        <div id="choicesContainer" style="display: none;">
                            <h6>Choices</h6>
                            <div id="choiceInputs">
                                <div class="input-group mb-2">
                                    <input type="text" name="choiceInput" class="form-control choiceInput" placeholder="Enter choice">
                                    <button class="btn btn-outline-danger removeChoice" type="button">Remove</button>
                                </div>
                            </div>
                            <button type="button" id="addChoiceBtn" class="btn btn-outline-secondary mt-2">Add Choice</button>
                        </div>
                        <input type="hidden" id="questionPaperId" name="questionPaperId" value="<%= QuestionPaperId %>" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-primary" id="saveQuestionBtn">Save Question</button>
                    </div>
                </div>
            </div>
        </div>
        <!-- Add this modal before the closing </form> tag -->
        <!-- Generate Question Modal -->
        <div class="modal fade" id="generateQuestionModal" tabindex="-1" aria-labelledby="generateQuestionModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="generateQuestionModalLabel">Generate Question Paper</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <h6>Select Number of Questions by Type</h6>
                        <div class="mb-3">
                            <label for="singleChoiceCount" class="form-label">Single Choice Questions</label>
                            <input type="number" id="singleChoiceCount" name="singleChoiceCount" class="form-control" min="0" value="0" />
                        </div>
                        <div class="mb-3">
                            <label for="multipleChoiceCount" class="form-label">Multiple Choice Questions</label>
                            <input type="number" id="multipleChoiceCount" name="multipleChoiceCount" class="form-control" min="0" value="0" />
                        </div>
                        <div class="mb-3">
                            <label for="textQuestionCount" class="form-label">Text Questions</label>
                            <input type="number" id="textQuestionCount" name="textQuestionCount" class="form-control" min="0" value="0" />
                        </div>
                        <div class="alert alert-info">
                            <strong>Note:</strong> If you select more questions than available, all available questions will be included.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-primary" id="generatePaperBtn">Generate Paper</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- jQuery Script for Modal Behavior and AJAX Submission -->
        <script>
            $(document).ready(function () {
                // Open Add Question modal
                $("#openAddQuestionBtn").click(function (e) {
                    e.preventDefault();
                    $("#addQuestionModal").modal("show");
                });

                // Show/hide choices container based on question type
                $("#questionType").change(function () {
                    var selectedType = $(this).val();
                    if (selectedType === "Single Line" || selectedType === "Multiple Line") {
                        $("#choicesContainer").show();
                    } else {
                        $("#choicesContainer").hide();
                    }
                });

                // Add new choice input field
                $("#addChoiceBtn").click(function () {
                    var choiceInputHtml = '<div class="input-group mb-2">' +
                        '<input type="text" name="choiceInput" class="form-control choiceInput" placeholder="Enter choice">' +
                        '<button class="btn btn-outline-danger removeChoice" type="button">Remove</button>' +
                        '</div>';
                    $("#choiceInputs").append(choiceInputHtml);
                });

                // Remove a choice input field
                $(document).on("click", ".removeChoice", function () {
                    $(this).closest(".input-group").remove();
                });

                // Handle Save Question button click
                $("#saveQuestionBtn").click(function () {
                    var question = $("#questionText").val().trim();
                    var markInput = $("#questionMark").val().trim();
                    var mark = parseFloat(markInput);
                    var type = $("#questionType").val();
                    var questionPaperId = $("#questionPaperId").val();
                    var choices = [];

                    // Validate required fields
                    var isValid = true;
                    if (question === "") {
                        isValid = false;
                        $("#questionText").addClass("is-invalid");
                    } else {
                        $("#questionText").removeClass("is-invalid");
                    }

                    if (markInput === "" || isNaN(mark) || mark <= 0) {
                        isValid = false;
                        $("#questionMark").addClass("is-invalid");
                    } else {
                        $("#questionMark").removeClass("is-invalid");
                    }

                    if (type === "") {
                        isValid = false;
                        $("#questionType").addClass("is-invalid");
                    } else {
                        $("#questionType").removeClass("is-invalid");
                    }

                    if (!isValid) {
                        alert("Please fill all required fields correctly.");
                        return;
                    }

                    // Additional validation for choices if needed
                    if (type === "Single Line" || type === "Multiple Line") {
                        $(".choiceInput").each(function () {
                            var choiceVal = $(this).val().trim();
                            if (choiceVal !== "") {
                                choices.push(choiceVal);
                            }
                        });
                        if (choices.length === 0) {
                            alert("Please add at least one choice.");
                            return;
                        }
                    }

                    // Proceed with AJAX submission
                    var dataObj = {
                        questionPaperId: parseInt(questionPaperId),
                        question: question,
                        mark: mark,
                        type: type,
                        choices: choices
                    };

                    $.ajax({
                        type: "POST",
                        url: "viewQuestionPaper.aspx/InsertQuestion",
                        data: JSON.stringify(dataObj),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            if (response.d.success) {
                                alert("Question added successfully!");
                                location.reload();
                            } else {
                                alert("Error: " + response.d.error);
                            }
                        },
                        error: function (xhr, status, error) {
                            console.log("AJAX error:", error);
                            alert("An error occurred while adding the question.");
                        }
                    });
                });
                // Open Generate Question modal
                $("#openGenerateQuestionBtn").click(function (e) {
                    e.preventDefault();
                    $("#generateQuestionModal").modal("show");
                });

                // Handle Generate Paper button click
                $("#generatePaperBtn").click(function () {
                    var singleCount = parseInt($("#singleChoiceCount").val()) || 0;
                    var multipleCount = parseInt($("#multipleChoiceCount").val()) || 0;
                    var textCount = parseInt($("#textQuestionCount").val()) || 0;

                    // Validation
                    if (singleCount + multipleCount + textCount == 0) {
                        alert("Please select at least one question to generate the paper.");
                        return;
                    }

                    // Redirect to GeneratedQuestionPaper.aspx with parameters
                    var url = "GeneratedQuestionPaper.aspx?id=" + <%= QuestionPaperId %> +
                        "&single=" + singleCount +
                        "&multiple=" + multipleCount +
                        "&text=" + textCount;
                    window.location.href = url;
                });
            });
        </script>
    </form>
</body>
</html>
