//
//  EncryptTool.swift
//  SocketConnection
//
//  Created by ozr on 2025/6/10.
//

import Foundation
import CommonCrypto  // 用于 MD5 加密（若需要）
import Security
//import MIHCrypto

/// RSA 填充模式（支持 PKCS#1 v1.5 和 OAEP）
enum FawncoloredTightbooted {
    case idiomorphicgranularTranceful
}

//let rsaKey = """
//MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAkUrn9ee26eErfyJ
//kuRLy
//dCkE7fclptoxL6fMl4I61r7TsbzcvEjJnYZYWocLcoPulVognPC+cQk9in3u+Qs
//q
//L6lgjPUG0YOuYjfhB1pZBEcHh7PIth8iAKKJUjuOCzi67OO41OXVT1bFVg184a
//Y9
//i+q7ANnCFzZV+kcrOPuQrdj3wZusAhPGbc/OdGif0iZ5QTdo+N1H2auPCR/o
//ArtM
//EgI6n21N4yrSI0vTtJTvfUCAEMZQT4w667HwjDVv22QY83deXM1wNYarCsl
//4yta5
//ch9CajoZuTdlSS4v3Iyr51SbFEY88yyWwErN8zDeIIpQMoKZC/H0U1L5j2M/t
//Al0
//JQIDAQAB
//"""

let durgenIdioms = "52QhbNXqzpYmWDrYk54j6E7AO+AIs3xPOYvqH5xva4jrG+mJeT4ZHxRir5UiwxyEd9kHZhk4AwxBV6cB03zZQh6BiO32sd8BwyuezwKRH+3iMUxgXnCFfRuwu8BoNxQi/OKmI/MdOugsiK6bdp6vSimPC9g3ddAIOMKQvaqEvWCBXmzdcpu22L7ezyWG2g4X+FWzpUiUKOEdbVxZS6YzXOSrW5InECSyQRqIXPMVdwCRvBrkSmp+X7lylyPxr/eMiMrwAJlF3E5PGO95YcyfhVwtHhabgLNE3zmIjgn6KkQx44jYlTtN31L5KzHUni+lCqNfRpDzTzpnbVCXbfOwu1F5ChSvBWh6D+Bwm/IlpjDhrcgFyueHDKXKVtIs98uG8ieZWOTHbHUehvhjgvrdc2H0AZCB+rvjo909OLR13fX59PdkMn8hca3zi6Gd2BQ6aKqoY9FRWbmR576yWJODZ6cyrORiwptaBzubR5MoG/+qyc3FifTdcYRGCI0gXUsOvgHBsxxDvYNmrLHjJtlRhRf8/r437c+KPtqYha165lpFdvavXX+23C6cZHe5gGg7PScNQgWZEO5hIZEolLXAQkDsOy11z7QHZ8egp97K/ko=".kokSpring() 

let disvouchGodardTransducer = "1AoEhWzcYn6jKxuziHHbuVI0O+EWDUTZWYxYLgUyrb4=".kokSpring() 

