<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_EnableOnClient" Codebehind="EnableOnClient.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .container {
            display: table;            
            padding-bottom: 5px;            
        }
            .container > * {
                display: table-cell;
                vertical-align: top;
            }
        .caption {
            vertical-align:middle;
            width: 100px;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnTechnologyChanged(control) {
            cbProduct.SetSelectedIndex(0);
            cbVersion.SetSelectedIndex(0);
            CheckControlsEnabled();
            if (control.GetValue() != "")
                cbProduct.PerformCallback(control.GetText());
        }
        function OnProductComboBoxEndCallback(control) {
            control.SetFocus();
        }
        function OnProductChanged(control) {
            cbVersion.SetSelectedIndex(0);
            CheckControlsEnabled();
            if (control.GetValue() != "")
                window.setTimeout(function () {
                    cbVersion.SetFocus();
                }, 100);
        }
        function CheckControlsEnabled() {
            cbProduct.SetEnabled(cbTechnology.GetSelectedIndex() > 0);
            cbVersion.SetEnabled(cbProduct.GetSelectedIndex() > 0);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div class="caption">
            <dx:ASPxLabel ID="lblTechnology" runat="server" Text="Technology:" AssociatedControlID="cbTechnology" />
        </div>
        <div>
            <dx:ASPxComboBox ID="cbTechnology" ClientInstanceName="cbTechnology" runat="server"
                Width="200px" TextField="Name" DropDownStyle="DropDownList" IncrementalFilteringMode="StartsWith"
                SelectedIndex="0" DataSourceID="xmlTechnology" OnDataBound="cbTechnology_DataBound">
                <ClientSideEvents SelectedIndexChanged="OnTechnologyChanged" />
            </dx:ASPxComboBox>
        </div>
    </div>
    <div class="container">
        <div class="caption">
            <dx:ASPxLabel ID="lblProduct" runat="server" Text="Product:" AssociatedControlID="cbProduct" />
        </div>
        <div>
            <dx:ASPxComboBox ID="cbProduct" ClientInstanceName="cbProduct" runat="server" Width="200px"
                TextField="Name" DropDownStyle="DropDownList" IncrementalFilteringMode="StartsWith"
                SelectedIndex="0" DataSourceID="xmlProduct" OnDataBound="cbProduct_DataBound"
                OnCallback="cbProduct_Callback">
                <ClientSideEvents SelectedIndexChanged="OnProductChanged" EndCallback="OnProductComboBoxEndCallback" />
            </dx:ASPxComboBox>
        </div>
    </div>
    <div class="container">
        <div class="caption">
            <dx:ASPxLabel ID="lblVersion" runat="server" Text="Version:" AssociatedControlID="cbVersion" />
        </div>
        <div>
            <dx:ASPxComboBox ID="cbVersion" ClientInstanceName="cbVersion" runat="server" Width="200px"
                DropDownStyle="DropDownList" IncrementalFilteringMode="StartsWith" SelectedIndex="0">
                <Items>
                    <dx:ListEditItem Text="(none)" Value="none" />
                    <dx:ListEditItem Text="v2016 vol2.0" Value="v16.2" />
                    <dx:ListEditItem Text="v2017 vol1.0" Value="v17.1" />
                    <dx:ListEditItem Text="v2017 vol2.0" Value="v17.2" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
    <asp:XmlDataSource ID="xmlTechnology" runat="server" DataFile="~/App_Data/Products.xml"
        XPath="//Technology" />
    <asp:XmlDataSource ID="xmlProduct" runat="server" DataFile="~/App_Data/Products.xml" />
</asp:Content>
