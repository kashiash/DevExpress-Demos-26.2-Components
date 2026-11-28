<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_DataHeadersDisplayMode" Codebehind="DataHeadersDisplayMode.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlDataHeadersStyle" Caption="Data Headers Display Mode" runat="server" AutoPostBack="True" Width="100px"
                SelectedIndex="1">
                <Items>
                    <dx:ListEditItem Text="Default" Value="0" />
                    <dx:ListEditItem Text="Popup" Value="1" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxSpinEdit ID="seDataHeadersLimit" runat="server" AutoPostBack="True" Caption="Data Headers Popup Min Count"
                Number="3" MaxValue="10" Width="100px" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" DataSourceID="CustomerReportsDataSource"
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%" Height="116px">
        <Fields>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year"
                ID="fieldOrderDate1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Amount"
                ID="fieldProductAmount3">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Products"
                ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="1" Caption="Product Amount (Min)" SummaryType="Min"
                ID="fieldProductAmount">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="2" Caption="Product Amount (Average)" SummaryType="Average" 
                ID="fieldProductAmount4">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="3" Caption="Product Amount (Count)" SummaryType="Count"
                ID="fieldProductAmount1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource ID="CustomerReportsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>
