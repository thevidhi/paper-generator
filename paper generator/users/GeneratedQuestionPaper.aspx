<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GeneratedQuestionPaper.aspx.cs" Inherits="paper_generator.users.GeneratedQuestionPaper" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Generated Question Paper</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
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

        @media print {
            .no-print {
                display: none;
            }
            .content {
                margin-left: 0;
                width: 100%;
            }
        }

        .paper-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .instructions {
            font-style: italic;
            margin-bottom: 20px;
            padding: 10px;
            background-color: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .question {
            margin-bottom: 15px;
        }

        .choices {
            margin-left: 20px;
        }
    </style>
</head>
<body>
    <form runat="server" id="mainForm">
        <!-- Navigation and Sidebar -->
        <div class="no-print">
            <asp:PlaceHolder runat="server" ID="phNavigation"></asp:PlaceHolder>
            <asp:PlaceHolder runat="server" ID="phSidebar"></asp:PlaceHolder>
        </div>

        <div class="content">
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-3 no-print">
                <h4>Generated Question Paper</h4>
                <div>
                    <button type="button" id="btnSaveToPDF" class="btn btn-success me-2">Save to PDF</button>
                    <asp:Button ID="btnBack" runat="server" Text="Back to Question Paper" CssClass="btn btn-primary" OnClick="btnBack_Click" UseSubmitBehavior="false" />
                </div>
            </div>
            <hr class="no-print" />

            <!-- Question Paper Content -->
            <div id="questionPaperContent">
                <div class="paper-header">
                    <h3>
                        <asp:Literal ID="litTitle" runat="server"></asp:Literal>
                    </h3>
                    <p>
                        <asp:Literal ID="litClassAndCourse" runat="server"></asp:Literal>
                    </p>
                </div>

                <div class="instructions">
                    <strong>Instructions:</strong>
                    <ul>
                        <li>Duration: <asp:Literal ID="litDuration" runat="server"></asp:Literal></li>
                        <li>Total Marks: <asp:Literal ID="litTotalMarks" runat="server"></asp:Literal></li>
                        <li>Answer all questions. Show all working where necessary.</li>
                    </ul>
                </div>

                <!-- Question Sections -->
                <asp:Repeater ID="rptSingleChoiceQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
                    <HeaderTemplate>
                        <h4>Section A: Single Choice Questions</h4>
                        <p>Choose the most appropriate option for each question.</p>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="question">
                            <p><strong><%# Container.ItemIndex + 1 %>. <%# Eval("Question") %></strong> (<%# Eval("Mark") %> marks)</p>
                            <div class="choices">
                                <asp:Repeater ID="rptChoices" runat="server">
                                    <ItemTemplate>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" disabled>
                                            <label class="form-check-label">
                                                <%# Eval("Choice") %>
                                            </label>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:Repeater ID="rptMultipleChoiceQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
                    <HeaderTemplate>
                        <h4>Section B: Multiple Choice Questions</h4>
                        <p>Select all applicable answers for each question.</p>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="question">
                            <p><strong><%# Container.ItemIndex + 1 %>. <%# Eval("Question") %></strong> (<%# Eval("Mark") %> marks)</p>
                            <div class="choices">
                                <asp:Repeater ID="rptChoices" runat="server">
                                    <ItemTemplate>
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" disabled>
                                            <label class="form-check-label">
                                                <%# Eval("Choice") %>
                                            </label>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:Repeater ID="rptTextQuestions" runat="server">
                    <HeaderTemplate>
                        <h4>Section C: Essay/Text Questions</h4>
                        <p>Answer the following questions in detail.</p>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="question">
                            <p><strong><%# Container.ItemIndex + 1 %>. <%# Eval("Question") %></strong> (<%# Eval("Mark") %> marks)</p>
                            <div style="border: 1px solid #ddd; min-height: 100px; padding: 10px; background-color: #f9f9f9;">
                                <p style="color: #999; font-style: italic;">Answer space</p>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <script type="text/javascript">
            $(document).ready(function () {
                // Handle Save to PDF button click
                $("#btnSaveToPDF").click(function () {
                    // Configure the PDF options
                    var element = document.getElementById('questionPaperContent');
                    var opt = {
                        margin: [0.5, 0.5, 0.5, 0.5],
                        filename: '<%= litTitle.Text.Replace(" ", "_") %>_QuestionPaper.pdf',
                        image: { type: 'jpeg', quality: 0.98 },
                        html2canvas: { scale: 2 },
                        jsPDF: { unit: 'in', format: 'letter', orientation: 'portrait' }
                    };

                    // Generate PDF
                    html2pdf().set(opt).from(element).save();
                });
            });
        </script>
    </form>
</body>
</html>