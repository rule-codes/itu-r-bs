import ITU_R_BS
import Testing

extension ITU.R.BS {
    @Suite
    struct Namespace {
        @Test
        func `ITU.R.BS has no cases, so no value of it can be made`() {
            func empty(_ value: ITU.R.BS?) -> Bool {
                switch value {
                case .none: true
                }
            }
            #expect(empty(nil))
        }

        @Test
        func `Importing ITU-R BS also imports ITU-R`() {
            #expect(ITU.R.self == ITU.R.self)
        }
    }
}
