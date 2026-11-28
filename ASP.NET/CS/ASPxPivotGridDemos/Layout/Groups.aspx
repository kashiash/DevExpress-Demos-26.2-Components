<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_Groups" Codebehind="Groups.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
                <dx:ASPxButton ID="ExpandAll" runat="server" ToolTip="Expand All Groups" Style="vertical-align: middle;"
                    OnClick="buttonExpandAll_Click" Text="Expand All Groups" />
        </div>
        <div class="options-item">
                <dx:ASPxButton ID="CollapseAll" runat="server" ToolTip="Collapse All Groups" Style="vertical-align: middle;"
                    OnClick="buttonCollapseAll_Click" Text="Collapse All Groups" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="ProductReportsDataSource"
        CustomizationFieldsLeft="600" CustomizationFieldsTop="400" 
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" ClientInstanceName="pivotGrid"
        Width="100%">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                ID="Category" GroupIndex="0" InnerGroupIndex="0">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
                <CustomTotals>
                    <dx:PivotGridCustomTotal SummaryType="Average" />
                    <dx:PivotGridCustomTotal />
                    <dx:PivotGridCustomTotal SummaryType="Min" />
                    <dx:PivotGridCustomTotal SummaryType="Max" />
                </CustomTotals>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year" ID="Year" GroupIndex="1" InnerGroupIndex="0" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="1" Caption="Quarter" ID="Quarter" ExpandedInFieldsGroup="False" GroupIndex="1"
                InnerGroupIndex="1" >
                <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Sales"
                ID="Sales" ExpandedInFieldsGroup="False" GroupIndex="2" InnerGroupIndex="0" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product Name"
                ID="Product" GroupIndex="0" InnerGroupIndex="1" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="2" Caption="Month" Visible="False" ID="Month" GroupIndex="1" InnerGroupIndex="2" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateMonth" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="AvgSale" Area="DataArea" AreaIndex="1" Caption="Average Sale" Visible="False" SummaryType="Average" ExpandedInFieldsGroup="False"
                GroupIndex="2" InnerGroupIndex="1" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="MinSale" Area="DataArea" AreaIndex="1" Caption="Min Sale" Visible="False" SummaryType="Min" GroupIndex="2" InnerGroupIndex="2" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <Groups>
            <dx:PivotGridWebGroup Caption="Category - Product" />
            <dx:PivotGridWebGroup Caption="Year - Quarter" />
            <dx:PivotGridWebGroup Caption="Sales Sum, Min, Average" />
        </Groups>
        <OptionsView ShowFilterHeaders="False" HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" CommandText="SELECT s.CategoryName, s.ProductName, s.ProductSales, i.ShippedDate FROM Sales_By_Categories as s
        INNER JOIN Invoices as i ON s.ProductName = i.ProductName WHERE i.ShippedDate IS NOT NULL" />
</asp:Content>
