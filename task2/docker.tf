resource "random_password" "random_string" {
  length      = 16
  special     = false
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
  count       = 2
}


resource "docker_image" "mysql"{
  name         = "mysql:8"
  keep_locally = true
}

resource "docker_container" "_mysql" {
  image = docker_image.mysql.image_id
  name  = "${var.flow}-mysql"

  ports {
    internal = 3306
    external = 8080
    ip       = "127.0.0.1"
  }

  env = [
    "MYSQL_ROOT_PASSWORD=\"${random_password.random_string[0].result}\"",
    "MYSQL_DATABASE=wordpress",
    "MYSQL_USER=wordpress",
    "MYSQL_PASSWORD=\"${random_password.random_string[1].result}\"",
    "MYSQL_ROOT_HOST=\"%\""
  ]

}
