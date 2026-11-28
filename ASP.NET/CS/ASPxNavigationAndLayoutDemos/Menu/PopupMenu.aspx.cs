using System;
using System.Web.UI;
using DevExpress.Data;
using DevExpress.Web.Demos;
using DevExpress.Web;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class PopupMenu : Page {
        protected void Page_Load(object sender, EventArgs e) {
            Utils.RegisterCssLink(this, "~/Menu/CSS/PopupMenu.css");
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 332,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            ASPxPopupMenu1.PopupAction = (PopupAction)Enum.Parse(typeof(PopupAction), ddlPopupAction.SelectedItem.Value.ToString());
            ASPxPopupMenu1.PopupHorizontalAlign = (PopupHorizontalAlign)Enum.Parse(typeof(PopupHorizontalAlign), ddlHorizontalAlign.SelectedItem.Value.ToString());
            ASPxPopupMenu1.PopupVerticalAlign = (PopupVerticalAlign)Enum.Parse(typeof(PopupVerticalAlign), ddlVerticalAlign.SelectedItem.Value.ToString());
        }

        protected void ASPxPopupMenu1_ItemClick(object sender, MenuItemEventArgs e) {
            if(e.Item == null)
                return;
            GridView1.ClearSort();
            GridViewDataColumn clickedColumn = (GridViewDataColumn)GridView1.Columns[e.Item.Name];
            GridView1.SortBy(clickedColumn, ColumnSortOrder.Ascending);
        }

        protected void GridView1_PreRender(object sender, EventArgs e) {
            foreach(GridViewColumn column in GridView1.Columns) {
                GridViewDataColumn dataColumn = column as GridViewDataColumn;
                column.CellStyle.Font.Bold = dataColumn.SortOrder != ColumnSortOrder.None;
            }
        }
    }
}
