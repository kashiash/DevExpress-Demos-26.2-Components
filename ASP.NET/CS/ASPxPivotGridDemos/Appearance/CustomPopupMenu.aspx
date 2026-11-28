<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_CustomPopupMenu" Title="Untitled Page" Codebehind="CustomPopupMenu.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        function onPopupMenuItemClick(s, e) {
            if(e.MenuItemName == 'Filter')
                pivotGrid.PerformCallback('F|' + e.FieldID + '|' + e.FieldValueIndex);
        }
    </script>
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" DataSourceID="ProductReportsDataSource"
        OnPopupMenuCreated="pivotGrid_PopupMenuCreated" CssClass="" OnCustomCallback="pivotGrid_CustomCallback"
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category" ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year" ID="fieldShippedDate1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Sales" ID="fieldProductSales">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Products" ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
        <ClientSideEvents PopupMenuItemClick="onPopupMenuItemClick" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="ProductReports" />
</asp:Content>
