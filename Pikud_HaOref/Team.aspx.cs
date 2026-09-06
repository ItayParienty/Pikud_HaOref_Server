using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class Team : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                LoadTeams();
            }
        }

        // Asks the server for the list of teams and shows them in the GridView
        private void LoadTeams()
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                GridViewTeam.DataSource = client.GetTeams();
                GridViewTeam.DataBind();
            }
        }
    }
}
