<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_StoresImageSlider" Codebehind="StoresImageSlider.ascx.cs" %>
<dx:ASPxImageSlider ID="ImageSlider" runat="server" ShowImageArea="false" EnableTheming="False" 
    CssClass="image-slider my-2 mx-auto" EnableViewState="false">
    <ItemThumbnailTemplate>
        <div class="image-slider-item border-primary">
            <img src="<%# GetThumbnailImageUrl(Container) %>" alt="" />
            <p><strong><%#: Container.EvalDataItem("Crest.CityName") %></strong></p>
            <p class="text-muted"><%#: Container.EvalDataItem("Address.Line") %></p>
            <p class="text-muted"><%#: Container.EvalDataItem("Address.City").ToString() + " " + Container.EvalDataItem("Address.ZipCode") %></p>
        </div>
    </ItemThumbnailTemplate>
    <SettingsNavigationBar ThumbnailsNavigationButtonPosition="Outside" />
    <Styles>
        <NextPageButtonHorizontalOutside CssClass="mx-4 my-0"></NextPageButtonHorizontalOutside>
        <PrevPageButtonHorizontalOutside CssClass="mx-4 my-0"></PrevPageButtonHorizontalOutside>
        <Thumbnail ImageWidth="160px" ImageHeight="284px" BackColor="White">
            <SelectedStyle CssClass="d-none"></SelectedStyle>
        </Thumbnail>
    </Styles>
</dx:ASPxImageSlider>
