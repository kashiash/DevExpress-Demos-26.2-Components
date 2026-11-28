using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.XtraPrinting;

namespace DevExpress.Web.Demos {
    public partial class Customization_Toolbar : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs args) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
            var toolbar = Grid.Toolbars.FindByName("toolbar");
            var toolbarSearchItem = toolbar.Items.FindByName("toolbarItemSearch");
            var searchButtonEdit = (ASPxButtonEdit)toolbarSearchItem.FindControl("tbToolbarSearch");
            searchButtonEdit.Buttons[0].Image.IconID = ASPxWebControl.GlobalTheme != "Office365Dark" ? "dashboards_zoom_svg_gray_16x16" : "dashboards_zoom_svg_white_16x16";
        }
        protected void Grid_ToolbarItemClick(object source, ASPxGridToolbarItemClickEventArgs e) {
            ASPxGridView grid = (ASPxGridView)source;
            switch(e.Item.Name) {
                case "CustomExportToXLS":
                    grid.ExportXlsToResponse(new XlsExportOptions());
                    break;
                case "CustomExportToXLSX":
                    grid.ExportXlsxToResponse(new XlsxExportOptions());
                    break;
                default:
                    break;
            }
        }
    }
}
