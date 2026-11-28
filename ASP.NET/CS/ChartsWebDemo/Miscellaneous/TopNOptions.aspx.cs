using System;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class TopNOptions : ChartBasePage {
        Series Series { get { return WebChartControl1.Series[0]; } }
        DevExpress.XtraCharts.TopNOptions Options { get { return Series.TopNOptions; } }
        protected override int OptionsRightBlockWidth { get { return 360; } }

        public override WebChartControl FindWebChartControl() {
            return WebChartControl1;
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                cbMode.Value = Options.Mode;
                editCount.Value = Options.Count;
                editValue.Value = Options.ThresholdValue;
                editPercent.Value = Options.ThresholdPercent;
                cbShowOthers.Checked = Options.ShowOthers;
                txtOthersArgument.Value = String.IsNullOrEmpty(Options.OthersArgument) ? "Others" : Options.OthersArgument;
                cbShowLabels.Checked = Series.LabelsVisibility != DefaultBoolean.False;
                editValue.ClientVisible = false;
                editPercent.ClientVisible = false;
            }
        }

        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "Mode":
                    Options.Mode = (TopNMode)ComboBoxHelper.GetSelectedItem(cbMode, typeof(TopNMode));
                    break;
                case "Value":
                    Options.ThresholdValue = Convert.ToDouble(editValue.Value);
                    break;
                case "Count":
                    Options.Count = Convert.ToInt32(editCount.Value);
                    break;
                case "Percent":
                    Options.ThresholdPercent = Convert.ToDouble(editPercent.Value);
                    break;
                case "ShowOthers":
                    Options.ShowOthers = cbShowOthers.Checked;
                    break;
                case "OthersArgument":
                    Options.OthersArgument = (string)txtOthersArgument.Value;
                    break;
                case "Label":
                    Series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                    break;
            }
        }
    }
}
