<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DataSourceControl" IECompatible="false">
        <dx:BootstrapPieChart ID="ChartBoundToDataSourceControl" runat="server" DataSourceID="ChartDataSource" TitleSettings-Text="Meat/Poultry Sales">
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="ProductName" ValueField="ProductSales">
                    <Label Visible="true">
                        <Format Type="Currency" />
                    </Label>
                </dx:BootstrapPieChartSeries>
            </SeriesCollection>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPieChart>
        <ef:EntityDataSource runat="server" ID="ChartDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Meat/Poultry'">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="JSON" IECompatible="false">
        <dx:BootstrapChart ID="ChartJSON" runat="server" DataSourceUrl="~/jsondata/simple.json" TitleSettings-Text="Daily Sales" Rotated="true">
            <ArgumentAxis ArgumentType="System.DateTime" Type="Discrete"/>
            <SeriesCollection>
                <dx:BootstrapChartBarSeries ArgumentField="date" ValueField="sales" />
            </SeriesCollection>
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="JSONP" IECompatible="false">
        <script runat="server">
            static readonly Regex SafeCallbackParameter = new Regex(@"^jQuery[0-9_]*$", RegexOptions.Compiled);
            protected void Page_Load(object sender, EventArgs e) {
                string callBackSignature = Request.QueryString["callBack"];
                if(!string.IsNullOrEmpty(callBackSignature) && SafeCallbackParameter.IsMatch(callBackSignature)) {
                    string filePath = Server.MapPath(@"~\jsondata\medals.json");
                    string jsFunction = string.Format("{0}({1});", callBackSignature, File.ReadAllText(filePath));
                    Response.ContentType = "text/javascript; charset=utf-8";
                    Response.Write(jsFunction);
                    Response.End();
                }
            }
        </script>
        <dx:BootstrapChart ID="ChartJSONP" runat="server" DataSourceUrl="~/Charts/DataBinding.aspx?callback=?" TitleSettings-Text="Olympic Medals in 2016" Rotated="true" CustomPalette="#ffd700, #c0c0c0, #cd7f32">
            <SettingsCommonSeries ArgumentField="country">
                <Label Visible="true" />
            </SettingsCommonSeries>
            <SeriesCollection>
                <dx:BootstrapChartStackedBarSeries ValueField="gold" Name="Gold Medals" />
                <dx:BootstrapChartStackedBarSeries ValueField="silver" Name="Silver Medals" />
                <dx:BootstrapChartStackedBarSeries ValueField="bronze" Name="Bronze Medals" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>
