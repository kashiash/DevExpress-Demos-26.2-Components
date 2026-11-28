Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class TopNOptions
        Inherits ChartBasePage

        Private ReadOnly Property Series() As Series
            Get
                Return WebChartControl1.Series(0)
            End Get
        End Property
        Private ReadOnly Property Options() As DevExpress.XtraCharts.TopNOptions
            Get
                Return Series.TopNOptions
            End Get
        End Property
        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 360
            End Get
        End Property

        Public Overrides Function FindWebChartControl() As WebChartControl
            Return WebChartControl1
        End Function
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                cbMode.Value = Options.Mode
                editCount.Value = Options.Count
                editValue.Value = Options.ThresholdValue
                editPercent.Value = Options.ThresholdPercent
                cbShowOthers.Checked = Options.ShowOthers
                txtOthersArgument.Value = If(String.IsNullOrEmpty(Options.OthersArgument), "Others", Options.OthersArgument)
                cbShowLabels.Checked = Series.LabelsVisibility <> DefaultBoolean.False
                editValue.ClientVisible = False
                editPercent.ClientVisible = False
            End If
        End Sub

        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "Mode"
                    Options.Mode = CType(ComboBoxHelper.GetSelectedItem(cbMode, GetType(TopNMode)), TopNMode)
                Case "Value"
                    Options.ThresholdValue = Convert.ToDouble(editValue.Value)
                Case "Count"
                    Options.Count = Convert.ToInt32(editCount.Value)
                Case "Percent"
                    Options.ThresholdPercent = Convert.ToDouble(editPercent.Value)
                Case "ShowOthers"
                    Options.ShowOthers = cbShowOthers.Checked
                Case "OthersArgument"
                    Options.OthersArgument = CStr(txtOthersArgument.Value)
                Case "Label"
                    Series.LabelsVisibility = If(cbShowLabels.Checked, DefaultBoolean.True, DefaultBoolean.False)
            End Select
        End Sub
    End Class
End Namespace
