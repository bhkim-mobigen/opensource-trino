#base 이미지 선언
FROM rockylinux:8.9

# python, pip 설치
RUN dnf -y groupinstall "Development Tools" && \
    dnf -y install python3.8 python3-pip && \
    python3.8 -m pip install --upgrade pip && \
    dnf clean all

# ps 설치
RUN dnf -y install procps-ng

#timezone 설정
RUN ln -sf /usr/share/zoneinfo/Asia/Seoul /etc/localtime && dnf install -y tzdata && dnf clean all
ENV TZ=Asia/Seoul

# java 설치
COPY ../java24 /java24
RUN tar -zxvf /java24/openjdk-24.0.2_linux-x64_bin.tar.gz -C /usr/lib/jvm/
RUN echo 'export JAVA_HOME=/usr/lib/jvm/jdk-24.0.2' >> /root/.bashrc
RUN echo 'export PATH=$JAVA_HOME/bin:$PATH' >> /root/.bashrc
ENV JAVA_HOME=/usr/lib/jvm/jdk-24.0.2
ENV PATH=$JAVA_HOME/bin:$PATH
RUN java -version

# bashrc 설정 추가
RUN echo 'alias ll="ls -alF --color=auto"' >> /root/.bashrc

#경로 지정
WORKDIR /

#트리노 복사 및 설치
#RUN https://repo1.maven.org/maven2/io/trino/trino-server/455/trino-server-455.tar.gz
COPY ../trino-server-455.tar.gz /trino-server-455.tar.gz
RUN tar xvzf trino-server-455.tar.gz
RUN rm trino-server-455.tar.gz

#경로 재지정
WORKDIR /trino-server-455

#데이터 폴더 생성
RUN mkdir /trino-server-455/data

#volume 구성을 위한 기본 복제
RUN mkdir /defaultfile

RUN mkdir /defaultfile/trino-server-455

#설정 파일 안으로
COPY ../etc /trino-server-455/etc

#기본 데이터 보존용 파일 복제
RUN cp -r /trino-server-455/etc /defaultfile/trino-server-455

#필요 데이터를 도커 안으로 이동
COPY ../entrypoint.sh /entrypoint.sh

#권한 설정
RUN chmod 755 /trino-server-455/bin/*
RUN chmod 755 /entrypoint.sh

CMD ["sh", "-c", "set -e; /data_catalog_solution/docker_start.sh"]
