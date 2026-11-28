<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.RangeSelector_ClientSideEvents" Codebehind="ClientSideEvents.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
     <demo:BootstrapDemoItem runat="server" ID="ControlStateRange" IECompatible="false">
        <script type="text/javascript">
            function onDrawn(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Drawn');
            }
            function onDisposing(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Disposing');
            }
            function onIncidentOccurred(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'IncidentOccurred');
            }
            function refreshRangeSelector() {
                cp.PerformCallback();
            }
            function forceError() {
                rangeSelector.SetOptions({ scale: { startValue: 'one' } });
            }
        </script>
        <%--BeginCollapse--%>
        <div>
            <div class="btn-toolbar">
                <dx:BootstrapButton ID="RefreshRangeButton" runat="server" Text="Refresh Range Selector" AutoPostBack="false">
                    <ClientSideEvents Click="refreshRangeSelector" />
                </dx:BootstrapButton>
                <dx:BootstrapButton ID="ForceErrorButton" runat="server" Text="Force Error" AutoPostBack="false">
                    <ClientSideEvents Click="forceError" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapCallbackPanel ID="BootstrapCallbackPanel" runat="server" ClientInstanceName="cp">
            <ContentCollection>
                <dx:ContentControl>
                    <dx:BootstrapRangeSelector ID="RangeControlState" runat="server" ClientInstanceName="rangeSelector" SelectionStart="40000" SelectionEnd="90000" TitleSettings-Text="Select House Price Range">
                        <ClientSideEvents 
                            Drawn = "onDrawn"
                            Disposing="onDisposing"
                            IncidentOccurred="onIncidentOccurred" />
                        <SettingsScale ValueType="System.Decimal" StartValue="15000" EndValue="150000"
                            TickInterval="10000" MinorTickInterval="500" MinorTickVisible="false">
                            <Label>
                                <Format Type="Currency" />
                            </Label>
                        </SettingsScale>                        
                        <SettingsSliderMarker>
                            <Format Type="Currency" />
                        </SettingsSliderMarker>
                        <%--BeginHide--%>
                        <CssClasses Control="range-chart" />
                        <%--EndHide--%>
                    </dx:BootstrapRangeSelector>
                </dx:ContentControl>
            </ContentCollection>
        </dx:BootstrapCallbackPanel>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorChartState" EventNames="Disposing Drawn IncidentOccurred" ControlID="RangeControlState" />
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
            function customizeLabelText(scaleValue) {
                return scaleValue.valueText + " &deg;C";
            }
        </script>
        <dx:BootstrapRangeSelector ID="ExportingRange" runat="server" DataSourceUrl="~/jsondata/icecreamsales.json" TitleSettings-Text="Ice Cream Sales vs Temperature">
            <SettingsExport Enabled="true" FileName="icecream_sales" />
            <ClientSideEvents
                Exporting="onExporting"
                Exported="onExported"
                FileSaving="onFileSaving" />
            <Chart>
                <SeriesCollection>
                    <dx:BootstrapChartLineSeries ArgumentField="temperature" ValueField="sales">
                        <Label Visible="true" />
                    </dx:BootstrapChartLineSeries>
                </SeriesCollection>
            </Chart>             
            <SettingsScale ValueType="System.Decimal" TickInterval="0.5" MinorTickInterval="0.1">
                <Label OnClientCustomizeText="customizeLabelText" OverlappingBehavior="Hide" />
            </SettingsScale>
            <%--BeginHide--%>
            <CssClasses Control="range-chart" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorExporting" EventNames="Exporting Exported FileSaving" ControlID="ExportingRange" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ValueChanged" IECompatible="false">
        <%--BeginHide--%>
        <script runat="server">
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                workingDays.Attributes.Add("class", "bg-secondary badge")
            End Sub
        </script>
        <%--EndHide--%>
        <script type="text/javascript">
            function onValueChanged(s, e) {
                var currentDate = new Date(e.value[0]),
                    workingDaysCount = 0;

                while (currentDate <= e.value[1]) {
                    if(currentDate.getDay() > 0 && currentDate.getDay() < 6) {
                        workingDaysCount++;
                    }
                    currentDate.setDate(currentDate.getDate() + 1);
                }
                $("#workingDaysCount").html(workingDaysCount.toFixed());
                dxbsDemo.eventMonitor.trace(s, e, 'ValueChanged');
            }
            function onEventHandlerBehaviorChanged(s, e) {
                workingDaysRange.SetOptions({ behavior: { callValueChanged : s.GetValue() } });
            }
        </script>
        <%--BeginHide--%>
        <div class="form-inline working-days-handler">
            <div class="form-group">
                <%--EndHide--%>
                <%--BeginCollapse--%>
                <dx:BootstrapComboBox ID="bcbRangeChanges" runat="server" Caption="Handle Range Changes" IncrementalFilteringMode="None" AutoPostBack="false">
                    <ClientSideEvents ValueChanged="onEventHandlerBehaviorChanged" />
                    <Items>
                        <dx:BootstrapListEditItem Value="onMoving" />
                        <dx:BootstrapListEditItem Value="onMovingComplete" Selected="true" />
                    </Items>
                </dx:BootstrapComboBox>
                <%--EndCollapse--%>
                <%--BeginHide--%>
            </div>
        </div>
        <span id="workingDays" runat="server">Working days count: <span id="workingDaysCount" >260</span></span>
        <%--EndHide--%>
        <dx:BootstrapRangeSelector ID="WorkingDaysRange" runat="server" DataSourceUrl="~/jsondata/icecreamsales.json" ClientInstanceName="workingDaysRange" TitleSettings-Text="Calculate the Working Days Count in a Date Period">
            <ClientSideEvents ValueChanged="onValueChanged" />
            <SettingsBehavior ValueChangeMode="OnHandleRelease" />
            <SettingsScale ValueType="System.DateTime" StartValue="2017/1/1" EndValue="2017/12/31"
                TickIntervalUnit="Month" TickInterval="1" MinorTickIntervalUnit="Day" MinorTickInterval="1" MinorTickVisible="false"
                Marker-Visible="false">
                <Label Format-Type="Month" />
            </SettingsScale>
            <SettingsSliderMarker>
                <Format Type="MonthAndDay" />
            </SettingsSliderMarker>
            <%--BeginHide--%>
            <CssClasses Control="working-days-range" />
            <%--EndHide--%>
        </dx:BootstrapRangeSelector>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitorValueChanged" EventNames="ValueChanged" ControlID="WorkingDaysRange" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>