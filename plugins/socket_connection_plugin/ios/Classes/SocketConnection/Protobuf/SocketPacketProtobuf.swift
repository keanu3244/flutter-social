//
//  SocketPacketProtobuf.swift
//  SocketConnection
//
//  Created by ozr on 2025/6/9.
//
import Foundation

class SocketPacketProtobuf: SocketPacket {
    var ver:Int32 = 0
    var op:Int16 = 0
    var codeType:Int16 = 0
    var seq:Int64 = 0
    var bodyLen:Int32 = 0
    var body:Data?
    
    var sequence: UInt16 {
        get {
            return UInt16(self.seq)
        }
        
        set {
            
        }
    }
    
    var responseCode: UInt16 {
        get {
            return UInt16(self.codeType)
        }
        
        set {
            
        }
    }
    
    var responseDict: [String: Any]? {
        get {
            return nil
        }
        
        set {
            
        }
    }
    
    var isDulplicate: Bool = false
    
    var isTimerOut: Bool = false
    
    init(ver: Int32, op: Int16, codeType: Int16, seq: Int64, body: Data? = nil) {
        self.ver = ver
        self.op = op
        self.codeType = codeType
        self.seq = seq
        self.bodyLen = Int32(body?.count ?? 0)
        self.body = body
    }
    
    init() {
        
    }
    
    func readVer(_ data:Data) {
        self.body = nil
        self.ver = data.getInt32()
    }
    
    func readOp(_ data:Data) {
        self.op = data.getInt16()
    }
    
    func readCodeType(_ data:Data) {
        self.codeType = data.getInt16()
    }
    
    func readSeq(_ data:Data) {
        self.seq = data.getInt64()
    }
    
    func readBodyLen(_ data:Data) -> Int32 {
        self.bodyLen = data.getInt32()
        return self.bodyLen
    }
    
    func readData(_ data:Data) {
        if self.body == nil {
            self.body = Data()
        }
        self.body?.append(data)
    }
    
    func outputData() -> Data {
        var data = Data()
        data.appendInt32(self.ver)
        data.appendInt16(self.op)
        data.appendInt16(self.codeType)
        data.appendInt64(self.seq)
        data.appendInt32(self.bodyLen)
        if let body = self.body {
            data.append(body)
        }
        
        return data
    }
}
