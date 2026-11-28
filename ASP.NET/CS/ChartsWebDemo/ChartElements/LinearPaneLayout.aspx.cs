using System;

namespace DevExpress.Web.Demos {
    public partial class LinearPaneLayout : ChartBasePage {
        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = WebSitePerformanceIndicator.Data;
            WebChartControl1.DataBind();
        }
    }
}
