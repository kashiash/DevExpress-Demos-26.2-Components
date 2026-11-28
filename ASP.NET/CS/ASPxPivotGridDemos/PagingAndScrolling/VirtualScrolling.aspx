<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.HorzScrollBar" Codebehind="VirtualScrolling.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
        <dx:ASPxPivotGrid ID="pivotGrid" ClientInstanceName="pivotGrid" runat="server" DataSourceID="ProductReportsDataSource"
            Width="100%" Height="600px" ClientIDMode="AutoID" OptionsData-DataProcessingEngine="Optimized" >
            <Fields>
                <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                    ID="Category" >
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                 <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product Name" ID="Product" >
                     <DataBindingSerializable>
                         <dx:DataSourceColumnBinding ColumnName="ProductName" />
                     </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year" ID="fieldYear" >
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateYear" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField Area="ColumnArea" AreaIndex="3" Caption="Quarter" ID="Quarter" >
                    <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateQuarter" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField Area="ColumnArea" AreaIndex="1" Caption="Month" ID="Month" >
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateMonth" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField Area="ColumnArea" AreaIndex="2" Caption="Week of Month" ID="WeekOfMonth" >
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateWeekOfMonth" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Sales"
                    ID="Sales" >
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
            </Fields>
            <OptionsPager RowsPerPage="25" ColumnsPerPage="15" Visible="False" />
            <OptionsView VerticalScrollBarMode="Auto" ShowFilterHeaders="False" HorizontalScrollBarMode="Auto" VerticalScrollingMode="Virtual" HorizontalScrollingMode="Virtual" />
        </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" CommandText="SELECT s.CategoryName, s.ProductName, s.ProductSales, i.ShippedDate FROM Sales_By_Categories as s
        INNER JOIN Invoices as i ON s.ProductName = i.ProductName WHERE i.ShippedDate IS NOT NULL" />
</asp:Content>
