# poop-manager api manager
A simple API tool that allows you to test APIS.
# BUILD INSTRUCTIONS in build.md
Libcurl - QT6 - C++ 17.
- Features
. Five methods to choose from for sendng requests
. Check time it took for a response back
. Clean interface built with QT6 qtQuick.
- Deets
The tool is simple, allowing you to input a API method, and fire it.
A simple libcurl client sends requests based on the users URL input, and returns helpful data such as how long it took for a response back and your actual data

 * No request timeout is set, so a server that never answers leaves
   the app on "..." until the connection fails. Use
   https://httpbin.org/delay/3 to see the loading state, and avoid
   pointing it at servers that hang.

 * Only http:// and https:// URLs are accepted.
 * The Headers tab shows response headers only; it does not show
   the HTTP status line ("HTTP/2 200") - the status pill covers that.
 * Response bodies are shown as text. Binary responses
   (https://httpbin.org/bytes/1024) will look like garbage.
 * Basic/Bearer auth is not built in yet, but you can fake it with
   a header row:  Authorization = Bearer <your-token>

# how to run
----------------------------------------------------------------
1. Unzip this folder anywhere (Desktop, USB stick, wherever).
2. Double-click APIWorkbench.exe.
3. If Windows SmartScreen shows "Windows protected your PC"
   (it does that for unsigned apps), click "More info" ->
   "Run anyway".
# screen guide
----------------------------------------------------------------
 Top bar     : HTTP method + URL + Send button
 Tabs        : Params / Headers / Body  (add rows with "+")
 Response    : Body (pretty-printed JSON), Headers, Raw
 Status pill : shows the HTTP status code (200 OK, 404, ...)
 Footer      : status text and response time in milliseconds
# demo requests ( copy exactly)
================================================================
1) SIMPLEST GET  ->  expect 200 and a JSON object
----------------------------------------------------------------
   Method : GET
   URL    : https://httpbin.org/get
   You should see a green "200 OK" pill, pretty-printed JSON in
   the Body tab, and something like "time: 250 ms" in the footer.
   
2) USE THE PARAMS TAB  ->  watch the URL get a query string
----------------------------------------------------------------
   Method : GET
   URL    : https://api.open-meteo.com/v1/forecast
   Params : latitude   = 47.6
            longitude  = -122.3
            current    = temperature_2m
   Expected: 200, JSON with current weather for Seattle.
   (Proves the Params tab appends ?latitude=...&longitude=...)
   
3) POST JSON WITH HEADERS  ->  expect 201
----------------------------------------------------------------
   Method  : POST
   URL     : https://jsonplaceholder.typicode.com/posts
   Headers : Content-Type = application/json
   Body    : {"title":"hello","body":"from API Workbench","userId":1}
   Expected: 201 Created, and the response echoes your JSON plus
   an "id". The Headers tab should show your Content-Type was sent.

4) DELETE  ->  expect 200 with an empty body
----------------------------------------------------------------
   Method : DELETE
   URL    : https://jsonplaceholder.typicode.com/posts/1
   Expected: 200, response body is empty. The status pill still
   shows 200 OK.

5) ECHO WHAT YOU SENT  ->  sanity check for headers/params
----------------------------------------------------------------
   Method : PATCH
   URL    : https://httpbin.org/anything
   Params : q = test
   Headers: X-Demo = hello
   Body   : {"a":1}
   Expected: 200. The response JSON contains "method":"PATCH",
   your "args", your "headers" (look for X-Demo) and your "data".
   This is the best way to verify the app sent exactly what you
   typed.


6) LOOK AT ERROR HANDLING
----------------------------------------------------------------
   a) Method : GET
      URL    : https://httpbin.org/status/404
      -> status pill shows "404", no error text, empty body.
   b) Method : GET
      URL    : httpbin.org/get          (no https://)
      -> Body tab shows:
         "enter a valid HTTP or HTTPS URL,  https:// or http://"
   c) Method : GET, Params row with a value but no key
      -> "every query parameter needs a key"
   d) Method : GET
      URL    : https://no-such-host.invalid/x
      -> "Could not resolve host: no-such-host.invalid"

7) REDIRECTS ARE NOT FOLLOWED  (expected behaviour, not a bug)
----------------------------------------------------------------
   Method : GET
   URL    : https://httpbin.org/redirect/2
   Expected: 302, empty body, and a "location" header in the
   Headers tab. The app reports the redirect instead of chasing it.

