//
//  File.swift
//  
//
//  Created by ozr on 2023/5/15.
//

import Foundation
import UIKit

class ProtobufPacketManager:NSObject {
    
    weak var delegate:SocketListener?
    weak var packetDelegate:PacketManagerDelegate?
    
    private let socketConnecter = SocketConnecter(reader: SocketPacketReader())
    private let socketEncoder:SocketEncoderProtocol = ProtobufPacketEncoder()
    private let socketDecoder:SocketDecoderProtocol = ProtobufPacketDecoder()
    private var rcKey = ""
    private lazy var session:Common_Session = {
        var s = Common_Session()
        s.platform = UIDevice.current.systemName
        s.os = UIDevice.current.systemVersion
        return s
    }()
    private var _seq:Int64 = 0
    private var seq:Int64 {
        get {
            _seq = _seq + 1
            return _seq
        }
    }
    private let ver:Int32 = 20230105
    private var receiveMsgIDs = [String]()
    
    func reset() {
        //self.socketConnecter.delegate = nil
        self.receiveMsgIDs.removeAll()
    }
}

extension ProtobufPacketManager:PacketManagerProtocol {
    
    func setListener(_ listener: SocketListener?) {
        self.delegate = listener
    }
    
    func setDelegate(_ delegate: PacketManagerDelegate?) {
        self.packetDelegate = delegate
    }
    
    func connect() {
        self.socketConnecter.delegate = self
        self.socketConnecter.connect(toHost: SocketService.shared.config.host, SocketService.shared.config.port, TimeInterval(SocketService.shared.config.timeout))
    }
    
    func disConnect() {
        self.socketConnecter.disConnect()
        self.delegate?.connectionDidDisConnect()
        self.reset()
    }
    
    func sendMessage(WithType type: Int, dict: [String : Any], completion: @escaping (any SocketPacket) -> Void) {
        
    }
    
    func sendMessage(WithType type:Int, _ data:Data) -> SocketPacket? {
        var model = Common_SendDataReq()
        model.messageID = UUID().uuidString
        model.uid = UInt64(SocketService.shared.uid)
        model.appID = SocketService.shared.config.appId
        model.cv = SocketService.shared.config.cv
        model.type = Int32(type)
        model.message = data
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdOnData.rawValue), codeType: 0, seq: self.seq, body: try?model.serializedData())
        sendMessagePacket(packet)
        return packet
    }
    
    func sendHandshakeMessage() {
        var model = Common_HandshakeMessageReq()
        model.messageID = UUID().uuidString
        model.uid = UInt64(SocketService.shared.uid)
        model.appID = SocketService.shared.config.appId
        model.cv = SocketService.shared.config.cv
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdHandshake.rawValue), codeType: 0, seq: self.seq, body: try?model.serializedData())
        sendMessagePacket(packet)
    }
    
    func sendLoginMessage() {
        var model = Common_LoginMessageReq()
        model.appID = SocketService.shared.config.appId
        model.uid = UInt64(SocketService.shared.uid)
        model.messageID = UUID().uuidString
        model.cv = SocketService.shared.config.cv
        model.session = self.session
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdLogin.rawValue), codeType: 0, seq: self.seq, body: try?model.serializedData())
        sendMessagePacket(packet)
    }
    
    func sendHeartbeatMessage() {
        var model = Common_HeartBeatMessageReq()
        model.appID = SocketService.shared.config.appId
        model.uid = UInt64(SocketService.shared.uid)
        model.cv = SocketService.shared.config.cv
        model.messageID = UUID().uuidString
        model.session = self.session
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdHeartbeat.rawValue), codeType: 0, seq: self.seq)
        sendMessagePacket(packet)
    }
    
    func requestJoinGroup(_ groupId:String) {
        var model = Common_JoinGroupMessageReq()
        model.appID = SocketService.shared.config.appId
        model.uid = UInt64(SocketService.shared.uid)
        model.cv = SocketService.shared.config.cv
        model.messageID = UUID().uuidString
        model.session = self.session
        model.groupID = groupId
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdJoinGroup.rawValue), codeType: 0, seq: self.seq)
        sendMessagePacket(packet)
    }
    
    func requestLeaveGroup(_ groupId:String) {
        var model = Common_LeaveGroupMessageReq()
        model.appID = SocketService.shared.config.appId
        model.uid = UInt64(SocketService.shared.uid)
        model.cv = SocketService.shared.config.cv
        model.messageID = UUID().uuidString
        model.session = self.session
        model.groupID = groupId
        let packet = SocketPacketProtobuf(ver: self.ver, op: Int16(Common_CmdType.cmdJoinGroup.rawValue), codeType: 0, seq: self.seq)
        sendMessagePacket(packet)
    }
}

