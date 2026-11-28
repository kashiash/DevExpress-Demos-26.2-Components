<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Columns_ColumnResizing" Codebehind="ColumnResizing.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlResizingMode" AutoPostBack="true" SelectedIndex="1" Caption="Column resizing mode">
                <Items>
                    <dx:ListEditItem Value="Disabled" />
                    <dx:ListEditItem Value="NextColumn" />
                    <dx:ListEditItem Value="Control" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlResizingVisualization" AutoPostBack="true" SelectedIndex="0" Caption="Resizing visualization">
                <Items>
                    <dx:ListEditItem Value="Live" />
                    <dx:ListEditItem Value="Postponed" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID" Width="600">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" Width="100" />
            <dx:GridViewDataColumn FieldName="CompanyName" Width="200" />
            <dx:GridViewDataColumn FieldName="City" Width="100" />
            <dx:GridViewDataColumn FieldName="Region" Width="70" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <SettingsBehavior AllowEllipsisInText="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
