using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class AddAlert : System.Web.UI.Page
    {
        // Page_Load רץ בכל פעם שהדף נטען (גם ב-PostBack)
        protected void Page_Load(object sender, EventArgs e)
        {
            // מבטל מצב אימות מסוג Unobtrusive (JavaScript) ומשתמש בבדיקות ASP.NET רגילות
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // מופעל אוטומטית לאחר שה-DetailsView שלח INSERT מוצלח למסד הנתונים
        protected void DetailsViewThreat_ItemInserted(object sender, System.Web.UI.WebControls.DetailsViewInsertedEventArgs e)
        {
            // מעביר את המשתמש לדף ההתרעות כדי לראות את הרשומה החדשה
            Response.Redirect("Alerts.aspx");
        }
    }
}