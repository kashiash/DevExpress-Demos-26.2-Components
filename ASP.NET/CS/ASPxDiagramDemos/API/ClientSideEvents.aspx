<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.API_ClientSideEvents" Codebehind="ClientSideEvents.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px" NodeDataSourceID="FlowNodeDemoDataSource" EdgeDataSourceID="FlowEdgeDemoDataSource"
        OnNodeInserted="ASPxDiagram1_ItemInserted" OnEdgeInserted="ASPxDiagram1_ItemInserted" Units="Px">
        <ClientSideEvents 
            ItemClick="function(s, e) { DXEventMonitor.Trace(s, e, 'ItemClick'); }"
            ItemDblClick="function(s, e) { DXEventMonitor.Trace(s, e, 'ItemDblClick'); }"
            SelectionChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'SelectionChanged'); }"
            DiagramChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'DiagramChanged'); }"
            BeginSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'BeginSynchronization'); }"
            EndSynchronization="function(s, e) { DXEventMonitor.Trace(s, e, 'EndSynchronization'); }"
            Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init'); }" />
        <Mappings>
            <Node Key="ID" Type="Type" />
        </Mappings>
        <SettingsAutoLayout Type="Layered" Orientation="Vertical" />
    </dx:ASPxDiagram>
    <br />
    <dx:EventMonitor ID="EventMonitor" runat="server"
        EventNames="ItemClick ItemDblClick SelectionChanged DiagramChanged BeginSynchronization EndSynchronization Init" />
    <script type="text/javascript">
        DiagramItem.prototype.toString = function() { return JSON.stringify(this); }
    </script>
    <demo:DiagramDemoDataSource runat="server" ID="FlowNodeDemoDataSource" DataSourceID="FlowNodeDataSource" IdentityKey="ID" />
    <demo:DiagramDemoDataSource runat="server" ID="FlowEdgeDemoDataSource" DataSourceID="FlowEdgeDataSource" IdentityKey="ID" />
    <ef:EntityDataSource runat="server" ID="FlowNodeDataSource" ContextTypeName="DevExpress.Web.Demos.FlowContextSL" EntitySetName="Nodes"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="FlowNodeDataSource_Inserted">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="FlowEdgeDataSource" ContextTypeName="DevExpress.Web.Demos.FlowContextSL" EntitySetName="Edges"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="FlowNodeDataSource_Inserted">
    </ef:EntityDataSource>
</asp:Content>
