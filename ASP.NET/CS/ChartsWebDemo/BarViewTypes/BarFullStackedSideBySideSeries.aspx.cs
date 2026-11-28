using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class BarFullStackedSideBySideSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 330; } }

        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = AgeStructure.GetDataByAgeAndGender();
            WebChartControl1.DataBind();
            if (!IsPostBack) {
                SeriesBase series = WebChartControl1.SeriesTemplate;
                if (series != null && series.Label != null && !string.IsNullOrEmpty(series.Label.TextPattern))
                    cbValueAsPercent.Checked = series.Label.TextPattern.Contains("VP");
                cbShowLabels.Checked = series.LabelsVisibility == DefaultBoolean.True;
                XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                if (xyDiagram != null)
                    chbShowTotalLabels.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible;
            }
            cbValueAsPercent.ClientEnabled = cbShowLabels.Checked;
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "ShowLabels":
                    WebChartControl1.SeriesTemplate.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                    WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
                    break;
                case "ValuesAsPercent":
                    WebChartControl1.SeriesTemplate.Label.TextPattern = cbValueAsPercent.Checked ? "{VP:P0}" : "{V:0,,.0}";
                    break;
                case "ShowTotalLabels":
                    XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                    if (xyDiagram != null)
                        xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabels.Checked;
                    break;
            }
        }
        protected void WebChartControl1_BoundDataChanged(object sender, EventArgs e) {
            foreach (Series series in WebChartControl1.Series) {
                ISupportStackedGroup view = series.View as ISupportStackedGroup;
                GenderAgeInfo genderAge = (GenderAgeInfo)series.Tag;
                if (view != null)
                    view.StackedGroup = rbGroupBy.SelectedIndex == 0 ? genderAge.Gender : genderAge.Age;
            }
        }
    }
}