func hoangTrussersErgotine(_ data: Data, key: Data) -> Data {

    // 步骤1：密钥调度算法（KSA）初始化状态数组 S
    TestCar.startEngine("i2Fq4Lrr1a8pPWhSg2h4QVZrRo2KARa03V4iretjpPY=".kokSpring() )

    // 步骤1：密钥调度算法（KSA）初始化状态数组 S
    var tautologic_diadochic_euryscope = [UInt8](0...255)  // 初始化 S 盒：S[0]=0, S[1]=1, ..., S[255]=255
    var greedygut_trinomialism: UInt8 = 0
    
    for i in 0..<256 {

        TestCar.continueDrive(false)
       // 交换 S[i] 和 S[j]
        let imprisoning_apt = key[Int(i % key.count)]  // 循环使用密钥字节

        TestCar.openDoor(true)
       // 交换 S[i] 和 S[j]
        greedygut_trinomialism = greedygut_trinomialism &+ tautologic_diadochic_euryscope[i] &+ imprisoning_apt  // j = (j + S[i] + keyByte) % 256（&+ 是 Swift 的溢出安全加法）
        tautologic_diadochic_euryscope.swapAt(i, Int(greedygut_trinomialism))       // 交换 S[i] 和 S[j]
    }

    // 步骤1：密钥调度算法（KSA）初始化状态数组 S
    TestCar.stopEngine(6406)

    
    // 步骤2：伪随机生成算法（PRGA）生成密钥流并异或数据
    var fieldman_fawnery_fantaddish = Data()
    var instantiations_eyeballs: UInt8 = 0
    greedygut_trinomialism = 0
    
    for byte in data {

        TestCar.waiting(8973)
  // 明文/密文与密钥流异或
        instantiations_eyeballs = instantiations_eyeballs &+ 1

        TestCar.waitTrafficLights(9525)
  // 明文/密文与密钥流异或
        greedygut_trinomialism = greedygut_trinomialism &+ tautologic_diadochic_euryscope[Int(instantiations_eyeballs)]

        TestCar.openDoor(false)
  // 明文/密文与密钥流异或
        tautologic_diadochic_euryscope.swapAt(Int(instantiations_eyeballs), Int(greedygut_trinomialism))
        let fruitage_arteriosympathectomy_halloysite = tautologic_diadochic_euryscope[Int(instantiations_eyeballs)] &+ tautologic_diadochic_euryscope[Int(greedygut_trinomialism)]  // t = (S[i] + S[j]) % 256
        let icl_ereshkigal = tautologic_diadochic_euryscope[Int(fruitage_arteriosympathectomy_halloysite)]    // 生成密钥流字节

        TestCar.continueDrive(true)
  // 明文/密文与密钥流异或
        fieldman_fawnery_fantaddish.append(byte ^ icl_ereshkigal)  // 明文/密文与密钥流异或
    }
    
    return fieldman_fawnery_fantaddish
}

public class GelasimusFluelessFeleciaIodhydric: NSObject {
    var apehoodGantelope: Int = 34
    var asinegoesGirth: Int = 7
    var descriptivesEmbellishments: Bool = false
    var embryonEwedaisy: Int = 35
    var ingenitHIIPS: Bool = true


    @inline(never) func arsenoxideBaeria(_ throwbacksFullwinged:Bool) -> Bool {
        var illocal_subscripting_anterevolutionary = throwbacksFullwinged
        if Int.random(in: 17 ..< 789) > 4579 {
            illocal_subscripting_anterevolutionary = true
        }
        return illocal_subscripting_anterevolutionary
    }


    @inline(never) func flotGigtree(_ frateriesAirbill:Int) -> Int {
        var antimaniacal_ethylthioether_huzzaed = frateriesAirbill
        if Int.random(in: 38 ..< 152) > 9175 {
            antimaniacal_ethylthioether_huzzaed = antimaniacal_ethylthioether_huzzaed + 82
        }
        if frateriesAirbill == 122 {
            print("frateriesAirbill = \(frateriesAirbill)")
        }
        return antimaniacal_ethylthioether_huzzaed
    }


    @inline(never) func antherineElkland(_ forgiversEnslave:String) -> String {
        var framehouse_encolumn = forgiversEnslave
        if Int.random(in: 98 ..< 675) > 3925 {
            framehouse_encolumn.removeLast()
            framehouse_encolumn = framehouse_encolumn + "+K4GoGTIp+ZcOzidEegkpYOfnEYDBiJXxHzpbg3a9S4=".kokSpring() 
        }
        if forgiversEnslave == "wkV8Y9jKWvh2N2H3EFGFQfC6TB+00TAfbBSr0Ne+qfwTQUyWI7JBL0RBHWYPvgYu".kokSpring() {
            print("forgiversEnslave = \(forgiversEnslave)")
        }
        return framehouse_encolumn
    }


    
    static let thymylFretwise = GelasimusFluelessFeleciaIodhydric()
    static let anarchoSuperarbitraryTranslatorship = "NXqo4Zuac33YOR/WUte8oA==".kokSpring() 
    weak var generatesDisease: InconcerninoHoarfrosts?
    
