<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Charts_ClientSideEvents" Codebehind="ClientSideEvents.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ClicksAndHover" IECompatible="false">
        <script type="text/javascript">
            function onArgumentAxisClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ArgumentAxisClick');
            }
            function onLegendClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'LegendClick');
            }
            function onPointClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PointClick');
            }
            function onPointHoverChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PointHoverChanged');
            }
            function onSeriesClick(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'SeriesClick');
            }
            function onSeriesHoverChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'SeriesHoverChanged');
            }
        </script>
        <dx:BootstrapChart ID="ClicksAndHoverChart" runat="server" DataSourceUrl="~/jsondata/architecture.json">
            <ClientSideEvents
                ArgumentAxisClick="onArgumentAxisClick"
                LegendClick="onLegendClick"
                PointClick="onPointClick"
                PointHoverChanged="onPointHoverChanged"
                SeriesClick="onSeriesClick"
                SeriesHoverChanged="onSeriesHoverChanged" />
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsCommonSeries ArgumentField="year" />
            <SeriesCollection>
                <dx:BootstrapChartSplineSeries ValueField="smp" Name="SMP" />
                <dx:BootstrapChartSplineSeries ValueField="mmp" Name="MMP" />
                <dx:BootstrapChartSplineSeries ValueField="cnstl" Name="Cnstl" />
                <dx:BootstrapChartSplineSeries ValueField="cluster" Name="Cluster" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Right" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorClicksAndHover" EventNames="ArgumentAxisClick LegendClick PointClick PointHoverChanged
            SeriesClick SeriesHoverChanged"
            ControlID="ClicksAndHoverChart" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Selection" IECompatible="false">
        <script type="text/javascript">
            function onPointClickSel(s, e) {
                var clickedPoint = e.target;
                clickedPoint.isSelected() ? clickedPoint.clearSelection() : clickedPoint.select();
            }
            function onPointSelectionChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'PointSelectionChanged')
            }
            function onSeriesClickSel(s, e) {
                var clickedSeries = e.target;
                clickedSeries.isSelected() ? clickedSeries.clearSelection() : clickedSeries.select();
            }
            function onSeriesSelectionChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'SeriesSelectionChanged');
            }
        </script>
        <dx:BootstrapChart ID="SelectionChart" runat="server" DataSourceUrl="~/jsondata/architecture.json">
            <ClientSideEvents
                PointClick="onPointClickSel"
                PointSelectionChanged="onPointSelectionChanged"
                SeriesClick="onSeriesClickSel"
                SeriesSelectionChanged="onSeriesSelectionChanged" />
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsCommonSeries ArgumentField="year" />
            <SeriesCollection>
                <dx:BootstrapChartSplineSeries ValueField="smp" Name="SMP" />
                <dx:BootstrapChartSplineSeries ValueField="mmp" Name="MMP" />
                <dx:BootstrapChartSplineSeries ValueField="cnstl" Name="Cnstl" />
                <dx:BootstrapChartSplineSeries ValueField="cluster" Name="Cluster" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Right" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorSelection" EventNames="PointSelectionChanged SeriesSelectionChanged" ControlID="SelectionChart" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Tooltips" IECompatible="false">
        <script type="text/javascript">
            function onTooltipHidden(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'TooltipHidden');
            }
            function onTooltipShown(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'TooltipShown');
            }
        </script>
        <dx:BootstrapChart ID="TooltipsChart" runat="server" DataSourceUrl="~/jsondata/architecture.json">
            <SettingsToolTip Enabled="true" />
            <ClientSideEvents
                TooltipHidden="onTooltipHidden"
                TooltipShown="onTooltipShown" />
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsCommonSeries ArgumentField="year" />
            <SeriesCollection>
                <dx:BootstrapChartSplineSeries ValueField="smp" Name="SMP" />
                <dx:BootstrapChartSplineSeries ValueField="mmp" Name="MMP" />
                <dx:BootstrapChartSplineSeries ValueField="cnstl" Name="Cnstl" />
                <dx:BootstrapChartSplineSeries ValueField="cluster" Name="Cluster" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Right" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorTooltips" EventNames="TooltipHidden TooltipShown" ControlID="TooltipsChart" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ChartControlState" IECompatible="false">
        <script type="text/javascript">
            function onDone(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Done');
            }
            function onDisposing(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Disposing');
            }
            function onIncidentOccurred(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'IncidentOccurred');
            }
            function refreshChart() {
                cp.PerformCallback();
            }
            function forceError() {
                polarChart.GetInstance().option({ argumentAxis: { argumentType: "datetime" } });
            }
        </script>
        <%--BeginCollapse--%>
        <div class="mb-3">
            <dx:BootstrapButton ID="RefreshChartButton" runat="server" Text="Refresh Chart" AutoPostBack="false">
                <ClientSideEvents Click="refreshChart" />
            </dx:BootstrapButton>
            <dx:BootstrapButton ID="ForceErrorButton" runat="server" Text="Force Error" AutoPostBack="false">
                <ClientSideEvents Click="forceError" />
            </dx:BootstrapButton>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapCallbackPanel runat="server" ClientInstanceName="cp">
            <ContentCollection>
                <dx:ContentControl>
                    <dx:BootstrapPolarChart ID="ChartControlStateChart" runat="server" ClientInstanceName="polarChart" DataSourceUrl="~/jsondata/fruit.json" UseSpiderWeb="true">
                        <ClientSideEvents
                            Done="onDone"
                            Disposing="onDisposing"
                            IncidentOccurred="onIncidentOccurred" />
                        <SettingsCommonSeries ArgumentField="country" />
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
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapCallbackPanel>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorChartState" EventNames="Disposing Done IncidentOccurred" ControlID="ChartControlStateChart" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Exporting" IECompatible="false">
        <script type="text/javascript">
            function onExporting(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Exporting');
            }
            function onExported(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Exported');
            }
            function onFileSaving(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'FileSaving');
            }
        </script>
        <dx:BootstrapChart ID="ExportingChart" runat="server" TitleSettings-Text="Stock Price" DataSourceUrl="~/jsondata/stockprice.json">
            <SettingsExport Enabled="true" FileName="stock_chart" />
            <ClientSideEvents
                Exporting="onExporting"
                Exported="onExported"
                FileSaving="onFileSaving" />
            <ArgumentAxis ArgumentType="System.DateTime" Visible="true" TickSettings-Visible="true" Label-Format-Type="ShortDate" />
            <ValueAxisCollection>
                <dx:BootstrapChartValueAxis TitleSettings-Text="US dollars" TickInterval="1" Label-Format-Type="Currency" />
            </ValueAxisCollection>
            <SeriesCollection>
                <dx:BootstrapChartCandleStickSeries ArgumentField="date" OpenValueField="o" HighValueField="h" LowValueField="l" CloseValueField="c" />
            </SeriesCollection>
            <SettingsLegend Visible="false" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorExporting" EventNames="Exporting Exported FileSaving" ControlID="ExportingChart" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Zoom" IECompatible="false">
        <script type="text/javascript">
            function onZoomStart(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ZoomStart');
            }
            function onZoomEnd(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ZoomEnd');
            }
        </script>
        <dx:BootstrapChart ID="ChartZoom" runat="server" DataSourceUrl="~/jsondata/architecture.json" >
            <SettingsZoomAndPan AllowTouchGestures="true" AllowMouseWheel="true" PanKey="Shift" ArgumentAxis="Both" ValueAxis="Zoom" DragToZoom="true">
                <DragBoxStyle  Color="YellowGreen" Opacity="0.5"/>
            </SettingsZoomAndPan>
            <SettingsScrollBar Visible="true" Position="Bottom"/>
            <ClientSideEvents
                ZoomStart="onZoomStart"
                ZoomEnd="onZoomEnd" />
            <ArgumentAxis DiscreteAxisDivisionMode="CrossLabels" GridVisible="true" TickInterval="1" />
            <SettingsCommonSeries ArgumentField="year" />
            <SeriesCollection>
                <dx:BootstrapChartSplineSeries ValueField="smp" Name="SMP" />
                <dx:BootstrapChartSplineSeries ValueField="mmp" Name="MMP" />
                <dx:BootstrapChartSplineSeries ValueField="cnstl" Name="Cnstl" />
                <dx:BootstrapChartSplineSeries ValueField="cluster" Name="Cluster" />
            </SeriesCollection>
            <SettingsLegend VerticalAlignment="Top" HorizontalAlignment="Right" />
            <%--BeginHide--%>
            <CssClasses Control="demo-chart" />
            <%--EndHide--%>
        </dx:BootstrapChart>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorZoom" EventNames="ZoomStart ZoomEnd" ControlID="ChartZoom" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
