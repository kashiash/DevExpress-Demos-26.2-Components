<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_FilterBuilder" Codebehind="FilterBuilder.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbEnableTextTab" Text="Enable text tab" AutoPostBack="true" Checked="true"/>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxTreeList ID="TreeList" runat="server" AutoGenerateColumns="False" ClientInstanceName="treeList"
        Width="100%" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" SortIndex="0" SortOrder="Ascending" />
            <dx:TreeListDataColumn FieldName="Budget" SortIndex="1" SortOrder="Descending" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Phone1" Caption="Phone" />
        </Columns>
        <Settings ShowFilterBar="Visible" />
        <SettingsBehavior AutoExpandAllNodes="true" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