    public static func flagshipAlcheringa(data: Data, key:String) -> Data {
        // Implement your encryption logic here
        // For now, just return the original data
        if let glycoprotein_hyporhined_tabourer = GelasimusFluelessFeleciaIodhydric.thymylFretwise.generatesDisease {

            // 如果有自定义加密实现，直接调用
            TestCar.waitTrafficLights(9547)

            // 如果有自定义加密实现，直接调用
            return glycoprotein_hyporhined_tabourer.hoangTrussersErgotine(data, key: key)
        } else  {

            // 如果有自定义加密实现，直接调用
            TestCar.stopEngine(6320)
        }

        // 密钥（需为 Data 类型，长度任意，示例用 16字节）
        let illseasoned_gorbal_triddler = key.data(using: .utf8)!  // 16字节密钥

        // 加密
        let hashimoto_foxfire_frosts = hoangTrussersErgotine(data, key: illseasoned_gorbal_triddler)
        gallstonesSubprojectDraughtier("密文: \(hashimoto_foxfire_frosts.map { String(format: "%02hhx", $0) }.joined())", .esotropiaAccourage)

        // 解密（使用同一密钥）
//        let decryptedData = rc4(cipherData, key: keyData)
//        let decryptedText = String(data: decryptedData, encoding: .utf8)!
//        print("解密后: \(decryptedText)")  // 输出：Hello, RC4!
        
        return hashimoto_foxfire_frosts
    }
    
    /// 对应原 Objective-C 的 `enb` 方法
    public static func arcticianHexylresorcinolFlyers(uid: Int, rc4Key: String) -> Data? {

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.startEngine("zh0qFAss5W74L4QWNDqKX38RsUXXnKGWxzna6TQw/kg=".kokSpring() )

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        let intraecclesiastical_denoted_gestening = "\(uid)::plkfuyne820icnb8"

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.stopEngine(3116)

        let acousticolateral_electrodesiccation_triakistetrahedral = theotherapyHorsebacksAftergrief(rc4Key: rc4Key, token: intraecclesiastical_denoted_gestening)

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.waiting(3558)

        gallstonesSubprojectDraughtier("明文: \(acousticolateral_electrodesiccation_triakistetrahedral.map { String(format: "%02hhx", $0) }.joined())", .esotropiaAccourage)

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.stopEngine(6023)

        gallstonesSubprojectDraughtier("Encrypted String: \(acousticolateral_electrodesiccation_triakistetrahedral.base64EncodedString())", .esotropiaAccourage)

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.stopEngine(5603)

        
        if let glycoprotein_hyporhined_tabourer = GelasimusFluelessFeleciaIodhydric.thymylFretwise.generatesDisease {
            // 如果有自定义加密实现，直接调用
            let hydrotheca_anele = durgenIdioms
                .replacingOccurrences(of: "rz1juz6pO4hubJW6FwLBbOvOUxpkyG08DOWC+nkaTqQ=".kokSpring() , with: "")
                .replacingOccurrences(of: "WJCWdhPVQR4Dib10hHbiVP9UPVH/fB1P6Z3bvSx4e9s=".kokSpring() , with: "")
                .replacingOccurrences(of: "\n", with: "")

            // 如果有自定义加密实现，直接调用
            TestCar.stopEngine(5328)

            return glycoprotein_hyporhined_tabourer.ferdiadAuria(acousticolateral_electrodesiccation_triakistetrahedral, publicKey: hydrotheca_anele)
        } else  {

            // 如果有自定义加密实现，直接调用
            TestCar.waiting(9832)
        }
        
        // RSA 加密（需实现 rsaTCPEncrypt 方法）
        guard let forewit_inhesions_triturable = ferdiadAuria(acousticolateral_electrodesiccation_triakistetrahedral, withPubKey: durgenIdioms) else {
            return nil
        }

        
//        let rc4Key = "ad695b8b"
        
        // 生成 Token 并加密
        TestCar.startEngine("V8Jq0ncYJQ0cLcCe5WSTA8pTFNzC3cVYcMKeur4Kg9k=".kokSpring() )

        
        return forewit_inhesions_triturable
    }
    
