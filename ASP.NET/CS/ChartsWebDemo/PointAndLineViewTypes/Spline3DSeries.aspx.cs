using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public partial class Spline3DSeries : ChartBasePage {
        Diagram3D Diagram { get { return (Diagram3D)WebChartControl1.Diagram; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                cbShowLabels.Checked = WebChartControl1.Series[0].LabelsVisibility != DefaultBoolean.False;
                ComboBoxHelper.PreparePerspectiveAngleComboBox(cbPerspectiveAngle);
                ComboBoxHelper.PrepareZoomPercentComboBox(cbZoomPercent, Diagram.ZoomPercent);
            }
        }
        protected void WebChartControl1_CustomCallback(object sender, DevExpress.XtraCharts.Web.CustomCallbackEventArgs e) {
            if(e.Parameter == "ShowLabels")
                PerformShowLabelsAction();
            else if(e.Parameter == "PerspectiveAngle")
                PerformPerspectiveAngleAction();
            else if(e.Parameter == "ZoomPercent")
                PerformZoomPercentAction();
        }
        void PerformShowLabelsAction() {
            foreach(Series series in WebChartControl1.Series)
                series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
        }
        void PerformPerspectiveAngleAction() {
            Diagram.PerspectiveAngle = ComboBoxHelper.GetSelectedPerspectiveAngle(cbPerspectiveAngle);
        }
        void PerformZoomPercentAction() {
            Diagram.ZoomPercent = Convert.ToInt32(cbZoomPercent.SelectedItem.Text);
        }
    }
}
