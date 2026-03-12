using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.users
{
    public partial class viewQuestionPaper : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

        // Store current Question Paper ID in ViewState
        public int QuestionPaperId
        {
            get { return ViewState["QuestionPaperId"] != null ? Convert.ToInt32(ViewState["QuestionPaperId"]) : 0; }
            set { ViewState["QuestionPaperId"] = value; }
        }

        // Store the currently selected question type in ViewState
        public string SelectedQuestionType
        {
            get { return ViewState["SelectedQuestionType"] as string; }
            set { ViewState["SelectedQuestionType"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("login.aspx");

            // Load navigation and sidebar regardless of IsPostBack
            phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Navigation.ascx"));
            phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Sidebar.ascx"));

            if (!IsPostBack)
            {
                string qpIdStr = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(qpIdStr) && int.TryParse(qpIdStr, out int questionPaperId))
                {
                    QuestionPaperId = questionPaperId;
                    LoadQuestionPaperDetail(questionPaperId);
                }
                else
                {
                    lblMessage.Text = "No valid question paper ID provided in the query string.";
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("login.aspx");
        }

        void LoadQuestionPaperDetail(int questionPaperId)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = @"
                    SELECT 
                        qp.title AS Title,
                        qp.description AS Description,
                        cl.name AS ClassName,
                        c.name AS CourseName
                    FROM question_paper_list qp
                    INNER JOIN class_list cl ON qp.class_id = cl.Id
                    INNER JOIN course_list c ON cl.course_id = c.Id
                    WHERE qp.Id = @qpId AND qp.user_id = @userId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@qpId", questionPaperId);
                    cmd.Parameters.AddWithValue("@userId", userId);
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        litTitle.Text = reader["Title"].ToString();
                        litDescription.Text = reader["Description"].ToString();
                        litClassName.Text = reader["ClassName"].ToString();
                        litCourseName.Text = reader["CourseName"].ToString();
                    }
                    else
                    {
                        lblMessage.Text = "No details found for question paper with ID: " + questionPaperId;
                    }
                }
            }
        }

        [WebMethod(EnableSession = true)]
        public static object InsertQuestion(int questionPaperId, string question, double mark, string type, string[] choices)
        {
            

            if (HttpContext.Current.Session["UserID"] == null)
                return new { success = false, error = "User not authenticated" };

            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
            int questionId = 0;
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string insertQuestionQuery = @"
                        INSERT INTO question_list (question_paper_id, question, mark, type)
                        VALUES (@questionPaperId, @question, @mark, @type);
                        SELECT CAST(SCOPE_IDENTITY() as int);";
                    using (SqlCommand cmd = new SqlCommand(insertQuestionQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@questionPaperId", questionPaperId);
                        cmd.Parameters.AddWithValue("@question", question);
                        cmd.Parameters.AddWithValue("@mark", mark);
                        cmd.Parameters.AddWithValue("@type", type);
                        questionId = (int)cmd.ExecuteScalar();
                    }
                    if ((type == "Single Line" || type == "Multiple Line") && choices != null && choices.Length > 0)
                    {
                        foreach (string choice in choices)
                        {
                            if (!string.IsNullOrWhiteSpace(choice))
                            {
                                string insertChoiceQuery = @"
                                    INSERT INTO choice_list (question_id, choice)
                                    VALUES (@questionId, @choice)";
                                using (SqlCommand cmd = new SqlCommand(insertChoiceQuery, conn))
                                {
                                    cmd.Parameters.AddWithValue("@questionId", questionId);
                                    cmd.Parameters.AddWithValue("@choice", choice);
                                    cmd.ExecuteNonQuery();
                                }
                            }
                        }
                    }
                }
                return new { success = true };
            }
            catch (Exception ex)
            {
                return new { success = false, error = ex.Message };
            }
        }

        // Handler for the info box LinkButtons
        protected void ViewQuestions_Command(object sender, CommandEventArgs e)
        {
            string type = e.CommandArgument.ToString();
            SelectedQuestionType = type;
            lblSelectedType.Text = "Viewing questions of type: " + type;
            LoadQuestions(type);

            // Update the panel at the end
            upQuestions.Update();
        }

        // Load questions of the specified type for the current question paper
        private void LoadQuestions(string questionType)
        {
            string query = @"
                SELECT q.Id, q.question AS Question, q.mark AS Mark
                FROM question_list q
                WHERE q.question_paper_id = @qpId AND q.type = @type";
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@qpId", QuestionPaperId);
                    cmd.Parameters.AddWithValue("@type", questionType);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvQuestions.DataSource = dt;
                        gvQuestions.DataBind();
                    }
                }
            }
        }

        // Delete question and its attached choices
        protected void gvQuestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteQuestion")
            {
                int questionId = Convert.ToInt32(e.CommandArgument);
                DeleteQuestionAndChoices(questionId);
                if (!string.IsNullOrEmpty(SelectedQuestionType))
                    LoadQuestions(SelectedQuestionType);
            }
        }

        private void DeleteQuestionAndChoices(int questionId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Start a transaction to ensure both operations succeed or fail together
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        // First delete the choices (children)
                        string deleteChoicesQuery = "DELETE FROM choice_list WHERE question_id = @questionId";
                        using (SqlCommand cmd = new SqlCommand(deleteChoicesQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@questionId", questionId);
                            cmd.ExecuteNonQuery();
                        }

                        // Then delete the question (parent)
                        string deleteQuestionQuery = "DELETE FROM question_list WHERE Id = @questionId";
                        using (SqlCommand cmd = new SqlCommand(deleteQuestionQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@questionId", questionId);
                            int rowsAffected = cmd.ExecuteNonQuery();

                            // Verify that a row was actually deleted
                            if (rowsAffected == 0)
                            {
                                throw new Exception($"No question found with ID {questionId}");
                            }
                        }

                        // If both operations succeed, commit the transaction
                        transaction.Commit();
                    }
                    catch (Exception ex)
                    {
                        // If any operation fails, roll back the transaction
                        transaction.Rollback();

                        // Log the error (you might want to replace this with your logging system)
                        System.Diagnostics.Debug.WriteLine($"Error deleting question: {ex.Message}");

                        // You could also add code to display an error message to the user
                        // For example: lblMessage.Text = $"Error deleting question: {ex.Message}";

                        // Rethrow the exception if you want to handle it at a higher level
                        throw;
                    }
                }
            }
        }
    }
}