using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.XtraCharts;
using DevExpress.Web;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
public partial class DateTimeMeasureUnits : ChartBasePage {
    const string orderDateColumn = "OrderDate";
    const string freightColumn = "Freight";
    const string selectQuery = "SELECT OrderDate, Freight FROM Orders";
    const DateTimeMeasureUnit minMeasureUnit = DateTimeMeasureUnit.Week;

    Series Series { get { return WebChartControl1.Series[0]; } }
    DateTimeScaleOptions Options { get { return ((XYDiagram)WebChartControl1.Diagram).AxisX.DateTimeScaleOptions; } }
    bool IsAutoGrid { get { return chbAutoGrid.Checked; } }
    bool IsAutoScale { get { return scaleMode.Equals(ScaleMode.Automatic); } }
    bool IsManualScale { get { return scaleMode.Equals(ScaleMode.Manual); } }
    bool IsContinuousScale { get { return scaleMode.Equals(ScaleMode.Continuous); } }
    bool AllowGridAlignment { get { return !IsAutoScale && !IsAutoGrid; } }
    protected override int OptionsRightBlockWidth { get { return 330; } }

    ScaleMode scaleMode;

    protected void Page_Load(object sender, EventArgs e) {
        scaleMode = GetScaleMode();
        if (!IsPostBack) {
            UpdateScaleOptions();
            UpdateClientControls();
        }
        Series.ArgumentDataMember = orderDateColumn;
        Series.ValueDataMembers.AddRange(freightColumn);
        Series.DataSource = GetDataTable();
        if (!IsPostBack) {
            UpdateMeasureUnitSelectedIndex(Options.MeasureUnit);
            FillDefaultGridAlignmentCombo(Options.GridAlignment);
        }
    }
    protected void WebChartControl1_CustomCallback(object source, CustomCallbackEventArgs e) {
        bool measureUnitChanged = e.Parameter == "SelectMeasureUnits" || e.Parameter == "SelectScaleMode";
        if (measureUnitChanged)
            Options.AutoGrid = true;
        UpdateScaleOptions();
        PerformSelectMeasureUnits();
        PerformSelectGridAlignment();
        PerformSelectAggregateFuntion();
    }
    void UpdateMeasureUnitSelectedIndex(DateTimeMeasureUnit measureUnit) {
        cbMeasureUnits.SelectedIndex = (int)measureUnit - (int)minMeasureUnit;
    }
    void FillDefaultGridAlignmentCombo(DateTimeGridAlignment gridAlignment) {
        cbGridAlignment.Items.Add(GetGridAlignmentItem(gridAlignment));
        cbGridAlignment.SelectedIndex = 0;
    }
    ListEditItem GetGridAlignmentItem(DateTimeGridAlignment alignment) {
        return new ListEditItem(alignment.ToString(), alignment);
    }
    object GetSelectedComboBoxValue<TResult>(ASPxComboBox source) where TResult : struct {
        TResult result;
        if (Enum.TryParse<TResult>(source.SelectedItem.Value.ToString(), out result))
            return result;
        return null;
    }
    void PerformSelectGridAlignment() {
        object alignment = GetSelectedComboBoxValue<DateTimeGridAlignment>(cbGridAlignment);
        if (AllowGridAlignment && alignment != null)
            Options.GridAlignment = (DateTimeGridAlignment)alignment;
    }
    void PerformSelectMeasureUnits() {
        object measureUnit = GetSelectedComboBoxValue<DateTimeMeasureUnit>(cbMeasureUnits);
        if (IsManualScale && measureUnit != null)
            Options.MeasureUnit = (DateTimeMeasureUnit)measureUnit;
    }
    void PerformSelectAggregateFuntion() {
        object function = GetSelectedComboBoxValue<AggregateFunction>(cbAggregateFunction);
        if (function != null)
            Options.AggregateFunction = (AggregateFunction)function;
    }
    ScaleMode GetScaleMode() {
        object scaleMode = GetSelectedComboBoxValue<ScaleMode>(cbScaleMode);
        return scaleMode != null ? (ScaleMode)scaleMode : ScaleMode.Automatic;
    }
    void UpdateScaleOptions() {
        Options.ScaleMode = scaleMode;
        Options.AutoGrid = IsAutoScale ? true : IsAutoGrid;
        if (!Options.AutoGrid)
            Options.GridSpacing = 1;
    }
    void UpdateClientControls() {
        cbGridAlignment.ClientEnabled = AllowGridAlignment;
        cbMeasureUnits.ClientEnabled = IsManualScale;
        cbAggregateFunction.ClientEnabled = !IsContinuousScale;
        chbAutoGrid.ClientEnabled = !IsAutoScale;
    }
    DataTable GetDataTable() {
        using (AccessDataSource dataSource = new AccessDataSource(AccessDataSource1.DataFile, selectQuery)) {
                dataSource.DataSourceMode = SqlDataSourceMode.DataSet;
                return ((DataView)dataSource.Select(DataSourceSelectArguments.Empty)).ToTable();
            }
        }
    }
}
