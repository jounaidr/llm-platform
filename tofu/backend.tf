terraform {
  backend "swift" {
    container  = "tofu-state"
    state_name = "llm-platform/terraform.tfstate"
  }
}