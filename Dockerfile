#  SPDX-FileCopyrightText: 2026 SAP SE or an SAP affiliate company
#  SPDX-License-Identifier: Apache-2.0

# OpenSearch 3.10.1
FROM opensearchproject/opensearch@sha256:02358b2be62b268a404a54581184d027ac0dfa8f875be15fe4c4fa3f8884f464

LABEL source_repository="https://github.com/SAP-cloud-infrastructure/opensearch-fortlogs.git"

# Download and verify plugin archives
RUN curl -fsSL https://github.com/SAP-cloud-infrastructure/opensearch-alerting/releases/download/3.10.1.0-sci-v1/opensearch-alerting-3.10.1.0-sci-v1-SNAPSHOT.zip -o /tmp/opensearch-alerting.zip \
 && curl -fsSL https://github.com/SAP-cloud-infrastructure/opensearch-security-analytics/releases/download/3.10.1.0-sci-v1/opensearch-security-analytics-3.10.1.0-sci-v1-SNAPSHOT.zip -o /tmp/opensearch-security-analytics.zip \
 && echo "4fde4a8eded391503f638bd7661627afc063afa9d5268f903ab6c6de3e92277e /tmp/opensearch-alerting.zip" | sha256sum -c - \
 && echo "a78ad9a619675d603050be72b73cf07ffead313be8b1327d7ca505d2cb0dda54  /tmp/opensearch-security-analytics.zip" | sha256sum -c -

# Don't change the order!
RUN /usr/share/opensearch/bin/opensearch-plugin remove opensearch-security-analytics \
 && /usr/share/opensearch/bin/opensearch-plugin remove opensearch-alerting \
 && /usr/share/opensearch/bin/opensearch-plugin install --batch file:///tmp/opensearch-alerting.zip \
 && /usr/share/opensearch/bin/opensearch-plugin install --batch file:///tmp/opensearch-security-analytics.zip

# Clean up
RUN rm /tmp/opensearch-alerting.zip /tmp/opensearch-security-analytics.zip
