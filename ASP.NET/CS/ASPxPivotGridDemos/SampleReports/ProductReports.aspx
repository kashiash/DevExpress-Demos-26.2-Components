<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ProductReports" Codebehind="ProductReports.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script>
        function onChanged(s, e) {
            pivotGrid.PerformCallback("UpdateLayout");
        }
        function onPivotEndCallback(s, e) {
            ddlIntervalGrouping.SetVisible(s.cp_ddlIntervalGroupingVisible);
            cbProductSales.SetVisible(s.cp_cbProductSalesVisible);
            cbShowOthers.SetVisible(s.cp_cbShowOthersVisible);
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="tblDemoKind" runat="server" Caption="Report type" AutoPostBack="false" Width="220px">
                <ClientSideEvents SelectedIndexChanged="onChanged" />
                <Items>
                    <dx:ListEditItem Value="0" Text="Category Sales" Selected="True" />
                    <dx:ListEditItem Value="1" Text="Interval Grouping" />
                    <dx:ListEditItem Value="2" Text="Average Sales" />
                    <dx:ListEditItem Value="3" Text="Product Sales" />
                    <dx:ListEditItem Value="4" Text="Multiple Subtotals" />
                    <dx:ListEditItem Value="5" Text="Top 3 Products" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlIntervalGrouping" Caption="Grouping Layout:" runat="server" AutoPostBack="false" 
                SelectedIndex="0" ValueType="System.String" Width="220px" ClientVisible="false" ClientInstanceName="ddlIntervalGrouping">
                <ClientSideEvents SelectedIndexChanged="onChanged" />
                <Items>
                    <dx:ListEditItem Text="by Years" Value="0" />
                    <dx:ListEditItem Text="by Quarters" Value="1" />
                    <dx:ListEditItem Text="by Months" Value="2" />
                    <dx:ListEditItem Text="by Years, Quarters, Months" Value="3" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbProductSales" Text="Show Categories" runat="server" AutoPostBack="false" 
                ClientVisible="false" ClientInstanceName="cbProductSales">
                <ClientSideEvents CheckedChanged="onChanged" />
            </dx:ASPxCheckBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowOthers" Text="Show Others Rows" runat="server" AutoPostBack="false" 
                ClientVisible="false" ClientInstanceName="cbShowOthers">
                <ClientSideEvents CheckedChanged="onChanged" />
            </dx:ASPxCheckBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="ProductReportsDataSource" ClientInstanceName="pivotGrid"
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%" OnCustomCallback="pivotGrid_CustomCallback">
        <ClientSideEvents EndCallback="onPivotEndCallback" />
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                ID="fieldCategory">
                <CustomTotals>
                    <dx:PivotGridCustomTotal SummaryType="Average" />
                    <dx:PivotGridCustomTotal />
                    <dx:PivotGridCustomTotal SummaryType="Min" />
                    <dx:PivotGridCustomTotal SummaryType="Max" />
                </CustomTotals>
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="1" Caption="Shipped Year" ID="fieldYear">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="2" Caption="Shipped Quarter"
                ID="fieldQuarter" ValueFormat-FormatString="Qtr {0}" ValueFormat-FormatType="Numeric">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="3" Caption="Product Sales" ID="fieldSales">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="4" Caption="Product Name" ID="fieldProduct">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="1" Caption="Shipped Month"
                Visible="False" ID="fieldMonth">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateMonth" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldAvgSale" Area="DataArea" AreaIndex="1" Caption="Average Sale"
                SummaryType="Average" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldMinSale" Area="DataArea" AreaIndex="2" Caption="Min Sale"
                SummaryType="Min" Visible="False">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsPager RowsPerPage="20" />
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="ProductReports" />
</asp:Content>
