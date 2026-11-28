<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Customization_ColumnChooser" Codebehind="ColumnChooser.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="DepartmentsDataSource"
        Width="100%" KeyFieldName="ID" ParentFieldName="ParentID" ClientInstanceName="treeList">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn DisplayFormat="{0:C}" FieldName="Budget" />
            <dx:TreeListDataColumn FieldName="Phone1" Visible="False" />
            <dx:TreeListDataColumn FieldName="Phone2" Visible="False" />
            <dx:TreeListDataColumn FieldName="Location" Visible="False" />
        </Columns>
        <Settings GridLines="Both" />
        <SettingsBehavior EnableCustomizationWindow="true" AutoExpandAllNodes="True" ExpandCollapseAction="NodeDblClick" />
        <SettingsPopup>
            <CustomizationWindow HorizontalAlign="RightSides" VerticalAlign="Middle"  />
        </SettingsPopup>
        <ClientSideEvents Init="function(s,e) { s.ShowCustomizationWindow(); }" />
        <Toolbars>
            <dx:TreeListToolbar Enabled="true" Position="Top">
                <Items>
                    <dx:TreeListToolbarItem Command="ShowCustomizationWindow" />
                </Items>
            </dx:TreeListToolbar>
        </Toolbars>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
