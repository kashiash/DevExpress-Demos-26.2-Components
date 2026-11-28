using System;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class DataFiltering : ChartBasePage {
        const string filterPrefix = "FILTER:";

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                CreateFilterColumns();
                filter.FilterExpression = WebChartControl1.SeriesTemplate.FilterString;
            }
        }
        void CreateFilterColumns() {
            filter.BindToSource(typeof(DevAVDataItem));
            filter.Columns.Remove("Cost");
            filter.Columns.Remove("ProductCategory");
            filter.Columns.Remove("SaleDate");
            filter.Columns.Remove("Region");
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (e.Parameter.StartsWith(filterPrefix))
                WebChartControl1.SeriesTemplate.FilterString = e.Parameter.Substring(filterPrefix.Length);
        }
    }
}
