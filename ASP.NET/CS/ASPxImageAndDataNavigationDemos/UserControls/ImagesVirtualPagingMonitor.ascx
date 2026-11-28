<%@ Control Language="C#" %>
<script type="text/javascript">
    function ClearButton_Click() {
        DXImagesVirtualPagingContainer.Clear();
    }
</script>
<div class="ImagesVirtualPagingPanel" style="width:100%">
    <div id="ImagesVirtualPagingLog" class="Logger" style="width:100%"></div>
    <dx:ASPxButton runat="server" ID="ClearButton" AutoPostBack="false" Text="Clear" Theme="MaterialCompactOrange">
        <ClientSideEvents Click="ClearButton_Click" />
    </dx:ASPxButton>
</div>   
