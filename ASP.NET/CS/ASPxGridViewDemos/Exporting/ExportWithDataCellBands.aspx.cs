using System;
using System.IO;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExportWithDataCellBands : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
        }
        protected void grid_RenderBrick(object sender, ASPxGridViewExportRenderingEventArgs e) {
            if(!object.Equals(e.RowType, GridViewRowType.Data))
                return;
            var dataColumn = (GridViewDataColumn)e.Column;
            if(dataColumn.FieldName == "PhotoUrl") {
                var path = MapPath(e.Value.ToString());
                if(File.Exists(path))
                    e.ImageValue = File.ReadAllBytes(path);
            }
        }
    }
}
