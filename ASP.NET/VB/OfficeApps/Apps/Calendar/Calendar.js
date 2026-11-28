(function() {
    var Forms = {
        view: 1,
        edit: 2
    };

    function CalendarApp(scheduler) {
        this.scheduler = scheduler;
        this.contentMenu = appContentMenu;
        this.mobileMenu = mobileMenu;
        this.mobileViewSelector = mobileViewSelector;
        this.appointmentViewCallbackPanel = appointmentViewCallbackPanel;
        this.calendarListBox = calendarListBox;

        this.contentMenuActionsMap = this.createContentMenuActionsMap();
        this.searchBoxActionsMap = this.createSearchBoxActionsMap();
        this.mobileMenuActionsMap = this.createMobileMenuActionsMap();
        this.mobileSearchBoxActionsMap = this.createMobileSearchBoxActionsMap();
        this.schedulerWrapper = null;
        this.dateNavigatorWrapper = null;
        this.mobileDateNavigatorWrapper = null;
        this.lastMobileDateNavigator = this.getMobileDateNavigator();
        this.confirmDeleteAppointment = "Do you realy want to delete selected appointment?";

        this.viewNavigatorToolbar = null;
        this.isMobileDateNavigatorVisible = false;
        this.schedulerWrapperSlidePosition = 0;
        this.needOpenViewForm = false;
        this.waitingDoubleClickTimeout = null;

        App.call(this);

        this.initTodayMenuItem();
        this.initCalendarListBox();
        this.addSlideAnimationToSchedulerWrapper();
        !this.isMobileView() || this.closeMobileDateNavigator(true);
        this.updateSchedulerWrapper();
    }

    CalendarApp.prototype = Object.create(App.prototype);
    CalendarApp.prototype.constructor = CalendarApp;

    App.Constants.WAITING_DOUBLE_CLICK_EVENT = 200;
    App.Constants.WAITING_LONG_TAP = 300;

    /* Override */
    CalendarApp.prototype.getEmptyEventHandlers = function() {
        var eventHandlers = App.prototype.getEmptyEventHandlers.call(this);
        eventHandlers.onLeftPanelExpanded = null;
        eventHandlers.onLeftPanelCollapsed = null;
        eventHandlers.onTopPanelClick = null;
        eventHandlers.onMobileDateNavigatorSelectionChanged = null;
        return eventHandlers;
    };

    /* Override */
    CalendarApp.prototype.createMobileMenuActionsMap = function() {
        var map = App.prototype.createMobileMenuActionsMap.call(this);
        map.today = function() { this.scheduler.GotoToday(); }.bind(this);
        map.new = this.onNewApt.bind(this);
        map.edit = this.onEditApt.bind(this);
        map.delete = this.onDeleteApt.bind(this);
        map.ok = this.onSaveApt.bind(this);
        return map;
    };

    CalendarApp.prototype.onNewApt = function() {
        this.closeMobileDateNavigator();
        this.openNewForm(this.getEditForm(), { appointmentID: null });
    };
    CalendarApp.prototype.onEditApt = function() {
        var selectedAppointmentIds = this.scheduler.GetSelectedAppointmentIds();
        if(selectedAppointmentIds.length === 1)
            this.openNewForm(this.getEditForm(), { appointmentID: selectedAppointmentIds[0] });
    };
    CalendarApp.prototype.onDeleteApt = function() {
        if(confirm(this.confirmDeleteAppointment))
            this.deleteAppointments(this.scheduler.GetSelectedAppointmentIds());
    };
    CalendarApp.prototype.onSaveApt = function() {
        this.closeCurrentForm({ action: 'save' });
    };

    CalendarApp.prototype.createContentMenuActionsMap = function() {
        return {
            "new": this.onNewApt.bind(this),
            "open": this.onEditApt.bind(this),
            "delete": this.onDeleteApt.bind(this)
        };
    };

    CalendarApp.prototype.createMobileSearchBoxActionsMap = function() {
        return {
            0: this.closeMobileSearch.bind(this, true),
            1: this.search.bind(this)
        };
    };

    CalendarApp.prototype.createSearchBoxActionsMap = function() {
        return {
            0: this.closeMobileSearch.bind(this, true),
            1: this.search.bind(this)
        };
    };

    /* Override */
    CalendarApp.prototype.getAppTitle = function() {
        if (this.getCurrentForm() === this.getViewForm())
            return "View Appontment";
        if (this.getCurrentForm() === this.getEditForm())
            return "Edit Appointment";
        return "Calendar";
    };

    /* Override */
    CalendarApp.prototype.onCreated = function () {
        App.prototype.onCreated.call(this);
        this.updateLayout();
    };

    CalendarApp.prototype.updateLayout = function () {
        var isMobile = this.isMobileView();
        var hasActiveForm = !!this.getCurrentForm();
        var isEditForm = hasActiveForm && this.getCurrentForm() === this.getEditForm();

        this.setTitle(this.getAppTitle());

        App.setMenuItemsVisible(this.topLeftMenu, !isMobile || !hasActiveForm, ['burger']);
        App.setMenuItemsVisible(this.topLeftMenu, isMobile && hasActiveForm, ['backButton']);

        App.setMenuItemsVisible(this.mobileMenu, isMobile && hasActiveForm && isEditForm, [ 'ok' ]);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && hasActiveForm && !isEditForm, [ 'edit', 'delete' ]);
        App.setMenuItemsVisible(this.mobileMenu, isMobile && !hasActiveForm, [ 'search', 'new', 'today' ]);
        
        this.getAppointmentEditFormBackgroundElement().style.display = isMobile && isEditForm ? "" : "none";
        this.appointmentViewCallbackPanel.SetVisible(hasActiveForm && !isEditForm);

        this.adjustLayout();
    };

    /* Override */
    CalendarApp.prototype.createMobileMenuVisibleItemNames = function() {
        return App.prototype.createMobileMenuVisibleItemNames().concat('today');
    };

    /* Override */
    CalendarApp.prototype.attachEvents = function() {
        App.prototype.attachEvents.call(this);

        this.leftPanel.Expanded.AddHandler(this.eventHandlers.onLeftPanelExpanded = this.adjustLayout.bind(this));
        this.leftPanel.Collapsed.AddHandler(this.eventHandlers.onLeftPanelCollapsed = this.adjustLayout.bind(this));
        ASPxClientUtils.AttachEventToElement(this.topPanel.GetMainElement(), 'click', this.eventHandlers.onTopPanelClick = function(evt) {
            var eventSource = ASPx.Evt.GetEventSource(evt);
            var needShowMobileDateNavigator = this.isMobileView() && (eventSource === this.topPanel.GetMainElement() || eventSource === this.getMobileViewVisibleInterval() || eventSource === this.getMobileViewVisibleIntervalWrapper());
            if(!needShowMobileDateNavigator)
                return;

            if(this.isMobileDateNavigatorVisible)
                this.closeMobileDateNavigator();
            else
                this.openMobileDateNavigator();
        }.bind(this));

        var mobileDateNavigator = this.getMobileDateNavigator();
        mobileDateNavigator && mobileDateNavigator.SelectionChanged.AddHandler(this.eventHandlers.onMobileDateNavigatorSelectionChanged = this.onMobileDateNavigatorSelectionChanged.bind(this));
    };

    /* Override */
    CalendarApp.prototype.detachEvents = function() {
        ASPxClientUtils.DetachEventFromElement(this.topPanel.GetMainElement(), this.eventHandlers.onTopPanelClick);
        this.leftPanel.Expanded.RemoveHandler(this.eventHandlers.onLeftPanelExpanded);
        this.leftPanel.Expanded.RemoveHandler(this.eventHandlers.onLeftPanelCollapsed);

        var mobileDateNavigator = this.getMobileDateNavigator();
        mobileDateNavigator && mobileDateNavigator.RemoveHandler.AddHandler(this.eventHandlers.onMobileDateNavigatorSelectionChanged);

        App.prototype.detachEvents.call(this);
    };

    CalendarApp.prototype.initCalendarListBox = function() {
        var listBoxMainElement = this.calendarListBox.GetMainElement();
        var listBoxItemElements = listBoxMainElement.querySelectorAll('.resource-selector-item');

        for(var i = 0, j = 0; i < listBoxItemElements.length; i += 2) {
            if(!ASPx.IsElementVisible(listBoxItemElements[i]))
                continue;
            listBoxItemElements[i].style.backgroundColor = this.calendarListBox.cpCalendarColors[j];
            listBoxItemElements[i + 1].style.backgroundColor = this.calendarListBox.cpCalendarColors[j];
            j++;
        }
    };

    /* Override */
    CalendarApp.prototype.adjustLayout = function() {
        App.prototype.adjustLayout.call(this);
        this.stretchSchedulerToContentWrapper();
        this.scheduler.AdjustControl();
    };

    CalendarApp.prototype.search = function(value) {
        App.prototype.search.call(this, value);
        App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.Refresh(); }.bind(this), "refresh");
    };

    CalendarApp.prototype.deleteAppointments = function(appointmentIds) {
        appointmentIds.forEach(function(appointmentId) {
            var appointment = this.scheduler.GetAppointmentById(appointmentId);
            if(appointment)
                App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.DeleteAppointment(appointment); }.bind(this), "deleteApt");
        }.bind(this));
        this.closeCurrentForm();
    };

    CalendarApp.prototype.initTodayMenuItem = function() {
        var todayItemElement = this.mobileMenu.GetMainElement().querySelector('.today');
        var spanElement = document.createElement('span');
        spanElement.innerText = new Date().getUTCDate();
        todayItemElement.appendChild(spanElement);
    };


    // Forms
    CalendarApp.prototype.onViewFormOpened = function(form) {
        if(form.openPayload && form.openPayload.appointmentID) {
            appointmentViewCallbackPanel.SetContentHtml('');
            this.appointmentViewCallbackPanel.PerformCallback(form.openPayload.appointmentID);
        }
        this.currentAptID = form.openPayload.appointmentID;
    };
    CalendarApp.prototype.onViewFormClosed = function(form) {
        this.currentAptID = null;
    };
    
    CalendarApp.prototype.onEditFormOpened = function(form) {
        if(form.openPayload && form.openPayload.fromSchedulerUI)
            return;

        if(form.openPayload && form.openPayload.appointmentID)
            App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.ShowAppointmentFormByClientId(form.openPayload.appointmentID); }.bind(this), "showApt");
        else 
            App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.RaiseCallback('MNUVIEW|NewAppointment'); }.bind(this), "newApt");
            

        this.currentAptID = form.openPayload.appointmentID;
    };
    CalendarApp.prototype.onEditFormClosed = function(form) {
        if(form.closePayload && form.closePayload.fromSchedulerUI)
            return;

        this.currentAptID = null;
        if(form.closePayload && form.closePayload.action === 'save')
            App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.AppointmentFormSave(); }.bind(this), "formSave");
        else 
            App.CallbackHelper.DoCallback(this.scheduler, function() { this.scheduler.AppointmentFormCancel(); }.bind(this), "formCancel");
    };

    CalendarApp.prototype.addSlideAnimationToSchedulerWrapper = function() {
        ASPx.GesturesHelper.AddSwipeSlideGestureHandler(
            'scheduler-wrapper',
            function() { return this.getSchedulerWrapper(); }.bind(this),
            ASPx.AnimationHelper.SLIDE_VERTICAL_DIRECTION,
            function(evt) {
                return this.isMobileView() &&
                    (this.scheduler.GetActiveViewType() !== 'Agenda' || this.isMobileDateNavigatorVisible) &&
                    this.getSchedulerWrapper() === ASPx.Evt.GetEventSource(evt);
            }.bind(this),
            function() { this.openMobileDateNavigator(true); }.bind(this),
            function() { this.closeMobileDateNavigator(true); }.bind(this),
            function() { this.openMobileDateNavigator(true); }.bind(this),
            function(position) {
                if(!this.isMobileDateNavigatorVisible)
                    this.setMobileDateNavigatorVisible(true);
                this.schedulerWrapperSlidePosition = Math.max(Math.min(this.schedulerWrapperSlidePosition + position, this.getMaxSchedulerWrapperSlidePosition()), this.getMinSchedulerWrapperSlidePosition());
                ASPx.AnimationUtils.SetTransformValue(this.getSchedulerWrapper(), this.schedulerWrapperSlidePosition, true);
            }.bind(this)
        );
    };

    CalendarApp.prototype.openMobileDateNavigator = function(ignoreCurrentState) {
        if(!ignoreCurrentState && this.isMobileDateNavigatorVisible)
            return;
        this.isMobileDateNavigatorVisible = true;

        this.setMobileDateNavigatorVisible(this.isMobileDateNavigatorVisible);
        this.getSchedulerWrapper().classList.add('active');
        this.slideSchedulerWrapper(this.getMaxSchedulerWrapperSlidePosition());
    };

    CalendarApp.prototype.closeMobileDateNavigator = function(ignoreCurrentState) {
        if(!ignoreCurrentState && !this.isMobileDateNavigatorVisible)
            return;
        this.isMobileDateNavigatorVisible = false;

        this.getSchedulerWrapper().classList.remove('active');
        this.slideSchedulerWrapper(this.getMinSchedulerWrapperSlidePosition(), function() {
            this.setMobileDateNavigatorVisible(this.isMobileDateNavigatorVisible);
        }.bind(this));
    };

    CalendarApp.prototype.setMobileDateNavigatorVisible = function(visible) {
        this.getMobileDateNavigatorWrapper().style.visibility = visible ? '' : 'hidden';
    };

    CalendarApp.prototype.slideSchedulerWrapper = function(position, onCompleteCallback) {
        this.schedulerWrapperSlidePosition = position;
        ASPx.AnimationHelper.slideTo(this.getSchedulerWrapper(), {
            to: position,
            direction: ASPx.AnimationHelper.SLIDE_VERTICAL_DIRECTION,
            onComplete: onCompleteCallback
        });
    };

    CalendarApp.prototype.getMaxSchedulerWrapperSlidePosition = function() {
        return this.getMobileDateNavigatorWrapper().offsetHeight - 3;
    };

    CalendarApp.prototype.getMinSchedulerWrapperSlidePosition = function() {
        return 0;
    };

    CalendarApp.prototype.getDateNavigators = function() {
        return ASPxClientControl.GetControlCollection().GetControlsByType(ASPxClientCalendar);
    };

    CalendarApp.prototype.getDateNavigatorInternal = function(predicate) {
        var dateNavigators = this.getDateNavigators();
        for(var i = 0, dateNavigator; dateNavigator = dateNavigators[i]; i++) {
            if(predicate(dateNavigator))
                return dateNavigator;
        }

        return null;
    };

    CalendarApp.prototype.getDateNavigator = function() {
        var leftPanelElement = appLeftPanel.GetMainElement();
        return this.getDateNavigatorInternal(function(dateNavigator) {
            return ASPx.GetIsParent(leftPanelElement, dateNavigator.GetMainElement());
        }.bind(this));
    };

    CalendarApp.prototype.getMobileDateNavigator = function() {
        var leftPanelElement = appLeftPanel.GetMainElement();
        return this.getDateNavigatorInternal(function(dateNavigator) {
            return !ASPx.GetIsParent(leftPanelElement, dateNavigator.GetMainElement());
        }.bind(this));
    };

    CalendarApp.prototype.updateMobileDateNavigatorEventHandlers = function() {
        var mobileDateNavigator = this.getMobileDateNavigator();

        if(!this.lastMobileDateNavigator || mobileDateNavigator === this.lastMobileDateNavigator)
            return;

        this.lastMobileDateNavigator.SelectionChanged.RemoveHandler(this.eventHandlers.onMobileDateNavigatorSelectionChanged);
        this.lastMobileDateNavigator = mobileDateNavigator;
        this.lastMobileDateNavigator.SelectionChanged.AddHandler(this.eventHandlers.onMobileDateNavigatorSelectionChanged = this.onMobileDateNavigatorSelectionChanged.bind(this));
    };

    CalendarApp.prototype.onMobileDateNavigatorSelectionChanged = function(s, e) {
        this.closeMobileDateNavigator();
    };

    /* Override */
    CalendarApp.prototype.onLayoutBreakpointChanged = function(previousLayoutBreakpoint) {
        App.prototype.onLayoutBreakpointChanged.call(this, previousLayoutBreakpoint);
    };

    CalendarApp.prototype.prepareViewBeforeMobileState = function() {
        this.getMobileViewVisibleIntervalWrapper().style.display = '';
        this.appTitleLabel.SetVisible(false);
        App.prototype.prepareViewBeforeMobileState.call(this);
        this.synchronizeViewSelectorWithScheduler();
        this.mobileViewSelector.SetVisible(true);
        this.getViewNavigatorToolbar().style.display = 'none';
        this.getDateNavigatorWrapper().style.display = 'none';
        this.getAppContentToolbarElement().style.display = 'none';
        this.needOpenViewForm = !!this.scheduler.GetSelectedAppointmentIds().length;
        this.updateMobileDateNavigatorEventHandlers();
    };

    CalendarApp.prototype.prepareViewAfterMobileState = function() {
        this.getMobileViewVisibleIntervalWrapper().style.display = 'none';
        this.appTitleLabel.SetVisible(true);
        App.prototype.prepareViewAfterMobileState.call(this);
        this.mobileViewSelector.SetVisible(false);
        this.getViewNavigatorToolbar().style.display = '';
        this.closeMobileSearch();
        this.getDateNavigatorWrapper().style.display = '';
        this.setMobileDateNavigatorVisible(false);
        this.closeMobileDateNavigator();
        this.getAppContentToolbarElement().style.display = '';
        this.isMobileDateNavigatorVisible = false;
        this.updateContentMenu();
    };

    CalendarApp.prototype.setTitle = function(title) {
        if(this.isMobileView() && title === this.getAppTitle()) {
            this.getMobileViewVisibleIntervalWrapper().style.display = '';
            this.appTitleLabel.SetVisible(false);
        }
        else {
            this.getMobileViewVisibleIntervalWrapper().style.display = 'none';
            this.appTitleLabel.SetVisible(true);
        }
        App.prototype.setTitle.call(this, title);
    };

    CalendarApp.prototype.onMobileSearchBoxButtonClick = function(s, e) {
        this.mobileSearchBoxActionsMap[e.buttonIndex]();
    };

    CalendarApp.prototype.onSearchBoxButtonClick = function(s, e) {
        this.search();
    };

    CalendarApp.prototype.updateContentMenu = function() {
        var selectedAppointmentIds = this.scheduler.GetSelectedAppointmentIds();
        var visible = selectedAppointmentIds.length === 1 && this.scheduler.GetAppointmentById(selectedAppointmentIds[0]);
        var menuItems = ['open', 'delete',];
        App.setMenuItemsVisible(this.contentMenu, visible, menuItems);
    };

    /* Override */
    CalendarApp.prototype.onTopLeftMenuBackButtonItemClick = function(s, e) {
        if (this.isMobileView() && this.getCurrentForm() === this.getEditForm() && this.currentAptID !== null)
            this.openNewForm(this.getViewForm(), { appointmentID: this.currentAptID });
        else
            this.closeCurrentForm();
    };

    /* Html Elements */
    CalendarApp.prototype.getDateNavigatorWrapper = function() {
        if(!this.dateNavigatorWrapper)
            this.dateNavigatorWrapper = document.getElementsByClassName('date-navigator-wrapper')[0];
        return this.dateNavigatorWrapper;
    };

    CalendarApp.prototype.getMobileDateNavigatorWrapper = function() {
        if(!this.mobileDateNavigatorWrapper)
            this.mobileDateNavigatorWrapper = document.getElementsByClassName('mobile-date-navigator-wrapper')[0];
        return this.mobileDateNavigatorWrapper;
    };

    CalendarApp.prototype.getSchedulerWrapper = function() {
        if(!this.schedulerWrapper)
            this.schedulerWrapper = document.getElementsByClassName('scheduler-wrapper')[0];
        return this.schedulerWrapper;
    };

    CalendarApp.prototype.getMobileViewVisibleInterval = function() {
        return document.getElementsByClassName('view-visible-interval')[0];
    };

    CalendarApp.prototype.getMobileViewVisibleIntervalWrapper = function() {
        return document.getElementsByClassName('view-visible-interval-wrapper')[0];
    };

    CalendarApp.prototype.getViewNavigatorToolbar = function() {
        if(!this.viewNavigatorToolbar)
            this.viewNavigatorToolbar = document.getElementsByClassName('dxscToolbarContainer_Office365')[0];
        return this.viewNavigatorToolbar;
    };

    CalendarApp.prototype.getMobileHeaderRightContent = function() {
        return document.getElementsByClassName('mobile-header-right-content')[0];
    };

    CalendarApp.prototype.getAppointmentEditFormBackgroundElement = function() {
        return document.getElementsByClassName('appointment-edit-form-background')[0];
    };

    CalendarApp.prototype.stretchSchedulerToContentWrapper = function() {
        this.scheduler.SetHeight(App.getWindowHeight() - this.topPanel.GetHeight() - this.bottomPanel.GetHeight() - this.getAppContentToolbarElement().clientHeight);
    };

    CalendarApp.prototype.synchronizeViewSelectorWithScheduler = function () {
        mobileViewSelector.SetSelectedItem(mobileViewSelector.GetItemByName(scheduler.GetActiveViewType()));
    };

    CalendarApp.prototype.updateSchedulerWrapper = function () {
        if (scheduler.GetActiveViewType() === 'Month')
            this.getSchedulerWrapper().classList.add('month-view');
        else
            this.getSchedulerWrapper().classList.remove('month-view');
    };

    window.CalendarApp = CalendarApp;

    App.createInstance = function(s, e) {
        return new CalendarApp(scheduler);
    };

    /* Control event handlers */
    ControlHandlers.onMobileViewSelector = function(s, e) {
        app.closeMobileDateNavigator();
        app.setPanelVisible(app.currentExpandedPanel);
        setTimeout(function() {
            App.CallbackHelper.DoCallback(app.scheduler, function() { app.scheduler.SetActiveViewType(e.item.name); }, "changeView");
        }, 300);

    };

    var skipHandle = false;
    ControlHandlers.onResourcesListBoxItemClick = function(s, e) {
        if(skipHandle)
            return;
        if(s.GetSelectedIndices().length)
            App.CallbackHelper.DoCallback(app.scheduler, function() { app.scheduler.Refresh(); }, "refresh");
        else {
            skipHandle = true;
            s.SelectIndex(e.index);
            skipHandle = false;
        }
    };

    ControlHandlers.onContentMenuItemClick = function(s, e) {
        app.contentMenuActionsMap[e.item.name](s, e);
    };

    ControlHandlers.onSchedulerAppointmentsSelectionChanged = function(s, e) {
        app.needOpenViewForm = true;
        setTimeout(function() { app.needOpenViewForm = false; }, App.Constants.WAITING_LONG_TAP);

        if(!app.isMobileView())
            app.updateContentMenu();
    };

    ControlHandlers.onSchedulerAppointmentClick = function(s, e) {
        if(app.isMobileView()) {
            e.handled = true;
            app.waitingDoubleClickTimeout = setTimeout(function() {
                if(app.needOpenViewForm && !app.getCurrentForm())
                    app.openNewForm(app.getViewForm(), { appointmentID: e.appointmentId });
                app.needOpenViewForm = !!app.scheduler.GetSelectedAppointmentIds().length;
            }, App.Constants.WAITING_DOUBLE_CLICK_EVENT);
        }
    };

    ControlHandlers.onSchedulerAppointmentDoubleClick = function(s, e) {
        app.needOpenViewForm = false;
        e.handled = true;
        if(app.isMobileView())
            clearTimeout(app.waitingDoubleClickTimeout);
        else
            app.openNewForm(app.getViewForm(), { appointmentID: e.appointmentId });
    };

    ControlHandlers.onSchedulerAppointmentDrag = function(s, e) {
        app.needOpenViewForm = false;
    };

    ControlHandlers.onSchedulerAppointmentResize = function(s, e) {
        app.needOpenViewForm = false;
    };

    ControlHandlers.onSchedulerEndCallback = function(s, e) {
        if(app.isMobileView())
            app.updateMobileDateNavigatorEventHandlers();
    };

    ControlHandlers.onSchedulerActiveViewChanged = function (s, e) {
        app.synchronizeViewSelectorWithScheduler();        
        app.updateSchedulerWrapper();
        app.adjustPostponeLayout();
    };

    ControlHandlers.onSchedulerAppointmentFormPopupContainerShown = function(s, e) {
        if(app.isMobileView()) 
            return;
        var currentAppointmentId = scheduler.GetSelectedAppointmentIds()[0];
        if(!app.getCurrentForm())
            app.openNewForm(app.getEditForm(), { appointmentID: currentAppointmentId, fromSchedulerUI: true });
    };

    ControlHandlers.onSchedulerAppointmentFormPopupContainerClosing = function(s, e) {
        if(app.isMobileView()) 
            return;
        if(app.getCurrentForm() === app.getEditForm() && s.name.indexOf('RecurAptEdit') === -1)
            app.closeCurrentForm({ fromSchedulerUI: true });
    };

    ControlHandlers.onSchedulerAppointmentToolTipShowing = function(s, e) {
        e.cancel = app.isMobileView();
    };

    ControlHandlers.onSchedulerAppointmentDeleting = function(s, e) {
        if(app.isMobileView() && app.getCurrentForm() === Forms.view)
            return;
        e.cancel = !confirm(app.confirmDeleteAppointment);
    };
})();