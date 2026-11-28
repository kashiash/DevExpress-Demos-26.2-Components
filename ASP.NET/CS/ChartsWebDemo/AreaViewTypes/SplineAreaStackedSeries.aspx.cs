using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class SplineAreaStackedSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 190; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                cbShowLabels.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility == DefaultBoolean.True;
            }
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            WebChartControl1.SeriesTemplate.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
        }
    }
}
