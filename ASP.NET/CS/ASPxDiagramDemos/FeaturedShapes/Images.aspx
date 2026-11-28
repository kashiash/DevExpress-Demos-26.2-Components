<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.FeaturedShapes_Images" Codebehind="Images.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="700px"
        NodeDataSourceID="OrgItemDemoDataSource" EdgeDataSourceID="OrgLinkDemoDataSource" SimpleView="true"
        OnNodeInserted="ASPxDiagram1_ItemInserted" OnEdgeInserted="ASPxDiagram1_ItemInserted" Units="Px">
        <SettingsAutoLayout Type="Tree" Orientation="Horizontal" />
        <Mappings>
            <Node Key="ID" Text="Text" Type="Type" ImageUrl="Picture" />
            <Edge Key="ID" FromKey="FromID" ToKey="ToID" />
        </Mappings>
        <SettingsToolbox>
            <Groups>
                <dx:DiagramToolboxGroup Category="General" />
                <dx:DiagramToolboxGroup Category="OrgChart" />
            </Groups>
        </SettingsToolbox>
        <SettingsGrid Visible="false" />
    </dx:ASPxDiagram>
    <demo:DiagramDemoDataSource runat="server" ID="OrgItemDemoDataSource" DataSourceID="OrgItemDataSource" IdentityKey="ID" />
    <demo:DiagramDemoDataSource runat="server" ID="OrgLinkDemoDataSource" DataSourceID="OrgLinkDataSource" IdentityKey="ID" />
    <ef:EntityDataSource runat="server" ID="OrgItemDataSource" ContextTypeName="DevExpress.Web.Demos.OrgItemsContextSL" EntitySetName="Nodes"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="OrgItemDataSource_Inserted">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="OrgLinkDataSource" ContextTypeName="DevExpress.Web.Demos.OrgItemsContextSL" EntitySetName="Edges"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="OrgItemDataSource_Inserted">
    </ef:EntityDataSource>
</asp:Content>
