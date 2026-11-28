<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CloudControl_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="ControlTopOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="FilterComboBox" SelectedIndex="0" runat="server" AutoPostBack="True"
                Width="200px" Caption="Filter">
                <Items>
                    <dx:ListEditItem Value="" Text="All" />
                    <dx:ListEditItem Value="c.Continent='North America'" Text="North America" />
                    <dx:ListEditItem Value="c.Continent='South America'" Text="South America" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="ValueFieldComboBox" SelectedIndex="0" runat="server" AutoPostBack="True"
                Width="200px" Caption="ValueField">
                <Items>
                    <dx:ListEditItem Text="Area" Value="Area" />
                    <dx:ListEditItem Text="Population" Value="Population" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCloudControl ID="CloudControl" runat="server" DataSourceID="CountriesDataSource"
        Width="100%" NavigateUrlField="Name" NavigateUrlFormatString="javascript:void('{0}')"
        TextField="Name" ValueField="Area" EnableViewState="False" OnItemDataBound="CloudControl_ItemDataBound">
    </dx:ASPxCloudControl>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.DataContext" />
</asp:Content>
