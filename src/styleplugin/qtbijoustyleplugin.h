#ifndef QTBIJOUSTYLEPLUGIN_H
#define QTBIJOUSTYLEPLUGIN_H
#include <QtWidgets/qstyleplugin.h>

class QtBijouStylePlugin : public QStylePlugin {
  Q_OBJECT
  Q_PLUGIN_METADATA(IID QStyleFactoryInterface_iid FILE
                    "qtbijoustyleplugin.json")
public:
  QtBijouStylePlugin();
  ~QtBijouStylePlugin();
  QStyle* create(const QString& key) override;
};
#endif
