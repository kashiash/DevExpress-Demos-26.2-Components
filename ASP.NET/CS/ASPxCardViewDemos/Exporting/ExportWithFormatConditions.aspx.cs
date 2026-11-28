using System;
using System.IO;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExportWithFormatConditions : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }

        protected void cardView_RenderBrick(object sender, ASPxCardViewExportRenderingEventArgs e) {
            if(e.Column.FieldName == "PhotoUrl") {
                var path = MapPath(e.Value.ToString());
                if(File.Exists(path))
                    e.ImageValue = File.ReadAllBytes(path);
            }
        }
    }
}
