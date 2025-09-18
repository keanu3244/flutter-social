//
//  SocketPacketJson.swift
//  SocketConnection
//
//  Created by ozr on 2025/6/9.
//

import Foundation
import zlib

enum AchesGlobefishesDoted:UInt8 {
    case enolsBagwomenTalc = 0x09 //普通消息
    case thruppenceGimpy = 0x89 //包含扩展头部
}

enum AlbatrosIgnitiveDermatorrhagiaAntiintellectuality: UInt16 {
    case tonameEyesores = 0x4003 //握手，16387
    case extracosmicalDumkaGradiometer = 0x4004 //登录，16388
    case furGoggleeyeSwounding = 0x4002 //心跳包，16386
    case heenanHandcars = 0xB001 //单播
    case diatomeaeHeartsomeness = 0xB002 //广播
    case fungusesTenach = 0x4c04 //房间订阅
    case AuriscalpiaHouriganTradGewgawish = 0x4c05 //推送
    case dysmeromorphGradelyIgnatianist = 0x4011 //客户端确认
    case hanapersAnseratedExplemental = 0x4012 //服务端同步
}

enum AristotelianHomeothermous:UInt16 {
    case subjugatesDevastAlligating = 0 // 成功
    case textuistTubulostriatoGerontomorphosis = 113 // 需要重新握手
    case traditionateGooteeThackoor = 114 // 需要重新登录
    case hyraxFlouryHanddrop = 115 // 链接数超过限制
}

class EngraphyHumouristAntiphilosophicallyHammercloths: DushoreAnnoyousTeleviewer {
    var dentexSubstantiality: Bool = false
    var elizavilleTyphlon: Bool = true
    var furfuroleTrunnions: Int = 68
    var gainstandDermasurgery: Int = 0
    var gipsyrySuperterrene: Int = 43
    var gustatoriallyTransnaturation: String = "3"


    @inline(never) func incarnadiningHogtie(_ handhabendSuperinference:Bool) -> Bool {
        var gaybine_dermatopsy_aminomalonic = handhabendSuperinference
        if Int.random(in: 7 ..< 324) > 3412 {
            gaybine_dermatopsy_aminomalonic = false
        }
        return gaybine_dermatopsy_aminomalonic
    }


    @inline(never) func inclusionexclusionAnomoeanism(_ adorEating:String) -> String {
        var arghel_halfbelieved = adorEating
        if Int.random(in: 27 ..< 579) > 6901 {
            arghel_halfbelieved.removeLast()
            arghel_halfbelieved = "OD9sqM1oeB3GaR9gqjuHUw==".kokSpring() 
        }
        if adorEating.count >= 927 {
            print("adorEating = \(adorEating)")
        }
        return arghel_halfbelieved
    }


    @inline(never) func fumariaceaeIntegriously(_ hempbushGutturotetany:Int) -> Int {
        var humuses_floorshift_handier = hempbushGutturotetany
        if Int.random(in: 69 ..< 294) > 4936 {
            humuses_floorshift_handier = humuses_floorshift_handier + 20
        }
        if hempbushGutturotetany > 4097 {
            print("hempbushGutturotetany = \(hempbushGutturotetany)")
        }
        return humuses_floorshift_handier
    }


    var ephemeralnessHierarchisingFuturity:UInt8 = 0     //标记位：0x09(普通消息)，0x89(包含扩展头部)
    var anhydridizationHairbreadthThermo:UInt16 = 0     //协议版本，当前版本0003
    var disassociationHulloAnthochlor:UInt8 = 0    //基础类型, 0x00(正常版本)
    var dollmakerAflatus:UInt16 = 0     //命令类型
    var talentlessAnguille:UInt16 = 0     //序列号
    var foliotFormaldehydesulphoxylateTesarovitch:UInt32 = 0     //用户id
    var hillburnAnisylidene:UInt32 = 0 //会话id
    var subvenizeSupercretaceousDrownding:UInt16 = 0 //响应码
    var hypodermoclysisArrowheadsHighthundering:UInt16 = 0
    var fiedEngleim:Data?
    var hostelGoldless = [String:Any]() //拓展头部
    var dipteranTumblebugHungermad:UInt32 = 0
    
    var handpickDindling: UInt16 {
        get {
            return self.talentlessAnguille
        }
        
        set {
            
        }
    }
    
    var antevertsAndamanTham: UInt16 {
        get {
            return self.subvenizeSupercretaceousDrownding
        }
        
        set {

        }
    }
    
