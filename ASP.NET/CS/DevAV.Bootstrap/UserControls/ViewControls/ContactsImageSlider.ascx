<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_ContactsImageSlider" Codebehind="ContactsImageSlider.ascx.cs" %>
<dx:ASPxImageSlider ID="ImageSlider" runat="server" ShowImageArea="false" EnableTheming="False" 
    CssClass="image-slider my-2 mx-auto" EnableViewState="false">
    <ItemThumbnailTemplate>
        <div class="image-slider-item border-primary">
            <button type="button" class="edit-btn text-primary" onclick="DevAV.Page.CustomerEmployeeButton_Click('<%# Container.EvalDataItem("Id") %>')"></button>
            <img src="<%# GetThumbnailImageUrl(Container) %>" alt="" />
            <p><strong><%#: Container.EvalDataItem("FullName") %></strong></p>
            <p class="text-muted"><%#: Container.EvalDataItem("Position") %></p>
            <p class="text-muted"><%#: Container.EvalDataItem("Address") %></p>
        </div>
    </ItemThumbnailTemplate>
    <SettingsNavigationBar ThumbnailsNavigationButtonPosition="Outside" />
    <Styles>
        <NextPageButtonHorizontalOutside CssClass="mx-4 my-0"></NextPageButtonHorizontalOutside>
        <PrevPageButtonHorizontalOutside CssClass="mx-4 my-0"></PrevPageButtonHorizontalOutside>
        <Thumbnail ImageWidth="176px" ImageHeight="284px" BackColor="White">
            <SelectedStyle CssClass="d-none"></SelectedStyle>
        </Thumbnail>
    </Styles>
</dx:ASPxImageSlider>
