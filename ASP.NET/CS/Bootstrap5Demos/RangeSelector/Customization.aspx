<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RangeSelector_Customization" Codebehind="Customization.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Image" IECompatible="false">
         <dx:BootstrapRangeSelector ID="ImageRange" runat="server" SelectionStart="2017/8/29 08:00:00" SelectionEnd="2017/8/29 17:00:00" TitleSettings-Text="Select a Time Period">
            <SettingsBackground ImageUrl="../images/RangeImage.png" ImageLocation="Full" />
            <SettingsScale ValueType="System.DateTime" StartValue="2017/8/29 00:00:00" EndValue="2017/8/30 00:00:00"
                TickIntervalUnit="Hour" TickInterval="2" MinorTickIntervalUnit="Minute" MinorTickCssClass="minor-tick" MinorTickInterval="30" PlaceholderHeight="20">
                <Label>
                    <Format Type="ShortTime" />
                </Label>
            </SettingsScale>            
             <SettingsSliderMarker PlaceholderHeight="30">
                 <Format Type="ShortTime" />
             </SettingsSliderMarker>
             <%--BeginHide--%>
            <CssClasses Control="image-range" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Formatting" IECompatible="false">
        <script type="text/javascript">
            function customizeMarkerText(scaleValue){
                return scaleValue.valueText + " mg/L";
            }
        </script>
        <dx:BootstrapRangeSelector ID="FormattingRange" runat="server" TitleSettings-Text="Select a Lead Concentration in Water">
            <SettingsSliderMarker OnClientCustomizeText="customizeMarkerText">
                <Format Type="FixedPoint" Precision="4" />
            </SettingsSliderMarker>
            <SettingsScale ValueType="System.Double" StartValue="0.004563" EndValue="0.04976" TickInterval="0.005" MinorTickInterval="0.001">
                <Label OnClientCustomizeText="customizeMarkerText">
                    <Format Type="FixedPoint" Precision="3" />
                </Label>
            </SettingsScale>            
            <SettingsBehavior SnapToTicks="false" />
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomizedChart" IECompatible="false">
        <script type="text/javascript">
            function customizeLabelText(scaleValue){
                return scaleValue.valueText + " s";
            }
        </script>
        <dx:BootstrapRangeSelector ID="CPUUsage" runat="server" DataSourceUrl="~/jsondata/RangeSelector/cpuusage.json" SelectionStart="2" SelectionEnd="7" TitleSettings-Text="Select a Range in the CPU Usage History">
            <Chart TopIndent="0.05" BottomIndent="0.05">
                <SeriesCollection>
                    <dx:BootstrapChartLineSeries ArgumentField="x" ValueField="y" CssClass="cpu-series" />
                </SeriesCollection>
            </Chart>
            <SettingsBackground CssClass="cpu-range-background" />            
            <%--BeginHide--%>
            <CssClasses Control="cpu-range" />
            <%--EndHide--%>
            <SettingsSliderMarker Visible="false" />
            <SettingsScale ValueType="System.Decimal" TickInterval="1" MinorTickInterval="0.5">
                <Label OnClientCustomizeText="customizeLabelText" />
            </SettingsScale>            
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ChartSeriesTemplate" IECompatible="false">
        <script type="text/javascript">
            function customizeSeries(valueFromNameField){
                 return valueFromNameField === "USA" ? { color: "red" } : {};
            }
        </script>
        <dx:BootstrapRangeSelector ID="OilByYears" runat="server" DataSourceUrl="~/jsondata/RangeSelector/oil.json" TitleSettings-Text="Select a Year Period">
            <Chart TopIndent="0.05" BottomIndent="0.05">
                <SettingsSeriesTemplate NameField="country" OnClientCustomizeSeries="customizeSeries" />
                <SettingsCommonSeries ArgumentField="year" ValueField="oil" Type="Spline" />
            </Chart>
            <SettingsScale ValueType="System.Decimal" StartValue="1970" TickInterval="1" MinorTickInterval="1" MinorTickVisible="false" />
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
    </demo:BootstrapDemoItem>
</asp:Content>
