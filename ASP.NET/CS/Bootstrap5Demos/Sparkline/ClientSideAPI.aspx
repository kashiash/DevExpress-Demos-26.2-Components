<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Sparkline_ClientSideEvents" Codebehind="ClientSideAPI.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents" IECompatible="false">
        <script type="text/javascript">
            function onDrawn(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Drawn');
            }
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
            }
            function onTooltipHidden(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'TooltipHidden');
            }
            function onTooltipShown(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'TooltipShown');
            }
        </script>
        <dx:BootstrapSparkline ID="SparklineCilentSideEvents" ClientInstanceName="SparklineCilentSideEvents" runat="server" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
            <ClientSideEvents Drawn="onDrawn" Init="onInit" TooltipHidden="onTooltipHidden" TooltipShown="onTooltipShown" />
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
        <demo:EventMonitor runat="server" ID="EventMonitorBasic" EventNames="TooltipShown TooltipHidden Init Drawn"
            ControlID="SparklineCilentSideEvents" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideMethods" IECompatible="false">
        <script type="text/javascript">
            function onExported(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Exported');
            }
            function onExporting(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Exporting');
            }
            function onFileSaving(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'FileSaving');
            }
            function exportSparkline() {
                ClientSideMethodsSparkline.ExportTo("Sparkline", "PNG");
            }
            function printSparkline() {
                ClientSideMethodsSparkline.Print();
            }
        </script>
        <dx:BootstrapButton runat="server" ID="ExportSparklineButton" ClientSideEvents-Click="exportSparkline" Text="Export Sparkline" UseSubmitBehavior="false" AutoPostBack="false"></dx:BootstrapButton>
        <dx:BootstrapButton runat="server" ClientSideEvents-Click="printSparkline" Text="Print Sparkline" UseSubmitBehavior="false" AutoPostBack="false"></dx:BootstrapButton>
        <dx:BootstrapSparkline ID="ClientSideMethodsSparkline" ClientInstanceName="ClientSideMethodsSparkline" runat="server" ArgumentField="date" ValueField="sales" DataSourceUrl="~/jsondata/simple.json">
            <ClientSideEvents Exported="onExported" Exporting="onExporting" FileSaving="onFileSaving" />
            <%--BeginHide--%>
            <CssClasses Control ="sparkline-demo"/>
            <%--EndHide--%>
        </dx:BootstrapSparkline>
        <demo:EventMonitor runat="server" ID="EventMonitorExport" EventNames="Exporting Exported FileSaving"
            ControlID="ClientSideMethodsSparkline" />
    </demo:BootstrapDemoItem>
</asp:Content>
