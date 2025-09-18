//
//  File.swift
//  
//
//  Created by ozr on 2023/5/11.
//

import Foundation

class ProtobufPacketEncoder:SocketEncoderProtocol {
    func packet(_ cmdType:Int, busObject obj:[String:Any]) -> SocketPacket? {
        let packet = SocketPacketProtobuf()
        packet.op = Int16(cmdType)
        switch cmdType {
        case Common_CmdType.cmdHeartbeat.rawValue:
            
            break
        default:
            break
        }
        return packet
    }
}
