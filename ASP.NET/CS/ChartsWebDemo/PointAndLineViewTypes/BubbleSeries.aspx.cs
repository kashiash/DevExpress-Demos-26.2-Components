using System;
using System.Collections.Generic;
using DevExpress.Web;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class BubbleSeries : ChartBasePage {
        BubbleSeriesView View { get { return (BubbleSeriesView)WebChartControl1.Series[0].View; } }
        BubbleSeriesLabel Label { get { return (BubbleSeriesLabel)WebChartControl1.Series[0].Label; } }
        Series Series { get { return WebChartControl1.Series[0]; } }
        protected override int OptionsRightBlockWidth { get { return 340; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                cbShowLabels.Checked = Series.LabelsVisibility == DefaultBoolean.True;
                cbLabelPosition.SelectedIndex = (int)Label.Position;
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, View.BubbleMarkerOptions.Kind, View.BubbleMarkerOptions.StarPointCount);
                cbLabelPosition.ClientEnabled = false;
            }
        }
        protected void WebChartControl1_CustomDrawSeriesPoint(object sender, CustomDrawSeriesPointEventArgs e) {
            e.LegendText = ((BubbleDataItem)e.SeriesPoint.Tag).Title;
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "ShowLabels":
                    Series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                    WebChartControl1.ToolTipEnabled = cbShowLabels.Checked ? DevExpress.Utils.DefaultBoolean.False : DevExpress.Utils.DefaultBoolean.True;
                    break;
                case "LabelPosition":
                    Label.Position = (PointLabelPosition)cbLabelPosition.SelectedIndex;
                    break;
                case "Transparency":
                    View.Transparency = Convert.ToByte(cbTransparency.Value);
                    break;
                case "MarkerKind":
                    MarkerKindItem item = ComboBoxHelper.GetSelectedMarkerKindItem(cbMarkerKind);
                    View.BubbleMarkerOptions.Kind = item.MarkerKind;
                    StarMarkerKindItem starItem = item as StarMarkerKindItem;
                    if (starItem != null)
                        View.BubbleMarkerOptions.StarPointCount = starItem.PointCount;
                    break;
                case "MaxSize":
                    double maxSize = Convert.ToDouble(speMaxBubbleSize.Value);
                    if (maxSize > View.MinSize)
                        View.MaxSize = maxSize;
                    break;
                case "MinSize":
                    double minSize = Convert.ToDouble(speMinBubbleSize.Value);
                    if (minSize < View.MaxSize)
                        View.MinSize = minSize;
                    break;
            }
        }
    }
}
