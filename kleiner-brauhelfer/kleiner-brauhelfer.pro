!versionAtLeast(QT_VERSION, 6.10.0):error("Use at least Qt 6.10.0")

QT += core sql gui widgets quick svg svgwidgets xml
QT += printsupport
QT += network

ORGANIZATION = kleiner-brauhelfer
TARGET = kleiner-brauhelfer-2

VER_MAJ = 2
VER_MIN = 6
VER_PAT = 5
VERSION = $$sprintf("%1.%2.%3", $$VER_MAJ, $$VER_MIN, $$VER_PAT)
DEFINES += VER_MAJ=\"$$VER_MAJ\" VER_MIN=\"$$VER_MIN\" VER_PAT=\"$$VER_PAT\"

TEMPLATE = app
DEFINES += ORGANIZATION=\\\"$$ORGANIZATION\\\" TARGET=\\\"$$TARGET\\\" VERSION=\\\"$$VERSION\\\"

win32:RC_ICONS += icon.ico
macx:ICON = icon.icns

CONFIG += c++11
DEFINES += QT_DEPRECATED_WARNINGS
CONFIG += warn_on

DESTDIR = $$OUT_PWD/../bin

LIBS += -L$$OUT_PWD/../bin/ -lkleiner-brauhelfer-core
INCLUDEPATH += $$PWD/../kleiner-brauhelfer-core
DEPENDPATH += $$PWD/../kleiner-brauhelfer-core
DEFINES += KLEINERBRAUHELFERCORE_LIBRARY_STATIC
win32: PRE_TARGETDEPS += $$OUT_PWD/../bin/kleiner-brauhelfer-core.lib
unix: PRE_TARGETDEPS += $$OUT_PWD/../bin/libkleiner-brauhelfer-core.a

LIBS += -L$$OUT_PWD/../bin/ -lqlitehtml
INCLUDEPATH += $$PWD/../qlitehtml
DEPENDPATH += $$PWD/../qlitehtml
DEFINES += QLITEHTML_STATIC_LIBRARY
win32: PRE_TARGETDEPS += $$OUT_PWD/../bin/qlitehtml.lib
unix: PRE_TARGETDEPS += $$OUT_PWD/../bin/libqlitehtml.a

