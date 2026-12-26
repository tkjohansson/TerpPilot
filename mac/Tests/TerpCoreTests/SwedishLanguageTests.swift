import Foundation
import Testing
@testable import TerpCore

@Suite struct SwedishLanguageTests {
    @Test func identity() {
        #expect(Tongue.sv.name == "Svenska")
        #expect(Tongue.sv.english == "Swedish")
        #expect(Tongue.sv.region == "sv_SE")
        #expect(Tongue.sv.fits("sv-SE"))
        #expect(Tongue.sv.choice == "Säg ja eller nej")
    }

    @Test func confirmationsAndCancellation() {
        #expect(Tongue.sv.verdict("Ja.") == true)
        #expect(Tongue.sv.verdict("Nej.") == false)
        #expect(Tongue.sv.verdict("Ja, nej.") != true)
        #expect(Tongue.sv.verdict("Okej") != true)
        #expect(Tongue.sv.verdict("Skicka det") != true)
        #expect(Tongue.sv.isStop("Stopp!"))
        #expect(Tongue.sv.isStop("Avbryt!"))
    }

    @Test func directCommandsAndFallback() {
        #expect(Tongue.sv.command("Öppna Safari") == "open Safari")
        #expect(Tongue.sv.command("Rulla ner") == "scroll down")
        #expect(Tongue.sv.command("Volym sju") == "volume to 7")
        #expect(Tongue.sv.command("Sök efter katter") == "search for katter")
        #expect(Tongue.sv.command("Vad är klockan?") == "Vad är klockan?")
        #expect(Tongue.sv.command("Skicka inte meddelandet") == "Skicka inte meddelandet")
    }

    @Test func safetyNegations() {
        #expect(Tongue.sv.withheld("Skicka inte meddelandet").contains("Don't send it"))
        #expect(Tongue.sv.withheld("Radera inte filen").contains("Don't delete it"))
        #expect(Tongue.sv.withheld("Köp inte varan").contains("Don't buy it"))
        #expect(Tongue.sv.withheld("Köpa inte").contains("Don't buy it"))
        #expect(Tongue.sv.withheld("Sänd inte brevet").contains("Don't send it"))
    }
}
