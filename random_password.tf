resource "random_password" "password" {
  count            = 3  # 0 ,1,2
  length           = 16
  special          = true
  min_special      = 4
  min_upper        = 4
  min_lower        = 4
  min_numeric      = 4
  override_special = "!#$&"
}
