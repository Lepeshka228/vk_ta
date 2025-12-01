from http.server import HTTPServer, BaseHTTPRequestHandler

HOST = '0.0.0.0'
PORT = 8000

class HelloHandler(BaseHTTPRequestHandler):
    """ Обработчик """
    def do_GET(self):
        """ GET запрос """
        # response – 200
        self.send_response(200)
        # тело ответа обычный текст
        self.send_header('Content-type', 'text/plain')
        self.end_headers()
        # отправка байтовой строки
        self.wfile.write(b"Hello World!\n")

if __name__ == "__main__":
    # Запуск сервера
    server = HTTPServer((HOST, PORT), HelloHandler)
    print("Server started http://%s:%d" % (HOST, PORT))
    server.serve_forever()
