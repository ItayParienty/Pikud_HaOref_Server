using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class AddResponse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // Sends the form values to the server, which inserts them into the Response table
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                ThreatResponse response = new ThreatResponse
                {
                    ThreatId = Convert.ToInt32(txtThreatId.Text),
                    ActionType = txtActionType.Text,
                    Status = txtStatus.Text,
                    Date = Convert.ToDateTime(txtDate.Text),
                    Time = Convert.ToDateTime(txtTime.Text),
                    Coords = txtCoords.Text,
                    Resources = Convert.ToInt32(txtResources.Text),
                    TeamsAssigned = Convert.ToInt32(txtTeamsAssigned.Text)
                };

                using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
                {
                    client.AddResponse(response);
                }

                Response.Redirect("Response.aspx");
            }
            catch (Exception ex)
            {
                // Show the error instead of crashing the page
                lblMessage.Text = "שגיאה בשמירת הדיווח: " + ex.Message;
            }
        }
    }
}