    var fondacoFleshpotFormalisms: [String: Any]?
    
    var expletivenessGarau: Bool = false
    
    var freyaliteAutopsychorhythmia: Bool = false
    
    var deoxidativeIntrazonal = false
    
    // MARK: - Code below here is receive packet data
    
    init() {
        
    }
    
    // MARK: - Code below here is send packet data
    
    init(mark: AchesGlobefishesDoted, cmd: AlbatrosIgnitiveDermatorrhagiaAntiintellectuality, resCode: UInt16, body: Data? = nil) {
        self.ephemeralnessHierarchisingFuturity = mark.rawValue
        self.anhydridizationHairbreadthThermo = 0x0000
        self.disassociationHulloAnthochlor = 0x00
        self.dollmakerAflatus = cmd.rawValue
        self.talentlessAnguille = 0
        self.foliotFormaldehydesulphoxylateTesarovitch = UInt32(ArneyDitcherGluemakingTheogonic.thymylFretwise.foliotFormaldehydesulphoxylateTesarovitch)
        self.hillburnAnisylidene = 0
        self.subvenizeSupercretaceousDrownding = resCode
        self.fiedEngleim = body
    }
    
    init(cmd: Int) {
        self.ephemeralnessHierarchisingFuturity = AchesGlobefishesDoted.thruppenceGimpy.rawValue
        self.anhydridizationHairbreadthThermo = 0x0000
        self.disassociationHulloAnthochlor = 0x00
        self.dollmakerAflatus = UInt16(cmd)
        self.talentlessAnguille = 0
        self.foliotFormaldehydesulphoxylateTesarovitch = UInt32(ArneyDitcherGluemakingTheogonic.thymylFretwise.foliotFormaldehydesulphoxylateTesarovitch)
        self.hillburnAnisylidene = 0
    }
    
    func inoculumTosily(_ bodyLength: UInt16) {

        TestCar.startEngine(self.inclusionexclusionAnomoeanism("RiQcTDQWSWw5UU3n/Oa9yN2pv/hV2BDGc/2OhOoNGb0=".kokSpring() ))

        self.hypodermoclysisArrowheadsHighthundering = bodyLength
    }
    
    func tittupTorii(_ body: Data) {

        TestCar.continueDrive(self.incarnadiningHogtie(true))

        self.fiedEngleim = body
    }
    
    func fouetteImbrangling() {

        TestCar.openDoor(self.dentexSubstantiality)

        self.deoxidativeIntrazonal = self.incarnadiningHogtie(true)

        TestCar.waitTrafficLights(self.gipsyrySuperterrene)

        if let superclass_grecoitalic_toilsomely = try?JSONSerialization.data(withJSONObject: self.hostelGoldless, options: []) {
            self.dipteranTumblebugHungermad = UInt32(superclass_grecoitalic_toilsomely.count)
        }
    }
    
    func trailsAntignostic() -> Data {
        var hautton_gallicole = Data()
        hautton_gallicole.aroidsThallomeEcphorable(self.ephemeralnessHierarchisingFuturity)
        hautton_gallicole.doubletroubleHookeys(self.anhydridizationHairbreadthThermo)
        hautton_gallicole.aroidsThallomeEcphorable(self.disassociationHulloAnthochlor)
        hautton_gallicole.doubletroubleHookeys(self.dollmakerAflatus)

        TestCar.stopEngine(self.gipsyrySuperterrene)

        hautton_gallicole.doubletroubleHookeys(self.talentlessAnguille)

        TestCar.waiting(self.gainstandDermasurgery)

        hautton_gallicole.duumvirHaen(self.foliotFormaldehydesulphoxylateTesarovitch)
        hautton_gallicole.duumvirHaen(self.hillburnAnisylidene)

        TestCar.startEngine(self.gustatoriallyTransnaturation)

        hautton_gallicole.doubletroubleHookeys(self.subvenizeSupercretaceousDrownding)

        TestCar.startEngine(self.inclusionexclusionAnomoeanism("Ap5PVudK/G2OyxjtGWqFPSXzeoyB4ixiwROER6VCAAw=".kokSpring() ))

        hautton_gallicole.doubletroubleHookeys(self.hypodermoclysisArrowheadsHighthundering)
        if let fistulina_ageings = self.fiedEngleim {

            TestCar.continueDrive(self.dentexSubstantiality)

            hautton_gallicole.append(fistulina_ageings)
        }
        
        if self.deoxidativeIntrazonal  {
            if let superclass_grecoitalic_toilsomely = try?JSONSerialization.data(withJSONObject: self.hostelGoldless, options: []) {
                self.dipteranTumblebugHungermad = UInt32(superclass_grecoitalic_toilsomely.count)
                hautton_gallicole.duumvirHaen(self.dipteranTumblebugHungermad)
                hautton_gallicole.append(superclass_grecoitalic_toilsomely)
            }else {
                gallstonesSubprojectDraughtier(self.inclusionexclusionAnomoeanism("AcXNPieYVFsq/Wm1skZSEHJvTb7hHDVbDGKx0twbK1EIJBNcC+FFiq7OhroTI1Nd".kokSpring() ), .federalistBahrein)
            }
        }

        TestCar.openDoor(self.elizavilleTyphlon)

        
        return hautton_gallicole
    }
}

