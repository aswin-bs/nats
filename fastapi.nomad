job "fastapi-demo" {
  type = "service"

  group "api" {
    count = 1

    network {
      port "http" {
        to = 8000
      }
    }

    task "fastapi" {
      driver = "docker"

      config {
        image = "fastapi-nomad:1.0"
        ports = ["http"]
      }

      resources {
        cpu    = 50
        memory = 64
      }
    }
  }
}