SOURCES += \
    main.cpp \
    mainwindow.cpp \
    settings.cpp \
    tababfuellen.cpp \
    tabbraudaten.cpp \
    tabgaerverlauf1.cpp \
    tabgaerverlauf2.cpp \
    tabrezept.cpp \
    tabsudauswahl.cpp \
    tabsudauswahl_sudinfo.cpp \
    templatetags.cpp \
    charts/chart3.cpp \
    charts/chartabfuelldaten.cpp \
    charts/chartausbeute.cpp \
    charts/chartbase.cpp \
    charts/chartbraudaten.cpp \
    charts/charthopfen.cpp \
    charts/chartmaischplan.cpp \
    charts/chartmalz.cpp \
    charts/chartrestextrakt.cpp \
    charts/qcustomplot.cpp \
    commands/setmodeldatacommand.cpp \
    commands/undostack.cpp \
    dialogs/dlgabout.cpp \
    dialogs/dlgabstract.cpp \
    dialogs/dlgausruestung.cpp \
    dialogs/dlgbewertungen.cpp \
    dialogs/dlgbrauuebersicht.cpp \
    dialogs/dlgcheckupdate.cpp \
    dialogs/dlgdatabasecleaner.cpp \
    dialogs/dlgdatenbank.cpp \
    dialogs/dlgeinstellungen.cpp \
    dialogs/dlgetikett.cpp \
    dialogs/dlghilfe.cpp \
    dialogs/dlgimportexport.cpp \
    dialogs/dlgmaischplanmalz.cpp \
    dialogs/dlgphmalz.cpp \
    dialogs/dlgprintout.cpp \
    dialogs/dlgrestextrakt.cpp \
    dialogs/dlgrichtexteditor.cpp \
    dialogs/dlgrohstoffe.cpp \
    dialogs/dlgrohstoffauswahl.cpp \
    dialogs/dlgrohstoffeabziehen.cpp \
    dialogs/dlgrohstoffvorlage.cpp \
    dialogs/dlgsudteilen.cpp \
    dialogs/dlgtableview.cpp \
    dialogs/dlguebernahmerezept.cpp \
    dialogs/dlgverdampfung.cpp \
    dialogs/dlgvolumen.cpp \
    dialogs/dlgwasseraufbereitung.cpp \
    dialogs/dlgwasserprofile.cpp \
    helper/htmlhighlighter.cpp \
    helper/mustache.cpp \
    helper/obrama.cpp \
    model/checkboxdelegate.cpp \
    model/comboboxdelegate.cpp \
    model/datedelegate.cpp \
    model/datetimedelegate.cpp \
    model/doublespinboxdelegate.cpp \
    model/dsvtablemodel.cpp \
    model/ebcdelegate.cpp \
    model/ingredientnamedelegate.cpp \
    model/linklabeldelegate.cpp \
    model/phmalzdelegate.cpp \
    model/ratingdelegate.cpp \
    model/restextraktdelegate.cpp \
    model/sudnamedelegate.cpp \
    model/sudwochedelegate.cpp \
    model/spinboxdelegate.cpp \
    model/tagglobaldelegate.cpp \
    model/textdelegate.cpp \
    widgets/checkbox.cpp \
    widgets/combobox.cpp \
    widgets/dateedit.cpp \
    widgets/datetimeedit.cpp \
    widgets/docktitlebar.cpp \
    widgets/doublespinbox.cpp \
    widgets/doublespinboxsud.cpp \
    widgets/filterbuttonlager.cpp \
    widgets/filterbuttonsud.cpp \
    widgets/lineedit.cpp \
    widgets/proxystyle.cpp \
    widgets/pushbutton.cpp \
    widgets/radiobutton.cpp \
    widgets/spinbox.cpp \
    widgets/spinboxsud.cpp \
    widgets/svgview.cpp \
    widgets/tableview.cpp \
    widgets/timeedit.cpp \
    widgets/toolbutton.cpp \
    widgets/wdgabstractproxy.cpp \
    widgets/wdganhang.cpp \
    widgets/wdgbemerkung.cpp \
    widgets/wdghefegabe.cpp \
    widgets/wdghopfengabe.cpp \
    widgets/wdgmalzgabe.cpp \
    widgets/wdgrast.cpp \
    widgets/wdgrating.cpp \
    widgets/wdgsudstatus.cpp \
    widgets/wdgwasseraufbereitung.cpp \
    widgets/wdgweiterezutatgabe.cpp \
    widgets/webview.cpp \
    widgets/wdgwebvieweditable.cpp \
    widgets/widgetdecorator.cpp