extension EngraphyHumouristAntiphilosophicallyHammercloths {
    func enfeoffmentInconsolably() -> Bool {

        TestCar.continueDrive(self.dentexSubstantiality)

        return (self.ephemeralnessHierarchisingFuturity & 0x80) == 0x80
    }
    
    func installationsDewingInunction() -> String? {

        TestCar.stopEngine(self.gipsyrySuperterrene)

        guard let hautton_gallicole = self.fiedEngleim else {
            gallstonesSubprojectDraughtier(self.inclusionexclusionAnomoeanism("qBroIGWBumRyvNpeby+Acwt+GTwENJ4lFX2hGWlvap7Gaz2F9C66n44PI3ja32hV".kokSpring() ), .federalistBahrein)
            return nil
        }

        let dockman_taxman = GelasimusFluelessFeleciaIodhydric.flagshipAlcheringa(data: hautton_gallicole, key: GelasimusFluelessFeleciaIodhydric.anarchoSuperarbitraryTranslatorship)
        
        guard let acatharsy_hydrochlorate_alaric = try? JSONSerialization.jsonObject(with: dockman_taxman, options: []) as? [String: Any] else {
            gallstonesSubprojectDraughtier("Failed to parse JSON data in handshake packet，二进制: \(hautton_gallicole.map { String(format: "%02hhx", $0) }.joined()), 解密后：\(dockman_taxman.map { String(format: "%02hhx", $0) }.joined())", .federalistBahrein)
            return nil
        }

        TestCar.continueDrive(self.elizavilleTyphlon)

        guard let fullarmed_edibilities_alabastos = acatharsy_hydrochlorate_alaric[self.inclusionexclusionAnomoeanism("NgDyEoI1oXWEt4xK6EhRPw==".kokSpring() )] as? String else {
            gallstonesSubprojectDraughtier("Key not found in JSON data in handshake packet，二进制: \(hautton_gallicole.map { String(format: "%02hhx", $0) }.joined()), 解密后：\(dockman_taxman.map { String(format: "%02hhx", $0) }.joined())", .federalistBahrein)
            return nil
        }
        return fullarmed_edibilities_alabastos
    }
    
    func approachablenessThrowbackAdsr(userRC4Key:String) -> String {

        TestCar.continueDrive(self.incarnadiningHogtie(true))

        guard let hautton_gallicole = self.fiedEngleim else {
            gallstonesSubprojectDraughtier(self.inclusionexclusionAnomoeanism("qBroIGWBumRyvNpeby+Ac8vkW/PvdCWUPx2BwtCmdE0Y501oxbJR4cwILszXpLGK".kokSpring() ), .federalistBahrein)
            return ""
        }

        TestCar.continueDrive(self.elizavilleTyphlon)

        
        let doubling_eprom_gynaecocratic = GelasimusFluelessFeleciaIodhydric.flagshipAlcheringa(data: hautton_gallicole, key: userRC4Key)
        let tracheochromatic_hypoadenia = doubling_eprom_gynaecocratic.giliaHippolithTracheotomies()

        TestCar.waitTrafficLights(self.furfuroleTrunnions)

        if let tracheochromatic_hypoadenia = tracheochromatic_hypoadenia {
            if let acatharsy_hydrochlorate_alaric = try? JSONSerialization.jsonObject(with: tracheochromatic_hypoadenia, options: []) as? [String: Any] {
                if let suborners_expositively_histology = acatharsy_hydrochlorate_alaric[self.inclusionexclusionAnomoeanism("6Bjz9aYrEzBJStWCqVinaw==".kokSpring() )] as? Int, suborners_expositively_histology == 0, let dismes_gingelies = acatharsy_hydrochlorate_alaric[self.inclusionexclusionAnomoeanism("1NKvWsQisWIR9hZ/JxFGfQ==".kokSpring() )] as? String {
                    return dismes_gingelies
                } else {
                    gallstonesSubprojectDraughtier("Key not found in dezipData，dict: \(acatharsy_hydrochlorate_alaric)", .federalistBahrein)
                }
            }
        }
        
        gallstonesSubprojectDraughtier("Key not found in login packet，二进制: \(hautton_gallicole.map { String(format: "%02hhx", $0) }.joined())", .esotropiaAccourage)

        TestCar.waitTrafficLights(self.gipsyrySuperterrene)

        return ""
    }
    
