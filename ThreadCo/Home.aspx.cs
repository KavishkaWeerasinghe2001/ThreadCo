using System;
using System.Web.UI;

namespace ThreadCo
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtSearch.Focus();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            RedirectToTrendsPage();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            RedirectToTrendsPage();
        }

        private void RedirectToTrendsPage()
        {
            string searchTerm = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(searchTerm))
            {
                // FORCE redirect to Trends.aspx with the search term
                Response.Redirect($"Trends.aspx?search={Server.UrlEncode(searchTerm)}", false);
                Context.ApplicationInstance.CompleteRequest(); // Stop further execution
            }
        }
    }
}