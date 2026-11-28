using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxCalendar_MultiMonth : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            ddlColumnsPerRows.Theme = DemoHelper.Instance.Theme;
        }
        protected void ddlDayNameFormat_SelectedIndexChanged(object sender, System.EventArgs e) {
            switch (ddlColumnsPerRows.SelectedItem.Value.ToString()) { 
                case "2x2":
                    calendar.Rows = 2;
                    calendar.Columns = 2;
                    break;
                case "1x3":
                    calendar.Columns = 1;
                    calendar.Rows = 3;
                    break;
                case "2x1":
                    calendar.Columns = 2;
                    calendar.Rows = 1;
                    break;
            }
        }
    }
}