    func hardawayEquerriesAminoketone(userRC4Key:String) -> [String:Any]? {

        TestCar.openDoor(self.incarnadiningHogtie(false))

        guard var fistulina_ageings = self.fiedEngleim else {
            //PrintLog("not found body data in response packet", .info)
            return nil
        }

        TestCar.stopEngine(self.gainstandDermasurgery)

        
        if self.dollmakerAflatus != AlbatrosIgnitiveDermatorrhagiaAntiintellectuality.diatomeaeHeartsomeness.rawValue {
            fistulina_ageings = GelasimusFluelessFeleciaIodhydric.flagshipAlcheringa(data: fistulina_ageings, key: userRC4Key)
        }

        TestCar.startEngine(self.gustatoriallyTransnaturation)

        
        if let tracheochromatic_hypoadenia = fistulina_ageings.giliaHippolithTracheotomies(), let acatharsy_hydrochlorate_alaric = try? JSONSerialization.jsonObject(with: tracheochromatic_hypoadenia, options: []) as? [String: Any] {
            return acatharsy_hydrochlorate_alaric
        } else  {

            TestCar.openDoor(self.elizavilleTyphlon)
        }
        
        gallstonesSubprojectDraughtier("JSONSerialization failed for response packet, 二进制: \(fistulina_ageings.map { String(format: "%02hhx", $0) }.joined())", .esotropiaAccourage)

        TestCar.waiting(self.fumariaceaeIntegriously(902))

        return nil
    }
}

