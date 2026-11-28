<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RangeSelector_DataBinding" Codebehind="DataBinding.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DataSourceControl" IECompatible="false">
        <dx:BootstrapRangeSelector ID="RangeBoundToDataSourceControl" runat="server" DataSourceID="EFDataSource" TitleSettings-Text="Meat/Poultry Sales">
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartBarSeries ArgumentField="ProductName" ValueField="ProductSales">
                        <Label Visible="true" RectCssClass="discrete-label">
                            <Format Type="Currency" />
                        </Label>
                    </dx:BootstrapChartBarSeries>
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
        <ef:EntityDataSource runat="server" ID="EFDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="SalesByCategory"
            Select="it.[ProductName], it.[ProductSales]" Where="it.[CategoryName] = 'Meat/Poultry'" OrderBy="it.[ProductSales] ASC">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="JSON" IECompatible="false">
        <dx:BootstrapRangeSelector ID="RangeJSON" runat="server" DataSourceUrl="~/jsondata/simple.json" TitleSettings-Text="Daily Sales">
            <SettingsScale Type="Semidiscrete" ValueType="System.DateTime" RangeIntervalUnit="Day" MinRange="1" />
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartBarSeries ArgumentField="date" ValueField="sales" />
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="JSONP" IECompatible="false">
        <script runat="server">
            Dim Shared ReadOnly SafeCallbackParameter As New Regex("^jQuery[0-9_]*$", RegexOptions.Compiled)
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                Dim callBackSignature As String = Request.QueryString("callBack")
                If (Not String.IsNullOrEmpty(callBackSignature)) AndAlso SafeCallbackParameter.IsMatch(callBackSignature) Then
                    Dim filePath As String = Server.MapPath("~\jsondata\medals.json")
                    Dim jsFunction As String = String.Format("{0}({1});", callBackSignature, File.ReadAllText(filePath))
                    Response.ContentType = "text/javascript; charset=utf-8"
                    Response.Write(jsFunction)
                    Response.End()
                End If
            End Sub
        </script>
        <dx:BootstrapRangeSelector ID="MedalRange" runat="server" DataSourceUrl="~/RangeSelector/DataBinding.aspx?callback=?" TitleSettings-Text="Olympic Medals in 2016">            
            <Chart>
                <SettingsCommonSeries ArgumentField="country">
                    <Label Visible="true" />
                </SettingsCommonSeries>
                <SeriesCollection>
                    <dx:BootstrapChartStackedBarSeries ValueField="gold" CssClass="gold-bar">
                        <Label RectCssClass="gold-bar" />
                    </dx:BootstrapChartStackedBarSeries>
                    <dx:BootstrapChartStackedBarSeries ValueField="silver" CssClass="silver-bar">
                        <Label RectCssClass="silver-bar" />
                    </dx:BootstrapChartStackedBarSeries>
                    <dx:BootstrapChartStackedBarSeries ValueField="bronze" CssClass="bronze-bar">
                        <Label RectCssClass="bronze-bar" />
                    </dx:BootstrapChartStackedBarSeries>
                </SeriesCollection>
            </Chart>
            <%--BeginHide--%>
            <CssClasses Control="overview-range" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
</asp:Content>