HEADERS += \
    definitionen.h \
    mainwindow.h \
    settings.h \
    tababfuellen.h \
    tabbraudaten.h \
    tabgaerverlauf1.h \
    tabgaerverlauf2.h \
    tabrezept.h \
    tabsudauswahl.h \
    templatetags.h \
    charts/chart3.h \
    charts/chartabfuelldaten.h \
    charts/chartausbeute.h \
    charts/chartbase.h \
    charts/chartbraudaten.h \
    charts/charthopfen.h \
    charts/chartmaischplan.h \
    charts/chartmalz.h \
    charts/chartrestextrakt.h \
    charts/qcustomplot.h \
    commands/setmodeldatacommand.h \
    commands/undostack.h \
    dialogs/dlgabout.h \
    dialogs/dlgabstract.h \
    dialogs/dlgabstract-inl.h \
    dialogs/dlgausruestung.h \
    dialogs/dlgbewertungen.h \
    dialogs/dlgbrauuebersicht.h \
    dialogs/dlgcheckupdate.h \
    dialogs/dlgdatabasecleaner.h \
    dialogs/dlgdatenbank.h \
    dialogs/dlgeinstellungen.h \
    dialogs/dlgetikett.h \
    dialogs/dlghilfe.h \
    dialogs/dlgimportexport.h \
    dialogs/dlgmaischplanmalz.h \
    dialogs/dlgphmalz.h \
    dialogs/dlgprintout.h \
    dialogs/dlgrestextrakt.h \
    dialogs/dlgrichtexteditor.h \
    dialogs/dlgrohstoffe.h \
    dialogs/dlgrohstoffauswahl.h \
    dialogs/dlgrohstoffeabziehen.h \
    dialogs/dlgrohstoffvorlage.h \
    dialogs/dlgsudteilen.h \
    dialogs/dlgtableview.h \
    dialogs/dlguebernahmerezept.h \
    dialogs/dlgverdampfung.h \
    dialogs/dlgvolumen.h \
    dialogs/dlgwasseraufbereitung.h \
    dialogs/dlgwasserprofile.h \
    helper/htmlhighlighter.h \
    helper/mustache.h \
    helper/obrama.h \
    model/checkboxdelegate.h \
    model/comboboxdelegate.h \
    model/datedelegate.h \
    model/datetimedelegate.h \
    model/doublespinboxdelegate.h \
    model/dsvtablemodel.h \
    model/ebcdelegate.h \
    model/ingredientnamedelegate.h \
    model/linklabeldelegate.h \
    model/phmalzdelegate.h \
    model/ratingdelegate.h \
    model/restextraktdelegate.h \
    model/sudnamedelegate.h \
    model/sudwochedelegate.h \
    model/spinboxdelegate.h \
    model/tagglobaldelegate.h \
    model/textdelegate.h \
    widgets/checkbox.h \
    widgets/combobox.h \
    widgets/dateedit.h \
    widgets/datetimeedit.h \
    widgets/docktitlebar.h \
    widgets/doublespinbox.h \
    widgets/doublespinboxsud.h \
    widgets/filterbuttonlager.h \
    widgets/filterbuttonsud.h \
    widgets/lineedit.h \
    widgets/proxystyle.h \
    widgets/pushbutton.h \
    widgets/radiobutton.h \
    widgets/spinbox.h \
    widgets/spinboxsud.h \
    widgets/svgview.h \
    widgets/tableview.h \
    widgets/timeedit.h \
    widgets/toolbutton.h \
    widgets/wdgabstractproxy.h \
    widgets/wdganhang.h \
    widgets/wdgbemerkung.h \
    widgets/wdghefegabe.h \
    widgets/wdghopfengabe.h \
    widgets/wdgmalzgabe.h \
    widgets/wdgrast.h \
    widgets/wdgrating.h \
    widgets/wdgsudstatus.h \
    widgets/wdgwasseraufbereitung.h \
    widgets/wdgweiterezutatgabe.h \
    widgets/webview.h \
    widgets/wdgwebvieweditable.h \
    widgets/widgetdecorator.h

FORMS += \
    mainwindow.ui \
    tababfuellen.ui \
    tabbraudaten.ui \
    tabgaerverlauf1.ui \
    tabgaerverlauf2.ui \
    tabrezept.ui \
    tabsudauswahl.ui \
    dialogs/dlgabout.ui \
    dialogs/dlgausruestung.ui \
    dialogs/dlgbewertungen.ui \
    dialogs/dlgbrauuebersicht.ui \
    dialogs/dlgcheckupdate.ui \
    dialogs/dlgdatabasecleaner.ui \
    dialogs/dlgdatenbank.ui \
    dialogs/dlgeinstellungen.ui \
    dialogs/dlgetikett.ui \
    dialogs/dlghilfe.ui \
    dialogs/dlgimportexport.ui \
    dialogs/dlgmaischplanmalz.ui \
    dialogs/dlgphmalz.ui \
    dialogs/dlgprintout.ui \
    dialogs/dlgrestextrakt.ui \
    dialogs/dlgrichtexteditor.ui \
    dialogs/dlgrohstoffe.ui \
    dialogs/dlgrohstoffauswahl.ui \
    dialogs/dlgrohstoffeabziehen.ui \
    dialogs/dlgrohstoffvorlage.ui \
    dialogs/dlgsudteilen.ui \
    dialogs/dlgtableview.ui \
    dialogs/dlguebernahmerezept.ui \
    dialogs/dlgverdampfung.ui \
    dialogs/dlgvolumen.ui \
    dialogs/dlgwasseraufbereitung.ui \
    dialogs/dlgwasserprofile.ui \
    widgets/wdganhang.ui \
    widgets/wdgbemerkung.ui \
    widgets/wdghefegabe.ui \
    widgets/wdghopfengabe.ui \
    widgets/wdgmalzgabe.ui \
    widgets/wdgrast.ui \
    widgets/wdgrating.ui \
    widgets/wdgwasseraufbereitung.ui \
    widgets/wdgweiterezutatgabe.ui \
    widgets/wdgwebvieweditable.ui

RESOURCES += \
    data.qrc \
    images.qrc \
    translations.qrc

TRANSLATIONS += \
    translations/kbh_en.ts \
    translations/kbh_nl.ts \
    translations/kbh_sv.ts

TR_EXCLUDE += dialogs/dlgabstract-inl.h
