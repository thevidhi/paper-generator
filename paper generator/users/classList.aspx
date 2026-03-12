<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="classList.aspx.cs" Inherits="paper_generator.users.classList" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Class - AQPG</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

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
            <button type="button" class="Add-btn" data-bs-toggle="modal" data-bs-target="#addCourseModal">+ Create</button>

            <h4>List of Classes</h4>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                <Columns>
                    <asp:BoundField DataField="ID" HeaderText="ID" />
                    <asp:BoundField DataField="name" HeaderText="Class Name" />
                    <asp:BoundField DataField="description" HeaderText="Class Description" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <button class="btn btn-primary btn-sm edit-class" data-id='<%# Eval("ID") %>'
                                data-name='<%# Eval("name") %>' data-description='<%# Eval("description") %>'
                                data-bs-toggle="modal" data-bs-target="#editClassModal">
                                Edit
               
                            </button>
                            <button class="btn btn-danger btn-sm delete-class" data-id='<%# Eval("ID") %>'>Delete</button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>

    <!-- Modal for Adding Class -->
    <div class="modal fade" id="addCourseModal" tabindex="-1" aria-labelledby="addCourseLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add New Class</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <label>Select Course:</label>
                    <select id="courseDropdown" class="form-control">
                        <option value="">Select Course</option>
                        <!-- Default option -->
                    </select>

                    <label>Class Name:</label>
                    <input type="text" id="className" class="form-control" placeholder="Enter Class Name" />

                    <label>Class Description:</label>
                    <input type="text" id="classDescription" class="form-control" placeholder="Enter Class Description" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="saveButton">Save</button>
                </div>
            </div>
        </div>
    </div>


    <!-- Modal for Editing Class -->
    <div class="modal fade" id="editClassModal" tabindex="-1" aria-labelledby="editClassLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Class</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="editClassId" />

                    <label>Class Name:</label>
                    <input type="text" id="editClassName" class="form-control" />

                    <label>Class Description:</label>
                    <input type="text" id="editClassDescription" class="form-control" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="updateClass">Update</button>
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
            // Load courses from choise_list into dropdown
            $.ajax({
                type: "POST",
                url: "classList.aspx/GetCourses",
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

                        $("#courseDropdown").empty().append('<option value="">Select Course</option>');

                        parsedData.forEach(function (course) {
                            $("#courseDropdown").append(`<option value="${course.Id}">${course.Name}</option>`);
                        });
                    } catch (error) {
                        console.error("Error parsing response:", error);
                    }
                },
                error: function (xhr, status, error) {
                    console.error("Error fetching courses:", xhr.responseText);
                }
            });

            $("#saveButton").click(function () {
                let className = $("#className").val().trim();
                let classDescription = $("#classDescription").val().trim();
                let courseId = $("#courseDropdown").val(); // This might be a string

                if (!className || !courseId) {
                    alert("Class Name and Course must be selected!");
                    return;
                }

                courseId = parseInt(courseId, 10); // Ensure it's an integer

                if (isNaN(courseId)) {
                    console.error("Invalid courseId:", courseId);
                    alert("Invalid Course ID. Please select a valid course.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "classList.aspx/InsertClass",
                    data: JSON.stringify({ name: className, description: classDescription, courseId: courseId }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert("Class saved successfully!");
                    },
                    error: function (xhr, status, error) {
                        console.error("Error:", xhr.responseText);
                        alert("Error saving class. Please check console for details.");
                    }
                });
            });
            // Edit button click event
            $(document).on("click", ".edit-class", function () {
                var classId = $(this).data("id");
                var className = $(this).data("name");
                var classDescription = $(this).data("description");

                $("#editClassId").val(classId);
                $("#editClassName").val(className);
                $("#editClassDescription").val(classDescription);
            });

            // Update class
            $("#updateClass").click(function () {
                var classId = $("#editClassId").val();
                var className = $("#editClassName").val().trim();
                var classDescription = $("#editClassDescription").val().trim();

                if (!className || !classDescription) {
                    alert("Please enter all fields.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "classList.aspx/UpdateClass",
                    data: JSON.stringify({ id: classId, name: className, description: classDescription }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert(response.d);
                        location.reload();
                    },
                    error: function () {
                        alert("Error updating class.");
                    }
                });
            });

            $(document).on("click", ".delete-class", function () {
                var classId = $(this).data("id");

                if (!confirm("Are you sure you want to delete this class?")) {
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "classList.aspx/DeleteClass",
                    data: JSON.stringify({ id: classId }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert(response.d);
                        location.reload();
                    },
                    error: function () {
                        alert("Error deleting class.");
                    }
                });
            });

        });

    </script>
</body>
</html>
