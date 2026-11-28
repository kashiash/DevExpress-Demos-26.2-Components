using System;
using System.Web.UI;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_Charts_ProductsRevenueChart : UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            RevenueChart.DataSource = DataProvider.GetRevenueChartData();
        }
    }
}
