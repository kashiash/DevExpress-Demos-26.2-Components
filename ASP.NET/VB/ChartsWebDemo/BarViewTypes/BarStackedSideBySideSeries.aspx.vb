Imports System
Imports DevExpress.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class BarStackedSideBySideSeries
        Inherits ChartBasePage

        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 330
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            WebChartControl1.DataSource = AgeStructure.GetDataByAgeAndGender()
            WebChartControl1.DataBind()
            If Not IsPostBack Then
                chbShowLabel.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility = DefaultBoolean.True
                Dim xyDiagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
                If xyDiagram IsNot Nothing Then
                    chbShowTotalLabel.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible
                End If
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "ShowLabels"
                    WebChartControl1.SeriesTemplate.LabelsVisibility = If(chbShowLabel.Checked, DefaultBoolean.True, DefaultBoolean.False)
                    WebChartControl1.CrosshairEnabled = If(chbShowLabel.Checked, DefaultBoolean.False, DefaultBoolean.True)
                Case "ShowTotalLabels"
                    Dim xyDiagram As XYDiagram = TryCast(WebChartControl1.Diagram, XYDiagram)
                    If xyDiagram IsNot Nothing Then
                        xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabel.Checked
                    End If
            End Select
        End Sub
        Protected Sub WebChartControl1_BoundDataChanged(ByVal sender As Object, ByVal e As EventArgs)
            For Each series As Series In WebChartControl1.Series
                Dim view As ISupportStackedGroup = TryCast(series.View, ISupportStackedGroup)
                Dim genderAge As GenderAgeInfo = DirectCast(series.Tag, GenderAgeInfo)
                If view IsNot Nothing Then
                    view.StackedGroup = If(rbGroupBy.SelectedIndex = 0, genderAge.Gender, genderAge.Age)
                End If
                If (DirectCast(view.StackedGroup, String)) = "65 years and older" Then
                    view.StackedGroup = "65+ years"
                End If
            Next series
        End Sub
    End Class
End Namespace
