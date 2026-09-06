using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class Alerts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                LoadAlerts();
            }
        }

        // Asks the server for the list of threats and shows them in the GridView
        private void LoadAlerts()
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                GridView1.DataSource = client.GetThreats();
                GridView1.DataBind();
            }
        }

        // Asks the server for the most recent real alert from the public archive - shown on screen only, not saved
        protected void btnSyncLive_Click(object sender, EventArgs e)
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                string latestAlert = client.GetLatestKnownAlert();
                lblSyncMessage.Text = latestAlert != null ? "ההתרעה האחרונה שדווחה: " + latestAlert : "לא נמצא מידע כרגע.";
            }

            pnlSyncMessage.Visible = true;

            // Makes the message disappear on its own after a few seconds
            string script = "setTimeout(function() { var el = document.getElementById('" + pnlSyncMessage.ClientID + "'); if (el) el.style.display = 'none'; }, 6000);";
            ClientScript.RegisterStartupScript(GetType(), "hideSyncMessage", script, true);
        }
    }
}
