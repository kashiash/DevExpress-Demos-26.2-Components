using System;
using System.Web.UI;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class SortBySummaryDemo : Page {

        protected void Page_Load(object sender, EventArgs e) {
            SetSortBySummary();
            ddlSortByField.Theme = DemoHelper.Instance.Theme;
        }
        void SetSortBySummary() {
            foreach(PivotGridField field in pivotGrid.Fields) {
                if(field.Area == DevExpress.XtraPivotGrid.PivotArea.DataArea) {
                    field.CellStyle.Font.Bold = false;
                    field.HeaderStyle.Font.Bold = false;
                }
            }
            PivotGridField selectedField = pivotGrid.Fields[ddlSortByField.SelectedItem.Text];
            if(selectedField == null) return;
            selectedField.CellStyle.Font.Bold = true;
            selectedField.HeaderStyle.Font.Bold = true;
            fieldSalesPerson.SortBySummaryInfo.FieldName = selectedField.Name;
            fieldSalesPerson.SortBySummaryInfo.SummaryType = selectedField.SummaryType;
        }

        protected void pivotGrid_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e) {
            SetSortBySummary();
        }
    }
}
