Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.XtraCharts
Imports DevExpress.Web
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
Partial Public Class DateTimeMeasureUnits
    Inherits ChartBasePage

    Private Const orderDateColumn As String = "OrderDate"
    Private Const freightColumn As String = "Freight"
    Private Const selectQuery As String = "SELECT OrderDate, Freight FROM Orders"
    Private Const minMeasureUnit As DateTimeMeasureUnit = DateTimeMeasureUnit.Week

    Private ReadOnly Property Series() As Series
        Get
            Return WebChartControl1.Series(0)
        End Get
    End Property
    Private ReadOnly Property Options() As DateTimeScaleOptions
        Get
            Return CType(WebChartControl1.Diagram, XYDiagram).AxisX.DateTimeScaleOptions
        End Get
    End Property
    Private ReadOnly Property IsAutoGrid() As Boolean
        Get
            Return chbAutoGrid.Checked
        End Get
    End Property
    Private ReadOnly Property IsAutoScale() As Boolean
        Get
            Return scaleMode.Equals(DevExpress.XtraCharts.ScaleMode.Automatic)
        End Get
    End Property
    Private ReadOnly Property IsManualScale() As Boolean
        Get
            Return scaleMode.Equals(DevExpress.XtraCharts.ScaleMode.Manual)
        End Get
    End Property
    Private ReadOnly Property IsContinuousScale() As Boolean
        Get
            Return scaleMode.Equals(DevExpress.XtraCharts.ScaleMode.Continuous)
        End Get
    End Property
    Private ReadOnly Property AllowGridAlignment() As Boolean
        Get
            Return (Not IsAutoScale) AndAlso Not IsAutoGrid
        End Get
    End Property
    Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
        Get
            Return 330
        End Get
    End Property

    Private scaleMode As ScaleMode

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        scaleMode = GetScaleMode()
        If Not IsPostBack Then
            UpdateScaleOptions()
            UpdateClientControls()
        End If
        Series.ArgumentDataMember = orderDateColumn
        Series.ValueDataMembers.AddRange(freightColumn)
        Series.DataSource = GetDataTable()
        If Not IsPostBack Then
            UpdateMeasureUnitSelectedIndex(Options.MeasureUnit)
            FillDefaultGridAlignmentCombo(Options.GridAlignment)
        End If
    End Sub
    Protected Sub WebChartControl1_CustomCallback(ByVal source As Object, ByVal e As CustomCallbackEventArgs)
        Dim measureUnitChanged As Boolean = e.Parameter = "SelectMeasureUnits" OrElse e.Parameter = "SelectScaleMode"
        If measureUnitChanged Then
            Options.AutoGrid = True
        End If
        UpdateScaleOptions()
        PerformSelectMeasureUnits()
        PerformSelectGridAlignment()
        PerformSelectAggregateFuntion()
    End Sub
    Private Sub UpdateMeasureUnitSelectedIndex(ByVal measureUnit As DateTimeMeasureUnit)
        cbMeasureUnits.SelectedIndex = CInt(measureUnit) - CInt(minMeasureUnit)
    End Sub
    Private Sub FillDefaultGridAlignmentCombo(ByVal gridAlignment As DateTimeGridAlignment)
        cbGridAlignment.Items.Add(GetGridAlignmentItem(gridAlignment))
        cbGridAlignment.SelectedIndex = 0
    End Sub
    Private Function GetGridAlignmentItem(ByVal alignment As DateTimeGridAlignment) As ListEditItem
        Return New ListEditItem(alignment.ToString(), alignment)
    End Function
    Private Function GetSelectedComboBoxValue(Of TResult As Structure)(ByVal source As ASPxComboBox) As Object
        Dim result As TResult = Nothing
        If System.Enum.TryParse(Of TResult)(source.SelectedItem.Value.ToString(), result) Then
            Return result
        End If
        Return Nothing
    End Function
    Private Sub PerformSelectGridAlignment()
        Dim alignment As Object = GetSelectedComboBoxValue(Of DateTimeGridAlignment)(cbGridAlignment)
        If AllowGridAlignment AndAlso alignment IsNot Nothing Then
            Options.GridAlignment = DirectCast(alignment, DateTimeGridAlignment)
        End If
    End Sub
    Private Sub PerformSelectMeasureUnits()
        Dim measureUnit As Object = GetSelectedComboBoxValue(Of DateTimeMeasureUnit)(cbMeasureUnits)
        If IsManualScale AndAlso measureUnit IsNot Nothing Then
            Options.MeasureUnit = DirectCast(measureUnit, DateTimeMeasureUnit)
        End If
    End Sub
    Private Sub PerformSelectAggregateFuntion()
        Dim [function] As Object = GetSelectedComboBoxValue(Of AggregateFunction)(cbAggregateFunction)
        If [function] IsNot Nothing Then
            Options.AggregateFunction = DirectCast([function], AggregateFunction)
        End If
    End Sub
    Private Function GetScaleMode() As ScaleMode
        Dim scaleMode As Object = GetSelectedComboBoxValue(Of ScaleMode)(cbScaleMode)
        Return If(scaleMode IsNot Nothing, DirectCast(scaleMode, ScaleMode), DevExpress.XtraCharts.ScaleMode.Automatic)
    End Function
    Private Sub UpdateScaleOptions()
        Options.ScaleMode = scaleMode
        Options.AutoGrid = If(IsAutoScale, True, IsAutoGrid)
        If Not Options.AutoGrid Then
            Options.GridSpacing = 1
        End If
    End Sub
    Private Sub UpdateClientControls()
        cbGridAlignment.ClientEnabled = AllowGridAlignment
        cbMeasureUnits.ClientEnabled = IsManualScale
        cbAggregateFunction.ClientEnabled = Not IsContinuousScale
        chbAutoGrid.ClientEnabled = Not IsAutoScale
    End Sub
    Private Function GetDataTable() As DataTable
        Using dataSource As New AccessDataSource(AccessDataSource1.DataFile, selectQuery)
                dataSource.DataSourceMode = SqlDataSourceMode.DataSet
                Return DirectCast(dataSource.Select(DataSourceSelectArguments.Empty), DataView).ToTable()
        End Using
    End Function
End Class
End Namespace
