<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.Features_Caption" Codebehind="Caption.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <script>
        function setCaption(s, e) {
            textBox.SetCaption(s.GetText());
        }
    </script>
    <style type="text/css">
        .container {
            display: table;
            width: 100%;
            padding-bottom: 24px;
        }
        .editor {
            max-width: 350px;
            padding-bottom: 20px;
        }
        .captionTextBox {
            max-width: 350px;
        }
        .content {
            line-height:22px;
        }
        @media (min-width:800px) {
            .container {
                padding-bottom: 30px;
            }
            .container > div {
                display: table-cell;
            }
            .editor {
                padding-right: 100px;
                width: 300px;
            }
            .content {
                vertical-align: top;
            }
            .captionTextBox {
                width: 170px !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div class="editor" style="padding-top:36px">
            <dx:ASPxTextBox runat="server" ID="textBox" ClientInstanceName="textBox" Caption="Text Box" Text="Text" Width="100%">
            </dx:ASPxTextBox>
        </div>
        <div class="content">
            <div style="padding-bottom:13px">Set caption on the client side:</div>            
            <dx:ASPxTextBox runat="server" ID="textBoxCaption" Text="Text Box" MaxLength="30"
                CssClass="captionTextBox" Width="100%">
                <CaptionSettings ShowColon="false" />
                <ClientSideEvents Init="setCaption" UserInput="setCaption" />
            </dx:ASPxTextBox>
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxComboBox ID="comboBox" ClientInstanceName="comboBox" runat="server" Caption="Combo Box" SelectedIndex="0" CaptionSettings-Position="Top"
                DropDownStyle="DropDown" Width="100%">
                <Items>
                    <dx:ListEditItem Text="Item 1" Value="1" />
                    <dx:ListEditItem Text="Item 2" Value="2" />
                    <dx:ListEditItem Text="Item 3" Value="3" />
                </Items>
                <ValidationSettings RequiredField-IsRequired="true" Display="Dynamic" ErrorTextPosition="Bottom" />
            </dx:ASPxComboBox>
        </div>
        <div class="content">
            CaptionSettings.RequiredMarkDisplayMode = "Auto"<br />
            CaptionSettings.RequiredMark = "*"<br />
            CaptionSettings.Position = "Top"<br />
            ValidationSettings.RequiredField.IsRequired = "true"<br />
            ValidationSettings.Display = "Dynamic"<br />
            ValidationSettings.ErrorTextPosition = "Bottom"
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxMemo ID="memo" ClientInstanceName="memo" runat="server" Height="71px" Width="100%" Caption="Memo" Text="Text">
                <CaptionSettings Position="Top" RequiredMarkDisplayMode="Optional" OptionalMark=" (optional)" />
            </dx:ASPxMemo>
        </div>
        <div class="content">
            CaptionSettings.Position = "Top"<br />
            CaptionSettings.RequiredMarkDisplayMode = "Optional"<br />
            CaptionSettings.OptionalMark = " (optional)"
        </div>
    </div>
    <div class="container" style="padding-bottom: 0">
        <div class="editor">
            <dx:ASPxRadioButtonList ID="radioButtonList" ClientInstanceName="radioButtonList" runat="server" Caption="Radio Button List"
                CaptionSettings-VerticalAlign="Middle" Width="100%">
                <Items>
                    <dx:ListEditItem Text="Item 1" Value="1" />
                    <dx:ListEditItem Text="Item 2" Value="2" />
                </Items>
            </dx:ASPxRadioButtonList>
        </div>
        <div class="content">
            CaptionSettings.VerticalAlign = "Middle"
        </div>
    </div>
</asp:Content>