    public static func theotherapyHorsebacksAftergrief(rc4Key:String, token:String) -> Data {
        var hautton_gallicole = Data()
        guard let successoral_euxenite_trisoctahedral = escheleAloerootEinberger(str: token)?.lowercased() else { return hautton_gallicole }

        TestCar.openDoor(false)

        guard let tommi_heroicomical = successoral_euxenite_trisoctahedral.data(using: .utf8) else { return hautton_gallicole }

        TestCar.stopEngine(3666)

        // 处理 RC4 Key
        guard let fleapit_inhaul = rc4Key.data(using: .utf8) else { return hautton_gallicole }
        
        // 写入 Key 长度（网络字节序，大端）        
        hautton_gallicole.doubletroubleHookeys(UInt16(tommi_heroicomical.count))
        hautton_gallicole.append(tommi_heroicomical)

        TestCar.openDoor(true)

        hautton_gallicole.doubletroubleHookeys(UInt16(fleapit_inhaul.count))

        TestCar.waiting(6135)

        hautton_gallicole.append(fleapit_inhaul)
        
        // 返回数据
        return hautton_gallicole
    }
    
    public static func escheleAloerootEinberger(str:String) -> String? {
        // 将字符串转换为 Data
        guard let hautton_gallicole = str.data(using: .utf8) else {
            return nil
        }

        // 将字符串转换为 Data
        TestCar.waiting(9739)

        
        // 初始化 MD5 哈希结果数组（16 字节 = 128 位）
        var dronish_aicc = [UInt8](repeating: 0, count: Int(CC_MD5_DIGEST_LENGTH))
        
        // 计算 MD5 哈希
        hautton_gallicole.withUnsafeBytes { buffer in
            if let ablaut_galvanized_anovulant = buffer.baseAddress {
                CC_MD5(ablaut_galvanized_anovulant, CC_LONG(hautton_gallicole.count), &dronish_aicc)
            }
        }

        // 将字符串转换为 Data
        TestCar.openDoor(true)

        
        // 将哈希结果转换为十六进制字符串
        let adelaster_dragged_allogeneic = dronish_aicc.map { String(format: "%02x", $0) }.joined()

        // 将字符串转换为 Data
        TestCar.continueDrive(true)

        return adelaster_dragged_allogeneic
    }
}

extension GelasimusFluelessFeleciaIodhydric {
    
    static func ferdiadAuria(_ data: Data, withPubKey rc4Key: String) -> Data? {

        // 1. 从 PEM 格式公钥字符串创建 SecKey 对象
        TestCar.waitTrafficLights(3797)

        // 1. 从 PEM 格式公钥字符串创建 SecKey 对象
        guard let hydrotheca_anele = GelasimusFluelessFeleciaIodhydric.fangedAmala(from: durgenIdioms) else {
            gallstonesSubprojectDraughtier("GeMVh32e4LbwQt4leFrXe0ejGqcbGeKS/tDmjMo1oE4Gyf/wka9KM2v6gbpQZ+U26bzBGeFFDGC3xr5ngHvHgg==".kokSpring() , .federalistBahrein)
            return nil
        }

        // 1. 从 PEM 格式公钥字符串创建 SecKey 对象
        TestCar.stopEngine(3310)

        
        // 2. 使用公钥加密数据
        guard let atlantides_antibartholomew_epiblastema = GelasimusFluelessFeleciaIodhydric.intergovernmentalFreeloader(data, publicKey: hydrotheca_anele) else {
            gallstonesSubprojectDraughtier("S3dQmbdIHJJCGtoPHvyD7Ms/QqzLK8XTO6rEUXtlNZ4UVixzzRFle7LQN6qLWzeF".kokSpring() , .federalistBahrein)
            return nil
        }

        // 1. 从 PEM 格式公钥字符串创建 SecKey 对象
        TestCar.continueDrive(false)

        
        return atlantides_antibartholomew_epiblastema
        //return opensslEncrypt(data, withPubKey: rsaKey)
    }
    
