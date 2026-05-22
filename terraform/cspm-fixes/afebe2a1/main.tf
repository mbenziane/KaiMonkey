###############################################################
# EC2.19 – Remove unrestricted all-traffic ingress from
# security group services-qa-sg (sg-01f25e333018346cd)
#
# The existing rule allows IpProtocol=-1 / 0.0.0.0/0 on ALL
# ports. This fix replaces that with a deny-all ingress stance
# (no ingress rules) so that only explicitly-allowed rules
# added later will be permitted.
#
# If specific inbound ports are legitimately required, add
# targeted aws_vpc_security_group_ingress_rule resources below
# scoped to known CIDR ranges or security-group IDs — never
# 0.0.0.0/0 for the high-risk ports listed in EC2.19.
###############################################################

data "aws_security_group" "services_qa" {
  id = var.security_group_id
}

# Revoke the wildcard all-traffic ingress rule.
# Terraform manages ingress rules inline on aws_security_group
# OR via standalone aws_security_group_rule resources — never
# both on the same group (causes perpetual drift).
#
# Because this group is tagged terraformed=true we import it
# and manage rules via the resource block below.
resource "aws_security_group" "services_qa" {
  # Import this resource before applying:
  #   terraform import aws_security_group.services_qa sg-01f25e333018346cd

  name        = "services-qa-sg"
  description = "Services security group"
  vpc_id      = var.vpc_id

  # ── Ingress ──────────────────────────────────────────────
  # No wildcard ingress rules. Add targeted rules here, e.g.:
  #
  # ingress {
  #   description = "HTTPS from internal VPC only"
  #   from_port   = 443
  #   to_port     = 443
  #   protocol    = "tcp"
  #   cidr_blocks = [var.vpc_cidr]
  # }
  #
  # NEVER add cidr_blocks = ["0.0.0.0/0"] for the high-risk
  # ports enumerated in EC2.19 control.

  # ── Egress ───────────────────────────────────────────────
  # Preserve existing unrestricted egress (outbound-only risk
  # is lower; tighten separately if required by your threat model).
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "services-qa-sg"
    app         = "services"
    owner       = "operations"
    environment = "qa"
    terraformed = "true"
  }

  lifecycle {
    # Prevent accidental destruction of a shared security group.
    prevent_destroy = true
  }
}
