//
//  File.swift
//  
//
//  Created by ozr on 2023/5/12.
//

import Foundation
import CocoaAsyncSocket

/*
* v1.0.0
* protocol 描述,非pb结构
message Proto {
  int32 ver = 1; // 版本20230105
  int16 op = 2; // @对应CmdType
  int16 codeType = 3; // body编码类型 0-pb默认加密 1-json
  int64 seq = 4; // 序列号
  int32 bodyLen = 5; // 包体长度
  bytes body = 6; // 数据包体
}
*/

enum ProtoMessageTag:Int {
    
    ///版本20230105
    case ver
    
    ///@对应CmdType
    case op
    
    ///参数错误
    case codeType // = -1001
    case seq // = -1002
    
    ///错误session,需要重新建立连接
    case bodyLen // = -1003
    case body
}

class SocketPacketReader:SocketReaderProtocol {
    
    var packet:SocketPacket? {
        get {
            return self.protobufPacketProtobuf
        }
    }
    
    var handleResponse: ((any SocketPacket) -> Void)?
    
    func readFirstLen() -> UInt {
        return 4
    }
    
    func readFirstTag() -> Int {
        return ProtoMessageTag.ver.rawValue
    }
    
    var protobufPacketProtobuf: SocketPacketProtobuf?
    
    func readSocket(_ socket:GCDAsyncSocket, data:Data, tag:Int) {
        switch tag {
        case ProtoMessageTag.ver.rawValue:
            self.protobufPacketProtobuf = SocketPacketProtobuf.init()
            self.protobufPacketProtobuf?.readVer(data)
            socket.readData(toLength: 2, withTimeout: -1, tag: ProtoMessageTag.op.rawValue)
            break
        case ProtoMessageTag.op.rawValue:
            self.protobufPacketProtobuf?.readOp(data)
            socket.readData(toLength: 2, withTimeout: -1, tag: ProtoMessageTag.codeType.rawValue)
            break
        case ProtoMessageTag.codeType.rawValue:
            self.protobufPacketProtobuf?.readCodeType(data)
            socket.readData(toLength: 8, withTimeout: -1, tag: ProtoMessageTag.seq.rawValue)
            break
        case ProtoMessageTag.seq.rawValue:
            self.protobufPacketProtobuf?.readSeq(data)
            socket.readData(toLength: 4, withTimeout: -1, tag: ProtoMessageTag.bodyLen.rawValue)
            break
        case ProtoMessageTag.bodyLen.rawValue:
            let bodyLen = self.protobufPacketProtobuf?.readBodyLen(data)
            if let bodyLen = bodyLen, bodyLen > 0 {
                socket.readData(toLength: UInt(bodyLen), withTimeout: -1, tag: ProtoMessageTag.body.rawValue)
            }else {
                //如果bodyLen <= 0,则认为没有body数据
                if let response = self.protobufPacketProtobuf {
                    self.handleResponse?(response)
                }
                socket.readData(toLength: 4, withTimeout: -1, tag: ProtoMessageTag.ver.rawValue)//默认第一次读4个字节
            }
            break
        case ProtoMessageTag.body.rawValue:
            self.protobufPacketProtobuf?.readData(data)
            if let response = self.protobufPacketProtobuf {
                self.handleResponse?(response)
            }
            socket.readData(toLength: 4, withTimeout: -1, tag: ProtoMessageTag.ver.rawValue)//默认第一次读4个字节
            break
        default:
            socket.readData(withTimeout: -1, tag: tag)
            break
        }
    }
}
