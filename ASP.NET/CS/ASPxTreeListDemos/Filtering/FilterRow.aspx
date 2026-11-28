<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_FilterRow" Codebehind="FilterRow.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="filterRowModeCombo" runat="server" AutoPostBack="true" SelectedIndex="1" Width="120px" Caption="FilterRowMode:">
                <Items>
                    <dx:ListEditItem Value="Auto" />
                    <dx:ListEditItem Value="OnClick" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="chkFilterRowMenu" AutoPostBack="true" Text="ShowFilterRowMenu" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="TreeList" runat="server" AutoGenerateColumns="False" ClientInstanceName="treeList"
        Width="100%" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" SortIndex="0" SortOrder="Ascending" />
            <dx:TreeListDataColumn FieldName="Budget" SortIndex="1" SortOrder="Descending" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Phone1" Caption="Phone" />
            <dx:TreeListCommandColumn ApplyFilterButton-Visible="true" ClearFilterButton-Visible="true" />
        </Columns>
        <Settings ShowFilterRow="true" />
        <SettingsBehavior AutoExpandAllNodes="true" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
