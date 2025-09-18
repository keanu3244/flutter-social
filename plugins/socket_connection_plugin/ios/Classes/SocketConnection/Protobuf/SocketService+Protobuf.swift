//
//  SocketService+Protobuf.swift
//  Pods
//
//  Created by ozr on 2025/5/29.
//

extension SocketService {
    public class func serviceWithProtobuf() -> SocketService {
        let service = SocketService.shared
        if service.manager.packetManager == nil {
            service.manager.packetManager = ProtobufPacketManager()
        }
        return service
    }
}
