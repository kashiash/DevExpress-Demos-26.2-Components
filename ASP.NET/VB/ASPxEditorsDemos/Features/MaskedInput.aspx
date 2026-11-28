<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_MaskedInput" Codebehind="MaskedInput.aspx.vb" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        .line {
            margin: 0px;
        }
        .table {
            display: table;
            width: 100%;
        }
        .container {
            padding-bottom: 25px;
        }
        .editor {
            padding-bottom: 20px;
            max-width: 400px;
        }
        .containerSettings {
            max-width: 320px;
        }
        .customFont, .customFont input {
            font: 14px "Segoe UI", "Helvetica Neue", Helvetica, "Droid Sans", Tahoma, Geneva, sans-serif;
            color: #777 !important;
        }
        .optionText, .optionEditorOrBottom {
                line-height: 1;            
                padding-bottom: 6px;
            }            
        @media (min-width:750px) {
            .desktopCell {
                display: table-cell;
            }
            .container {
                padding-bottom: 20px;
            }
                .container > * {
                    vertical-align: top;
                }
            .editor {
                width: 300px;
                padding-right: 100px;
            }
            .line {
                display: none;
            }
        }
        @media(max-width:749px) {
            .optionText {
                padding-bottom: 2px;
            }
            .containerSettings {
                max-width: 400px;
            }
            .customFont {
                font-size: 12px;
            }
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function phone_InitAndKeyUp(s, e) {
            document.getElementById("phoneValue").innerHTML = s.GetValue();
        }
        function price_InitAndKeyUp(s, e) {
            document.getElementById("priceValue").innerHTML = s.GetValue();
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container table">
        <div class="editor desktopCell">
            <dx:ASPxTextBox ID="txtZip" runat="server" Width="100%" Caption="Zip Code">
                <CaptionCellStyle Width="100px" />
                <MaskSettings Mask="00000" ErrorText="Please input missing digits" />
                <ValidationSettings Display="Dynamic" ErrorTextPosition="Bottom" />
            </dx:ASPxTextBox>
        </div>
        <div class="desktopCell">
            <div class="optionText customFont">
                Mask = 00000
            </div>
            <div class="optionEditorOrBottom customFont">
                ErrorText = &quot;Please input missing digits&quot; 
            </div>
            <div class="optionEditorOrBottom containerSettings">
                <dx:ASPxComboBox ID="cmbPromtChar" Height="20px" runat="server" HorizontalAlign="Right" AutoPostBack="true" Width="100%" CssClass="customFont" Caption="PromptChar =" 
                    SelectedIndex="0">
                    <CaptionSettings ShowColon="false" />
                    <CaptionCellStyle CssClass="customFont" Width="100px"/>                    
                    <ItemStyle CssClass="customFont" HorizontalAlign="Right" />
                    <Items>
                        <dx:ListEditItem Value="_" />
                        <dx:ListEditItem Value="#" />
                    </Items>
                </dx:ASPxComboBox>
            </div>
            <hr class="line containerSettings" />
        </div>
    </div>
    <div class="container table">
        <div class="editor desktopCell">
            <dx:ASPxTextBox ID="txtPhone" runat="server" Width="100%" ClientInstanceName="clTxtPhone" Caption="Phone Number">
                <CaptionCellStyle Width="100px" />
                <MaskSettings Mask="+1 (999) 000-0000" IncludeLiterals="None" ErrorText="Please input missing digits" />
                <ValidationSettings Display="Dynamic" ErrorTextPosition="Bottom" />
                <ClientSideEvents Init="phone_InitAndKeyUp" KeyUp="phone_InitAndKeyUp" />
            </dx:ASPxTextBox>
        </div>
        <div class="desktopCell">
            <div class="optionText customFont">
                Mask = +1 (999) 000-0000
            </div>
            <div class="optionText customFont">
                IncludeLiterals = None
            </div>
            <div class="optionEditorOrBottom customFont">
                Value = <span id="phoneValue"></span>
            </div>
        </div>
        <hr class="line containerSettings" />
    </div>
    <div class="container table">
        <div class="editor desktopCell">
            <dx:ASPxTextBox ID="txtPrice" runat="server" Width="100%" Caption="Price">
                <CaptionCellStyle Width="100px" />
                <MaskSettings Mask="$<0..99999g>.<00..99>" IncludeLiterals="DecimalSymbol" />
                <ValidationSettings ErrorDisplayMode="ImageWithTooltip" Display="Dynamic" ErrorTextPosition="Bottom" />
                <ClientSideEvents Init="price_InitAndKeyUp" KeyUp="price_InitAndKeyUp" />
            </dx:ASPxTextBox>
        </div>
        <div class="desktopCell">
            <div class="optionText customFont">
                Mask = $&lt;0..99999g&gt;.&lt;00..99&gt;
            </div>
            <div class="optionText customFont">
                IncludeLiterals = DecimalSymbol
            </div>
            <div class="optionEditorOrBottom customFont">
                Value = <span id="priceValue"></span>
            </div>
        </div>
        <hr class="line containerSettings" />
    </div>
    <div class="container table">
        <div class="editor desktopCell">
            <dx:ASPxDateEdit ID="dateEdit" runat="server" Width="100%" EditFormat="Custom" UseMaskBehavior="true" Caption="Date">
                <CaptionCellStyle Width="100px" />
                <CalendarProperties>
                    <FastNavProperties DisplayMode="Inline" />
                </CalendarProperties>
            </dx:ASPxDateEdit>
        </div>
        <div class="desktopCell">
            <div class="optionEditorOrBottom customFont">
                UseMaskBehavior = True
            </div>
            <div class="optionEditorOrBottom containerSettings">
                <dx:ASPxComboBox ID="cmbDateType" runat="server" Width="100%" CssClass="customFont" AutoPostBack="true"
                    SelectedIndex="0" Caption="EditFormatString =">                    
                    <CaptionSettings ShowColon="false" />
                    <CaptionCellStyle CssClass="customFont" Width="100px"/>                    
                    <ItemStyle CssClass="customFont" HorizontalAlign="Right" />
                    <Items>
                        <dx:ListEditItem Value="MMMM dd, yyyy" />
                        <dx:ListEditItem Value="MM/dd/yyyy hh:mm tt" />
                    </Items>
                </dx:ASPxComboBox>
            </div>
        </div>
        <hr class="line containerSettings" />
    </div>
    <div class="container table">
        <div class="editor desktopCell">
            <dx:ASPxTextBox ID="txtPromoCode" runat="server" Width="100%" Caption="Promo Code">
                <CaptionCellStyle Width="100px" />
                <MaskSettings ShowHints="true" Mask="<HOME|*BUSINESS>->aaaa-aaaa" />
                <ValidationSettings Display="Dynamic" ErrorTextPosition="Bottom" />
            </dx:ASPxTextBox>
        </div>
        <div class="desktopCell">
            <div class="optionText customFont">
                Mask = &lt;HOME|*BUSINESS&gt;-&gt;aaaa-aaaa
            </div>
            <div class="optionEditorOrBottom customFont">
                ShowHints = True
            </div>
        </div>
        <hr class="line containerSettings" />
    </div>
</asp:Content>