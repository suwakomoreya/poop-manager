#include "requestController.hpp"
#include <QtConcurrent/QtConcurrentRun>
#include <QJsonDocument>
#include <QJsonParseError>
#include <QStringList>
#include <QUrl>
#include <QUrlQuery>
#include <QVariantMap>
namespace {
    QString fromStdString(const std::string& value){
        return QString::fromUtf8(value.data(), static_cast<qsizetype>(value.size()));

    }
    QVariantMap rowToMap(const QVariant& row){
        return row.toMap();
    } // namespace
    RequestController::RequestController(QObject* parent) : QObject(parent), apiClient_(std::make_shared<ApiClient>()){
        connect(&watcher_, &QFutureWatcher<Response>::finished,this,&RequestController::handleRequestFinished);
    }
    bool RequestController::loading() const{
        return loading_;
    }
    int RequestController::statusCode() const{
        return statuscode_;
    }
    QString RequestController::responseBody() const{
        if(rawResponseBody_.isEmpty() && !errorMessage_.isEmpty()){
            return errorMessage_;
        }
        QJsonParseError parseError;
        const QJsonDocument document = QJsonDocument::fromJson(rawResponseBody_.toUtf8(), &parseError);
        if(parseError.error == QJsonParseError::NoError && !document.isNull()){
            return QString::fromUtf8(document.toJson(QJsonDocument::Indented));
        }
        return rawResponseBody_;
        
    }
    QString RequestController::rawResponseBody() const{
        return rawResponseBody_;
    }
    QString RequestController::responseHeaders() const{
        return responseHeaders_;
    }
    QString RequestController::errorMessage() const{
        return errorMessage_;
    }
    qint64 RequestController::responseTimeMs() const{
        return responseTimeMs_;
    }
    void RequestController::setLoading(bool value){
        if(loading_ == value){
            return;
        }
        loading_ = value;
        emit loadingChanged();
    }
    //error
    void RequestController::setError(const QString& message){
        statuscode_ = 0;
        rawResponseBody_.clear();
        responseHeaders_.clear();
        responseTimeMs_ = 0;
        errorMessage_ = message;
        emit responseChanged();
    }
    //request send
    void RequestController::sendRequest(const QString& method, const QString& url, const QVariantList& params, const QVariantList& headers, const QString& body){
        if(loading_){
            return;
        }
        const QString cleanUrl = url.trimmed();
        const QUrl parsedUrl(cleanUrl);
        const QString scheme = parsedUrl.scheme().toLower();

        if(cleanUrl.isEmpty() || !parsedUrl.isValid() || parsedUrl.host().isEmpty( ) || 
    (scheme != QStringLiteral("http") && scheme != QStringLiteral("https"))){
        setError(QStringLiteral("enter a valid http or https url,(https:// or http://)"));
        return;
    }
    const QString cleanMethod = method.trimmed().toUpper();
    const QStringList supportedMethods = {
        QStringLiteral("GET"), QStringLiteral("POST"),
        QStringLiteral("PUT"), QStringLiteral("PATCH"), QStringLiteral("DELETE")
    };
    if(!supportedMethods.contains(cleanMethod)){
        setError(QStringLiteral("select a supported http method"));
        return;
    }

    //request detial
    
}










}
