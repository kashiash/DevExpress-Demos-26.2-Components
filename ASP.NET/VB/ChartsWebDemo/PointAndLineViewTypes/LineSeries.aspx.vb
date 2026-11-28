Imports System
Imports DevExpress.Utils
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Partial Public Class LineSeries
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 320
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Dim series As Series = WebChartControl1.Series(0)
                Dim view As PointSeriesView = CType(series.View, PointSeriesView)

                cbShowLabels.Checked = series.LabelsVisibility = DefaultBoolean.True
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, view.PointMarkerOptions.Kind, view.PointMarkerOptions.StarPointCount)
                ComboBoxHelper.PrepareMarkerSizeComboBox(cbMarkerSize, view.PointMarkerOptions.Size)
            End If
        End Sub
        Private Sub PerformMarkerKindAction()
            Dim item As MarkerKindItem = ComboBoxHelper.GetSelectedMarkerKindItem(cbMarkerKind)
            Dim pointCount As Integer = 0
            Dim starItem As StarMarkerKindItem = TryCast(item, StarMarkerKindItem)
            If starItem IsNot Nothing Then
                pointCount = starItem.PointCount
            End If
            For Each series As Series In WebChartControl1.Series
                Dim view As PointSeriesView = CType(series.View, PointSeriesView)
                view.PointMarkerOptions.Kind = item.MarkerKind
                If pointCount <> 0 Then
                    view.PointMarkerOptions.StarPointCount = pointCount
                End If
            Next series
        End Sub
        Private Sub PerformMarkerSizeAction()
            Dim size As Integer = Convert.ToInt32(cbMarkerSize.SelectedItem.Text)
            For Each series As Series In WebChartControl1.Series
                CType(series.View, PointSeriesView).PointMarkerOptions.Size = size
            Next series
        End Sub
        Private Sub PerformShowLabelsAction()
            For Each series As Series In WebChartControl1.Series
                series.LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
            Next series
            WebChartControl1.CrosshairEnabled = If(cbShowLabels.Checked, DevExpress.Utils.DefaultBoolean.False, DevExpress.Utils.DefaultBoolean.True)
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.XtraCharts.Web.CustomCallbackEventArgs)
            If e.Parameter = "MarkerKind" Then
                PerformMarkerKindAction()
            ElseIf e.Parameter = "MarkerSize" Then
                PerformMarkerSizeAction()
            ElseIf e.Parameter = "ShowLabels" Then
                PerformShowLabelsAction()
            End If
        End Sub
    End Class
End Namespace
