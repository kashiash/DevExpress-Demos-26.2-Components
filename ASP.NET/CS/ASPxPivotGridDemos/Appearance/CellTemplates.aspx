<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_CellTemplate" Codebehind="CellTemplates.aspx.cs" %>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="ProductReportsDataSource"
        ClientInstanceName="pivotGrid" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" ID="fieldProductSales">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldPercents" Area="DataArea" AreaIndex="1" Caption="Percents">
                <DataBindingSerializable>
                    <dx:PercentOfTotalBinding PartitioningCriteria="RowAndColumnParentValues">
                        <SourceSerializable>
                            <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                        </SourceSerializable>
                    </dx:PercentOfTotalBinding>
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsCustomization AllowDrag="False" />
        <OptionsView ShowFilterHeaders="False" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="ProductReports" />
</asp:Content>
