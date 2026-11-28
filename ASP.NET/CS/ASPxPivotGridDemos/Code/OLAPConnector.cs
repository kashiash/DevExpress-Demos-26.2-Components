using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data.Internal;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web;
using DevExpress.XtraPivotGrid.Data;

namespace DevExpress.Web.Demos {
    public class OLAPConnector {
        const string OLAPInfoURL = "https://docs.devexpress.com/AspNet/7257/aspnet-webforms-controls/pivot-grid/binding-to-data/olap-data-source/binding-to-olap-data-sources#olapproviders",
            NoProviderErrorString = "To run this demo, you should have data providers used for Analysis Services connections installed on your system.<br />" +
                                    "See  <a href=\"" + OLAPInfoURL + "\">OLAP Requirements and Limitations</a> for details.",
            ExceptionErrorString = "Unfortunately, an unexpected exception was raised when trying to connect to the OLAP datasource:";

        static OLAPConnector() {
            OLAPMetaGetter.Initialize(new OLAPProviderEnumerator());
        }

        public static string TryConnect(ASPxPivotGrid.ASPxPivotGrid pivot) {
            if(!OLAPMetaGetter.IsProviderAvailable) {
                pivot.OLAPConnectionString = null;
                return NoProviderErrorString;
            }
            try {
                pivot.DataBind();
            } catch(OLAPConnectionException exception) {
                pivot.OLAPConnectionString = null;
                return ExceptionErrorString + "<br />" + exception.Message;
            }
            return null;
        }

        public static Control CreateErrorPanel(string error) {
            ASPxRoundPanel panel = new ASPxRoundPanel();
            panel.ShowHeader = false;
            panel.Style["margin-bottom"] = "10px";
            Table table = new Table();
            table.Rows.Add(new TableRow());
            table.Rows[0].Cells.Add(new TableCell());
            table.Rows[0].Cells.Add(new TableCell());
            panel.Controls.Add(table);
            Image errorIcon = new Image();
            errorIcon.ImageUrl = "~/Content/Demo/Error.gif";
            errorIcon.AlternateText = "Error";
            table.Rows[0].Cells[0].Controls.Add(errorIcon);
            table.Rows[0].Cells[1].Text = error;
            return panel;
        }
    }
}
