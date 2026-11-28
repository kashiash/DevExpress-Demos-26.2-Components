using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class StateIndicatorGaugePage : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = 500;
            ASPxPageControl1.Theme = DemoHelper.Instance.Theme;
            cbMode.Theme = DemoHelper.Instance.Theme;
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings() {
                ColumnMinWidth = 300,
                RightBlockWidth = 400
            });

            int mode = int.Parse(cbMode.Value.ToString());
            ASPxPageControl1.ActiveTabIndex = mode;

            switch(mode) {
                case 0:
                    StateIndex.MaxValue = 9;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge1Changed";
                    break;
                case 1:
                    StateIndex.MaxValue = 19;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge2Changed";
                    break;
                case 2:
                    StateIndex.MaxValue = 18;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge3Changed";
                    break;
                case 3:
                    StateIndex.MaxValue = 4;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge4Changed";
                    break;
                case 4:
                    StateIndex.MaxValue = 3;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge5Changed";
                    break;
                case 5:
                    StateIndex.MaxValue = 3;
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge6Changed";
                    break;
            }


            if(!IsCallback) {
                StateIndex.Number = 0;

                indicator1.StateIndex = (int)StateIndex.Number;
                indicator2.StateIndex = (int)StateIndex.Number;
                indicator3.StateIndex = (int)StateIndex.Number;
                indicator4.StateIndex = (int)StateIndex.Number;
                indicator5.StateIndex = (int)StateIndex.Number;
                indicator6.StateIndex = (int)StateIndex.Number;
            }
        }
        protected void OnGauge1CustomCallback(object source, CallbackEventArgsBase e) {
            indicator1.StateIndex = (int)StateIndex.Number;
        }
        protected void OnGauge2CustomCallback(object source, CallbackEventArgsBase e) {
            indicator2.StateIndex = (int)StateIndex.Number;
        }
        protected void OnGauge3CustomCallback(object source, CallbackEventArgsBase e) {
            indicator3.StateIndex = (int)StateIndex.Number;
        }
        protected void OnGauge4CustomCallback(object source, CallbackEventArgsBase e) {
            indicator4.StateIndex = (int)StateIndex.Number;
        }
        protected void OnGauge5CustomCallback(object source, CallbackEventArgsBase e) {
            indicator5.StateIndex = (int)StateIndex.Number;
        }
        protected void OnGauge6CustomCallback(object source, CallbackEventArgsBase e) {
            indicator6.StateIndex = (int)StateIndex.Number;
        }
    }
}
