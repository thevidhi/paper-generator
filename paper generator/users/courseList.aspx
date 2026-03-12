<%@ Page Language="C#" AutoEventWireup="true" CodeFile="courseList.aspx.cs" Inherits="paper_generator.users.courses.courseList" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Courses - AQPG</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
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
        .logout-btn { background: #dc3545; color: white; }
        .Add-btn { background: #6CB4EE; color: white; margin-right: 5px; }
        .logout-btn:hover { background: #c82333; }
    </style>
</head>

<body>
    <form id="mainForm" runat="server">
        <asp:PlaceHolder runat="server" ID="phNavigation"></asp:PlaceHolder>
        <asp:PlaceHolder runat="server" ID="phSidebar"></asp:PlaceHolder>

        <div class="content">
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
            <button type="button" class="Add-btn" data-bs-toggle="modal" data-bs-target="#addCourseModal">+ Create</button>

            <h4>List of Course</h4>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-striped">
                <Columns>
                    <asp:BoundField DataField="ID" HeaderText="ID" />
                    <asp:BoundField DataField="name" HeaderText="Course Name" />
                    <asp:BoundField DataField="description" HeaderText="Course Description" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <button class="btn btn-primary btn-sm edit-course"
                                data-id='<%# Eval("ID") %>'
                                data-name='<%# Eval("name") %>'
                                data-description='<%# Eval("description") %>'
                                data-bs-toggle="modal"
                                data-bs-target="#editCourseModal">
                                Edit
                            </button>
                             <button class="btn btn-danger btn-sm delete-user" data-id='<%# Eval("ID") %>'>Delete</button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>

    <!-- Add Course Modal -->
    <div class="modal fade" id="addCourseModal" tabindex="-1" aria-labelledby="addCourseLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Add Course</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <label>Course Name:</label>
                    <input type="text" id="addCourseName" class="form-control" placeholder="Enter Course Name" />
                    <label>Course Description:</label>
                    <input type="text" id="addCourseDescription" class="form-control" placeholder="Enter Course Description" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="saveCourse">Save</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Edit Course Modal -->
    <div class="modal fade" id="editCourseModal" tabindex="-1" aria-labelledby="editCourseLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Course</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="editCourseId" />
                    <label>Course Name:</label>
                    <input type="text" id="editCourseName" class="form-control" placeholder="Enter Course Name" />
                    <label>Course Description:</label>
                    <input type="text" id="editCourseDescription" class="form-control" placeholder="Enter Course Description" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="updateCourse">Update</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function () {
            // Edit Course
            $(document).on("click", ".edit-course", function (event) {
                event.preventDefault(); // Prevent any unintended default action
                console.log("Edit button clicked"); // Debugging log

                var id = $(this).data("id");
                var name = $(this).data("name");
                var description = $(this).data("description");

                $("#editCourseId").val(id);
                $("#editCourseName").val(name);
                $("#editCourseDescription").val(description);
                $("#editCourseModal").modal("show"); // Ensure modal is triggered correctly
            });


            // Update Course
            $("#updateCourse").click(function () {
                var id = $("#editCourseId").val();
                var name = $("#editCourseName").val();
                var description = $("#editCourseDescription").val();

                if (!name || !description) {
                    alert("All fields are required.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "courseList.aspx/UpdateCourse",
                    data: JSON.stringify({
                        id: parseInt(id), // Ensure it's an integer
                        courseName: name,
                        courseDescription: description
                    }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        console.log(response); // Debugging log
                        alert(response.d);
                        location.reload();
                    },
                    error: function (xhr, status, error) {
                        console.log(xhr.responseText); // Debugging log
                        alert("Error updating course.");
                    }
                });
            });


            // Add New Course
            $("#saveCourse").click(function () {
                var name = $("#addCourseName").val();
                var description = $("#addCourseDescription").val();

                if (!name || !description) {
                    alert("All fields are required.");
                    return;
                }

                $.ajax({
                    type: "POST",
                    url: "courseList.aspx/InsertCourse",
                    data: JSON.stringify({
                        courseName: name,
                        courseCode: description // Matches WebMethod parameter name
                    }),
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        alert(response.d);
                        location.reload();
                    },
                    error: function () {
                        alert("Error adding course.");
                    }
                });
            });
            // Delete Course
            $(document).on("click", ".delete-user", function () {
                var userId = $(this).data("id");
                console.log("User ID to delete:", userId); // Debugging log

                if (confirm("Are you sure you want to delete this user and all related records?")) {
                    $.ajax({
                        type: "POST",
                        url: "courseList.aspx/DeleteUser",
                        data: JSON.stringify({ userId: userId }),
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            console.log("Server Response:", response); // Debugging log
                            alert(response.d);
                            location.reload();
                        },
                        error: function (xhr, status, error) {
                            console.log("Error Response:", xhr.responseText); // Debugging log
                            alert("Error deleting user.");
                        }
                    });
                }
            });
        });
    </script>
</body>
</html>