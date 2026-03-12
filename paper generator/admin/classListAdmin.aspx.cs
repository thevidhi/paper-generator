using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.admin
{
    public partial class classListAdmin : System.Web.UI.Page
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
                LoadClassList();
                LoadHeaderAndSidebar();
            }
        }
        private void LoadClassList()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Id, name, description FROM class_list";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvClassList.DataSource = dt;
                    gvClassList.DataBind();
                }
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

        protected void gvClassList_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int classId = Convert.ToInt32(gvClassList.DataKeys[e.RowIndex].Value);
            DeleteClass(classId);
            LoadClassList();
            LoadHeaderAndSidebar();
        }

        private void DeleteClass(int classId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        string[] queries = new string[]
                        {
                            "DELETE FROM choice_list WHERE question_id IN (SELECT Id FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id = @ClassId))",
                            "DELETE FROM question_list WHERE question_paper_id IN (SELECT Id FROM question_paper_list WHERE class_id = @ClassId)",
                            "DELETE FROM question_paper_list WHERE class_id = @ClassId",
                            "DELETE FROM class_list WHERE Id = @ClassId"
                        };

                        foreach (string query in queries)
                        {
                            using (SqlCommand cmd = new SqlCommand(query, conn, transaction))
                            {
                                cmd.Parameters.AddWithValue("@ClassId", classId);
                                cmd.ExecuteNonQuery();
                            }
                        }

                        transaction.Commit();
                    }
                    catch
                    {
                        transaction.Rollback();
                    }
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