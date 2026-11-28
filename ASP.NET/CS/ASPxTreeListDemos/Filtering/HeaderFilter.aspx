<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Filtering_HeaderFilter" Codebehind="HeaderFilter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="hFModeCheckBox" runat="server" Checked="true" AutoPostBack="true" Text="Enable CheckedList mode" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="TreeList" runat="server" AutoGenerateColumns="False" ClientInstanceName="treeList" OnHeaderFilterFillItems="TreeList_HeaderFilterFillItems"
        Width="100%" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" SortIndex="0" SortOrder="Ascending" />
            <dx:TreeListDataColumn FieldName="Budget" SortIndex="1" SortOrder="Descending" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Phone1" Caption="Phone" />
        </Columns>
        <SettingsBehavior AllowHeaderFilter="true" />
        <Settings ShowHeaderFilterButton="true" />
        <SettingsBehavior AutoExpandAllNodes="true" />
        <SettingsPopup>
            <HeaderFilter>
                <SettingsAdaptivity MinHeight="300" />
            </HeaderFilter>
        </SettingsPopup>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
