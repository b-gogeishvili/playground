check "health_check {
  data "http" "opentofu_org" {
    url = "https://opentofu.org"
  }

  assert {
    condition = data.opentofu_org.status_code == 200
    error_message = "${data.http.opentofu_org.url} returned an unhealthy status code."
  }
}
