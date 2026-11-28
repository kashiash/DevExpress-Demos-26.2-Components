using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class BarStackedSideBySideSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 330; } }

        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = AgeStructure.GetDataByAgeAndGender();
            WebChartControl1.DataBind();
            if (!IsPostBack) {
                chbShowLabel.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility == DefaultBoolean.True;
                XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                if (xyDiagram != null)
                    chbShowTotalLabel.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible;
            }
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "ShowLabels":
                    WebChartControl1.SeriesTemplate.LabelsVisibility = chbShowLabel.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                    WebChartControl1.CrosshairEnabled = chbShowLabel.Checked ? DefaultBoolean.False : DefaultBoolean.True;
                    break;
                case "ShowTotalLabels":
                    XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                    if (xyDiagram != null)
                        xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabel.Checked;
                    break;
            }
        }
        protected void WebChartControl1_BoundDataChanged(object sender, EventArgs e) {
            foreach (Series series in WebChartControl1.Series) {
                ISupportStackedGroup view = series.View as ISupportStackedGroup;
                GenderAgeInfo genderAge = (GenderAgeInfo)series.Tag;
                if (view != null)
                    view.StackedGroup = rbGroupBy.SelectedIndex == 0 ? genderAge.Gender : genderAge.Age;
                if (((string)view.StackedGroup) == "65 years and older")
                    view.StackedGroup = "65+ years";
            }
        }
    }
}
