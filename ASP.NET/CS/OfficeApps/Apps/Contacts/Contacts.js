/// <reference path="../../Content/Scripts/Forms.js"/>
/// <reference path="../../Content/Scripts/Scripts.js"/>

(function() {
    function ContactsApp() {
        this.contentMenuActionsMap = this.createContentMenuActionsMap();
        this.contactsWrapperElement = null;
        this.currentContactID = null;
        this.confirmDeleteContact = "Do you realy want to delete selected contact(s)?";

        this.viewForm = null;
        this.editForm = null;

        App.call(this);
    }

    ContactsApp.prototype = Object.create(App.prototype);
    ContactsApp.prototype.constructor = ContactsApp;

    ContactsApp.prototype.createMenuIgnoreInitVisibleItemNames = function() {
        return App.prototype.createMenuIgnoreInitVisibleItemNames().concat(["cancel"]);
    };

    /* Override */
    ContactsApp.prototype.createMobileMenuActionsMap = function() {
        var map = App.prototype.createMobileMenuActionsMap.call(this);
        map.edit = this.onEditContact.bind(this);
        map.ok = this.onSaveContact.bind(this);
        map.new = this.onNewContact.bind(this);
        map.delete = function() { this.deleteContacts([this.currentContactID]); }.bind(this);
        return map;
    };

    ContactsApp.prototype.createContentMenuActionsMap = function() {
        return {
            "new": this.onNewContact.bind(this),
            "delete": function() { this.deleteContacts(contactsCardView.GetSelectedKeysOnPage()); }.bind(this)
        };
    };

    /* Override */
    ContactsApp.prototype.getAppTitle = function() {
        if (this.getCurrentForm() === this.getViewForm())
            return "View Contact";
        if (this.getCurrentForm() === this.getEditForm())
            return "Edit Contact";
        return "Contacts";
    };

    /* Override */
    ContactsApp.prototype.onCreated = function () {
        App.prototype.onCreated.call(this);

        detailFormCallbackPanel.PerformCallback();
        this.updateAddressBookMenuContactsCount();
        this.updateLayout();
    };

    ContactsApp.prototype.updateLayout = function () {
        var isMobile = this.isMobileView();
        var hasActiveForm = !!this.getCurrentForm();
        var isEditForm = hasActiveForm && this.getCurrentForm() === this.getEditForm();

        this.setTitle(this.getAppTitle());

        App.setMenuItemsVisible(this.topLeftMenu, !isMobile || !hasActiveForm, ['burger']);
        App.setMenuItemsVisible(this.topLeftMenu, isMobile && hasActiveForm, ['backButton']);

        App.setMenuItemsVisible(this.mobileMenu, isMobile && !hasActiveForm, ['search', 'new']);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && hasActiveForm && !isEditForm, [ 'edit', 'delete' ]);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && hasActiveForm && isEditForm, [ 'ok' ]);

        this.appsSelectorMenu.SetVisible(!isMobile);
        appBottomPanel.SetVisible(isMobile && !hasActiveForm);

        this.adjustLayout();
    };

    ContactsApp.prototype.setActiveFormElement = function(element, isActive) {
        if(!element) return;
        if(isActive)
            element.classList.remove("inactive-form");
        else
            element.classList.add("inactive-form");
    };

    ContactsApp.prototype.getContactViewFormElement = function() { return document.getElementsByClassName('contact-view-form')[0]; };
    ContactsApp.prototype.getContactEditFormElement = function() { return document.getElementsByClassName('contact-edit-form')[0]; };
    ContactsApp.prototype.getContactsWrapperElement = function() { return document.getElementsByClassName('contacts-wrapper')[0]; };

    ContactsApp.prototype.updateAddressBookMenuContactsCount = function() {
        var info = contactsViewCallbackPanel.cpAddressBookContactsCount;
        for(var itemName in info) {
            var element = document.querySelector("." + itemName + " .menu-item-count");
            element.innerHTML = contactsViewCallbackPanel.cpAddressBookContactsCount[itemName];
        }
    },

    ContactsApp.prototype.closeMobileSearch = function() {
        App.prototype.closeMobileSearch.call(this, false);
        if(this.isMobileView())
            contactsCardView.ApplySearchPanelFilter('');
    };

    ContactsApp.prototype.prepareViewBeforeMobileState = function() {
        App.prototype.prepareViewBeforeMobileState.call(this);
        contactsCardView.SetSearchPanelCustomEditor(this.mobileSearchBox);
        this.clearSearchFilter();
    };

    ContactsApp.prototype.prepareViewAfterMobileState = function() {
        App.prototype.prepareViewAfterMobileState.call(this);

        contactsCardView.SetSearchPanelCustomEditor(this.searchBox);
        this.clearSearchFilter();
        this.updateContentMenu();
    };

    ContactsApp.prototype.clearSearchFilter = function() {
        if(searchBox.GetValue() || mobileSearchBox.GetValue())
            window.setTimeout(function() { contactsCardView.ApplySearchPanelFilter(""); }, 0);
    };

    ContactsApp.prototype.updateContentMenu = function() {
        var selectedCardCount = contactsCardView.GetSelectedCardCount();
        var menuItems = ['delete'];
        App.setMenuItemsVisible(appContentToolbar, selectedCardCount > 0, menuItems);
    };

    ContactsApp.prototype.onTopLeftMenuBurgerItemClick = function(menu, e) {
        App.prototype.onTopLeftMenuBurgerItemClick.call(this, menu, e);
    };
    ContactsApp.prototype.onTopLeftMenuBackButtonItemClick = function (s, e) {
        if (this.isMobileView() && this.getCurrentForm() === this.getEditForm() && this.currentContactID !== null)
            this.openNewForm(this.getViewForm(), { contactID: this.currentContactID });
        else
            this.closeCurrentForm();
    };

    ContactsApp.prototype.onNewContact = function() {
        this.openNewForm(this.getEditForm(), { contactID: null });
    };
    ContactsApp.prototype.onEditContact = function() {
        this.openNewForm(this.getEditForm(), { contactID: this.currentContactID });
    };
    ContactsApp.prototype.onSaveContact = function() {
        if(ASPxClientEdit.ValidateEditorsInContainerById("ContactEditFormLayout")) {
            App.CallbackHelper.DoCallback(contactsViewCallbackPanel, ["cbUpdateContact", this.currentContactID, !!this.needUpdatePhoto], "saveContact");
            this.closeCurrentForm();
        }
    };
    ContactsApp.prototype.deleteContacts = function(selectedContactIDs) {
        if(confirm(this.confirmDeleteContact)) {
            this.closeCurrentForm();
            App.CallbackHelper.DoCallback(contactsViewCallbackPanel, ["cbDeleteContacts", selectedContactIDs], "deleteContacts");
        }
    };

    ContactsApp.prototype.updateRightPanelVisibility = function(visible) {
        if(visible)
            document.documentElement.classList.add("app-right-panel-active");
        else
            document.documentElement.classList.remove("app-right-panel-active");

        if(this.isMobileView()) {
            this.rightPanel.Expand();
            this.rightPanel.SetVisible(visible);
        } else {
            if (visible !== this.rightPanel.GetVisible())
                this.rightPanel.SetVisible(visible);

            if (visible)
                this.rightPanel.Expand();            
            else
                this.rightPanel.Collapse();
        }
    };

    /* Forms */
    ContactsApp.prototype.openNewForm = function(form, openPayload, closeCurrentFormPayload) {
        App.prototype.openNewForm.call(this, form, openPayload, closeCurrentFormPayload || { action: "openNewForm" });
    };

    ContactsApp.prototype.onViewFormOpened = function(form) {
        if(form.openPayload && form.openPayload.contactID)
            App.CallbackHelper.DoCallback(contactsCardView, function() {
                contactsCardView.GetValuesOnCustomCallback(["cbViewContact", form.openPayload.contactID], this.setViewFormValues.bind(this));
            }.bind(this), "viewContact", this.showLoadingPanel.bind(this), this.hideLoadingPanel.bind(this));

        this.currentContactID = form.openPayload.contactID;

        if(this.isMobileView())
            App.setMenuItemsVisible(mobileMenu, true, ['edit', 'delete']); // TODO
        this.setActiveFormElement(this.getContactViewFormElement(), true);
        this.updateRightPanelVisibility(true);
    };
    ContactsApp.prototype.onViewFormClosed = function(form) {
        this.currentContactID = null;

        if(this.isMobileView())
            App.setMenuItemsVisible(mobileMenu, false, ['edit', 'delete']);
        this.setActiveFormElement(this.getContactViewFormElement(), false);

        if(!form.closePayload || form.closePayload.action !== "openNewForm")
            this.updateRightPanelVisibility(false);
    };
    
    ContactsApp.prototype.onEditFormOpened = function(form) {
        this.setFormEditorValues(null);

        if(form.openPayload && form.openPayload.contactID)
            App.CallbackHelper.DoCallback(photoBinaryImage, [["cbEditContact", form.openPayload.contactID]], "editContact", this.showLoadingPanel.bind(this), this.hideLoadingPanel.bind(this));

        this.currentContactID = form.openPayload.contactID;

        if(this.isMobileView())
            App.setMenuItemsVisible(mobileMenu, true, ['ok']);
        this.setActiveFormElement(this.getContactEditFormElement(), true);
        this.updateRightPanelVisibility(true);
    };
    ContactsApp.prototype.onEditFormClosed = function(form) {
        this.currentContactID = null;

        if(this.isMobileView())
            App.setMenuItemsVisible(mobileMenu, false, ['ok']);
        this.setActiveFormElement(this.getContactEditFormElement(), false);

        if(!form.closePayload || form.closePayload.action !== "openNewForm")
            this.updateRightPanelVisibility(false);
    };

    ContactsApp.prototype.setViewFormValues = function(values) {
        var contact = values && values.length === 1 ? values[0] : null;
        if(contact) {
            contactNameLabel.SetText(App.encodeHtml(contact.FullName));
            contactGroupNameLabel.SetText("(" + App.encodeHtml(contact.AddressBook) + ")");
            photoImage.SetImageUrl(contact.PhotoUrl);
            firstNameLabel.SetText(App.encodeHtml(contact.FirstName));
            lastNameLabel.SetText(App.encodeHtml(contact.LastName));
            emailLabel.SetText(App.encodeHtml(contact.Email));
            countryLabel.SetText(App.encodeHtml(contact.Country));
            cityLabel.SetText(App.encodeHtml(contact.City));
            addressLabel.SetText(App.encodeHtml(contact.Address));
            phoneLabel.SetText(App.encodeHtml(contact.Phone));
        }
    };
    ContactsApp.prototype.setFormEditorValues = function(contact) {
        if(!contact) {
            photoBinaryImage.SetValue(null);
            this.needUpdatePhoto = false;
        }

        contact = contact || { };

        addressBookComboBox.SetValue(contact.AddressBook || null);
        firstNameTextBox.SetValue(contact.FirstName || "");
        lastNameTextBox.SetValue(contact.LastName || "");
        emailTextBox.SetValue(contact.Email || "");
        countryTextBox.SetValue(contact.Country || "");
        cityTextBox.SetValue(contact.City || "");
        addressTextBox.SetValue(contact.Address || "");
        phoneTextBox.SetValue(contact.Phone || "");

        addressBookComboBox.SetIsValid(true);
        firstNameTextBox.SetIsValid(true);
        lastNameTextBox.SetIsValid(true);
        emailTextBox.SetIsValid(true);
    };

    ContactsApp.prototype.adjustLayout = function() {
        var cardViewContactsElement = contactsCardView.GetMainElement();
        var headerElement = document.getElementsByClassName('current-group-info-wrapper')[0];
        var headerElementBottom = headerElement.getBoundingClientRect().bottom;
        var contactsWrapperElement = this.getContactsWrapperElement();
        var rootPanelElementBottom = rootTopPanel.GetMainElement().getBoundingClientRect().bottom;

        if (this.isMobileView()) {
            var bottomPanelElementTop = appBottomPanel.GetMainElement().getBoundingClientRect().top;
            contactsWrapperElement.style.height = -rootPanelElementBottom + headerElementBottom + bottomPanelElementTop + "px";
        } else if (this.isTabletView()) {
            var appContentToolbarHeight = this.getAppContentToolbarElement().clientHeight;
            contactsWrapperElement.style.height = window.innerHeight - rootPanelElementBottom - appContentToolbarHeight + "px";
        } else {
            contactsWrapperElement.style.height = window.innerHeight - headerElementBottom + "px";
        }
    };

    ContactsApp.prototype.showLoadingPanel = function() {
        this.loadingPanelTimer = window.setTimeout(function() {
            clientLoadingPanel.ShowInElement(detailFormCallbackPanel.GetMainElement());
        }, 0);
    };

    ContactsApp.prototype.hideLoadingPanel = function() {
        if(this.loadingPanelTimer > -1) {
            window.clearTimeout(this.loadingPanelTimer);
            this.loadingPanelTimer = -1;
        }
        clientLoadingPanel.Hide();
    };

    window.ContactsApp = ContactsApp;

    App.createInstance = function(s, e) {
        return new ContactsApp();
    };

    /* Control event handlers */
    ControlHandlers.onCardViewContactsSelectionChanged = function(s, e) {
        if(e.isSelected && s.GetSelectedCardCount() === 1)
            app.openNewForm(app.getViewForm(), { contactID: s.GetCardKey(e.visibleIndex) });

        if(!app.isMobileView())
            app.updateContentMenu();
    };

    ControlHandlers.onCardViewContactsCardClick = function(s, e) {
        var cardKey = s.GetCardKey(e.visibleIndex);
        if (app.isMobileView()) {
            if (app.currentContactID === cardKey)
                app.openNewForm(app.getViewForm(), { contactID: cardKey });
        }
        else {
            var cardKeys = contactsCardView.GetSelectedKeysOnPage();
            if (!app.getCurrentForm() && cardKeys.length === 1)
                app.openNewForm(app.getViewForm(), { contactID: cardKeys[0] });
        }
    };

    ControlHandlers.onCardViewContactsBeginCallback = function(s, e) {
        if(!app.isMobileView() && e.command === "APPLYSEARCHPANELFILTER")
            app.closeCurrentForm();
    };

    ControlHandlers.onContactsViewCallbackPanelEndCallback = function(s, e) {
        app.closeCurrentForm();
        app.updateAddressBookMenuContactsCount();
        app.adjustLayout();
    };

    ControlHandlers.onRightPanelCloseButtonClick = function(s, e) { app.closeCurrentForm(); };
    ControlHandlers.onRightPanelEditButtonClick = function(s, e) { app.onEditContact(); };
    ControlHandlers.onRightPanelDeleteButtonClick = function(s, e) { app.deleteContacts([app.currentContactID]); };

    ControlHandlers.onPhotoBinaryImageUpdated = function(binaryImage, e) {
        app.needUpdatePhoto = true;
    };
    ControlHandlers.onPhotoBinaryImageEndCallback = function(s, e) {
        // TODO hide loading panel
        if(s.cpContactInfo && s.cpContactInfo.length > 0)
            app.setFormEditorValues(s.cpContactInfo[0]);
    };

    ControlHandlers.onSaveContactActionButtonClick = function(s, e) { 
        app.onSaveContact();
    };
    ControlHandlers.onCancelContactActionButtonClick = function(s, e) {
        app.openNewForm(app.getViewForm(), { contactID: app.currentContactID });
    };
    ControlHandlers.onContentMenuItemClick = function(s, e) {
        app.contentMenuActionsMap[e.item.name]();
    };

    ControlHandlers.onAddressBookMenuItemClick = function(menu, e) {
        var item = menu.GetSelectedItem();
        var addressBook = contactsPageHiddenField.Get("addressBook");
        if(item.name !== addressBook) {
            app.closeCurrentForm();

            contactsPageHiddenField.Set("addressBook", item.name);
            App.CallbackHelper.DoCallback(contactsViewCallbackPanel, ["cbChangeAddressBook"], "addressBookChanged", null, function() {
                if(app.isMobileView())
                    app.setPanelVisible(appLeftPanel);
            });
        }
    };
})();