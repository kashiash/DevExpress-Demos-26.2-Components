<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxTrackBar_Items" Codebehind="Items.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>        
        .dxeTrackBar_Material {
            width:calc(100% - 32px) !important;
        }
        .noPaddings {
            padding-left:0 !important;
            padding-right:0 !important;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnPositionChanged(s, e) {
            updateItems(s);
        }
        function OnInit(s, e) {
            updateItems(s);
        }
        function updateItems(trackBar) {
            var trackBarPosition = trackBar.GetPosition();
            var itemContainer = document.getElementById('itemContainer');
            var itemCount = trackBar.GetItemCount();
            for (var i = 0; i < itemCount; i++) {
                var itemElement = ASPxClientUtils.GetChildByTagName(itemContainer, "DIV", i);
                itemElement.style.display = i == trackBarPosition ? "" : "none";
            }
            trackBar.AdjustControl();
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server"> 
    <div class="horizontal-center-aligned" style="max-width: 480px; " id="itemContainer">
        <asp:Repeater runat="server" DataSourceID="TimeLapse">
            <ItemTemplate>
                <div style="display: none">
                    <dx:ASPxImage runat="server" Width="100%" Height="270" ImageUrl='<%#GetImageUrl(Eval("DayNum")) %>' />
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <br /><br /><br />
    <dx:ASPxTrackBar ID="ASPxTrackBar" runat="server" DataSourceID="TimeLapse" TextField="Text"
        ToolTipField="ToolTip" ValueField="DayNum" ValueType="System.Int32" 
        ScalePosition="Both" Position="0" CssClass="horizontal-center-aligned noPaddings" Width="100%">
        <ClientSideEvents PositionChanged="OnPositionChanged" Init="OnInit" />
    </dx:ASPxTrackBar>
    </div>
    
    <asp:XmlDataSource ID="TimeLapse" DataFile="~/App_Data/TimeLapse.xml" XPath="//Day" runat="server" />
</asp:Content>
