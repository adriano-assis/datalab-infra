# Padrão: <tipo>-<workload>-<ambiente>-<região>-<instância>
locals {
  suffix         = "${var.workload}-${var.environment}-${var.region_short}-${var.instance}"
  suffix_compact = replace(local.suffix, "-", "")
}
