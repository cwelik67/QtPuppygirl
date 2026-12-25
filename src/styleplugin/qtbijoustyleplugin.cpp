#include "qtbijoustyleplugin.h"
#include "qtbijoustyle.h"

QtBijouStylePlugin::QtBijouStylePlugin() : QStylePlugin() {}
QtBijouStylePlugin::~QtBijouStylePlugin() {}
QStyle* QtBijouStylePlugin::create(const QString& key) {
  if (QString::compare(key, QLatin1String("qtbijou"), Qt::CaseInsensitive) != 0)
    return nullptr;
  return new QtBijouStyle();
}

#include "moc_qtbijoustyleplugin.cpp"
