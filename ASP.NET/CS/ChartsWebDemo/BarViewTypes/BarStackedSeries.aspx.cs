using System;
using DevExpress.Utils;
using DevExpress.Web.Demos;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class BarStackedSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 340; } }

        void Page_Load(object sender, EventArgs e) {
            StackedBarSeriesLabel label = (StackedBarSeriesLabel)WebChartControl1.SeriesTemplate.Label;
            WebChartControl1.DataSource = AgeStructure.GetDataByMaleAge();
            WebChartControl1.DataBind();
            if (!IsPostBack) {
                ComboBoxHelper.PrepareComboBox(cbTextOrientation, TextOrientation.Horizontal);
                ComboBoxHelper.PrepareComboBox(cbLabelPosition, new string[] { "Top Inside", "Center", "Bottom Inside" });
                chbShowLabels.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility == DefaultBoolean.True;
                spnLabelIndent.Value = label.Indent;
                cbTextOrientation.SelectedIndex = (int)label.TextOrientation;
                switch (label.Position) {
                    case BarSeriesLabelPosition.TopInside:
                        cbLabelPosition.Value = "Top Inside";
                        break;
                    case BarSeriesLabelPosition.Center:
                        cbLabelPosition.Value = "Center";
                        break;
                    case BarSeriesLabelPosition.BottomInside:
                        cbLabelPosition.Value = "Bottom Inside";
                        break;
                    default:
                        cbLabelPosition.Value = "Center";
                        break;
                }
                XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                if (xyDiagram != null)
                    chbShowTotalLabels.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible;
            }
            cbLabelPosition.ClientEnabled = chbShowLabels.Checked;
            cbTextOrientation.ClientEnabled = chbShowLabels.Checked;
            bool indentEnabled = chbShowLabels.Checked &&
                (label.Position == BarSeriesLabelPosition.TopInside || label.Position == BarSeriesLabelPosition.BottomInside);
            spnLabelIndent.ClientEnabled = indentEnabled;
        }
        void PerformLabelPositionAction() {
            BarSeriesLabelPosition position;
            switch ((string)cbLabelPosition.Value) {
                case "Top Inside":
                    position = BarSeriesLabelPosition.TopInside;
                    break;
                case "Center":
                    position = BarSeriesLabelPosition.Center;
                    break;
                case "Bottom Inside":
                    position = BarSeriesLabelPosition.BottomInside;
                    break;
                default:
                    position = BarSeriesLabelPosition.Center;
                    break;
            }        
            ((StackedBarSeriesLabel)WebChartControl1.SeriesTemplate.Label).Position = position;
        }
        void PerformShowLabelsAction() {        
            WebChartControl1.SeriesTemplate.LabelsVisibility = chbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = chbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
        }
        void PerformShowTotalLabelsAction() {
            XYDiagram diagram = WebChartControl1.Diagram as XYDiagram;
            if (diagram != null) {
                diagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabels.Checked;
            }
        }
        void PerformTextOrientationAction() {
            WebChartControl1.SeriesTemplate.Label.TextOrientation = (TextOrientation)cbTextOrientation.SelectedIndex;
        }
        void PerformLabelIndentAction() {        
            ((BarSeriesLabel)WebChartControl1.SeriesTemplate.Label).Indent = Convert.ToInt32(spnLabelIndent.Value);
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "ShowLabels":
                    PerformShowLabelsAction();
                    break;
                case "ShowTotalLabels":
                    PerformShowTotalLabelsAction();
                    break;
                case "LabelPosition":
                    PerformLabelPositionAction();
                    break;
                case "TextOrientation":
                    PerformTextOrientationAction();
                    break;
                case "LabelIndent":
                    PerformLabelIndentAction();
                    break;
            }
        }
    }
}
