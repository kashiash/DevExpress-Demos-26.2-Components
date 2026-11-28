<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxBinaryImage_Editing" EnableViewState="false" Codebehind="BinaryImageEditing.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        @media(max-width:674px) {
            .control-area {
                max-width:674px !important;
            }
            .mobileViewContainer {
                text-align:center;
            }            
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentHolder">
    <div class="mobileViewContainer">
        <dx:ASPxBinaryImage ID="BinaryImage" ClientInstanceName="ClientBinaryImage" Width="200" Height="200" ShowLoadingImage="true" LoadingImageUrl="~/Content/Loading.gif" runat="server">
            <EditingSettings Enabled="true">
                <UploadSettings>
                    <UploadValidationSettings MaxFileSize="4194304"></UploadValidationSettings>
                </UploadSettings>
            </EditingSettings>
        </dx:ASPxBinaryImage>
    </div>    
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="General Settings">
                <SettingsItemCaptions />
                <Items>
                    <dx:LayoutItem Caption="AllowDropOnPreview">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="AllowDropOnPreview" AutoPostBack="true" runat="server"></dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Button Panel Settings">
                <SettingsItemCaptions />
                <Items>
                    <dx:LayoutItem Caption="Visibility:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ButtonPanelVisibility" AutoPostBack="true" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Position:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ButtonPanelPos" AutoPostBack="true" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ButtonPosition:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ButtonPosition" AutoPostBack="true" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
