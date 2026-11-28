<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_DocumentVariables" Codebehind="DocumentVariables.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DocumentVariables">
        <script runat="server">
            Protected Sub DemoRichEdit_CalculateDocumentVariable(ByVal sender As Object, ByVal e As CalculateDocumentVariableEventArgs)
                Select Case e.VariableName
                    Case "Chart"
                        Dim sales = GetSales(e.Arguments(0).Value)
                        Dim chart As DocumentImageSource = DocumentImageSource.FromStream(CreateChart(sales))
                        Dim srv As New RichEditDocumentServer()
                        srv.Document.Images.Append(chart)
                        e.Value = srv.Document
                        e.Handled = True
                    Case "CommonSales"
                        Dim commonSales = GetCommonSales(e.Arguments(0).Value)
                        e.Value = commonSales.ToString("C")
                        e.Handled = True
                    Case Else
                End Select
            End Sub
            Function GetSales(ByVal categoryName As String) As IEnumerable(Of Sales_by_Category)
                Return (New NorthwindContextSL()).SalesByCategory.Where(Function(s) s.CategoryName = categoryName).ToList()
            End Function
            Function GetCommonSales(ByVal categoryName As String) As Decimal
                Return GetSales(categoryName).Sum(Function(s) s.ProductSales.Value)
            End Function
            Function CreateChart(ByVal sales As IEnumerable(Of Sales_by_Category)) As Stream
                Dim cc = New WebChartControl()
                cc.Width = Unit.Pixel(600)
                cc.Height = Unit.Pixel(400)
                cc.Legend.Visibility = DevExpress.Utils.DefaultBoolean.False
                Dim series = New DevExpress.XtraCharts.Series("Products", DevExpress.XtraCharts.ViewType.Bar)
                series.DataSource = sales
                series.ArgumentDataMember = "ProductName"
                series.ValueScaleType = DevExpress.XtraCharts.ScaleType.Numerical
                series.ValueDataMembers.AddRange(New String() { "ProductSales" })
                cc.Series.Add(series)
                Controls.Add(cc)
                cc.DataBind()
                Dim stream As New MemoryStream()
                cc.ExportToImage(stream, DevExpress.Drawing.DXImageFormat.Png)
                stream.Position = 0
                Return stream
            End Function
        </script>
        <dx:BootstrapRichEdit ID="RichEditDocumentVariables" runat="server" ActiveTabIndex="4" ShowConfirmOnLosingChanges="false"
            OnCalculateDocumentVariable="DemoRichEdit_CalculateDocumentVariable">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>