extension ProtobufPacketManager {
    private func sendMessagePacket(_ packet:SocketPacket) {
        self.socketConnecter.sendMessage(packet)
    }
}

extension ProtobufPacketManager:SocketConnecterDelegate {
    func socketDidConnect(_ socket: SocketConnecter) {
        self.delegate?.connectionDidConnect()
    }
    
    func socketDidDisConnect(_ socket: SocketConnecter) {
        self.delegate?.connectionDidDisConnect()
    }
    
    func socketDidReceiveData(_ socket: SocketConnecter, _ packet: SocketPacket) {
        guard let packet = packet as? SocketPacketProtobuf else {
            return
        }
        let op:Int = Int(packet.op)
        switch op {
        case Common_CmdType.cmdHandshake.rawValue:
            if let data = packet.body, let handshakeRsp = try?Common_HandshakeMessageRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(handshakeRsp.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(handshakeRsp.messageID)
                
                if handshakeRsp.retCode == .success {
                    self.session.sessionID = handshakeRsp.sessionID
                    self.delegate?.connectionHandshakeSuccess()
                }else {
                    self.socketDidReceiveError(handshakeRsp.retCode)
                }
            }
            
            break
        case Common_CmdType.cmdLogin.rawValue:
            if let data = packet.body, let loginRep = try?Common_LoginMessageRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(loginRep.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(loginRep.messageID)
                
                if loginRep.retCode == .success {
                    self.session.token = loginRep.token
                    self.delegate?.connectionLoginSuccess()
                }else {
                    self.socketDidReceiveError(loginRep.retCode)
                }
            }

            break
            
        case Common_CmdType.cmdHeartbeat.rawValue:
            if let data = packet.body, let rep = try?Common_HeartBeatMessageRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(rep.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(rep.messageID)
                
                if rep.retCode == .success {
                    self.delegate?.connectionDidReceiveHeartbeat()
                }else {
                    self.socketDidReceiveError(rep.retCode)
                }
            }

            break
        case Common_CmdType.cmdJoinGroup.rawValue:
            if let data = packet.body, let rep = try?Common_JoinGroupMessageRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(rep.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(rep.messageID)
                if rep.retCode == .success {
                    self.delegate?.connectionDidJoinGroupSuccess()
                }else {
                    self.socketDidReceiveError(rep.retCode)
                }
            }

            break
        case Common_CmdType.cmdLeaveGroup.rawValue:
            if let data = packet.body, let rep = try?Common_LeaveGroupMessageRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(rep.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(rep.messageID)
                if rep.retCode == .success {
                    self.delegate?.connectionDidLeaveGroupSuccess()
                }else {
                    self.socketDidReceiveError(rep.retCode)
                }
            }

            break
        case Common_CmdType.cmdOnData.rawValue:
            if let data = packet.body, let rep = try?Common_SendDataRsp(serializedData: data) {
                if self.receiveMsgIDs.contains(rep.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(rep.messageID)
                self.packetDelegate?.socketDidReceiveDataRsp(packet.seq, rep.retCode.rawValue)
            }

            break
        case Common_CmdType.cmdOnMessage.rawValue:
            if let data = packet.body, let req = try?Common_OnMessageReq(serializedData: data) {
                if self.receiveMsgIDs.contains(req.messageID) { //忽略
                    packet.isDulplicate = true
                    return
                }
                self.receiveMsgIDs.append(req.messageID)
                self.socketOnReceiveMessage(req.messageID, packet)
                self.packetDelegate?.socketDidReceiveMessage(Int(req.type), req.message)
            }

            break
        default:
            break
            
        }
    }
    
    
}

extension ProtobufPacketManager {
    func socketDidReceiveError(_ code:Common_RetCode) {
        self.disConnect()
        if code.rawValue != 0 {
            self.packetDelegate?.socketDidReceiveError(.needHandshake)
        }
    }
    
    func socketOnReceiveMessage(_ messageId:String, _ packet:SocketPacket) {
        guard let aPacket = packet as? SocketPacketProtobuf else {
            return
        }
        var model = Common_LeaveGroupMessageRsp()
        model.retCode = .success
        model.messageID = messageId
        let sendPacket = SocketPacketProtobuf(ver: aPacket.ver, op: aPacket.op, codeType: aPacket.codeType, seq: aPacket.seq, body: try?model.serializedData())
        sendMessagePacket(sendPacket)
    }
}

