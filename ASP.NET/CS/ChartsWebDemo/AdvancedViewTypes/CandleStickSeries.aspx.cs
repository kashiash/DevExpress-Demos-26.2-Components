using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class CandleStickSeries : ChartBasePage {
        Axis AxisX { get { return ((XYDiagram)WebChartControl1.Diagram).AxisX; } }
        Series Series { get { return WebChartControl1.Series[0]; } }
        CandleStickSeriesView View { get { return (CandleStickSeriesView)Series.View; } }
        protected override int OptionsRightBlockWidth { get { return 350; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                cbSkipRangesWithoutPoints.Checked = AxisX.DateTimeScaleOptions.SkipRangesWithoutPoints;
                cbShowLabels.Checked = Series.LabelsVisibility == DefaultBoolean.True;
                ComboBoxHelper.PrepareComboBox(cbReductionLevel, View.ReductionOptions.Level);
                ComboBoxHelper.PrepareComboBox(cbLabelLevel, new string[] { "Low", "High", "Open", "Close" }, "Close");
            }
            cbLabelLevel.ClientEnabled = cbShowLabels.Checked;
        }
        void PerformReductionLevelAction() {
            View.ReductionOptions.Level = (StockLevel)ComboBoxHelper.GetSelectedItem(cbReductionLevel, typeof(StockLevel));
        }
        void PerformLabelLevelAction() {
            string pattern = "{CV:F2}";
            switch (cbLabelLevel.SelectedItem.Text) {
                case "Low": pattern = "{LV:F2}";
                    break;
                case "High": pattern = "{HV:F2}";
                    break;
                case "Open": pattern = "{OV:F2}";
                    break;
                default: pattern = "{CV:F2}";
                    break;
            }
            Series.Label.TextPattern = pattern;
        }
        void PerformShowLabelsAction() {
            Series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
        }
        void PerformSkipRangesWithoutPointAction() {
            AxisX.DateTimeScaleOptions.SkipRangesWithoutPoints = cbSkipRangesWithoutPoints.Checked;
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (e.Parameter == "ReductionLevel")
                PerformReductionLevelAction();
            else if (e.Parameter == "LabelLevel")
                PerformLabelLevelAction();
            else if (e.Parameter == "ShowLabels")
                PerformShowLabelsAction();
            else if (e.Parameter == "SkipRangesWithoutPoints")
                PerformSkipRangesWithoutPointAction();
        }
        public override bool ShowPaletteComboBox() {
            return false;
        }
    }
}
