resource "aws_cloudwatch_query_definition" "recent_executions" {
  name = "CloudResume/Recent Executions"

  log_group_names = [
    aws_cloudwatch_log_group.visitor_counter.name
  ]

  query_string = <<-QUERY
    fields @timestamp, @requestId, @duration, @billedDuration, @maxMemoryUsed
    | filter @type = "REPORT"
    | sort @timestamp desc
    | limit 50
  QUERY
}

resource "aws_cloudwatch_query_definition" "application_errors" {
  name = "CloudResume/Application Errors"

  log_group_names = [
    aws_cloudwatch_log_group.visitor_counter.name
  ]

  query_string = <<-QUERY
    fields @timestamp, @requestId, @message, @logStream
    | filter @message like /(?i)(error|exception|traceback|timed out|timeout|failed)/
    | sort @timestamp desc
    | limit 50
  QUERY
}

resource "aws_cloudwatch_query_definition" "execution_performance" {
  name = "CloudResume/Execution Performance"

  log_group_names = [
    aws_cloudwatch_log_group.visitor_counter.name
  ]

  query_string = <<-QUERY
    filter @type = "REPORT"
    | stats count(*) as invocations,
        avg(@duration) as averageDurationMs,
        min(@duration) as minimumDurationMs,
        max(@duration) as maximumDurationMs,
        pct(@duration, 95) as p95DurationMs,
        avg(@billedDuration) as averageBilledDurationMs
      by bin(5m)
  QUERY
}

resource "aws_cloudwatch_query_definition" "slow_executions" {
  name = "CloudResume/Slow Executions"

  log_group_names = [
    aws_cloudwatch_log_group.visitor_counter.name
  ]

  query_string = <<-QUERY
    fields @timestamp, @requestId, @duration, @billedDuration, @message
    | filter @type = "REPORT"
    | filter @duration >= 3000
    | sort @duration desc
    | limit 50
  QUERY
}

resource "aws_cloudwatch_query_definition" "memory_utilization" {
  name = "CloudResume/Memory Utilization"

  log_group_names = [
    aws_cloudwatch_log_group.visitor_counter.name
  ]

  query_string = <<-QUERY
    filter @type = "REPORT"
    | stats count(*) as invocations,
        avg(@maxMemoryUsed / 1024 / 1024) as averageMemoryUsedMB,
        max(@maxMemoryUsed / 1024 / 1024) as maximumMemoryUsedMB,
        max(@memorySize / 1024 / 1024) as allocatedMemoryMB,
        max(100 * @maxMemoryUsed / @memorySize) as peakMemoryUtilizationPct
  QUERY
}