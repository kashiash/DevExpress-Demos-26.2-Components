<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_ConditionalFormatting" Codebehind="ConditionalFormatting.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server" >
    <style>
        .treeListCell {
            border-color: white;
        }
        .dxTheme-Office365Dark .treeListCell {
            border-color: black;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="DepartmentsDataSource"
        Width="100%" KeyFieldName="ID" ParentFieldName="ParentID" OnHtmlRowPrepared="treeList_HtmlRowPrepared"
        OnHtmlDataCellPrepared="treeList_HtmlDataCellPrepared">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" VisibleIndex="0" />
            <dx:TreeListDataColumn FieldName="Location" VisibleIndex="1" />
            <dx:TreeListDataColumn FieldName="Budget" VisibleIndex="2" DisplayFormat="{0:C}" Name="budget" />
            <dx:TreeListDataColumn FieldName="Phone1" VisibleIndex="3" Caption="Phone" />
        </Columns>
        <Settings GridLines="Both" />
        <SettingsBehavior AutoExpandAllNodes="True" ExpandCollapseAction="NodeDblClick" />
        <Styles>
            <Cell CssClass="treeListCell" />
        </Styles>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
