using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Services;
using System.Web.UI;

namespace paper_generator.users.courses
{
    public partial class courseList : System.Web.UI.Page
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
                phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Navigation.ascx"));
                phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Sidebar.ascx"));
                GetCourseList();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("login.aspx");
        }

        void GetCourseList()
        {
            if (Session["UserID"] == null)
                return;

            int userId = Convert.ToInt32(Session["UserID"]);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM course_list WHERE user_id = @userId", conn);
                cmd.Parameters.AddWithValue("@userId", userId);
                SqlDataAdapter sd = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sd.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        [WebMethod(EnableSession = true)]
        public static string InsertCourse(string courseName, string courseCode)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return "User not authenticated!";
            }

            int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);
            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "INSERT INTO course_list (user_id, name, description) VALUES (@userId, @courseName, @courseCode)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@userId", userId);
                        cmd.Parameters.AddWithValue("@courseName", courseName);
                        cmd.Parameters.AddWithValue("@courseCode", courseCode);
                        cmd.ExecuteNonQuery();
                        return "Course added successfully!";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        [WebMethod(EnableSession = true)]
        public static string UpdateCourse(int id, string courseName, string courseDescription)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return "User not authenticated!";
            }

            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "UPDATE course_list SET name = @courseName, description = @courseDescription WHERE Id = @id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        cmd.Parameters.AddWithValue("@courseName", courseName);
                        cmd.Parameters.AddWithValue("@courseDescription", courseDescription);
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                            return "Course updated successfully!";
                        else
                            return "Course not found!";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        [WebMethod(EnableSession = true)]
        public static string DeleteUser(int userId)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return "User not authenticated!";
            }

            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction transaction = conn.BeginTransaction();

                    try
                    {
                        Console.WriteLine("Deleting User ID: " + userId); // Debug log

                        // Delete from dependent tables first
                        SqlCommand cmd = new SqlCommand(@"
                    DELETE FROM choice_list WHERE question_id IN 
                    (SELECT Id FROM question_list WHERE question_paper_id IN 
                    (SELECT Id FROM question_paper_list WHERE class_id IN 
                    (SELECT Id FROM class_list WHERE user_id = @userId)));

                    DELETE FROM question_list WHERE question_paper_id IN 
                    (SELECT Id FROM question_paper_list WHERE class_id IN 
                    (SELECT Id FROM class_list WHERE user_id = @userId));

                    DELETE FROM question_paper_list WHERE class_id IN 
                    (SELECT Id FROM class_list WHERE user_id = @userId);

                    DELETE FROM class_list WHERE user_id = @userId;

                    DELETE FROM course_list WHERE user_id = @userId;", conn, transaction);

                        cmd.Parameters.AddWithValue("@userId", userId);
                        int rowsAffected = cmd.ExecuteNonQuery();

                        transaction.Commit();

                        if (rowsAffected > 0)
                            return "User and related records deleted successfully!";
                        else
                            return "No records found to delete.";
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        return "Error: " + ex.Message;
                    }
                }
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

    }
}
