import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 940
    height: 760
    title: "QtBijou Puppygirl QQC2"

    color: palette.window

    menuBar: MenuBar {
        Menu {
            title: "File"
            MenuItem { text: "Paw Checked"; checkable: true; checked: true }
            MenuItem { text: "Open" }
            MenuSeparator { }
            MenuItem { text: "Quit"; onTriggered: Qt.quit() }
        }
        Menu {
            title: "Edit"
            MenuItem { text: "Cut" }
            MenuItem { text: "Copy" }
            MenuItem { text: "Paste" }
        }
        Menu {
            title: "Puppy"
            MenuItem { text: "Treats" }
        }
    }

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton { text: "Collar" }
            ToolSeparator { }
            ToolButton { text: "Toggle"; checkable: true; checked: true }
            ToolButton { text: "Bell" }
            Item { Layout.fillWidth: true }
            PageIndicator { count: 5; currentIndex: 2 }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 14

        GroupBox {
            title: "Buttons & Paws"
            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent
                spacing: 10

                RowLayout {
                    spacing: 14

                    Button { text: "Normal" }
                    Button { text: "Default"; highlighted: true }
                    Button { text: "Toggled"; checkable: true; checked: true }
                    Button { text: "Disabled"; enabled: false }
                    RoundButton { text: "🐾"; highlighted: true }
                }

                RowLayout {
                    spacing: 16

                    CheckBox { text: "Paw Check"; checked: true }
                    CheckBox { text: "Tristate"; tristate: true; checkState: Qt.PartiallyChecked }
                    RadioButton { text: "Paw Brooch"; checked: true }
                    RadioButton { text: "Option B" }
                    Switch { text: "Collar Switch"; checked: true }
                    Switch { text: "Off" }
                }
            }
        }

        GroupBox {
            title: "Collars, Dials & Inputs"
            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent
                spacing: 10

                TabBar {
                    Layout.fillWidth: true
                    TabButton { text: "Kennel" }
                    TabButton { text: "Treats" }
                    TabButton { text: "Toys" }
                }

                RowLayout {
                    spacing: 12
                    ComboBox {
                        model: ["Paw Pink", "Collar Bell", "Cream Trim", "Cocoa Ears"]
                        currentIndex: 1
                    }
                    SpinBox { value: 42 }
                    TextField { text: "Paws, collars & bells"; Layout.fillWidth: true }
                }

                RowLayout {
                    spacing: 16
                    Layout.fillWidth: true

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        Slider {
                            Layout.fillWidth: true
                            value: 0.62
                        }

                        ProgressBar {
                            Layout.fillWidth: true
                            value: 0.68
                        }

                        ProgressBar {
                            Layout.fillWidth: true
                            indeterminate: true
                        }
                    }

                    Dial {
                        value: 0.72
                        implicitWidth: 78
                        implicitHeight: 78
                    }

                    BusyIndicator {
                        running: true
                        implicitWidth: 48
                        implicitHeight: 48
                    }
                }
            }
        }

        GroupBox {
            title: "Scrollable Treats"
            Layout.fillWidth: true
            Layout.fillHeight: true

            ScrollView {
                anchors.fill: parent
                clip: true

                TextArea {
                    text: Array.from({ length: 30 }, (_, i) => "Line " + (i + 1) + " - paw prints, floppy ears, collars & bells").join("\n")
                    readOnly: true
                    wrapMode: TextArea.NoWrap
                }
            }
        }
    }
}
