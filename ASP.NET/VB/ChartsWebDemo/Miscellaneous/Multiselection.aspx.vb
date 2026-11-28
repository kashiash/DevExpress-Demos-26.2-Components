Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports DevExpress.Data.Filtering
Imports DevExpress.Utils
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Partial Public Class Multiselection
        Inherits ChartBasePage

        Private Const YearDataMember As String = "Year"
        Private Const RegionDataMember As String = "Region"

        Private colorIndices As Dictionary(Of String, Integer)
        Private paletteIndices As New List(Of Integer)()
        Private previousSelectionMode As ElementSelectionMode
        Protected Overrides ReadOnly Property OptionsControlAreaMaxWidth() As Integer
            Get
                Return 764
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                cbShowLabels.Checked = WebChartControlBars.SeriesTemplate.LabelsVisibility = DefaultBoolean.True
                WebChartControlBars.CrosshairEnabled = If(cbShowLabels.Checked, DefaultBoolean.False, DefaultBoolean.True)
                ComboBoxHelper.PrepareComboBox(cbSelectionMode, System.Enum.GetNames(GetType(ElementSelectionMode)), ElementSelectionMode.Multiple.ToString())
            Else
                WebChartControlBars.DataBind()
                WebChartControlPie.SelectionMode = DirectCast(System.Enum.Parse(GetType(ElementSelectionMode), cbSelectionMode.SelectedItem.ToString()), ElementSelectionMode)
                WebChartControlBars.SeriesTemplate.LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
                WebChartControlBars.CrosshairEnabled = If(cbShowLabels.Checked, DefaultBoolean.False, DefaultBoolean.True)
                WebChartControlPie.Series(0).LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
                WebChartControlPie.ToolTipEnabled = If(cbShowLabels.Checked, DefaultBoolean.False, DefaultBoolean.True)
            End If
        End Sub
        Private Sub InitColorIndices()
            colorIndices = New Dictionary(Of String, Integer)()
            For i As Integer = 0 To (WebChartControlPie.Series(0).Points.Count) - 1
                colorIndices.Add(WebChartControlPie.Series(0).Points(i).Argument, i)
            Next i
        End Sub

        Private Sub ChangeSeriesVisibility()
            InitColorIndices()
            paletteIndices = New List(Of Integer)()
            Dim selectedItems As IList = WebChartControlPie.SelectedItems
            If selectedItems Is Nothing OrElse selectedItems.Count = 0 Then
                WebChartControlBars.SeriesTemplate.FilterCriteria = Nothing
            Else
                Dim filters As New List(Of CriteriaOperator)()
                Dim regions As New HashSet(Of String)()
                For Each dataItem As DevAVDataItem In WebChartControlPie.SelectedItems
                    Dim region As String = dataItem.Region
                    If Not regions.Contains(region) Then
                        filters.Add(New BinaryOperator(RegionDataMember, region, BinaryOperatorType.Equal))
                        paletteIndices.Add(colorIndices(region))
                        regions.Add(region)
                    End If
                Next dataItem
                WebChartControlBars.SeriesTemplate.FilterCriteria = New GroupOperator(filters.ToArray()) With {.OperatorType = GroupOperatorType.Or}
            End If
        End Sub
        Private Sub UpdateSeriesColors(ByVal paletteIndices As List(Of Integer))
            Dim paletteEntries() As PaletteEntry = WebChartControlPie.GetPaletteEntries(WebChartControlPie.Series(0).Points.Count)
            For i As Integer = 0 To paletteIndices.Count - 1
                WebChartControlBars.Series(i).View.Color = paletteEntries(paletteIndices(i)).Color
                CType(WebChartControlBars.Series(i).View, BarSeriesView).FillStyle.FillMode = FillMode.Solid
            Next i
        End Sub

        Protected Sub WebChartControlPie_ObjectSelected(ByVal sender As Object, ByVal e As HotTrackEventArgs)
            If Not(TypeOf e.Object Is Series) Then
                e.Cancel = True
                WebChartControlPie.SelectedItems.Clear()
            End If
        End Sub
        Protected Sub WebChartControlPie_SelectedItemsChanged(ByVal sender As Object, ByVal e As SelectedItemsChangedEventArgs)
            Dim selectionMode As ElementSelectionMode = DirectCast(System.Enum.Parse(GetType(ElementSelectionMode), cbSelectionMode.SelectedItem.ToString()), ElementSelectionMode)
            If (Not selectionMode.Equals(previousSelectionMode)) AndAlso selectionMode.Equals(ElementSelectionMode.Single) AndAlso WebChartControlPie.SelectedItems.Count > 1 Then
                    Dim selectedItem As DevAVDataItem = CType(WebChartControlPie.SelectedItems(0), DevAVDataItem)
                    WebChartControlPie.SelectedItems.Clear()
                    WebChartControlPie.SelectedItems.Add(selectedItem)
            End If
            previousSelectionMode = selectionMode
            ChangeSeriesVisibility()
        End Sub
        Protected Sub WebChartControlBars_BoundDataChanged(ByVal sender As Object, ByVal e As EventArgs)
            UpdateSeriesColors(paletteIndices)
        End Sub
    End Class
End Namespace
