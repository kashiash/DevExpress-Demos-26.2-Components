using System;
using System.Collections.Generic;
using System.Web.UI;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.XtraCharts;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ChartsIntegration_GeneralOptions : Page {
        void SetFilter(PivotGridField field, int selectNumber) {
            object[] values = field.GetUniqueValues();
            List<object> includedValues = new List<object>(values.Length / selectNumber);
            for (int i = 0; i < values.Length; i++)
                if (i % selectNumber == 0)
                    includedValues.Add(values[i]);
            field.FilterValues.SetValues(includedValues.ToArray(), DevExpress.XtraPivotGrid.PivotFilterType.Included, false);
        }
        void SetChartType(string text) {
            WebChart.SeriesTemplate.ChangeView((ViewType)Enum.Parse(typeof(ViewType), text));
            if (WebChart.SeriesTemplate.Label != null) {
                PointLabels.Enabled = true;
                WebChart.SeriesTemplate.LabelsVisibility = PointLabels.Checked ? DevExpress.Utils.DefaultBoolean.True : DevExpress.Utils.DefaultBoolean.False;
            }
            else
                PointLabels.Enabled = false;
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                ViewType[] viewTypes = new ViewType[] {
                    ViewType.Bar,
                    ViewType.StackedBar,
                    ViewType.Waterfall,
                    ViewType.FullStackedBar,
                    ViewType.Point,
                    ViewType.Line,
                    ViewType.StepLine,
                    ViewType.Area,
                    ViewType.Pie,
                    ViewType.Doughnut,
                    ViewType.Funnel,
                    ViewType.RadarPoint,
                    ViewType.RadarLine
                };
                ChartType.Items.AddRange(viewTypes);
                ChartType.SelectedItem = ChartType.Items[0];
                SetChartType(ChartType.SelectedItem.Text);
                PointLabels.Checked = WebChart.SeriesTemplate.LabelsVisibility == DevExpress.Utils.DefaultBoolean.True;
                ASPxPivotGrid.OptionsChartDataSource.ProvideColumnGrandTotals = ShowColumnGrandTotals.Checked;
                ASPxPivotGrid.OptionsChartDataSource.ProvideRowGrandTotals = ShowRowGrandTotals.Checked;
                ASPxPivotGrid.OptionsChartDataSource.ProvideDataByColumns = ChartDataVertical.Checked;
            }
        }
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinWidth = Unit.Percentage(65);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 530,
                RightBlockWidth = 530,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void ASPxPivotGrid_PreRender(object sender, EventArgs e) {
            if (!IsPostBack)
                SetFilter(fieldCategoryName, 4);
        }
        protected void PointLabels_CheckedChanged(object sender, EventArgs e) {
            WebChart.SeriesTemplate.LabelsVisibility = PointLabels.Checked ? DevExpress.Utils.DefaultBoolean.True : DevExpress.Utils.DefaultBoolean.False;
        }
        protected void ChartType_ValueChanged(object sender, EventArgs e) {
            SetChartType(ChartType.SelectedItem.Text);
        }
        protected void ShowColumnGrandTotals_CheckedChanged(object sender, EventArgs e) {
            ASPxPivotGrid.OptionsChartDataSource.ProvideColumnGrandTotals = ShowColumnGrandTotals.Checked;
        }
        protected void ShowRowGrandTotals_CheckedChanged(object sender, EventArgs e) {
            ASPxPivotGrid.OptionsChartDataSource.ProvideRowGrandTotals = ShowRowGrandTotals.Checked;
        }
        protected void ChartDataVertical_CheckedChanged(object sender, EventArgs e) {
            ASPxPivotGrid.OptionsChartDataSource.ProvideDataByColumns = ChartDataVertical.Checked;
        }
    }
}
