<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script>
        window.addEventListener('load', function() {
            window.setTimeout(function() {
                Hint.Show();
            }, 400);
        });
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="OverviewDemoContentHolder" runat="Server">
    <dx:ASPxHint ID="Hint" ClientInstanceName="Hint" runat="server" TargetSelector=".hintArea" Content="Hint control" />
    <div class="hintArea" style="display: table; margin: 0 auto">Move the mouse here to invoke a hint</div>
</asp:Content>