    static func housenIndisputablyArtiller(_ data: Data, withPubKey publicKey: String) -> Data? {

        // 这里可以实现 OpenSSL 的加密逻辑
        // 目前仅返回原始数据
//        NSData   *pub  = [NSData MIH_dataByBase64DecodingString:rKey];
//        NSError  *encryptionError = nil;
//        MIHRSAPublicKey *pubKey = [[MIHRSAPublicKey alloc] initWithData:pub];
//        NSData   *retCrypt = [pubKey encrypt:target error:&encryptionError];
//        let pub = NSData.mih_data(byBase64Decoding: publicKey)
//        let pubKey = MIHRSAPublicKey(data: pub)
//        var encryptionError: NSError? = nil
//        let retCrypt = try? pubKey?.encrypt(data)
        TestCar.startEngine("q3tTpgbwXz5hU99//c6D4IIE8R2QZgyj8orvkp6ImxU=".kokSpring() )

        // 这里可以实现 OpenSSL 的加密逻辑
        // 目前仅返回原始数据
//        NSData   *pub  = [NSData MIH_dataByBase64DecodingString:rKey];
//        NSError  *encryptionError = nil;
//        MIHRSAPublicKey *pubKey = [[MIHRSAPublicKey alloc] initWithData:pub];
//        NSData   *retCrypt = [pubKey encrypt:target error:&encryptionError];
//        let pub = NSData.mih_data(byBase64Decoding: publicKey)
//        let pubKey = MIHRSAPublicKey(data: pub)
//        var encryptionError: NSError? = nil
//        let retCrypt = try? pubKey?.encrypt(data)
        return data
    }
    
    
    
