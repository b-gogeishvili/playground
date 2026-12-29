check "health_check" {
  data "http" "proxy" {
    url = "http://172.24.40.3:8080/ping"
  }

  assert {
    condition     = data.http.proxy.status_code == 200
    error_message = "${data.http.proxy.url} returned an unhealthy status code."
  }
}
