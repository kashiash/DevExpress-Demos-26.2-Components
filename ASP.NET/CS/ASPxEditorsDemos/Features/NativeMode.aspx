<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_NativeMode" Codebehind="NativeMode.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        #NativeContainer textarea,
        #NativeContainer select,
        #NativeContainer input {
            font-family: Tahoma !important;
            font-size: 9pt !important;
        }
        .container {
            display: table;
            width: 100%;
            padding-bottom: 5px;
        }
        .align {
            float: right;
        }
        .container > * {
            display: table-cell;
            vertical-align: top;
        }
        .editor {
            width: 170px;
            padding-right: 20px;
        }
        .dxTheme-Office365Dark .editor {
            color-scheme: dark;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div style="width: 300px">
        <div class="container">
            <div class="editor">
                <dx:ASPxTextBox ID="TextBox" SkinID="None" runat="server" Native="True" Width="166"
                    Text="TextBox">
                    <ClientSideEvents TextChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'TextChanged') }"></ClientSideEvents>
                </dx:ASPxTextBox>
            </div>
            <div>
                <dx:ASPxLabel ID="lblTextBox" runat="server" Text="ASPxTextBox" />
            </div>
        </div>
        <div class="container" style="padding-bottom: 1px">
            <div class="editor">
                <dx:ASPxMemo ID="Memo" SkinID="None" runat="server" Native="True" Text="Memo" Height="70px"
                    Width="164">
                    <ClientSideEvents TextChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'TextChanged') }"></ClientSideEvents>
                </dx:ASPxMemo>
            </div>
            <div>
                <dx:ASPxLabel ID="lblMemo" runat="server" Text="ASPxMemo" />
            </div>
        </div>
        <div class="container" style="padding-bottom: 4px">
            <div class="editor">
                <dx:ASPxListBox ID="ListBox" SkinID="None" runat="server" Native="True" Height="70px"
                    Width="170">
                    <Items>
                        <dx:ListEditItem Text="Item 1" Value="Item1" />
                        <dx:ListEditItem Text="Item 2" Value="Item2" />
                        <dx:ListEditItem Text="Item 3" Value="Item3" />
                        <dx:ListEditItem Text="Item 4" Value="Item4" />
                        <dx:ListEditItem Text="Item 5" Value="Item5" />
                        <dx:ListEditItem Text="Item 6" Value="Item6" />
                        <dx:ListEditItem Text="Item 7" Value="Item7" />
                        <dx:ListEditItem Text="Item 8" Value="Item8" />
                        <dx:ListEditItem Text="Item 9" Value="Item9" />
                    </Items>
                    <ClientSideEvents SelectedIndexChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'SelectedIndexChanged') }"></ClientSideEvents>
                </dx:ASPxListBox>
            </div>
            <div>
                <dx:ASPxLabel ID="lblListBox" runat="server" Text="ASPxListBox" />
            </div>
        </div>
        <div class="container">
            <div class="editor">
                <dx:ASPxComboBox ID="ComboBox" SkinID="None" runat="server" Native="True" Width="170"
                    SelectedIndex="0">
                    <Items>
                        <dx:ListEditItem Text="Item 1" Value="Item1" />
                        <dx:ListEditItem Text="Item 2" Value="Item2" />
                        <dx:ListEditItem Text="Item 3" Value="Item3" />
                        <dx:ListEditItem Text="Item 4" Value="Item4" />
                        <dx:ListEditItem Text="Item 5" Value="Item5" />
                        <dx:ListEditItem Text="Item 6" Value="Item6" />
                        <dx:ListEditItem Text="Item 7" Value="Item7" />
                        <dx:ListEditItem Text="Item 8" Value="Item8" />
                        <dx:ListEditItem Text="Item 9" Value="Item9" />
                    </Items>
                    <ClientSideEvents SelectedIndexChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'SelectedIndexChanged') }"></ClientSideEvents>
                </dx:ASPxComboBox>
            </div>
            <div>
                <dx:ASPxLabel ID="lblComboBox" runat="server" Text="ASPxComboBox" />
            </div>
        </div>
        <div class="container">
            <div class="editor">
                <dx:ASPxButton ID="Button" SkinID="None" runat="server" AutoPostBack="False" Native="True" HorizontalAlign="Right"
                    Text="Click here" CssClass="align">
                    <ClientSideEvents Click="function(s, e) { DXEventMonitor.Trace(s, e, 'Click') }"></ClientSideEvents>
                </dx:ASPxButton>
            </div>
            <div>
                <dx:ASPxLabel ID="lblButton" runat="server" Text="ASPxButton" />
            </div>
        </div>
    </div>
    <br />
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="TextChanged SelectedIndexChanged Click" EventLogWidth="275" />
</asp:Content>
