Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.ASPxGauges
Imports DevExpress.Web.ASPxGauges.Base
Imports DevExpress.Web.ASPxGauges.Gauges.Linear
Imports DevExpress.XtraGauges.Core.Model
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class LinearGaugePage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsCallback Then
                GetGaugeScale(Me.gControl_Page1, 0, 0).Value = CSng(value1.Number)
                GetGaugeScale(Me.gControl_Page2, 0, 0).Value = CSng(value2.Number)
                GetGaugeScale(Me.gControl_Page3, 0, 0).Value = CSng(value3.Number)
            End If

            DemoHelper.Instance.ControlAreaMaxWidth = 500
            ASPxPageControl1.Theme = DemoHelper.Instance.Theme
            cbMode.Theme = DemoHelper.Instance.Theme

            Dim options = New ControlOptionsSettings() With {.ColumnMinWidth = 300, .RightBlockWidth = 400}
            DemoHelper.Instance.PrepareControlOptions(ScaleOptionsFormLayout, options)
            DemoHelper.Instance.PrepareControlOptions(RangebarAndMarkerOptionsFormLayout, options)
            DemoHelper.Instance.PrepareControlOptions(StateIndicatorsOptionsFormLayout, options)

            ScaleOptionsFormLayout.Visible = False
            RangebarAndMarkerOptionsFormLayout.Visible = False
            StateIndicatorsOptionsFormLayout.Visible = False

            Dim mode As Integer = Integer.Parse(cbMode.Value.ToString())
            ASPxPageControl1.ActiveTabIndex = mode

            Select Case mode
                Case 0
                    ScaleOptionsFormLayout.Visible = True
                Case 1
                    RangebarAndMarkerOptionsFormLayout.Visible = True
                Case 2
                    StateIndicatorsOptionsFormLayout.Visible = True
            End Select
        End Sub
        Protected Sub OnGauge1CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As LinearScaleComponent = GetGaugeScale(Me.gControl_Page1, 0, 0)
            scale.BeginUpdate()
            scale.Logarithmic = logarithmicScale.Checked
            If scale.IsLogarithmic = True Then
                scale.MaxValue = 100
            End If
            scale.Value = CSng(value1.Number)
            scale.MajorTickmark.TextOrientation = CType(CInt((textOrientation.Value)), LabelOrientation)
            scale.MajorTickmark.TextOffset = CSng(textOffset.Number)
            scale.MajorTickCount = CInt((majorTickCountEdit.Number))
            scale.MinorTickCount = CInt((minorTickCountEdit.Number))
            scale.MajorTickmark.ShapeOffset = CSng(majorTickOffset.Number)
            scale.MinorTickmark.ShapeOffset = CSng(minorTickOffset.Number)
            scale.EndUpdate()
        End Sub
        Protected Sub OnGauge2CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As LinearScaleComponent = GetGaugeScale(Me.gControl_Page2, 0, 0)
            Dim range As LinearScaleRangeBarComponent = GetGaugeRangeBar(Me.gControl_Page2, 0, 0)
            Dim marker As LinearScaleMarkerComponent = GetGaugeMarker(Me.gControl_Page2, 0, 0)
            scale.Value = CSng(value2.Number)
            range.BeginUpdate()
            range.AnchorValue = CSng(anchorValue.Number)
            range.StartOffset = CSng(startOffset.Number)
            range.EndOffset = CSng(endOffset.Number)
            range.EndUpdate()
            marker.BeginUpdate()
            marker.ShapeOffset = CSng(markerOffset.Number)
            marker.ShapeType = CType(CInt((markerShape.SelectedIndex)), MarkerPointerShapeType)
            marker.EndUpdate()
        End Sub
        Protected Sub OnGauge3CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            Dim scale As LinearScaleComponent = GetGaugeScale(Me.gControl_Page3, 0, 0)
            scale.Value = CSng(value3.Number)
        End Sub
        Private Function GetGaugeScale(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal scaleIndex As Integer) As LinearScaleComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ILinearGauge).Scales(scaleIndex)
        End Function
        Private Function GetGaugeRangeBar(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal rangeBarIndex As Integer) As LinearScaleRangeBarComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ILinearGauge).RangeBars(rangeBarIndex)
        End Function
        Private Function GetGaugeMarker(ByVal gaugeControl As ASPxGaugeControl, ByVal gaugeIndex As Integer, ByVal markerIndex As Integer) As LinearScaleMarkerComponent
            Return DirectCast(gaugeControl.Gauges(gaugeIndex), ILinearGauge).Markers(markerIndex)
        End Function
    End Class
End Namespace
