import NIST_SP
import Testing

extension NIST.SP {
    @Suite
    struct Namespace {
        @Test
        func exists() {
            #expect(NIST.SP.self == NIST.SP.self)
        }

        @Test
        func `importing NIST SP also imports NIST`() {
            #expect(NIST.self == NIST.self)
        }
    }
}
