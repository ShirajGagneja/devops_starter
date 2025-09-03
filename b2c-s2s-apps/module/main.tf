terraform {
  required_version = ">= 1.6.0"
}

# TODO: Implement locals for roles and UUID generation
locals {
  roles = ["Domain.Reader", "Domain.Writer"]

  # TODO: Create a function to generate deterministic UUIDs from seed strings
  # Hint: Use md5() and format() to create UUID structure
  
  # TODO: Create apps structure for each domain
  # Should include:
  # - API app name and client app name
  # - Application ID URI pattern
  # - Role and scope IDs
  # - API manifest structure
  # - Client manifest structure
}