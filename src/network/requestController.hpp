#ifndef REQUESTCONTROLLER_HPP
#define REQUESTCONTROLLER_HPP

#include "apiclient.hpp"
#include <QObject>
#include <QFutureWatcher>
#include <QString>
#include <QVariantList>

#include <memory>

class RequestController: public QObject
{
    //  prop biundings
    Q_OBJECT
    Q_PROPERTY(bool loading READ loading NOTIFY loadingChanged)
    Q_PROPERTY(int statusCode READ statusCode NOTIFY responseChanged)
    Q_PROPERTY(QString responseBody READ rawResponseBody NOTIFY responseChanged)
    Q_PROPERTY(QString rawResponseBody READ rawResponseBody NOTIFY responseChanged)
    Q_PROPERTY(QString responseHeaders READ responseHeaders NOTIFY responseChanged)
    Q_PROPERTY(QString errorMessage READ errorMessage NOTIFY responseChanged)
    Q_PROPERTY(qint64 responseTimeMs READ responseTimeMs NOTIFY responseChanged)
    // i can alreadytell this is gonna fucking obliterate my time im gonna get so many errors.
    public:
        explicit RequestController(QObject* parent = nullptr);
        bool loading() const;
        int statusCode() const;
        QString responseBody() const;
        QString rawResponseBody() const;
        QString responseHeaders() const;
        QString errorMessage() const;
        qint64 responseTimeMs() const;

        Q_INVOKABLE void sendRequest(const QString& method, const QString& url, const QVariantList& params,
        const QVariantList& headers, const QString& body);

    signals: 
        void loadingChanged();
        void responseChanged();
    private: // idk if reviewers read this but bro im watching this naruto what if where naruto leaves with sasuke away froim the village and i swear this has to be so ggay man literally why is it fated bl
        void setLoading(bool value);
        void setError(const QString& message);
        void handleRequestFinished();
        std::shared_ptr<ApiClient> apiClient_;
        QFutureWatcher<Response> watcher_;
        //init
        bool loading_ = false;
        int statuscode_ = 0;
        QString rawResponseBody_;
        QString responseHeaders_;
        QString errorMessage_;
        qint64 responseTimeMs_ =0;
};
#endif // literally variables unlike qt  widgets shitty hpp thingy