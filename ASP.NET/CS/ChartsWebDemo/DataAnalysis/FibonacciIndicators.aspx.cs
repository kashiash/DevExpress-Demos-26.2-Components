using System;
using DevExpress.Web;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class FibonacciIndicators : ChartBasePage {
        FibonacciIndicator FibonacciIndicator { get { return (FibonacciIndicator)((XYDiagramSeriesViewBase)WebChartControl1.Series[0].View).Indicators[0]; } }
        protected override int OptionsRightBlockWidth { get { return 420; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                chbLevel0.Checked = false;
                chbLevel23_6.Checked = FibonacciIndicator.ShowLevel23_6;
                chbLevel76_4.Checked = FibonacciIndicator.ShowLevel76_4;
                chbLevel100.Checked = FibonacciIndicator.ShowLevel100;
                chbAdditionalLevels.Checked = false;
                chbLevel0.ClientEnabled = false;
                chbAdditionalLevels.ClientEnabled = false;
            }
        }
        protected void WebChartControl1_CustomCallback(object source, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "Kind":
                    FibonacciIndicator.Kind = (FibonacciIndicatorKind)ComboBoxHelper.GetSelectedItem(cmbKind, typeof(FibonacciIndicatorKind));
                    break;
                case "0":
                    FibonacciIndicator.ShowLevel0 = chbLevel0.Checked;
                    break;
                case "100":
                    FibonacciIndicator.ShowLevel100 = chbLevel100.Checked;
                    break;
                case "23.6":
                    FibonacciIndicator.ShowLevel23_6 = chbLevel23_6.Checked;
                    break;
                case "76.4":
                    FibonacciIndicator.ShowLevel76_4 = chbLevel76_4.Checked;
                    break;
                case "Additional":
                    FibonacciIndicator.ShowAdditionalLevels = chbAdditionalLevels.Checked;
                    break;
            }
        }
        public override bool ShowPaletteComboBox() {
            return false;
        }
    }
}
