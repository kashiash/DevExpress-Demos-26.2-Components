<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxComboBox_ItemAppearanceCustomization" Codebehind="ItemAppearanceCustomization.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .phone {
            color: #9C0006;
            font-style: italic;
        }
        .owner {
            color: #006100;
            background-color: #C6EFCE;
            font-weight: bold;
        }
        .dxTheme-Office365Dark .phone {
            color: #e92a31;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="padding-bottom:16px;">Open the combo box's dropdown window to see how the appearance of items is customized. Hover an item to see a custom tooltip.
    </div>
    <dx:ASPxComboBox ID="customersComboBox" Width="285" ClientInstanceName="ClientCustomersComboBox" runat="server" DataSourceID="CustomersDataSource" ValueField="CustomerID"
        ValueType="System.String" TextFormatString="{0}" EnableCallbackMode="true" CallbackPageSize="30" SelectedIndex="0"
        OnItemTextCellPrepared="customersComboBox_ItemTextCellPrepared" OnItemRowPrepared="customersComboBox_ItemRowPrepared">
        <Columns>
            <dx:ListBoxColumn FieldName="ContactName" Width="160" />
            <dx:ListBoxColumn FieldName="CompanyName" Width="220" />
            <dx:ListBoxColumn FieldName="Phone" />
        </Columns>
    </dx:ASPxComboBox>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" OrderBy="it.ContactName, it.CompanyName" />
</asp:Content>
