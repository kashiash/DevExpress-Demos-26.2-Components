<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TopValuesDemo" Codebehind="TopValues.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlTopCount" runat="server" AutoPostBack="true" Width="60px" Caption="Show Top" />
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlField" runat="server" AutoPostBack="true" Width="140" SelectedIndex="0" Caption="Values for the Field" >
                <Items>
                    <dx:ListEditItem Text="Sales Person" Value="0" />
                    <dx:ListEditItem Text="Order Id" Value="1" />
                    <dx:ListEditItem Text="Category Name" Value="2" />
                    <dx:ListEditItem Text="Product Name" Value="3" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowOthers" runat="server" AutoPostBack="true" Text="Show 'Others'" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="SalesPersonsDataSource" OptionsData-DataProcessingEngine="Optimized" 
        OptionsFilter-FilterPanelMode="Filter" Width="800px" >
        <Fields>
          <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Sales Person"
                ID="fieldSalesPerson" SortOrder="Descending">
                <SortBySummaryInfo FieldName="fieldOrderAmount" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Sales_Person" />
                </DataBindingSerializable>
            </dx:PivotGridField>
           <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Order Amount"
                ID="fieldOrderAmount" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Order Id"
                ID="fieldOrderID" SortOrder="Descending" Visible="False" SortBySummaryInfo-FieldName="fieldOrderAmount" >
                <SortBySummaryInfo FieldName="fieldOrderAmount" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderID" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                ID="fieldCategoryName" SortOrder="Descending" Visible="False" SortBySummaryInfo-FieldName="fieldOrderAmount">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Product Name"
                ID="fieldProductName" SortOrder="Descending" Visible="False" SortBySummaryInfo-FieldName="fieldOrderAmount">
                <SortBySummaryInfo FieldName="fieldOrderAmount" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView ShowFilterHeaders="False" HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