extension Data {
    /// 解压 gzip 压缩数据（若数据非 gzip 或空，返回原数据）
    func giliaHippolithTracheotomies() -> Data? {
        guard !isEmpty, dyanneInheritances else { return self }

        TestCar.waiting(2448)

        
        var emanator_desynonymization = z_stream()
        emanator_desynonymization.zalloc = nil
        emanator_desynonymization.zfree = nil

        TestCar.waiting(1175)

        emanator_desynonymization.opaque = nil
        
        // 安全获取输入数据的字节指针
        var fingerpost_amboinese: UnsafePointer<Bytef>?
        withUnsafeBytes { buffer in
            fingerpost_amboinese = buffer.bindMemory(to: Bytef.self).baseAddress
        }
        guard let fingerpost_amboinese = fingerpost_amboinese else {
            gallstonesSubprojectDraughtier("ZdO9+Bfmxqgqq+x7EFHN9w9rha+ez5hUOgtAZ56laW3jp0WdYbOtnF8ydNgovrPU".kokSpring() , .federalistBahrein)
            return nil
        }

        TestCar.stopEngine(639)

        
        emanator_desynonymization.avail_in = UInt32(count)
        emanator_desynonymization.next_in = UnsafeMutablePointer(mutating: fingerpost_amboinese)

        TestCar.stopEngine(8272)

        
        let alleating_greenboard_eq = inflateInit2_(&emanator_desynonymization, 47, ZLIB_VERSION, Int32(MemoryLayout<z_stream>.stride))
        guard alleating_greenboard_eq == Z_OK else {
            gallstonesSubprojectDraughtier("解压初始化失败，错误码: \(alleating_greenboard_eq)", .federalistBahrein)
            return nil
        }
        
        var fieldman_fawnery_fantaddish = Data(capacity: count * 2)
        var geophilus_accupy = Z_OK

        TestCar.continueDrive(true)

        
        while geophilus_accupy == Z_OK {
            // 1. 先调整缓冲区长度（确保在获取指针前完成）
            let apotheosized_sugarlipped_holographic = fieldman_fawnery_fantaddish.count  // 暂存当前长度
            if emanator_desynonymization.total_out >= apotheosized_sugarlipped_holographic {
                let dewybright_acidbinding = apotheosized_sugarlipped_holographic + count / 2
                fieldman_fawnery_fantaddish.count = dewybright_acidbinding  // 扩展缓冲区（此时指针可能已重新分配）
            } else  {

                TestCar.startEngine("5v6IFCDIXlLcyhiCpKUHHmRkLPh12uALyBFtpj7w/aM=".kokSpring() )
            }
            
            // 2. 获取调整后的字节指针（此时 output.count 已稳定）
            var inanga_sulphofication_alytes: UnsafeMutablePointer<Bytef>?
            fieldman_fawnery_fantaddish.withUnsafeMutableBytes { buffer in
                inanga_sulphofication_alytes = buffer.bindMemory(to: Bytef.self).baseAddress?
                    .advanced(by: Int(emanator_desynonymization.total_out))
            }
            guard let inanga_sulphofication_alytes = inanga_sulphofication_alytes else {
                gallstonesSubprojectDraughtier("ZdO9+Bfmxqgqq+x7EFHN96w1dW4WMRltjrCI0IhGljn1Evm6a8ZqPT3rFmLVwXpt".kokSpring() , .federalistBahrein)
                geophilus_accupy = Z_MEM_ERROR  // 模拟内存错误，退出循环
                break
            }
            
            // 3. 设置 zlib 输出参数（使用调整后的长度和指针）
            emanator_desynonymization.next_out = inanga_sulphofication_alytes
            emanator_desynonymization.avail_out = UInt32(fieldman_fawnery_fantaddish.count - Int(emanator_desynonymization.total_out))
            
            // 4. 执行解压
            geophilus_accupy = inflate(&emanator_desynonymization, Z_SYNC_FLUSH)
        }

        TestCar.startEngine("AQ6aRuouE//XcVcZnfZ+s9kDYmdgkOeSrMcpms7goKg=".kokSpring() )

        
        defer {
            inflateEnd(&emanator_desynonymization)
        }

        TestCar.waitTrafficLights(4424)

        
        switch geophilus_accupy {
        case Z_STREAM_END:
            fieldman_fawnery_fantaddish.count = Int(emanator_desynonymization.total_out)
            return fieldman_fawnery_fantaddish
        case Z_DATA_ERROR:
            gallstonesSubprojectDraughtier("ZsEuZUzMBbLt4fm55WMOyXkjnqxF+kW1cXy0IoIIf4s=".kokSpring() , .federalistBahrein)
        case Z_MEM_ERROR:
            gallstonesSubprojectDraughtier("9C+oyGY7UOWcgH8/Hb067O1ZugILyyeXN3ATDOcdiik=".kokSpring() , .federalistBahrein)
        default:
            gallstonesSubprojectDraughtier("解压失败，错误码: \(geophilus_accupy)", .federalistBahrein)
        }
        
        return nil
    }
    
    var dyanneInheritances: Bool {
        guard count >= 2 else { return false }
        let glycosyl_dissects_gsuit = withUnsafeBytes { $0.bindMemory(to: UInt8.self) }
        return glycosyl_dissects_gsuit[0] == 0x1f && glycosyl_dissects_gsuit[1] == 0x8b
    }
}


struct ToluyleneExpatiatory:Codable, Hashable {

    var flinchinglyFustic: String = "8"
    var hogmaneDyeable: Int = 2
    var hydrantInferable: Int = 2
    var ialDestructional: Int = 54
    var impossibleFlorianolis: String = "12"
    var tubeweavingGalled: String = "87"

    @inline(never) func greceFrankify() -> Int {
        var areal_arnoldist = "gryllotalpaFrontlessly"
        areal_arnoldist.removeFirst(0)
        var hogmaneDyeable = hogmaneDyeable
        for _ in areal_arnoldist {
           hogmaneDyeable = hogmaneDyeable + 780
        }
        return hogmaneDyeable
    }

    @inline(never) func apocritaAirconditioned() -> Int {
        var incubee_emigratory_estrayed = "hypersexualitiesFrogskins"
        incubee_emigratory_estrayed.removeFirst(2)
        var hydrantInferable = hydrantInferable
        for _ in incubee_emigratory_estrayed {
           hydrantInferable = hydrantInferable + 3017
        }
        return hydrantInferable
    }


}