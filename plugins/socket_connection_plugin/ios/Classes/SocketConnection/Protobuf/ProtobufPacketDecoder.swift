//
//  File.swift
//  
//
//  Created by ozr on 2023/5/11.
//

import Foundation

class ProtobufPacketDecoder:SocketDecoderProtocol {
    func unPacket(_ packet:SocketPacket) -> [String:Any] {
        var dict = [String:Any]()
        return dict
    }
}
