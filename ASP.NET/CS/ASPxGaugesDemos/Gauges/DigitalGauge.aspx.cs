using DevExpress.Web.Demos;
using DevExpress.XtraGauges.Core.Model;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class DigitalGaugePage : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = 500;
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings() {
                ColumnMinWidth = 300,
                RightBlockWidth = 400
            });

            dGauge1.DigitCount = (int)digitCount.Number;
            dGauge1.DisplayMode = (DigitalGaugeDisplayMode)displayMode.Value;
        }
    }
}
