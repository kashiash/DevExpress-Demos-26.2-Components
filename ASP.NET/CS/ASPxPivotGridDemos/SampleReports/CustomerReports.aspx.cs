using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;
using DevExpress.Web.Demos.Mvc;

namespace DevExpress.Web.Demos {
    public partial class CustomerReports : Page {

        public enum CustomerReportKind { Customers, Top2Products, Top10Customers }

        protected void Page_Load(object sender, EventArgs e) {
            pivotGrid.DataSource = NorthwindDataProvider.GetCustomerReports();
            if (!IsPostBack)
            {
                pivotGrid.CollapseAll();
                UpdatePivotGridLayout();
            }
            tblDemoKind.Theme = DemoHelper.Instance.Theme;
        }
        void UpdatePivotGridLayout() {
            int index = tblDemoKind.SelectedIndex > -1 ? tblDemoKind.SelectedIndex : 0;
            ChangePivotGridFieldLayout((CustomerReportKind)index);
        }
        void ChangePivotGridFieldLayout(CustomerReportKind kind) {
            pivotGrid.BeginUpdate();
            fieldYear.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
            fieldYear.AreaIndex = 0;
            fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.ColumnArea;
            fieldQuarter.AreaIndex = 1;
            fieldProductAmount.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea;        
            fieldCompanyName.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
            fieldCompanyName.AreaIndex = 0;
            fieldCompanyName.SortOrder = kind == CustomerReportKind.Top10Customers ?
                DevExpress.XtraPivotGrid.PivotSortOrder.Descending : DevExpress.XtraPivotGrid.PivotSortOrder.Ascending;
            fieldCompanyName.TopValueCount = 0;
            fieldCompanyName.SortBySummaryInfo.FieldName = "";
            fieldProductName.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea;
            fieldProductName.SortOrder = kind == CustomerReportKind.Top2Products ?
                DevExpress.XtraPivotGrid.PivotSortOrder.Descending : DevExpress.XtraPivotGrid.PivotSortOrder.Ascending;
            fieldProductName.TopValueCount = 0;
            fieldProductName.SortBySummaryInfo.FieldName = "";


            switch(kind) {
                case CustomerReportKind.Customers:
                    break;
                case CustomerReportKind.Top2Products:
                    fieldProductName.Area = DevExpress.XtraPivotGrid.PivotArea.RowArea;
                    fieldProductName.TopValueCount = 2;
                    fieldProductName.SortBySummaryInfo.Field = fieldProductAmount;
                    fieldYear.Area = fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea;
                    break;
                case CustomerReportKind.Top10Customers:
                    fieldCompanyName.TopValueCount = 10;
                    fieldCompanyName.SortBySummaryInfo.Field = fieldProductAmount;
                    fieldYear.Area = fieldQuarter.Area = DevExpress.XtraPivotGrid.PivotArea.FilterArea;
                    break;
            }
            pivotGrid.EndUpdate();
        }

        protected void pivotGrid_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e)
        {
            if (e.Parameters == "UpdatePivotLayout")
                UpdatePivotGridLayout();
        }
    }
}
