resource "random_pet" "pet" {}

resource "local_file" "file" {
  content         = "${random_pet.pet.id}\n"
  filename        = "${path.module}/pet.txt"
  file_permission = "0640"
}

output "ssh_dir" {
  value = provider::local::direxists(pathexpand("~/.ssh"))
}

