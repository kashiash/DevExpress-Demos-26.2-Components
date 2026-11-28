using System;

namespace DevExpress.Web.Demos {
    public partial class TimeSpanScale : ChartBasePage {   

        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("BostonMarathon.xml", "Athlete");
            WebChartControl1.DataBind();
        }
    }
}
