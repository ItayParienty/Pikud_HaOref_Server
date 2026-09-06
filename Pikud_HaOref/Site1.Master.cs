using System;
using System.IO;
using System.Web.UI.HtmlControls;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            HighlightCurrentPage();
        }

        // Restores the database to the saved backup snapshot, for testing
        protected void btnResetDb_Click(object sender, EventArgs e)
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                client.ResetDatabase();
            }

            lblResetMessage.Text = "אופס.";
        }

        // Adds the "active" CSS class to the nav link matching the page currently open
        private void HighlightCurrentPage()
        {
            string currentPage = Path.GetFileName(Request.Path);

            HtmlAnchor[] navLinks = { navDefault, navAlerts, navEvent, navTeam, navResources, navResponse };

            foreach (HtmlAnchor link in navLinks)
            {
                if (link.Attributes["href"].Equals(currentPage, StringComparison.OrdinalIgnoreCase))
                {
                    link.Attributes["class"] += " active";
                }
            }
        }
    }
}
