using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Services;

namespace paper_generator.users
{
    public partial class QuestionPaperList : System.Web.UI.Page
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
                LoadQuestionPaperList();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("login.aspx");
        }

        // Load the question paper list for the current user
        void LoadQuestionPaperList()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM question_paper_list WHERE user_id = @userId";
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

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetClasses()
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return new JavaScriptSerializer().Serialize(new { error = "User not authenticated" });
            }

            int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);
            List<object> classes = new List<object>();
            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                // Join class_list with course_list to get course name along with class name
                string query = @"
            SELECT cl.Id, cl.name AS ClassName, c.name AS CourseName
            FROM class_list cl
            INNER JOIN course_list c ON cl.course_id = c.Id
            WHERE cl.user_id = @userId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@userId", userId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            classes.Add(new
                            {
                                Id = reader["Id"].ToString(),
                                // Combine ClassName with CourseName in desired format
                                Name = reader["ClassName"].ToString() + " (" + reader["CourseName"].ToString() + ")"
                            });
                        }
                    }
                }
            }
            return new JavaScriptSerializer().Serialize(classes);
        }


        // Insert a new Question Paper into the question_paper_list table
        [WebMethod]
        public static string InsertQuestionPaper(string title, string description, int classId)
        {
            if (HttpContext.Current.Session["UserID"] == null)
            {
                return new JavaScriptSerializer().Serialize(new { error = "User not authenticated" });
            }

            int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);

            if (string.IsNullOrWhiteSpace(title) || classId <= 0)
            {
                return new JavaScriptSerializer().Serialize(new { error = "Invalid input data" });
            }

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "INSERT INTO question_paper_list (title, description, class_id, user_id) VALUES (@title, @description, @classId, @userId)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@title", title);
                        cmd.Parameters.AddWithValue("@description", description ?? (object)DBNull.Value);
                        cmd.Parameters.AddWithValue("@classId", classId);
                        cmd.Parameters.AddWithValue("@userId", userId);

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

        // Update an existing Question Paper
        [WebMethod(EnableSession = true)]
        public static string UpdateQuestionPaper(int id, string title, string description)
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
                    string query = "UPDATE question_paper_list SET title = @title, description = @description WHERE Id = @id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        cmd.Parameters.AddWithValue("@title", title);
                        cmd.Parameters.AddWithValue("@description", description);

                        int result = cmd.ExecuteNonQuery();
                        return result > 0 ? "Question Paper updated successfully!" : "Error updating question paper.";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Database error: " + ex.Message;
            }
        }

        // Delete a Question Paper from the question_paper_list table
        [WebMethod(EnableSession = true)]
        public static string DeleteQuestionPaper(int id)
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
                    string query = "DELETE FROM question_paper_list WHERE Id = @id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        int result = cmd.ExecuteNonQuery();
                        return result > 0 ? "Question Paper deleted successfully!" : "Error deleting question paper.";
                    }
                }
            }
            catch (Exception ex)
            {
                return "Database error: " + ex.Message;
            }
        }
    }
}
