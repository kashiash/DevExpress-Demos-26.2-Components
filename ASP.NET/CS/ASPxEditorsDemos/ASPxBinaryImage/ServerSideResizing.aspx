<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.ServerSideResizing" Codebehind="ServerSideResizing.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link rel="stylesheet" type="text/css" href="Css/ServerSideResizing.css">
    <script type="text/javascript">
        function onComboBoxSelectedItemChanged() {
            CallbackPanel.PerformCallback();
        }
        function onBinaryImageInit() {
            var src = CallbackPanel.GetMainElement().querySelector("img").src;
            var xhr = new XMLHttpRequest();
            xhr.open('HEAD', src, true);
            xhr.onreadystatechange = function() {
                if(xhr.status == 200) {
                    var sizeKb = (xhr.getResponseHeader('Content-Length') /1024).toFixed(1);
                    document.getElementById("fileSize").innerHTML = sizeKb;
                    document.getElementById("imageSizes").innerHTML = ComboBoxSize.GetText();
                }
            }
            xhr.send(null);
        }
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCallbackPanel ID="CallbackPanel" ClientInstanceName="CallbackPanel" runat="server" CssClass="cbpClass">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxBinaryImage ID="BinaryImage" runat="server" CssClass="biClass" EnableServerResize="True" ShowLoadingImage="True">
                    <ClientSideEvents Init="onBinaryImageInit" />
                </dx:ASPxBinaryImage>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <p>The original image file size is <b>328KB</b> (1200 x 900 px), the resized image file size is <b id="fileSize"></b><b>KB</b> for (<span id="imageSizes"></span>).</p>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ComboBoxImageSizeMode" ClientInstanceName="ComboBoxImageSizeMode" runat="server" ValueType="System.Int32" Width="150" 
                SelectedIndex="0" Caption="ImageSizeMode">
                <ClientSideEvents SelectedIndexChanged="onComboBoxSelectedItemChanged" />
                <Items>
                    <dx:ListEditItem Text="ActualSizeOrFit" Value="0" />
                    <dx:ListEditItem Text="FitProportional" Value="1" />
                    <dx:ListEditItem Text="FillAndCrop" Value="2" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="ComboBoxSize" ClientInstanceName="ComboBoxSize" runat="server" ValueType="System.String" Width="150" SelectedIndex="0" Caption="Size">
                <ClientSideEvents SelectedIndexChanged="onComboBoxSelectedItemChanged" />
                <Items>
                    <dx:ListEditItem Text="640 x 480 px" Value="640x480" />
                    <dx:ListEditItem Text="400 x 400 px" Value="400x400" />
                    <dx:ListEditItem Text="Width = 300 px" Value="300x0" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
