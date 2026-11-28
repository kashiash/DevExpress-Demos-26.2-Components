<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DataBinding_Linear" Codebehind="Linear.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px" SimpleView="true"
        NodeDataSourceID="DepartmentDemoDataSource" OnNodeInserted="Diagram_NodeInserted">
        <Mappings>
            <Node Key="ID" Text="DepartmentName" ParentKey="ParentID" />
        </Mappings>
    </dx:ASPxDiagram>
    <demo:DiagramDemoDataSource runat="server" ID="DepartmentDemoDataSource" DataSourceID="DepartmentDataSource" IdentityKey="ID" />
    <ef:EntityDataSource ID="DepartmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="DepartmentDataSource_Inserted"/>
</asp:Content>
