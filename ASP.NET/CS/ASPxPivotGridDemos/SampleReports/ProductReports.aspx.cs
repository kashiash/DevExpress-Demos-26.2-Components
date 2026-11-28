using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ProductReports : Page {

        public enum ProductReportKind {
            CategorySales, IntervalGrouping, AverageSales,
            ProductSales, MultipleSubtotals, Top3Products
        }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                UpdatePivotGridFieldLayout();
            tblDemoKind.Theme = DemoHelper.Instance.Theme;
            ddlIntervalGrouping.Theme = DemoHelper.Instance.Theme;
            cbProductSales.Theme = DemoHelper.Instance.Theme;
            cbShowOthers.Theme = DemoHelper.Instance.Theme;
        }
        protected void pivotGrid_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e) {
            if (e.Parameters == "UpdateLayout")
                UpdatePivotGridFieldLayout();
        }
        void UpdatePivotGridFieldLayout() {
            int index = tblDemoKind.SelectedIndex > -1 ? tblDemoKind.SelectedIndex : 0;
            ChangePivotGridFieldLayout((ProductReportKind)index);
        }
        void ChangePivotGridFieldLayout(ProductReportKind kind) {
            pivotGrid.BeginUpdate();
            foreach (PivotGridField field in pivotGrid.Fields) {
                field.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea;
                field.SortOrder = DevExpress.XtraPivotGrid.PivotSortOrder.Ascending;
            }
            ddlIntervalGrouping.ClientVisible = kind == ProductReportKind.IntervalGrouping;
            pivotGrid.JSProperties["cp_ddlIntervalGroupingVisible"] = kind == ProductReportKind.IntervalGrouping;
            cbProductSales.ClientVisible = kind == ProductReportKind.ProductSales;
            pivotGrid.JSProperties["cp_cbProductSalesVisible"] = kind == ProductReportKind.ProductSales;
            cbShowOthers.ClientVisible = kind == ProductReportKind.Top3Products;
            pivotGrid.JSProperties["cp_cbShowOthersVisible"] = kind == ProductReportKind.Top3Products;

            fieldSales.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea;
            fieldCategory.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
            fieldCategory.AreaIndex = 0;
            fieldCategory.TotalsVisibility = DevExpress.XtraPivotGrid.PivotTotalsVisibility.AutomaticTotals;
            fieldAvgSale.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea;
            fieldMinSale.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea;
            fieldAvgSale.Visible = kind == ProductReportKind.AverageSales;
            fieldMinSale.Visible = kind == ProductReportKind.AverageSales;
            fieldProduct.SortBySummaryInfo.FieldName = "";
            fieldProduct.TopValueCount = 0;

            switch (kind) {
                case ProductReportKind.CategorySales:
                    break;
                case ProductReportKind.IntervalGrouping:
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    fieldProduct.AreaIndex = 1;
                    ApplyIntervalGrouping();
                    break;
                case ProductReportKind.AverageSales:
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    fieldQuarter.AreaIndex = 0;
                    break;
                case ProductReportKind.ProductSales:
                    if (!cbProductSales.Checked)
                        fieldCategory.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea;
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    break;
                case ProductReportKind.MultipleSubtotals:
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    fieldProduct.AreaIndex = 1;
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    fieldYear.AreaIndex = 0;
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    fieldQuarter.AreaIndex = 1;
                    fieldCategory.TotalsVisibility = DevExpress.XtraPivotGrid.PivotTotalsVisibility.CustomTotals;
                    break;
                case ProductReportKind.Top3Products:
                    fieldProduct.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    fieldProduct.AreaIndex = 1;
                    fieldProduct.SortBySummaryInfo.FieldName = "ProductSales";
                    fieldProduct.SortBySummaryInfo.SummaryType = DevExpress.Data.PivotGrid.PivotSummaryType.Sum;
                    fieldProduct.SortOrder = DevExpress.XtraPivotGrid.PivotSortOrder.Descending;
                    fieldProduct.TopValueCount = 3;
                    fieldProduct.TopValueShowOthers = cbShowOthers.Checked;
                    break;
            }
            pivotGrid.Width = kind == ProductReportKind.AverageSales ? Unit.Empty : Unit.Percentage(100);
            pivotGrid.EndUpdate();
        }
        void ApplyIntervalGrouping() {
            fieldMonth.Visible = ddlIntervalGrouping.SelectedIndex > 1;
            switch (ddlIntervalGrouping.SelectedIndex) {
                case 0:
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    break;
                case 1:
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    break;
                case 2:
                    fieldMonth.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    break;
                case 3:
                    fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    fieldMonth.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
                    break;
            }
        }
    }
}
