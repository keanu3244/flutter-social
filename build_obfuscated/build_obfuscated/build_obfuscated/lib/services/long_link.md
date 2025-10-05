# 长链接服务对接文档

## 目录
- [1. 服务概述](#1-服务概述)
- [2. 自定义协议格式](#2-自定义协议格式)
- [3. 加解密机制](#3-加解密机制)
- [4. 连接流程](#4-连接流程)
- [5. 心跳机制](#5-心跳机制)
- [6. 消息处理](#6-消息处理)
- [7. 示例代码](#7-示例代码)
- [8. 常见问题](#8-常见问题)

---

## 1. 服务概述

本文档提供对接长链接服务的完整技术指南。长链接服务支持TCP和WebSocket两种连接方式，提供实时消息推送、心跳保活、房间订阅等功能。

### 1.1 服务地址和端口

| 连接方式 | 端口 | 说明 |
|---------|------|------|
| TCP | 3101 | 标准TCP连接 |
| WebSocket | 3102 | 标准WebSocket连接 |
| WebSocket TLS | 3103 | 加密WebSocket连接（可选） |

---

## 2. 自定义协议格式

### 2.1 协议头部结构

所有消息都采用统一的20字节固定头部格式：

```
+--------+--------+--------+--------+--------+--------+--------+--------+
|  Mark  |Version | Basic  |  Cmd   |  Seq   |       Uid       |
|  1B    |  2B    |  1B    |  2B    |  2B    |       4B        |
+--------+--------+--------+--------+--------+--------+--------+--------+
|           Session           |Rescode |     BodyLen     |
|             4B              |  2B    |       2B        |
+--------+--------+--------+--------+--------+--------+--------+--------+
```

#### 字段说明

| 字段名 | 偏移量 | 长度 | 类型 | 说明 |
|--------|--------|------|------|------|
| Mark | 0 | 1 | uint8 | 标记位：0x09(普通消息)，0x89(包含扩展头部) |
| Version | 1 | 2 | uint16 | 协议版本，当前版本：0x0003 |
| Basic | 3 | 1 | uint8 | 基础类型：0x00(正常数据) |
| Cmd | 4 | 2 | uint16 | 命令类型 |
| Seq | 6 | 2 | uint16 | 序列号 |
| Uid | 8 | 4 | uint32 | 用户ID |
| Session | 12 | 4 | uint32 | 会话ID |
| Rescode | 16 | 2 | uint16 | 响应码 |
| BodyLen | 18 | 2 | uint16 | 消息体长度 |

### 2.2 扩展头部结构

当Mark标记包含扩展头部时(0x89)，在消息体之后包含以下结构：

```json
{
    "long-uid": 123456789,  // 完整用户ID
    "re-ack": "true",       // 是否需要确认
    "max-id": 1000,         // 最大消息ID
    "xid": 1,               // 扩展ID
    "msg-id": 2000          // 消息ID
}
```

### 2.3 命令类型定义

| 命令名称 | 命令值 | 说明 |
|---------|--------|------|
| Handshake | 0x4003 | 握手认证 |
| Login | 0x4004 | 登录验证 |
| Heartbeat | 0x4002 | 心跳保活 |
| UniCast | 0xB001 | 单播消息 |
| Broadcast | 0xB002 | 广播消息 |
| Subscribe | 0x4C04 | 房间订阅 |
| Push | 0x4005 | 推送消息 |
| PushClientAck | 0x4011 | 客户端确认 |
| PushServerSync | 0x4012 | 服务端同步 |
| Sync | 0x4020 | 同步历史消息 |

### 2.4 响应码定义

| 响应码 | 常量名 | 说明 |
|--------|--------|------|
| 0 | REQUEST_RESPONSE / RES_SUCCESS | 请求响应标记 / 成功 |
| 113 | RE_HANDSHAKE | 客户端需要重新握手 |
| 114 | RE_LOGIN | 客户端需要重新登录 |
| 115 | RES_CONNECTION_LIMIT | 连接数超过限制 |

---

## 3. 加解密机制

### 3.1 RSA公钥

系统使用以下RSA公钥进行握手阶段的加密：

```
-----BEGIN PUBLIC KEY-----
MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAkUrn9ee26eErfyJkuRLy
dCkE7fclptoxL6fMl4I61r7TsbzcvEjJnYZYWocLcoPulVognPC+cQk9in3u+Qsq
L6lgjPUG0YOuYjfhB1pZBEcHh7PIth8iAKKJUjuOCzi67OO41OXVT1bFVg184aY9
i+q7ANnCFzZV+kcrOPuQrdj3wZusAhPGbc/OdGif0iZ5QTdo+N1H2auPCR/oArtM
EgI6n21N4yrSI0vTtJTvfUCAEMZQT4w667HwjDVv22QY83deXM1wNYarCsl4yta5
ch9CajoZuTdlSS4v3Iyr51SbFEY88yyWwErN8zDeIIpQMoKZC/H0U1L5j2M/tAl0
JQIDAQAB
-----END PUBLIC KEY-----
```

### 3.2 加解密流程

#### 握手阶段
1. **客户端加密**：使用RSA公钥加密握手数据
2. **服务端响应**：使用客户端提供的RC4密钥加密Token返回

#### 通信阶段
1. **消息加密**：使用RC4算法，密钥为服务端返回的Token
2. **消息解压**：部分消息可能使用gzip压缩，需要先解压再解密

### 3.3 密钥生成算法

```objc
// 1. 生成UID签名
NSString *uidString = [NSString stringWithFormat:@"%lld::plkfuyne820icnb8", uid];
NSString *uidMd5 = [self md5Hash:uidString].lowercaseString;

// 2. 生成8位随机客户端Token
NSString *clientToken = [self generateRandomString:8];
```

---

## 4. 连接流程

### 4.1 完整连接流程图

```
客户端                                    服务端
  |                                        |
  |-------- TCP/WebSocket连接 ------------>|
  |                                        |
  |-------- 握手请求(Handshake) ---------->|
  |                                        |
  |<------- 握手响应(Token) ---------------|
  |                                        |
  |-------- 登录请求(Login) -------------->|
  |                                        |
  |<------- 登录响应(GID) -----------------|
  |                                        |
  |<===== 开始心跳和消息通信 =============>|
```

### 4.2 握手流程详解

#### 4.2.1 客户端握手请求

```objc
// 构造握手数据
NSData *handshakeData = [self buildHandshakeData:uid];

// 创建协议消息
Protocol *proto = [[Protocol alloc] init];
proto.mark = 0x89;      // 包含扩展头部
proto.version = 0x0003; // 协议版本
proto.basic = 0x00;     // 正常数据
proto.cmd = 0x4003;     // 握手命令
proto.seq = 0;
proto.uid = uid;
proto.session = 0;
proto.rescode = 0;      // 请求标记
proto.body = handshakeData;

// 设置扩展头部
NSDictionary *header = @{
    @"long-uid": @(uid),
    @"re-ack": @"true"
};
NSError *error = nil;
proto.header = [NSJSONSerialization dataWithJSONObject:header
                                               options:0
                                                 error:&error];
```

#### 4.2.2 握手数据构造

```python
# 1. 生成签名
sigStr = uid + "::plkfuyne820icnb8"
md5Hash = md5(sigStr).toLowerCase()
md5Bytes = utf8(md5Hash)  # 32 bytes

# 2. 随机token
randomToken = generateRandom(8)  # 8 chars
tokenBytes = utf8(randomToken)   # 8 bytes

# 3. 组装明文 (44 bytes total)
plainData = []
plainData += bigEndian16(md5Bytes.length)   # 2 bytes: 0x0020
plainData += md5Bytes                       # 32 bytes
plainData += bigEndian16(tokenBytes.length) # 2 bytes: 0x0008
plainData += tokenBytes                     # 8 bytes

# 4. RSA加密
encrypted = rsaEncrypt(plainData)

# 5. 添加头部
packet = []
packet += bigEndian16(1)  # version
packet += byte(0)         # key index
packet += encrypted
```

**数据结构说明：**
- 明文结构 (44字节): `[00 20] + MD5数据(32字节) + [00 08] + Token数据(8字节)`
- 最终包: `[00 01] + [00] + RSA加密数据`

**示例：**
```
输入: uid = 123456
签名: "123456::plkfuyne820icnb8"
MD5: "a1b2c3d4..." (32个字符，小写)
Token: "X7mK9pL2" (8个字符)
明文: 44字节
最终: 3字节头部 + RSA密文
```

#### 4.2.3 服务端握手响应处理

```javascript
// 1. 检查响应状态
if (protocol.cmd != 0x4003 || protocol.rescode != 0) {
    // 握手失败
    return error
}

// 2. 使用客户端Token解密响应体
decryptedData = rc4Decrypt(protocol.body, clientToken)

// 3. 解析JSON响应
response = parseJSON(decryptedData)
serverToken = response["key"]

// 4. 保存服务端Token，开始登录...
```

响应格式：
```json
{
    "key": "abcd1234"  // 8位随机字符串
}
```

### 4.3 登录流程

#### 4.3.1 登录请求

```javascript
// 1. 构造登录数据
atom = {
    "uid": uid.toString()
}
loginData = {
    "uid": uid,
    "bus_buf": atom
}

// 2. JSON序列化
jsonBytes = toJSON(loginData)

// 3. 使用服务端Token加密
encryptedBody = rc4Encrypt(jsonBytes, serverToken)

// 4. 创建登录协议
protocol = newProtocol()
protocol.mark = 0x89
protocol.version = 0x0003
protocol.basic = 0x00
protocol.cmd = 0x4004  // 登录命令
protocol.seq = 0
protocol.uid = uid
protocol.session = 0
protocol.rescode = 1000
protocol.body = encryptedBody

// 5. 设置扩展头部
header = {
    "long-uid": uid,
    "re-ack": "true"
}
protocol.header = toJSON(header)

// 6. 发送登录请求...
```

#### 4.3.2 登录响应处理

```javascript
// 1. 检查登录结果
if (protocol.cmd != 0x4004 || protocol.rescode != 0) {
    // 登录失败
    return error
}

// 2. 使用服务端Token解密响应
decryptedData = rc4Decrypt(protocol.body, serverToken)

// 3. 解析响应获取GID
response = parseJSON(decryptedData)
gid = response["gid"]

// 4. 保存GID，开始心跳...
```

响应格式：
```json
{
    "gid": "123456789012345",  // 服务端生成的群组ID（数字字符串）
    "retcode": 0               // 返回码，0表示成功
}
```

---

## 5. 心跳机制

### 5.1 心跳频率

| 参数 | 值 | 说明 |
|------|-----|------|
| 客户端发送频率 | 30秒 | 每30秒发送一次心跳包 |
| 服务端超时时间 | 90秒 | 90秒无心跳则断开连接 |

---

## 6. 消息处理

### 6.1 单播消息处理

```javascript
// 1. 检查消息类型
if (protocol.cmd != 0xB001 || !protocol.body) {
    return
}

// 2. 使用服务端Token解密
decryptedData = rc4Decrypt(protocol.body, serverToken)

// 3. 检查是否gzip压缩
if (isGzipData(decryptedData)) {
    decryptedData = gunzipDecompress(decryptedData)
}

// 4. 解析JSON消息
message = parseJSON(decryptedData)

// 5. 处理业务消息...
```

### 6.2 消息格式

#### 下行消息格式

```json
{
    "b": {
        "ev": "message_event",  // 事件类型
        "id": "msg_123",        // 消息ID
        "c": "content",         // 内容类型
        "err": 0                // 错误码
    },
    "dest": 1,                  // 目标类型
    "liveid": "live_123",       // 直播间ID
    "messageId": "msg_456",     // 消息唯一ID
    "ms": {},                   // 消息内容（JSON对象）
    "userid": 123456789         // 发送者用户ID
}
```

---

## 7. 示例代码

完整的iOS客户端示例可参考项目中的以下文件：

- `link/link.sdk.wasm/benchmark/client.go` - 客户端实现参考
- `link/link-sdk/tcp/tcpClient.go` - TCP连接实现
- `link/link-sdk/ws/wsClient.go` - WebSocket连接实现

---

## 8. 常见问题

### Q1: 握手失败怎么办？
**A:** 检查UID签名算法、RSA公钥、随机密钥生成是否正确。

### Q2: 消息解密失败怎么办？
**A:** 确认使用正确的RC4密钥（服务端Token），检查消息是否需要先解压。

### Q3: 连接频繁断开怎么办？
**A:** 检查心跳机制是否正常工作，网络环境是否稳定。

### Q4: 如何处理大消息？
**A:** 大消息通常会被压缩，需要先用gzip解压再解密。

### Q5: 如何实现消息去重？
**A:** 使用消息ID和最大ID机制实现客户端消息去重。

---

## 文档信息

- **文档版本**: 1.0
- **更新时间**: 2025年05月