<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_ClearButton" Codebehind="ClearButton.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .container {
            display: table;
        }
            .container > * {
                display: table-cell;
            }
        .value {
            width: 90px;
            padding-left: 20px;
            vertical-align: middle;
        }
    </style>
    <script type="text/javascript">
        function displayComboBoxValue() {
            var value = ComboBox.GetValue();
            ValueLabel.SetText('Value = ' + (value === null ? 'null' : value));
        }
        function onInit() {
            ComboBox.SetFocus();
            displayComboBoxValue();
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div >
            <dx:ASPxComboBox ID="ComboBox" ClientInstanceName="ComboBox" DataSourceID="ProgLanguageDataSource" NullText="Language" NullTextDisplayMode="UnfocusedAndFocused" Width="180"
                TextField="Name" ValueField="ID" runat="server">
                <ClearButton DisplayMode="Always"></ClearButton>
                <ClientSideEvents Init="onInit" ValueChanged="displayComboBoxValue" />
            </dx:ASPxComboBox>
        </div>
        <div class="value">
            <dx:ASPxLabel ID="ValueLabel" ClientInstanceName="ValueLabel" runat="server"></dx:ASPxLabel>
        </div>
    </div>
    <asp:XmlDataSource ID="ProgLanguageDataSource" runat="server" DataFile="~/App_Data/ProgLanguages.xml" />
</asp:Content>
