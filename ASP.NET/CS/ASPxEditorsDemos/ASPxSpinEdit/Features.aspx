<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxSpinEdit_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">        
        .containerSettings {
            max-width: 400px;
            display: table;
            width: 100%;
            margin-top:12px;
        }
        .cell {
            display:table-cell;
            vertical-align: middle;
            color: black;
        }        
        .description {
            line-height: 22px;
            padding-top: 12px;
        }
        .container {
            display: table;
            width: 100%;
            padding-bottom: 24px;
        }
        .editor {
            padding-bottom: 20px;
            max-width: 400px;
        }
        @media (min-width:550px) {
            .containerSettings {
                max-width: 240px;                
            }
            .container {
                padding-bottom: 30px;
            }
            .container > div {
                display: table-cell;
            }
            .editor {
                padding-right: 40px;
                width: 230px;
            }
            .content {
                vertical-align: top;
            }
        }
        .dxTheme-Office365Dark .cell {
            color: white;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit1" runat="server" Number="1" Width="100%">
                <SpinButtons ShowIncrementButtons="False" ShowLargeIncrementButtons="True" />
            </dx:ASPxSpinEdit>
        </div>
        <div class="content">
            <div>
                ShowIncrementButtons = False
                <br />
                ShowLargeIncrementButtons = True
            </div>
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit2" runat="server" Number="10" NumberType="Integer" Width="100%"
                Increment="2" HorizontalAlign="Right">
                <Paddings PaddingRight="5px" />
                <SpinButtons Position="Left" ShowLargeIncrementButtons="True" />
            </dx:ASPxSpinEdit>
        </div>
        <div class="content">
            <div>
                NumberType = Integer
                <br />
                Increment = 2
                <br />
                LargeIncrement = 10
            </div>
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit3" runat="server" Number="13" NumberType="Integer"
                MinValue="10" MaxValue="16" Width="100%" />
        </div>
        <div class="content">
            <div>
                NumberType = Integer
                <br />
                MinValue = 10
                <br />
                MaxValue = 16
            </div>
        </div>
    </div>
    <div class="container">
        <div class="editor">
            <dx:ASPxSpinEdit ID="ASPxSpinEdit4" runat="server" Number="55.12" DecimalPlaces="2" DisplayFormatString="{0:C}"
                Width="100%" />
        </div>
        <div class="content">
            <div>
                DecimalPlaces = 2
                <br />
                DisplayFormatString = {0:C}            
                <div class="containerSettings">
                    <div class="cell">
                        Page UI Culture:
                    </div>
                    <div style="text-align: right; text-align: -webkit-right; display: table-cell">
                        <dx:ASPxComboBox ID="cmbCultureSelector" runat="server" SelectedIndex="0" Width="130px">
                            <Items>
                                <dx:ListEditItem Value="en-US" Text="English (USA)" />
                                <dx:ListEditItem Value="it-IT" Text="Italian" />
                            </Items>
                            <ClientSideEvents SelectedIndexChanged="function(s, e) { document.location.href = '?cult=' + s.GetSelectedItem().value; }" />
                        </dx:ASPxComboBox>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
