#include "requestcontroller.hpp"

#include <QtConcurrent/QtConcurrentRun>

#include <QJsonDocument>
#include <QJsonParseError>
#include <QStringList>
#include <QUrl>
#include <QUrlQuery>
#include <QVariantMap>

namespace {

QString fromStdString(const std::string& value)
{
    return QString::fromUtf8(value.data(), static_cast<qsizetype>(value.size()));
}

QVariantMap rowToMap(const QVariant& row)
{
    return row.toMap();
}

} // namespace

RequestController::RequestController(QObject* parent)
    : QObject(parent),
    apiClient_(std::make_shared<ApiClient>())
{
    connect(&watcher_, &QFutureWatcher<Response>::finished,
            this, &RequestController::handleRequestFinished);
}

bool RequestController::loading() const
{
    return loading_;
}

int RequestController::statusCode() const
{
    return statuscode_;
}

QString RequestController::responseBody() const
{
    if (rawResponseBody_.isEmpty() && !errorMessage_.isEmpty()) {
        return errorMessage_;
    }

    QJsonParseError parseError;
    const QJsonDocument document = QJsonDocument::fromJson(rawResponseBody_.toUtf8(), &parseError);
    if (parseError.error == QJsonParseError::NoError && !document.isNull()) {
        return QString::fromUtf8(document.toJson(QJsonDocument::Indented));
    }

    return rawResponseBody_;
}

QString RequestController::rawResponseBody() const
{
    return rawResponseBody_;
}

QString RequestController::responseHeaders() const
{
    return responseHeaders_;
}

QString RequestController::errorMessage() const
{
    return errorMessage_;
}

qint64 RequestController::responseTimeMs() const
{
    return responseTimeMs_;
}

void RequestController::setLoading(bool value)
{
    if (loading_ == value) {
        return;
    }

    loading_ = value;
    emit loadingChanged();
}

void RequestController::setError(const QString& message)
{
    statuscode_ = 0;
    rawResponseBody_.clear();
    responseHeaders_.clear();
    responseTimeMs_ = 0;
    errorMessage_ = message;
    emit responseChanged();
}
// send the request( well its in teh name)
void RequestController::sendRequest(const QString& method,
                                    const QString& url,
                                    const QVariantList& params,
                                    const QVariantList& headers,
                                    const QString& body)
{
    if (loading_) {
        return;
    }

    const QString cleanUrl = url.trimmed();
    const QUrl parsedUrl(cleanUrl);
    const QString scheme = parsedUrl.scheme().toLower();

    if (cleanUrl.isEmpty() || !parsedUrl.isValid() || parsedUrl.host().isEmpty()
        || (scheme != QStringLiteral("http") && scheme != QStringLiteral("https"))) {
        setError(QStringLiteral("enter a valid HTTP or HTTPS URL,  https:// or http://"));
        return;
    }

    const QString cleanMethod = method.trimmed().toUpper();
    const QStringList supportedMethods = {
        QStringLiteral("GET"), QStringLiteral("POST"), QStringLiteral("PUT"),
        QStringLiteral("PATCH"), QStringLiteral("DELETE")
    };
    if (!supportedMethods.contains(cleanMethod)) {
        setError(QStringLiteral("select a supported HTTP method"));
        return;
    }

    Request request;
    request.url = cleanUrl.toUtf8().toStdString();
    request.method = cleanMethod.toStdString();
    request.body = body.toUtf8().toStdString();

    QUrlQuery query(parsedUrl);
    for (const QVariant& item : params) {
        const QVariantMap pair = rowToMap(item);
        const QString key = pair.value(QStringLiteral("key")).toString().trimmed();
        const QString value = pair.value(QStringLiteral("value")).toString();

        if (key.isEmpty() && value.trimmed().isEmpty()) {
            continue;
        }
        if (key.isEmpty()) {
            setError(QStringLiteral("every query parameter needs a key"));
            return;
        }

        query.addQueryItem(key, value);
    }
    QUrl finalUrl = parsedUrl;
    finalUrl.setQuery(query);
    request.url = finalUrl.toString(QUrl::FullyEncoded).toUtf8().toStdString();

    for (const QVariant& item : headers) {
        const QVariantMap pair = rowToMap(item);
        const QString name = pair.value(QStringLiteral("key")).toString().trimmed();
        const QString value = pair.value(QStringLiteral("value")).toString();

        if (name.isEmpty() && value.trimmed().isEmpty()) {
            continue;
        }
        if (name.isEmpty() || name.contains(QLatin1Char(':'))
            || name.contains(QLatin1Char('\r')) || name.contains(QLatin1Char('\n'))
            || value.contains(QLatin1Char('\r')) || value.contains(QLatin1Char('\n'))) {
            setError(QStringLiteral("check the request headers, header names must be valid and values must stay on one line"));
            return;
        }

        request.headers.push_back({name.toUtf8().toStdString(), value.toUtf8().toStdString()});
    }

    statuscode_ = 0;
    rawResponseBody_.clear();
    responseHeaders_.clear();
    responseTimeMs_ = 0;
    errorMessage_.clear();
    emit responseChanged();
    setLoading(true);

    const auto client = apiClient_;
    watcher_.setFuture(QtConcurrent::run([client, request]() {
        return client->sendRequest(request);
    }));
}
 // finalize request
void RequestController::handleRequestFinished()
{
    const Response response = watcher_.result();

    statuscode_ = static_cast<int>(response.statuscode);
    rawResponseBody_ = fromStdString(response.body);
    responseTimeMs_ = qRound64(response.responsetime * 1000.0);
    errorMessage_ = fromStdString(response.error);

    QStringList headerLines;
    headerLines.reserve(static_cast<qsizetype>(response.headers.size()));
    for (const Header& header : response.headers) {
        headerLines.push_back(fromStdString(header.name) + QStringLiteral(": ")
                            + fromStdString(header.value));
    }
    responseHeaders_ = headerLines.join(QLatin1Char('\n'));

    emit responseChanged();
    setLoading(false);
}
