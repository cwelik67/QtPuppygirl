#ifndef QTBIJOUTWEAK_H
#define QTBIJOUTWEAK_H

// QtBijou-specific tweaks that can be applied to QWidgets. These should not
// impact the functionality of the software, but may provide minor visual
// improvements when QtBijou is used as the QStyle.

namespace QtBijou {
namespace Tweak {

// "_qtbijou_menubar_no_ruler"
//
// myMenuBar->setProperty(QtBijou::Tweak::menubar_no_ruler, true);
//
// Causes a QMenuBar to omit the bottom scalloped lace trim. Useful for windows
// where the main content widget spans the full width of the window and the
// visual boundary is already clear.
extern const char* const menubar_no_ruler;

} // namespace Tweak
} // namespace QtBijou
#endif
