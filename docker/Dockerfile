FROM logstash:7.17.3


########## logstash-filter-json_encode ##########
RUN bin/logstash-plugin install logstash-filter-json_encode


########## logstash-output-mongodb ##########
RUN bin/logstash-plugin install --version=3.1.5 logstash-output-mongodb


########## logstash-input-mongodb ##########
RUN bin/logstash-plugin install logstash-input-mongodb


########## logstash-input-jdbc mysql ##########
# RUN logstash-plugin install logstash-integration-jdbc

# https://dev.mysql.com/downloads/connector/j/?os=26
# COPY --chown=logstash:root mysql-connector-j-8.0.32.jar logstash-core/lib/jars/
# COPY --chown=logstash:root mysql-connector-java-5.1.49-bin.jar logstash-core/lib/jars/
COPY --chown=logstash:root mysql-connector-j-8.0.32.jar vendor/jar/jdbc/
RUN logstash-plugin install logstash-output-jdbc

########## logstash-output-clickhouse ##########
# USER root
# RUN yum install -y git gem \
#     && cd /tmp \
#     && git clone https://github.com/mikechris/logstash-output-clickhouse.git \
#     && cd /tmp/logstash-output-clickhouse \
#     && gem build logstash-output-clickhouse.gemspec \
#     && logstash-plugin install logstash-output-clickhouse-0.1.0.gem \
#     && rm -rf /tmp/logstash-output-clickhouse
# USER logstash
