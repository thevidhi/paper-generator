using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using paper_generator.users.inc;

namespace paper_generator.admin
{
    public partial class registeredUserAdmin : System.Web.UI.Page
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
                LoadUsers();
                LoadHeaderAndSidebar(); // Load header and sidebar

            }
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Write("<script>alert('Logging out...');</script>");
            Response.Redirect("login.aspx", true);
            if (Session["UserID"] == null)
            {
                Response.Write("<script>alert('Session cleared');</script>");
            }
        }
        private void LoadUsers()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Id, firstname, middlename, lastname, gender, dob, contact, email FROM registered_user_list";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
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

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
            DeleteUser(userId);
            LoadUsers(); // Refresh GridView
            LoadHeaderAndSidebar(); // Load header and sidebar
        }

        private void DeleteUser(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    // Delete related records in reverse order due to foreign key constraints
                    using (SqlCommand cmd = new SqlCommand(@"
                        DELETE FROM choice_list WHERE question_id IN (SELECT Id FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id IN (SELECT Id FROM class_list WHERE user_id = @userId)));
                        DELETE FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id IN (SELECT Id FROM class_list WHERE user_id = @userId));
                        DELETE FROM question_paper_list WHERE class_id IN (SELECT Id FROM class_list WHERE user_id = @userId);
                        DELETE FROM class_list WHERE user_id = @userId;
                        DELETE FROM course_list WHERE user_id = @userId;
                        DELETE FROM registered_user_list WHERE Id = @userId;
                    ", conn, transaction))
                    {
                        cmd.Parameters.AddWithValue("@userId", userId);
                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    Response.Write("<script>alert('Error deleting user: " + ex.Message + "');</script>");
                }
            }
        }
    }
}