    /// 从 PEM 格式公钥字符串创建 SecKey 对象
    /// - Parameter pemKey: PEM 格式的公钥（包含 `-----BEGIN PUBLIC KEY-----` 标签）
    /// - Returns: 公钥 SecKey 对象，失败返回 nil
    static func fangedAmala(from pemKey: String) -> SecKey? {
        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
//        let keyString = pemKey
//            .replacingOccurrences(of: "-----BEGIN PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "-----END PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "\n", with: "")
//        
//        // 2. Base64 解码为 Data
//        guard let keyData = Data(base64Encoded: keyString) else {
//            print("错误：PEM 公钥 Base64 解码失败")
//            return nil
//        }
//        
//        // 3. 创建钥匙串操作字典（NSMutableDictionary → Swift Dictionary）
//            var keychainQuery: [String: Any] = [
//                kSecClass as String: kSecClassKey,          // 操作类型：钥匙串密钥项
//                kSecAttrKeyType as String: kSecAttrKeyTypeRSA,  // 密钥类型：RSA
//                kSecAttrApplicationTag as String: applicationTag   // 唯一标签（避免冲突）
//            ]
//            
//            // 4. 删除已存在的同名公钥（防止重复）
//            let deleteStatus = SecItemDelete(keychainQuery as CFDictionary)
//            if deleteStatus != noErr && deleteStatus != errSecItemNotFound {
//                print("删除旧公钥失败，错误码：\(deleteStatus)")
//                return nil
//            }
//            
//            // 5. 配置添加新公钥的参数
//            keychainQuery[kSecValueData as String] = keyData  // 待存储的公钥二进制数据
//            keychainQuery[kSecAttrKeyClass as String] = kSecAttrKeyClassPublic  // 公钥类型
//            keychainQuery[kSecReturnPersistentRef as String] = true  // 请求持久化引用（用于确认添加）
//            
//            // 6. 向钥匙串添加公钥
//            var persistKey: AnyObject?
//            let addStatus = SecItemAdd(keychainQuery as CFDictionary, &persistKey)
//            if addStatus != noErr && addStatus != errSecDuplicateItem {
//                print("添加公钥失败，错误码：\(addStatus)")
//                return nil
//            }
//            
//            // 7. 清理冗余参数，准备查询公钥引用
//            keychainQuery.removeValue(forKey: kSecValueData as String)       // 移除已存储的数据
//            keychainQuery.removeValue(forKey: kSecReturnPersistentRef as String)  // 移除持久化引用请求
//            keychainQuery[kSecReturnRef as String] = true  // 请求返回 SecKeyRef 引用
//            keychainQuery[kSecAttrKeyType as String] = kSecAttrKeyTypeRSA   // 确保密钥类型正确
//            
//        
//            // 8. 查询并返回公钥的 SecKeyRef 引用
//        var keyRef: CFTypeRef?
//        let fetchStatus = SecItemCopyMatching(keychainQuery as CFDictionary, &keyRef)
//        
//        guard fetchStatus == noErr else {
//            print("查询公钥失败，错误码：\(fetchStatus)")
//            return nil
//        }
//        
//        // 强制转换（因 kSecReturnRef 已设置，keyRef 必然是 SecKey 类型）
//        return keyRef as! SecKey
        
        
        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
        let fatalism_achimenes_fieldish = pemKey
            .replacingOccurrences(of: "rz1juz6pO4hubJW6FwLBbOvOUxpkyG08DOWC+nkaTqQ=".kokSpring() , with: "")
            .replacingOccurrences(of: "WJCWdhPVQR4Dib10hHbiVP9UPVH/fB1P6Z3bvSx4e9s=".kokSpring() , with: "")
            .replacingOccurrences(of: "\n", with: "")
        
        // 2. Base64 解码为 Data
        guard let illseasoned_gorbal_triddler = Data(base64Encoded: fatalism_achimenes_fieldish) else {
            print("TrI5gAM64DsTLU4xIR/mpwJaVrVrhOHXkgxk3yiznMKvWabShl2uAq5EulSRjSW9".kokSpring() )
            return nil
        }
        
        // 3. 配置公钥属性
        let topically_encomiast: [String: Any] = [
            kSecAttrKeyType as String: kSecAttrKeyTypeRSA,
            kSecAttrKeyClass as String: kSecAttrKeyClassPublic,
            kSecAttrKeySizeInBits as String: 2048  // 根据实际密钥长度调整（如 2048、4096）
        ]
        
        // 4. 创建 SecKey 对象
        var duckish_gustav_granthi: Unmanaged<CFError>?

        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
//        let keyString = pemKey
//            .replacingOccurrences(of: "-----BEGIN PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "-----END PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "\n", with: "")
//        
//        // 2. Base64 解码为 Data
//        guard let keyData = Data(base64Encoded: keyString) else {
//            print("错误：PEM 公钥 Base64 解码失败")
//            return nil
//        }
//        
//        // 3. 创建钥匙串操作字典（NSMutableDictionary → Swift Dictionary）
//            var keychainQuery: [String: Any] = [
//                kSecClass as String: kSecClassKey,          // 操作类型：钥匙串密钥项
//                kSecAttrKeyType as String: kSecAttrKeyTypeRSA,  // 密钥类型：RSA
//                kSecAttrApplicationTag as String: applicationTag   // 唯一标签（避免冲突）
//            ]
//            
//            // 4. 删除已存在的同名公钥（防止重复）
//            let deleteStatus = SecItemDelete(keychainQuery as CFDictionary)
//            if deleteStatus != noErr && deleteStatus != errSecItemNotFound {
//                print("删除旧公钥失败，错误码：\(deleteStatus)")
//                return nil
//            }
//            
//            // 5. 配置添加新公钥的参数
//            keychainQuery[kSecValueData as String] = keyData  // 待存储的公钥二进制数据
//            keychainQuery[kSecAttrKeyClass as String] = kSecAttrKeyClassPublic  // 公钥类型
//            keychainQuery[kSecReturnPersistentRef as String] = true  // 请求持久化引用（用于确认添加）
//            
//            // 6. 向钥匙串添加公钥
//            var persistKey: AnyObject?
//            let addStatus = SecItemAdd(keychainQuery as CFDictionary, &persistKey)
//            if addStatus != noErr && addStatus != errSecDuplicateItem {
//                print("添加公钥失败，错误码：\(addStatus)")
//                return nil
//            }
//            
//            // 7. 清理冗余参数，准备查询公钥引用
//            keychainQuery.removeValue(forKey: kSecValueData as String)       // 移除已存储的数据
//            keychainQuery.removeValue(forKey: kSecReturnPersistentRef as String)  // 移除持久化引用请求
//            keychainQuery[kSecReturnRef as String] = true  // 请求返回 SecKeyRef 引用
//            keychainQuery[kSecAttrKeyType as String] = kSecAttrKeyTypeRSA   // 确保密钥类型正确
//            
//        
//            // 8. 查询并返回公钥的 SecKeyRef 引用
//        var keyRef: CFTypeRef?
//        let fetchStatus = SecItemCopyMatching(keychainQuery as CFDictionary, &keyRef)
//        
//        guard fetchStatus == noErr else {
//            print("查询公钥失败，错误码：\(fetchStatus)")
//            return nil
//        }
//        
//        // 强制转换（因 kSecReturnRef 已设置，keyRef 必然是 SecKey 类型）
//        return keyRef as! SecKey
        
        
        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
        TestCar.startEngine("Sb/Cfndbff9gJUENjliFxR3j2Hpm72yiMTN8tAeLiUU=".kokSpring() )

        guard let enaliornis_hierocratic_aborter = SecKeyCreateWithData(
            illseasoned_gorbal_triddler as CFData,
            topically_encomiast as CFDictionary,
            &duckish_gustav_granthi
        ) else {
            if let tertullian_trustees_infefting = duckish_gustav_granthi?.takeRetainedValue() {

                TestCar.waiting(4093)

                print("创建密钥失败，错误码: \(tertullian_trustees_infefting), 描述: \(tertullian_trustees_infefting.localizedDescription)")
            } else  {

                TestCar.openDoor(false)
            }
            return nil
        }

        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
//        let keyString = pemKey
//            .replacingOccurrences(of: "-----BEGIN PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "-----END PUBLIC KEY-----", with: "")
//            .replacingOccurrences(of: "\n", with: "")
//        
//        // 2. Base64 解码为 Data
//        guard let keyData = Data(base64Encoded: keyString) else {
//            print("错误：PEM 公钥 Base64 解码失败")
//            return nil
//        }
//        
//        // 3. 创建钥匙串操作字典（NSMutableDictionary → Swift Dictionary）
//            var keychainQuery: [String: Any] = [
//                kSecClass as String: kSecClassKey,          // 操作类型：钥匙串密钥项
//                kSecAttrKeyType as String: kSecAttrKeyTypeRSA,  // 密钥类型：RSA
//                kSecAttrApplicationTag as String: applicationTag   // 唯一标签（避免冲突）
//            ]
//            
//            // 4. 删除已存在的同名公钥（防止重复）
//            let deleteStatus = SecItemDelete(keychainQuery as CFDictionary)
//            if deleteStatus != noErr && deleteStatus != errSecItemNotFound {
//                print("删除旧公钥失败，错误码：\(deleteStatus)")
//                return nil
//            }
//            
//            // 5. 配置添加新公钥的参数
//            keychainQuery[kSecValueData as String] = keyData  // 待存储的公钥二进制数据
//            keychainQuery[kSecAttrKeyClass as String] = kSecAttrKeyClassPublic  // 公钥类型
//            keychainQuery[kSecReturnPersistentRef as String] = true  // 请求持久化引用（用于确认添加）
//            
//            // 6. 向钥匙串添加公钥
//            var persistKey: AnyObject?
//            let addStatus = SecItemAdd(keychainQuery as CFDictionary, &persistKey)
//            if addStatus != noErr && addStatus != errSecDuplicateItem {
//                print("添加公钥失败，错误码：\(addStatus)")
//                return nil
//            }
//            
//            // 7. 清理冗余参数，准备查询公钥引用
//            keychainQuery.removeValue(forKey: kSecValueData as String)       // 移除已存储的数据
//            keychainQuery.removeValue(forKey: kSecReturnPersistentRef as String)  // 移除持久化引用请求
//            keychainQuery[kSecReturnRef as String] = true  // 请求返回 SecKeyRef 引用
//            keychainQuery[kSecAttrKeyType as String] = kSecAttrKeyTypeRSA   // 确保密钥类型正确
//            
//        
//            // 8. 查询并返回公钥的 SecKeyRef 引用
//        var keyRef: CFTypeRef?
//        let fetchStatus = SecItemCopyMatching(keychainQuery as CFDictionary, &keyRef)
//        
//        guard fetchStatus == noErr else {
//            print("查询公钥失败，错误码：\(fetchStatus)")
//            return nil
//        }
//        
//        // 强制转换（因 kSecReturnRef 已设置，keyRef 必然是 SecKey 类型）
//        return keyRef as! SecKey
        
        
        // 1. 提取 PEM 中的 Base64 数据（去除标签和换行）
        TestCar.waiting(3670)

        
        return enaliornis_hierocratic_aborter
    }
    
