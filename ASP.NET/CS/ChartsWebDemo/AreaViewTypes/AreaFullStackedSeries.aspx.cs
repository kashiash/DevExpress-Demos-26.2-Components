using System;
using DevExpress.Utils;
using DevExpress.Web.Demos;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class AreaFullStackedSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 215; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                SeriesBase series  = WebChartControl1.SeriesTemplate;
                cbShowLabels.Checked = series.LabelsVisibility == DefaultBoolean.True;
                if (series != null && series.Label != null && !string.IsNullOrEmpty(series.Label.TextPattern))
                    cbValueAsPercent.Checked = series.Label.TextPattern.Contains("VP");
            }
            cbValueAsPercent.ClientEnabled = cbShowLabels.Checked;
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            string labeltextPattern = cbValueAsPercent.Checked ? "{VP:P0}" : "${V}M";
            WebChartControl1.SeriesTemplate.Label.TextPattern = labeltextPattern;
            WebChartControl1.SeriesTemplate.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
        }
    }
}
