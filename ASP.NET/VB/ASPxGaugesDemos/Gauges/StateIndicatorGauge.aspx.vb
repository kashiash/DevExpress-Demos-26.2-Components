Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class StateIndicatorGaugePage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = 500
            ASPxPageControl1.Theme = DemoHelper.Instance.Theme
            cbMode.Theme = DemoHelper.Instance.Theme
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings() With {.ColumnMinWidth = 300, .RightBlockWidth = 400})

            Dim mode As Integer = Integer.Parse(cbMode.Value.ToString())
            ASPxPageControl1.ActiveTabIndex = mode

            Select Case mode
                Case 0
                    StateIndex.MaxValue = 9
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge1Changed"
                Case 1
                    StateIndex.MaxValue = 19
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge2Changed"
                Case 2
                    StateIndex.MaxValue = 18
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge3Changed"
                Case 3
                    StateIndex.MaxValue = 4
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge4Changed"
                Case 4
                    StateIndex.MaxValue = 3
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge5Changed"
                Case 5
                    StateIndex.MaxValue = 3
                    StateIndex.ClientSideEvents.NumberChanged = "Gauge6Changed"
            End Select


            If Not IsCallback Then
                StateIndex.Number = 0

                indicator1.StateIndex = CInt((StateIndex.Number))
                indicator2.StateIndex = CInt((StateIndex.Number))
                indicator3.StateIndex = CInt((StateIndex.Number))
                indicator4.StateIndex = CInt((StateIndex.Number))
                indicator5.StateIndex = CInt((StateIndex.Number))
                indicator6.StateIndex = CInt((StateIndex.Number))
            End If
        End Sub
        Protected Sub OnGauge1CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator1.StateIndex = CInt((StateIndex.Number))
        End Sub
        Protected Sub OnGauge2CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator2.StateIndex = CInt((StateIndex.Number))
        End Sub
        Protected Sub OnGauge3CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator3.StateIndex = CInt((StateIndex.Number))
        End Sub
        Protected Sub OnGauge4CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator4.StateIndex = CInt((StateIndex.Number))
        End Sub
        Protected Sub OnGauge5CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator5.StateIndex = CInt((StateIndex.Number))
        End Sub
        Protected Sub OnGauge6CustomCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            indicator6.StateIndex = CInt((StateIndex.Number))
        End Sub
    End Class
End Namespace