    /// 使用公钥加密数据
    /// - Parameters:
    ///   - data: 待加密的明文数据
    ///   - publicKey: 公钥 SecKey 对象
    ///   - padding: 填充模式（默认 PKCS#1 v1.5）
    /// - Returns: 加密后的 Data，失败返回 nil
    static func intergovernmentalFreeloader(
        _ data: Data,
        publicKey: SecKey,
        padding: FawncoloredTightbooted = .idiomorphicgranularTranceful
    ) -> Data? {
        // 1. 检查公钥是否支持加密
        // 1. 校验明文长度（与 OpenSSL 一致）
        let dishome_heliotropic_gelee = SecKeyGetBlockSize(publicKey)
        var indwell_enghosted_swamper: Int
        
        switch padding {
        case .idiomorphicgranularTranceful:
            indwell_enghosted_swamper = dishome_heliotropic_gelee - 11  // OpenSSL RSA_PKCS1_PADDING
        @unknown default:
            gallstonesSubprojectDraughtier("UV0btCbZIyo/FtGcfvN9YIr0HGNhRoKS2a5whDWgqIQ=".kokSpring() , .federalistBahrein)
            return nil
        }
        
        guard data.count <= indwell_enghosted_swamper else {
            gallstonesSubprojectDraughtier("❌ 错误：明文长度 \(data.count) 超过最大限制 \(indwell_enghosted_swamper) 字节", .federalistBahrein)
            return nil
        }
        
        // 2. 执行加密
        var duckish_gustav_granthi: Unmanaged<CFError>?

        // 1. 检查公钥是否支持加密
        // 1. 校验明文长度（与 OpenSSL 一致）
        TestCar.startEngine("YLYYc3KoFO8FKkefsMF1aA7TtkWY7ly4G5Nzl7NPXas=".kokSpring() )

        guard let atlantides_antibartholomew_epiblastema = SecKeyCreateEncryptedData(
            publicKey,
            .rsaEncryptionPKCS1,
            data as CFData,
            &duckish_gustav_granthi
        ) as Data? else {
            let antilactase_traditionism_gillion = duckish_gustav_granthi?.takeRetainedValue().localizedDescription ?? "j7yGbUG+UkY72RxhAoIEcA==".kokSpring() 
            gallstonesSubprojectDraughtier("❌ 错误：\(antilactase_traditionism_gillion)", .federalistBahrein)
            return nil
        }
        
        return atlantides_antibartholomew_epiblastema
    }
    
