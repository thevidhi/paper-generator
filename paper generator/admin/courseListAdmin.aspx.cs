using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.admin
{
    public partial class courseListAdmin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (!IsPostBack)
            {
                BindGridView();
                LoadHeaderAndSidebar(); // Load header and sidebar
            }
        }

        private void BindGridView()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT Id, name, description FROM course_list", conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                gvCourseList.DataSource = reader;
                gvCourseList.DataBind();
            }
        }

        private void LoadHeaderAndSidebar()
        {
            // Clear existing controls (if any)
            phNavigation.Controls.Clear();
            phSidebar.Controls.Clear();

            // Load the header and sidebar controls
            phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/NavigationAdmin.ascx"));
            phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/SidebarAdmin.ascx"));
        }

        protected void gvCourseList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteCourse")
            {
                int courseId = Convert.ToInt32(e.CommandArgument);
                DeleteCourse(courseId);
                BindGridView();
                LoadHeaderAndSidebar(); // Re-add header and sidebar after deletion
            }
        }

        private void DeleteCourse(int courseId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    // Step 1: Delete choices from choice_list
                    SqlCommand cmdDeleteChoices = new SqlCommand(@"
                        DELETE FROM choice_list 
                        WHERE question_id IN 
                            (SELECT Id FROM question_list 
                             WHERE question_paper_id IN 
                                (SELECT Id FROM question_paper_list 
                                 WHERE class_id IN 
                                    (SELECT Id FROM class_list 
                                     WHERE course_id = @courseId)))",
                            conn, transaction);
                    cmdDeleteChoices.Parameters.AddWithValue("@courseId", courseId);
                    int choicesDeleted = cmdDeleteChoices.ExecuteNonQuery();
                    Debug.WriteLine($"Deleted {choicesDeleted} choices.");

                    // Step 2: Delete questions from question_list
                    SqlCommand cmdDeleteQuestions = new SqlCommand(@"
                        DELETE FROM question_list 
                        WHERE question_paper_id IN 
                            (SELECT Id FROM question_paper_list 
                             WHERE class_id IN 
                                (SELECT Id FROM class_list 
                                 WHERE course_id = @courseId))",
                            conn, transaction);
                    cmdDeleteQuestions.Parameters.AddWithValue("@courseId", courseId);
                    int questionsDeleted = cmdDeleteQuestions.ExecuteNonQuery();
                    Debug.WriteLine($"Deleted {questionsDeleted} questions.");

                    // Step 3: Delete question papers from question_paper_list
                    SqlCommand cmdDeleteQPs = new SqlCommand(@"
                        DELETE FROM question_paper_list 
                        WHERE class_id IN 
                            (SELECT Id FROM class_list 
                             WHERE course_id = @courseId)",
                            conn, transaction);
                    cmdDeleteQPs.Parameters.AddWithValue("@courseId", courseId);
                    int qpsDeleted = cmdDeleteQPs.ExecuteNonQuery();
                    Debug.WriteLine($"Deleted {qpsDeleted} question papers.");

                    // Step 4: Delete classes from class_list
                    SqlCommand cmdDeleteClasses = new SqlCommand(@"
                        DELETE FROM class_list WHERE course_id = @courseId",
                            conn, transaction);
                    cmdDeleteClasses.Parameters.AddWithValue("@courseId", courseId);
                    int classesDeleted = cmdDeleteClasses.ExecuteNonQuery();
                    Debug.WriteLine($"Deleted {classesDeleted} classes.");

                    // Step 5: Delete the course itself
                    SqlCommand cmdDeleteCourse = new SqlCommand(@"
                        DELETE FROM course_list WHERE Id = @courseId",
                            conn, transaction);
                    cmdDeleteCourse.Parameters.AddWithValue("@courseId", courseId);
                    int courseDeleted = cmdDeleteCourse.ExecuteNonQuery();
                    Debug.WriteLine($"Deleted {courseDeleted} course.");

                    // Commit transaction
                    transaction.Commit();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    Debug.WriteLine($"Error: {ex.Message}");
                    throw;
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Write("<script>alert('Logging out...');</script>");
            Response.Redirect("login.aspx", true);
        }
    }
}