# Coppice e2e scratch test (KaiMonkey) — safe to close.
# Step 1/2: the ORIGINAL proposal committed by open_fix_pr.
resource "aws_security_group_rule" "scoped" {
  security_group_id = "sg-e2e-scratch"
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["10.0.0.0/8"]
}