<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_OLAP" AspCompat="true" Codebehind="Browser.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" CustomizationFieldsLeft="600" CustomizationFieldsTop="400"
        ClientInstanceName="pivotGrid" CssClass="dxpgControl" Width="100%" OptionsCustomization-CustomizationFormStyle="Excel2007"
        OLAPConnectionString="<%$ ConnectionStrings:NorthwindCubeFileConnection %>" >
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name" ID="field0" SortMode="None" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Categories].[Category Name].[Category Name]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField AreaIndex="0" Caption="City" ID="field1" SortMode="None">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Customers].[City].[City]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Country" ID="field2" SortMode="None" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Customers].[Country].[Country]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Products" ID="field3" SortMode="None" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Products].[Products].[Products]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Quantity" ID="field4" CellFormat-FormatString="#.##" 
                CellFormat-FormatType="Custom" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Quantity]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="1" Caption="Discount" ID="field5" CellFormat-FormatString="{0:f2}%"
                CellFormat-FormatType="Custom" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Discount]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
</asp:Content>
