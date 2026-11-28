<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_PieSeries" Codebehind="PieSeries.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Pie" IECompatible="false">
        <dx:BootstrapPieChart ID="PieChartSeries" runat="server" DataSourceUrl="~/jsondata/ChartTypes/pie.json" TitleSettings-Text="Countries in the world by population (2017)">
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="country" ValueField="population">
                    <Label Visible="true">
                        <Format Type="Millions" />
                    </Label>
                </dx:BootstrapPieChartSeries>
            </SeriesCollection>
            <%--BeginCollapse--%>
            <SettingsLegend Position="Outside" VerticalAlignment="Top" HorizontalAlignment="Right" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapPieChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="PieMultipleSeries" IECompatible="false">
        <dx:BootstrapPieChart ID="PieChartMultipleSeries" runat="server" DataSourceUrl="~/jsondata/ChartTypes/multiplepie.json" TitleSettings-Text="Imports/Exports of Goods and Services" TitleSettings-SubtitleSettings-Text="(billion US$, 2012)">
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="Country" ValueField="Export" Name="Export" />
                <dx:BootstrapPieChartSeries ArgumentField="Country" ValueField="Import" Name="Import" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapPieChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Doughnut" IECompatible="false">
        <dx:BootstrapPieChart ID="PieChartDoughnut" runat="server" DataSourceUrl="~/jsondata/ChartTypes/doughnut.json" Type="Doughnut" TitleSettings-Text="The Population of Continents and Regions">
            <SeriesCollection>
                <dx:BootstrapPieChartSeries ArgumentField="region">
                    <Label Visible="true">
                        <Format Type="Millions"/>
                    </Label>
                </dx:BootstrapPieChartSeries>
            </SeriesCollection>
            <%--BeginCollapse--%>
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapPieChart>
    </demo:BootstrapDemoItem>
</asp:Content>
