package main

import (
	"fmt"
	"log"
	"net/http"

	"github.com/valyala/fasthttp"
	"github.com/valyala/fasthttp/fasthttpadaptor"
)

func handle_request(w http.ResponseWriter, req *http.Request) {
	ip := string(req.Header.Get("x-forwarded-for"))
	if ip == "127.0.0.1" {
		fmt.Fprintf(w, "You are localhost!")
	} else {
		http.Error(w, "Forbidden", http.StatusForbidden)
		return
	}
}

func main() {
	h := fasthttpadaptor.NewFastHTTPHandler(http.HandlerFunc(handle_request))

	if err := fasthttp.ListenAndServe("0.0.0.0:8080", h); err != nil {
		log.Fatalf("Error in ListenAndServe: %v", err)
	}
}
