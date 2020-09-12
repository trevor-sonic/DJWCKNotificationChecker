import XCTest

#if !canImport(ObjectiveC)
public func allTests() -> [XCTestCaseEntry] {
    return [
        testCase(DJWCKNotificationCheckerTests.allTests),
    ]
}
#endif
