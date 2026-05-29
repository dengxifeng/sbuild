## Setup

### 编译容器镜像

```bash
docker build -t buildd .
```

### 运行

```bash
docker run -t -d --name buildd --privileged buildd:latest
```

### 连接 wanna-build

获取公钥：

```bash
docker exec buildd cat /var/lib/buildd/.ssh/id_ed25519.pub
```

把公钥添加到 wanna-build 服务器 wbadm 用户的 `~/.ssh/authorized_keys`。

信任 wanna-build：

```bash
docker exec buildd sh -c 'ssh-keygen -F "[10.0.90.56]:2222" -f /var/lib/buildd/.ssh/known_hosts > /dev/null 2>&1 || ssh-keyscan -H -p 2222 10.0.90.56 >> /var/lib buildd/.ssh/known_hosts'
```
