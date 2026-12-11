#  SPDX-FileCopyrightText: 2026 SAP SE or an SAP affiliate company
#  SPDX-License-Identifier: Apache-2.0

# OpenSearch 3.10.0
FROM opensearchproject/opensearch@sha256:02d6d6e40c820ae08233b60540aa5d3d9364d64e2dc724e38d6c8c794879b2a0

LABEL source_repository="https://github.com/SAP-cloud-infrastructure/opensearch-fortlogs.git"

# Download and verify plugin archives
RUN curl -fsSL https://github.com/SAP-cloud-infrastructure/opensearch-alerting/releases/download/3.10.0.0-sci-v1/opensearch-alerting-3.10.0.0-sci-v1-SNAPSHOT.zip -o /tmp/opensearch-alerting.zip \
 && curl -fsSL https://github.com/SAP-cloud-infrastructure/opensearch-security-analytics/releases/download/3.10.0.0-sci-v1/opensearch-security-analytics-3.10.0.0-sci-v1-SNAPSHOT.zip -o /tmp/opensearch-security-analytics.zip \
 && echo "eae7c5841614b29438fee7a1c52ffbcb89d24ef7257f03f995dc81074cdf53ed /tmp/opensearch-alerting.zip" | sha256sum -c - \
 && echo "365889ab9c51708ea2e9d0444d0088f7d6051841019a3db002651238b20434d0  /tmp/opensearch-security-analytics.zip" | sha256sum -c -

# Don't change the order!
RUN /usr/share/opensearch/bin/opensearch-plugin remove opensearch-security-analytics \
 && /usr/share/opensearch/bin/opensearch-plugin remove opensearch-alerting \
 && /usr/share/opensearch/bin/opensearch-plugin install --batch file:///tmp/opensearch-alerting.zip \
 && /usr/share/opensearch/bin/opensearch-plugin install --batch file:///tmp/opensearch-security-analytics.zip

# Clean up
RUN rm /tmp/opensearch-alerting.zip /tmp/opensearch-security-analytics.zip
