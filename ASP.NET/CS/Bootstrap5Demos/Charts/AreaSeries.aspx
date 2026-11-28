<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_AreaSeries" Codebehind="AreaSeries.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Area" IECompatible="false">
        <dx:BootstrapChart ID="ChartArea" runat="server" DataSourceUrl="~/jsondata/ChartTypes/area.json" TitleSettings-Text="Population: Age Structure (2000)">
            <SettingsCommonSeries ArgumentField="country" />
            <SeriesCollection>
                <dx:BootstrapChartAreaSeries ValueField="y1564" Name="15-64 years" />
                <dx:BootstrapChartAreaSeries ValueField="y014" Name="0-14 years" />
                <dx:BootstrapChartAreaSeries ValueField="y65" Name="65 years and older" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis>
                    <Label>
                        <Format Type="Millions"/>
                    </Label>
                </dx:BootstrapChartValueAxis>
            </ValueAxisCollection>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SplineArea" IECompatible="false">
        <dx:BootstrapChart ID="ChartSplineArea" runat="server" DataSourceUrl="~/jsondata/ChartTypes/splinearea.json" TitleSettings-Text="Corporations with Highest Market Value">
            <SettingsCommonSeries ArgumentField="company" />
            <SeriesCollection>
                <dx:BootstrapChartSplineAreaSeries ValueField="y2005" Name="2005" />
                <dx:BootstrapChartSplineAreaSeries ValueField="y2004" Name="2004" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="StepArea" IECompatible="false">
        <dx:BootstrapChart ID="ChartStepArea" runat="server" DataSourceUrl="~/jsondata/ChartTypes/steparea.json" TitleSettings-Text="Australian Medal Count" CustomPalette="#cd7f32, #b7b7b7, #ffd700">
            <SettingsCommonSeries ArgumentField="year" />
            <SeriesCollection>
                <dx:BootstrapChartStepAreaSeries ValueField="bronze" Name="Bronze Medals" />
                <dx:BootstrapChartStepAreaSeries ValueField="silver" Name="Silver Medals" />
                <dx:BootstrapChartStepAreaSeries ValueField="gold" Name="Gold Medals" />
            </SeriesCollection>
            <%--BeginCollapse--%>
            <ArgumentAxis>
                <VisualRangeSettings>
                    <NumericAxis EndValue="2017" />
                </VisualRangeSettings>
            </ArgumentAxis>         
            <SettingsLegend VerticalAlignment="Bottom" HorizontalAlignment="Center" />
            <CssClasses Control="demo-chart" />
            <%--EndCollapse--%>
        </dx:BootstrapChart>
    </demo:BootstrapDemoItem>
</asp:Content>
