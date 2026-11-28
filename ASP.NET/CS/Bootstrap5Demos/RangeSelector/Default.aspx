<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RangeSelector_Overview" Codebehind="Default.aspx.cs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem ID="BootstrapRangeSelectorDemoOverview" runat="server" IECompatible="false">
        <div class="overview-chart card">
            <br />
            <h4 id="info1">Gold medals: <span id="lblgold"></span></h4>            
            <h4 id="info2">Silver medals: <span id="lblsilver"></span></h4>
            <h4 id="info3">Bronze medals: <span id="lblbronze"></span></h4>
            <dx:BootstrapRangeSelector ID="MedalRangeScale" runat="server" DataSourceUrl="~/jsondata/ChartTypes/stepline.json" SelectionStart="1896" SelectionEnd="2016"
                TitleSettings-Text="Australian Olympic Medal Count" ClientInstanceName="rangeSelector">
                <SettingsScale ValueType="System.Decimal" StartValue="1896" EndValue="2016" TickInterval="16" MinorTickInterval="4" />
                <Chart>
                    <SettingsCommonSeries ArgumentField="year" />
                    <SeriesCollection>
                        <dx:BootstrapChartStepLineSeries ValueField="gold" CssClass="gold-line" />
                        <dx:BootstrapChartStepLineSeries ValueField="silver" CssClass="silver-line" />
                        <dx:BootstrapChartStepLineSeries ValueField="bronze" CssClass="bronze-line" />
                    </SeriesCollection>
                </Chart>
                <SettingsExport Enabled="true" />
                <CssClasses Control="overview-range" />
                <ClientSideEvents Drawn="onDrawn" ValueChanged="onValueChanged" />
            </dx:BootstrapRangeSelector>
        </div>
    </demo:BootstrapDemoOverviewItem>
    <script type="text/javascript">
        function onDrawn(s, e) {
            if(s.GetDataSource().items().length != 0) {
                updateInfo(s.GetValue());
            }
        }
        function onValueChanged(s, e) {
            updateInfo(e.value);
        }
        function updateInfo(range) {
            if(range) {
                var items = rangeSelector.GetDataSource().items();
                var goldCount = silverCount = bronzeCount = 0;
                for(var i = 0; i < items.length; i++) {
                    var item = items[i];
                    if(item.year >= range[0] && item.year <= range[1]) {
                        goldCount += item.gold;
                        silverCount += item.silver;
                        bronzeCount += item.bronze;
                    }
                }
                $("#lblgold").html(goldCount);
                $("#lblsilver").html(silverCount);
                $("#lblbronze").html(bronzeCount);
            }
        }
    </script>
</asp:Content>
