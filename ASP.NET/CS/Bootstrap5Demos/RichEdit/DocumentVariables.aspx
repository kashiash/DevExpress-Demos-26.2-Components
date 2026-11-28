<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RichEdit_DocumentVariables" Codebehind="DocumentVariables.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DocumentVariables">
        <script runat="server">
            protected void DemoRichEdit_CalculateDocumentVariable(object sender, CalculateDocumentVariableEventArgs e) {
                switch(e.VariableName) {
                    case "Chart":
                        var sales = GetSales(e.Arguments[0].Value);
                        DocumentImageSource chart = DocumentImageSource.FromStream(CreateChart(sales));
                        RichEditDocumentServer srv = new RichEditDocumentServer();
                        srv.Document.Images.Append(chart);
                        e.Value = srv.Document;
                        e.Handled = true;
                        break;
                    case "CommonSales":
                        var commonSales = GetCommonSales(e.Arguments[0].Value);
                        e.Value = commonSales.ToString("C");
                        e.Handled = true;
                        break;
                    default:
                        break;
                }
            }
            IEnumerable<Sales_by_Category> GetSales(string categoryName) {
                return new NorthwindContextSL().SalesByCategory.Where(s => s.CategoryName == categoryName).ToList();
            }
            decimal GetCommonSales(string categoryName) {
                return GetSales(categoryName).Sum(s => s.ProductSales.Value);
            }
            Stream CreateChart(IEnumerable<Sales_by_Category> sales) {
                var cc = new WebChartControl();
                cc.Width = Unit.Pixel(600);
                cc.Height = Unit.Pixel(400);
                cc.Legend.Visibility = DevExpress.Utils.DefaultBoolean.False;
                var series = new DevExpress.XtraCharts.Series("Products", DevExpress.XtraCharts.ViewType.Bar);
                series.DataSource = sales;
                series.ArgumentDataMember = "ProductName";
                series.ValueScaleType = DevExpress.XtraCharts.ScaleType.Numerical;
                series.ValueDataMembers.AddRange(new string[] { "ProductSales" });
                cc.Series.Add(series);
                Controls.Add(cc);
                cc.DataBind();
                MemoryStream stream = new MemoryStream();
                cc.ExportToImage(stream, DevExpress.Drawing.DXImageFormat.Png);
                stream.Position = 0;
                return stream;
            }
        </script>
        <dx:BootstrapRichEdit ID="RichEditDocumentVariables" runat="server" ActiveTabIndex="4" ShowConfirmOnLosingChanges="false"
            OnCalculateDocumentVariable="DemoRichEdit_CalculateDocumentVariable">
        </dx:BootstrapRichEdit>
    </demo:BootstrapDemoItem>
</asp:Content>
