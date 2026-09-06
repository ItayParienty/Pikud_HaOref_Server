using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class AddAlert : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // Sends the form values to the server, which inserts them into the Threat table
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                Threat threat = new Threat
                {
                    Type = txtType.Text,
                    Date = Convert.ToDateTime(txtDate.Text),
                    Time = Convert.ToDateTime(txtTime.Text),
                    City = txtCity.Text,
                    Region = txtRegion.Text,
                    Severity = txtSeverity.Text,
                    Status = txtStatus.Text
                };

                using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
                {
                    client.AddThreat(threat);
                }

                Response.Redirect("Alerts.aspx");
            }
            catch (Exception ex)
            {
                // Show the error instead of crashing the page
                lblMessage.Text = "שגיאה בשמירת ההתרעה: " + ex.Message;
            }
        }
    }
}
