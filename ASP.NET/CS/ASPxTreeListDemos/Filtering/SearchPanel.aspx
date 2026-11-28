<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_SearchPanel" Codebehind="SearchPanel.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxTreeList ID="TreeList" runat="server" AutoGenerateColumns="False" ClientInstanceName="treeList"
        Width="100%" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" SortIndex="0" SortOrder="Ascending" />
            <dx:TreeListDataColumn FieldName="Budget" SortIndex="1" SortOrder="Descending" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Phone1" Caption="Phone" />
        </Columns>
        <SettingsBehavior AutoExpandAllNodes="true" />
        <SettingsSearchPanel Visible="true" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
