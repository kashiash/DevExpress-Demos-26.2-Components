<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxComboBox_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .dxICheckBox_CustomImage {
            margin: 1px;
        }
        .dxICBFocused_CustomImage {
            margin: 0px;
            border: 1px dotted Orange;
        }
        .container 
        {
            float: left;
        }
        .firstContainer
        {
            padding-right: 50px;
        }
        .containerRow {
            display: table;
            width: 100%;
            padding-bottom: 24px;
            max-width: 380px;
        }
        .actionButton
        {
            text-align: center;
        }
        .editor
        {
            min-width: 55px;
            width: 55px;
        }
        @media (min-width: 550px) {
            .containerRow
            {
                padding-bottom: 30px;
            }
            .containerRow > div
            {
                display: table-cell;
            }
            .editor
            {
                padding-right: 30px;
                text-align: center;
                vertical-align: middle;
            }
            .actionButton
            {
                text-align: left;
            }
        }
    </style>
    <script type="text/javascript">
        function updateCheckBoxState(s, e) {
            var checkState = s.GetCheckState();
            var checked = s.GetChecked();
            var checkBoxIDParts = s.name.split("_");
            var checkBoxID = checkBoxIDParts[checkBoxIDParts.length - 1];
            var checkedStateSpan = document.getElementById(checkBoxID + "CheckState");
            var checkedSpan =  document.getElementById(checkBoxID + "Checked");
            checkedStateSpan.innerHTML = "CheckState = " + checkState;
            checkedSpan.innerHTML = "Checked = " + checked;
        }
        function onSwitchButtonClick() {
            var checkBoxes = [ToggleCheckBox, DefaultCheckBox, NativeCheckBox, CustomImageCheckBox];
            for(var i = 0; i < checkBoxes.length; i++) {
                var checkBox = checkBoxes[i];
                var newCheckState = checkBox.GetChecked() ? "Unchecked" : "Checked";
                checkBox.SetCheckState(newCheckState);
                updateCheckBoxState(checkBox);
            }
        }
        function setGrayedState(s, e) {
            var checkBoxes = [GrayedToggleCheckBox, GrayedDefaultCheckBox, GrayedCustomImageCheckBox];
            for(var i = 0; i < checkBoxes.length; i++) {
                var checkBox = checkBoxes[i];
                checkBox.SetCheckState("Indeterminate");
                updateCheckBoxState(checkBox);
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="container firstContainer">
        <div class="containerRow">
            <b>A check box's types</b>
        </div>
        <div class="containerRow">
             <div class="editor">
                 <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="ToggleCheckBox" ClientInstanceName="ToggleCheckBox" runat="server" Checked="true" ToggleSwitchDisplayMode="Always">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                </dx:ASPxCheckBox>
                 <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    <dx:ASPxComboBox ID="ToggleSwitchDisplayModeComboBox" runat="server" AutoPostBack="true" ValueType="System.Int32"
                        SelectedIndex="2" Caption="ToggleSwitchDisplayMode =" Width="100">
                        <CaptionSettings ShowColon="false" />
                        <Items>
                            <dx:ListEditItem Text="Never" Value="0" />
                            <dx:ListEditItem Text="Auto" Value="1" />
                            <dx:ListEditItem Text="Always" Value="2" />
                        </Items>
                    </dx:ASPxComboBox>
                    <span id="ToggleCheckBoxCheckState"></span>
                    <br />
                    <span id="ToggleCheckBoxChecked"></span>
                    <br />
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="DefaultCheckBox" ClientInstanceName="DefaultCheckBox" runat="server" Checked="true" > 
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                </dx:ASPxCheckBox>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    <span id="DefaultCheckBoxCheckState"></span>
                    <br />
                    <span id="DefaultCheckBoxChecked"></span>
                </div>
            </div>
        </div>
        <div class="containerRow">
             <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="NativeCheckBox" ClientInstanceName="NativeCheckBox" runat="server" Checked="true" Native="true">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                </dx:ASPxCheckBox>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    Native = True
                    <br />
                    <span id="NativeCheckBoxCheckState"></span>
                    <br />
                    <span id="NativeCheckBoxChecked"></span>
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="editor">
                 <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="CustomImageCheckBox" ClientInstanceName="CustomImageCheckBox" runat="server" EnableViewState="false" Checked="true">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                    <CheckedImage Url="Images/Checked.png" ToolTip="Checked" Width="50" Height="50" />
                    <UncheckedImage Url="Images/Unchecked.png" ToolTip="Unchecked" Width="50" Height="50" />
                </dx:ASPxCheckBox>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    CheckedImage.Url="Images/Checked.png"
                    UnheckedImage.Url="Images/Unhecked.png"
                    <br />
                    <span id="CustomImageCheckBoxCheckState"></span>
                    <br />
                    <span id="CustomImageCheckBoxChecked"></span>
                    <br />
                    <br />
                </div>
            </div>
        </div>
         <div class="containerRow">
             <div class="actionButton">
                 <div>
                     <dx:ASPxButton ID="SwitchButton" runat="server" EnableViewState="false" AutoPostBack="false" Text="Switch">
                        <ClientSideEvents Click="onSwitchButtonClick" />
                    </dx:ASPxButton>
                 </div>
             </div>
             <div class="content">
             </div>
        </div>
    </div>
    <div class="container secondContainer">
        <div class="containerRow">
            <b>The Grayed state</b>
        </div>
        <div class="containerRow">
            <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="GrayedToggleCheckBox" ClientInstanceName="GrayedToggleCheckBox" runat="server" ToggleSwitchDisplayMode="Always" AllowGrayed="true">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                </dx:ASPxCheckBox>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    <dx:ASPxComboBox ID="GrayedToggleSwitchDisplayModeComboBox" runat="server" AutoPostBack="true" EnableViewState="false" ValueType="System.Int32"
                        SelectedIndex="2" Caption="ToggleSwitchDisplayMode =" Width="100">
                        <CaptionSettings ShowColon="false" />
                        <Items>
                            <dx:ListEditItem Text="Never" Value="0" />
                            <dx:ListEditItem Text="Auto" Value="1" />
                            <dx:ListEditItem Text="Always" Value="2" />
                        </Items>
                    </dx:ASPxComboBox>
                    <span id="GrayedToggleCheckBoxCheckState"></span>
                    <br />
                    <span id="GrayedToggleCheckBoxChecked"></span>
                    <br />
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="GrayedDefaultCheckBox" ClientInstanceName="GrayedDefaultCheckBox" runat="server" AllowGrayed="true">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                </dx:ASPxCheckBox> 
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    <span id="GrayedDefaultCheckBoxCheckState"></span>
                    <br />
                    <span id="GrayedDefaultCheckBoxChecked"></span>
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="GrayedNativeCheckBox" runat="server" Native="true" ClientEnabled="false"/>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    Native = True
                    <br />
                    The Grayed state is not supported in Native mode
                    <br />
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="editor">
                <%--start highlighted block--%>
                <dx:ASPxCheckBox ID="GrayedCustomImageCheckBox" ClientInstanceName="GrayedCustomImageCheckBox" runat="server" AllowGrayed="true">
                    <ClientSideEvents ValueChanged="updateCheckBoxState" Init="updateCheckBoxState" />
                    <CheckedImage Url="Images/Checked.png" ToolTip="Checked" Width="50" Height="50" />
                    <UncheckedImage Url="Images/Unchecked.png" ToolTip="Unchecked" Width="50" Height="50" />
                    <GrayedImage Url="Images/Grayed.png" ToolTip="GrayedImage" Width="50" Height="50" />
                </dx:ASPxCheckBox>
                <%--end highlighted block--%>
            </div>
            <div class="content">
                <div>
                    CheckedImage.Url="Images/Checked.png"
                    UnheckedImage.Url="Images/Unhecked.png"
                    GrayedImage.Url="Images/Grayed.png"
                    <br />
                    <span id="GrayedCustomImageCheckBoxCheckState"></span>
                    <br />
                    <span id="GrayedCustomImageCheckBoxChecked"></span>
                </div>
            </div>
        </div>
        <div class="containerRow">
            <div class="actionButton">
                <dx:ASPxButton ID="SetGrayedStateButton" runat="server" EnableViewState="false" AutoPostBack="false" Text="Gray Out">
                    <ClientSideEvents Click="setGrayedState" />
                </dx:ASPxButton>
            </div>
        </div>
    </div>
</asp:Content>
