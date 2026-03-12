using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web;
using System;
using System.Web.Script.Services;


namespace paper_generator.users
{
    public partial class classList : System.Web.UI.Page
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
                LoadCourseList();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("login.aspx");
        }
        void LoadCourseList()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }

            // Safely retrieve UserID without parsing
            object sessionUserId = Session["UserID"];
            if (sessionUserId == null || !(sessionUserId is int userId))
            {
                Response.Redirect("login.aspx");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM class_list WHERE user_id = @userId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@userId", userId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }


        // Get Courses
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetCourses()
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return new JavaScriptSerializer().Serialize(new { error = "User not authenticated" });
            }

            int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);
            List<object> courses = new List<object>();
            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT Id, name FROM course_list WHERE user_id = @userId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@userId", userId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            courses.Add(new
                            {
                                Id = reader["Id"].ToString(),
                                Name = reader["name"].ToString()
                            });
                        }
                    }
                }
            }
            return new JavaScriptSerializer().Serialize(courses);
        }




        // Insert Class
        [WebMethod]
        public static string InsertClass(string name, string description, int courseId)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return new JavaScriptSerializer().Serialize(new { error = "User not authenticated" });
            }

            int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);

            if (string.IsNullOrWhiteSpace(name) || courseId <= 0)
            {
                return new JavaScriptSerializer().Serialize(new { error = "Invalid input data" });
            }

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "INSERT INTO class_list (name, description, course_id, user_id) VALUES (@name, @description, @courseId, @userId)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@name", name);
                        cmd.Parameters.AddWithValue("@description", description ?? (object)DBNull.Value);
                        cmd.Parameters.AddWithValue("@courseId", courseId);
                        cmd.Parameters.AddWithValue("@userId", userId); // Add user_id

                        int rowsAffected = cmd.ExecuteNonQuery();
                        return new JavaScriptSerializer().Serialize(new { success = rowsAffected > 0 });
                    }
                }
            }
            catch (Exception ex)
            {
                return new JavaScriptSerializer().Serialize(new { error = "Database error: " + ex.Message });
            }
        }



        // Update Class
        [WebMethod(EnableSession = true)]
        public static string UpdateClass(int id, string name, string description)
        {
            if (HttpContext.Current == null || HttpContext.Current.Session["UserID"] == null)
            {
                return "User not authenticated!";
            }

            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "UPDATE class_list SET name = @name, description = @description WHERE Id = @id";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        cmd.Parameters.AddWithValue("@name", name);
                        cmd.Parameters.AddWithValue("@description", description);

                        int result = cmd.ExecuteNonQuery();
                        return result > 0 ? "Class updated successfully!" : "Error updating class.";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Database error: " + ex.Message;
            }
        }

        // Delete Class
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string DeleteClass(int id)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return new JavaScriptSerializer().Serialize("User not authenticated.");
            }

            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        // Delete related choices
                        using (SqlCommand cmd = new SqlCommand("DELETE FROM choice_list WHERE question_id IN (SELECT Id FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id = @classId))", conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@classId", id);
                            cmd.ExecuteNonQuery();
                        }

                        // Delete related questions
                        using (SqlCommand cmd = new SqlCommand("DELETE FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id = @classId)", conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@classId", id);
                            cmd.ExecuteNonQuery();
                        }

                        // Delete related question papers
                        using (SqlCommand cmd = new SqlCommand("DELETE FROM question_paper_list WHERE class_id = @classId", conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@classId", id);
                            cmd.ExecuteNonQuery();
                        }

                        // Delete the class
                        using (SqlCommand cmd = new SqlCommand("DELETE FROM class_list WHERE Id = @classId", conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@classId", id);
                            cmd.ExecuteNonQuery();
                        }

                        transaction.Commit();
                        return new JavaScriptSerializer().Serialize("Class deleted successfully.");
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        return new JavaScriptSerializer().Serialize("Error deleting class: " + ex.Message);
                    }
                }
            }
        }

    }
}