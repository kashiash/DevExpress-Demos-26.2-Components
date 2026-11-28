<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_ShowHeaders" Codebehind="ShowHeaders.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowFilterHeaders" runat="server" AutoPostBack="true" Text="Show Filter Headers" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowDataHeaders" runat="server" AutoPostBack="true" Text="Show Data Headers" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowColumnHeaders" runat="server" AutoPostBack="true" Text="Show Column Headers" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowRowHeaders" runat="server" AutoPostBack="true" Text="Show Row Headers" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server"
        CssClass="dxpgControl" DataSourceID="CustomerReportsDataSource"
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%" Height="116px">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Customer" ID="fieldCompanyName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CompanyName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year" ID="fieldOrderDate1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Amount" ID="fieldProductAmount">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Products" ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource ID="CustomerReportsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>
