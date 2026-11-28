<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Shared_IFrameViewer" Codebehind="IFrameViewer.ascx.cs" %>
<div class="demo-device-container <%# GetDeviceOrientationSelector() %>">
    <div class="demo-device-orientation-selector">
        <div>
            <button type="button" class="btn btn-outline-primary vertical <%# GetButtonOrientationSelector(Orientation.Vertical) %>" onclick="dxbsDemo.iFrameViewer.changeOrientation(this, false)">
                <span class="fa fa-mobile-alt"></span>
            </button>
            <button type="button" class="btn btn-outline-primary horizontal <%# GetButtonOrientationSelector(Orientation.Horizontal) %>" onclick="dxbsDemo.iFrameViewer.changeOrientation(this, true)">
                <span class="fa fa-mobile-alt"></span>
            </button>
        </div>
    </div>
    <div class="demo-device bg-secondary border border-secondary qrcode-container">
        <div class="demo-display border border-secondary">
            <iframe class="demo-frame loading" data-src='<%= IFrameSrc %>'></iframe>
            <div class="demo-load-panel">
                <span class="fa fa-sync"></span>
            </div>
            <script>
                ASPxClientControl.GetControlCollection()
                    .ControlsInitialized.AddHandler(function() {
                        var src = '<%= IFrameSrc %>';
                        var iframeEl = document.querySelector("[data-src='" + src + "']");
                        ASPxClientUtils.AttachEventToElement(iframeEl, "load", dxbsDemo.iFrameViewer.onLoad);
                        iframeEl.src = src;
                    });
            </script>
        </div>
        <a id="QrcodeLink" runat="server" href="#" target="_blank" class="qrcode-link">
            <div class="bg-white rounded-circle qrcode-image-container">
                <img runat="server" src="~/Content/qrcode-scan.svg" alt="Show QRCode" data-toggle="show-qrcode" />
            </div>
            <div class="popover bs-popover-bottom qrcode-popover bg-white" >
                <div class="arrow"></div>
                <div class="popover-body">
                    <img id="QrcodeImg" runat="server" src="" alt="QRCode" class="qrcode" />
                    <span>Please click here to open the demonstration page in the fullscreen mode</span>
                </div>
            </div>
            
        </a>
    </div>
</div>