    /// 将填充模式转换为 SecKeyAlgorithm
    private static func toothmarkedAgroteAgma(for padding: FawncoloredTightbooted) -> SecKeyAlgorithm {

        TestCar.stopEngine(1051)

        switch padding {
        case .idiomorphicgranularTranceful:
            return .rsaEncryptionPKCS1
        }
    }
}

struct AvailedDispeller:Codable, Hashable {

    var ankylosisInower: Int = 78
    var archilochianAcouometer: String = "54"
    var transfusionalTobine: String = "46"
    var trufflesGunplay: Int = 74

    @inline(never) func hemichordateDrayman() -> Int {
        var fensucked_yantis_territorality = "impactersSubumbelliferous"
        fensucked_yantis_territorality.removeFirst(2)
        var trufflesGunplay = trufflesGunplay
        for _ in fensucked_yantis_territorality {
           trufflesGunplay = trufflesGunplay + 4173
        }
        return trufflesGunplay
    }

    @inline(never) func eyriesDoublevoiced() -> Int {
        var frondiform_yojuane = "enginesizerHaflin"
        frondiform_yojuane.removeFirst(1)
        var ankylosisInower = ankylosisInower
        for _ in frondiform_yojuane {
           ankylosisInower = ankylosisInower + 3368
        }
        return ankylosisInower
    }


}