<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Timer_ClientSide" Codebehind="ClientSide.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .demo-button {
            width: 150px;
            height: 36px;
            font-size: 14px;
            margin: 16px auto 32px auto;
            display: table
        }
        .custom-container {
            display: table;
            height: 170px;
            margin: 0 auto
        }
        .custom-container > p {
            text-align: center;
        }
    </style>
    <%--start highlighted block--%>
    <script>
        var demoCounter;
        function demoGetTextElement(index) {
            return document.getElementById("demoInfo" + index);
        }
        function demoGetButtonElement() {
            return document.getElementById("demoButton");
        }
        function demoInit() {
            demoCounter = 15;
            demoGetButtonElement().disabled = true;
            demoGetTextElement(1).style.display = "block";
            demoGetTextElement(2).style.display = "none";
            demoUpdate();
        }
        function demoTick() {
            demoCounter -= 1;
            demoUpdate();
        }
        function demoUpdate() {
            if (demoCounter > 0)
                document.getElementById("demoCountdown").innerHTML = demoCounter;
            else {
                Timer1.SetEnabled(false);
                demoGetButtonElement().disabled = false;
                demoGetTextElement(1).style.display = "none";
                demoGetTextElement(2).style.display = "block";
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="horizontal-center-aligned custom-container">
        <p id="demoInfo1" style="display: none;">
            You have requested a file for downloading.
            <br />
            <br />
            Download ticket reserved. Your download will be ready in <span id="demoCountdown"
                style="font-weight: bold; color: #59A1E9;">&nbsp;</span> seconds.
        </p>
        <p id="demoInfo2" style="display: none;">
            Click the button to run again.
        </p>
        <input id="demoButton" class="demo-button" type="button" disabled="disabled" value="Download" onclick="Timer1.SetEnabled(true); demoInit()" />
        </div>
    <dx:ASPxTimer ID="ASPxTimer1" runat="server" Interval="1000" ClientInstanceName="Timer1">
        <ClientSideEvents Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init'); demoInit(); }"
            Tick="function(s, e) { DXEventMonitor.Trace(s, e, 'Tick'); demoTick(); }" />
    </dx:ASPxTimer>
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="Init Tick" EventLogWidth="690" />
</asp:Content>
