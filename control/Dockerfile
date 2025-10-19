FROM redhat/ubi9

RUN dnf install -y python3-pip sudo openssh-server openssh openssh-clients sshpass hostname && \
    pip3 install ansible && \
    dnf clean all

RUN useradd -m administrator && echo "administrator:password" | chpasswd && usermod -aG wheel administrator

WORKDIR /application

COPY setup_ansible.sh /application/setup_ansible.sh 

RUN chown administrator:administrator -R /application

RUN mkdir /home/administrator/.ssh
RUN ssh-keygen -t ecdsa -q -f /home/administrator/.ssh/id_ecdsa -N ""

RUN echo "Host *" > /home/administrator/.ssh/config && \
    echo "  StrictHostKeyChecking no" >> /home/administrator/.ssh/config && \
    echo "  UserKnownHostsFile=/dev/null" >> /home/administrator/.ssh/config && \
    chmod 600 /home/administrator/.ssh/config

RUN chown administrator:administrator -R /home/administrator/.ssh

RUN echo "administrator ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

VOLUME [ "/sys/fs/cgroup" ]
STOPSIGNAL SIGRTMIN+3

CMD ["/usr/sbin/init"]
