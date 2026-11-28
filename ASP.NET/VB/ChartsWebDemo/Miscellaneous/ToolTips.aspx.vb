Imports System
Imports System.Data
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Threading
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class ToolTips
        Inherits ChartBasePage

        Private Const selectPhotoCommand As String = "SELECT Employees.Photo FROM Employees WHERE Employees.LastName = """
        Private Const queryName As String = "seriesID"
        Private ReadOnly toolTipOpenModes() As String = { "On hover", "On click" }
        Private ReadOnly toolTipPositions() As String = { "Mouse", "Relative", "Free" }

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Request.QueryString(queryName) IsNot Nothing Then
                Dim seriesName As String = Convert.ToString(Request.QueryString(queryName))
                WriteBitmapToResponse(LoadPhoto(seriesName))
            End If
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            ComboBoxHelper.PrepareComboBox(cbOpenMode, toolTipOpenModes)
            ComboBoxHelper.PrepareComboBox(cbPosition, toolTipPositions)
        End Sub

        Protected Sub WebChartControl1_BoundDataChanged(ByVal sender As Object, ByVal e As EventArgs)
            Dim chart As WebChartControl = TryCast(sender, WebChartControl)
            If chart IsNot Nothing Then
                For Each series As Series In chart.Series
                    series.ToolTipImage.ImageUrl = "ToolTips.aspx?" & queryName & "=" & series.Name
                Next series
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            Dim chart As WebChartControl = TryCast(sender, WebChartControl)
            If chart IsNot Nothing Then
                chart.ToolTipController.OpenMode = GetToolTipOpenMode(toolTipOpenModes(cbOpenMode.SelectedIndex))
                chart.ToolTipOptions.ToolTipPosition = GetToolTipPosition(toolTipPositions(cbPosition.SelectedIndex))
            End If
        End Sub
        Private Function GetToolTipPosition(ByVal position As String) As ToolTipPosition
            Select Case position
                Case "Relative"
                    Return New ToolTipRelativePosition()
                Case "Free"
                    Return New ToolTipFreePosition() With {.DockTarget = CType(WebChartControl1.Diagram, XYDiagram2D).DefaultPane, .OffsetX = 8, .OffsetY = 8}
                Case Else
                    Return New ToolTipMousePosition()
            End Select
        End Function
        Private Function GetToolTipOpenMode(ByVal openMode As String) As ToolTipOpenMode
            Select Case openMode
                Case "On click"
                    Return ToolTipOpenMode.OnClick
                Case Else
                    Return ToolTipOpenMode.OnHover
            End Select
        End Function
        Private Function LoadPhoto(ByVal employeeName As String) As Byte()
            Dim dataView As DataView
            Using dataSource As New AccessDataSource(AccessDataSource1.DataFile, selectPhotoCommand & employeeName & """")
                dataSource.DataSourceMode = SqlDataSourceMode.DataSet
                dataView = DirectCast(dataSource.Select(DataSourceSelectArguments.Empty), DataView)
            End Using
            Return DirectCast(dataView.Table.Rows(0).ItemArray(0), Byte())
        End Function
        Private Sub WriteBitmapToResponse(ByVal bitmap() As Byte)
            Response.ContentType = "image/png"
            Response.OutputStream.Write(bitmap, 0, bitmap.Length)
            Try
                Response.End()
            Catch e1 As ThreadAbortException
            End Try
        End Sub
    End Class
End Namespace
