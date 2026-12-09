resource "aws_dynamodb_contributor_insights" "dynamodb_contributor_insights" {
  for_each = var.dynamodb_contributor_insights

  table_name = each.value.table_name
  index_name = each.value.index_name
  mode       = each.value.mode
  region     = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

