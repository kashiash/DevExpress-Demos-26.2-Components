<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_PolarRadarCharts" Codebehind="PolarRadarCharts.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ContinuousData" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartContinuousData" runat="server" DataSourceUrl="~/jsondata/ChartTypes/rose.json" TitleSettings-Text="Rose in Polar Coordinates">
            <SeriesCollection>
                <dx:BootstrapPolarChartLineSeries />
            </SeriesCollection>
            <ArgumentAxis Inverted="true" StartAngle="90" TickInterval="30" />
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DiscreteData" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartDiscreteData" runat="server" DataSourceUrl="~/jsondata/ChartTypes/temperature.json" TitleSettings-Text="Average temperature in London" Height="500px">
            <SeriesCollection>
                <dx:BootstrapPolarChartScatterSeries ValueField="day" Name="Day" />
                <dx:BootstrapPolarChartScatterSeries ValueField="night" Name="Night" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SpiderWeb" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartSpiderWeb" runat="server" DataSourceUrl="~/jsondata/ChartTypes/spider.json" UseSpiderWeb="true" TitleSettings-Text="Fruit Production in 2010 (Millions of Tons)">
            <SeriesCollection>
                <dx:BootstrapPolarChartLineSeries ValueField="apples" Name="Apples" />
                <dx:BootstrapPolarChartLineSeries ValueField="grapes" Name="Grapes" />
                <dx:BootstrapPolarChartLineSeries ValueField="lemons" Name="Lemons" />
                <dx:BootstrapPolarChartLineSeries ValueField="oranges" Name="Oranges" />
            </SeriesCollection>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="WindRose" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartWindRose" runat="server" DataSourceUrl="~/jsondata/ChartTypes/wind.json" TitleSettings-Text="Wind Rose, Philadelphia PA">
            <SeriesCollection>
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val1" Name="1.3-4 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val2" Name="4-8 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val3" Name="8-13 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val4" Name="13-19 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val5" Name="19-25 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val6" Name="25-32 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val7" Name="32-39 m/s" />
                <dx:BootstrapPolarChartStackedBarSeries ValueField="val8" Name="39-47 m/s" />
            </SeriesCollection>
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="PeriodicData" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartPeriodicData" runat="server" DataSourceUrl="~/jsondata/ChartTypes/pereodic.json" TitleSettings-Text="Archimedean Spiral">
            <SeriesCollection>
                <dx:BootstrapPolarChartLineSeries ValueField="val" Closed="false" />
            </SeriesCollection>
            <ArgumentAxis Inverted="true" StartAngle="90" TickInterval="45" Period="360" />
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="InvertedChart" IECompatible="false">
        <dx:BootstrapPolarChart ID="PolarChartInvertedChart" runat="server" DataSourceUrl="~/jsondata/ChartTypes/inverted.json" TitleSettings-Text="Inverted Rose in Polar Coordinates">
            <SeriesCollection>
                <dx:BootstrapPolarChartSeries Type="Area" Closed="false" />
            </SeriesCollection>
            <ArgumentAxis Inverted="true" StartAngle="90" TickInterval="30" />
            <ValueAxis Inverted="true" />
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapPolarChart>
    </demo:BootstrapDemoItem>
</asp:Content>
