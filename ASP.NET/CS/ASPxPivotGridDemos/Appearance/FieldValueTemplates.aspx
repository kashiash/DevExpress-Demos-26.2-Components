<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Templates_FieldValueTemplates" Codebehind="FieldValueTemplates.aspx.cs" %>
<asp:Content runat="server" ID="CssContent" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        div span input { margin-left: 10px; }
    </style>
    <script>
        function onSelectedIndexChanged(s, e) {
            pivotGrid.PerformCallback();
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" ValueType="System.String" SelectedIndex="0" 
                AutoPostBack="false" Caption="Select Template">
                <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
                <RootStyle CssClass="OptionsBottomMargin"></RootStyle>
                <Items>
                    <dx:ListEditItem Text="Moon Phase" Value="Moon Phase" />
                    <dx:ListEditItem Text="Chinese Calendar" Value="Chinese Calendar" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" ClientInstanceName="pivotGrid" DataSourceID="ProductReportsDataSource" OptionsData-DataProcessingEngine="Optimized"
        OnFieldValueDisplayText="ASPxPivotGrid1_FieldValueDisplayText" OnCustomCallback="ASPxPivotGrid1_CustomCallback" OptionsFilter-FilterPanelMode="Filter"
        Width="100%">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category" AllowedAreas="ColumnArea,RowArea,FilterArea"
                ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product" AllowedAreas="ColumnArea,RowArea,FilterArea"
                ID="fieldProductName" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Sales" ID="fieldProductSales">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" ID="fieldShippedDate" AllowedAreas="ColumnArea,RowArea,FilterArea" />
        </Fields>
        <OptionsView ShowFilterHeaders="False" HorizontalScrollBarMode="Auto"/>
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="ProductReports" />
</asp:Content>
