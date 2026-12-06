import ITU_R_BS
import Testing

extension ITU.R.BS {
    @Suite
    struct Namespace {
        @Test
        func exists() {
            #expect(ITU.R.BS.self == ITU.R.BS.self)
        }
    }
}
