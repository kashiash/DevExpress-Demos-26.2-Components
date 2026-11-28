<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DataBinding_NodesAndEdges" Codebehind="NodesAndEdges.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px" SimpleView="true"
        NodeDataSourceID="FlowNodeDemoDataSource" EdgeDataSourceID="FlowEdgeDemoDataSource"
        OnNodeInserted="ASPxDiagram1_ItemInserted" OnEdgeInserted="ASPxDiagram1_ItemInserted" Units="Px">
        <SettingsAutoLayout Type="Layered" Orientation="Vertical" />
        <Mappings>
            <Node Key="ID" Type="Type" />
            <Edge Key="ID" FromKey="FromID" ToKey="ToID" Text="Text" />
        </Mappings>
    </dx:ASPxDiagram>
    <demo:DiagramDemoDataSource runat="server" ID="FlowNodeDemoDataSource" DataSourceID="FlowNodeDataSource" IdentityKey="ID" />
    <demo:DiagramDemoDataSource runat="server" ID="FlowEdgeDemoDataSource" DataSourceID="FlowEdgeDataSource" IdentityKey="ID" />
    <ef:EntityDataSource runat="server" ID="FlowNodeDataSource" ContextTypeName="DevExpress.Web.Demos.FlowContextSL" EntitySetName="Nodes"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="FlowNodeDataSource_Inserted">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="FlowEdgeDataSource" ContextTypeName="DevExpress.Web.Demos.FlowContextSL" EntitySetName="Edges"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="FlowNodeDataSource_Inserted">
    </ef:EntityDataSource>
</asp:Content>
