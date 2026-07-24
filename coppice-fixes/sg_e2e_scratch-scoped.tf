# Coppice e2e scratch test (KaiMonkey) — safe to close.
# Step 2/2: the REVIEWER-EDITED block committed by /coppice/update-pr
# (the IacEditorModal 'Save into PR' path). CIDR tightened 10.0.0.0/8 -> 10.9.0.0/16.
resource "aws_security_group_rule" "scoped" {
  security_group_id = "sg-e2e-scratch"
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["10.9.0.0/16"]
}
