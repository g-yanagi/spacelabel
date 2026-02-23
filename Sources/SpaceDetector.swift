import Cocoa

struct SpaceDetector {
    static func currentSpaceNumber() -> Int? {
        guard let screen = NSScreen.main, let displayUUID = screen.uuid() else {
            return nil
        }

        let conn = CGSMainConnectionID()
        let currentSpaceID = CGSManagedDisplayGetCurrentSpace(conn, displayUUID as CFString)

        guard currentSpaceID != 0 else {
            return nil
        }

        let spacesInfo = CGSCopyManagedDisplaySpaces(conn) as! [[String: Any]]

        for display in spacesInfo {
            guard let displayID = display["Display Identifier"] as? String else {
                continue
            }

            // Match main display or "Main" identifier
            guard displayID == displayUUID || displayID == "Main" else {
                continue
            }

            guard let spaces = display["Spaces"] as? [[String: Any]] else {
                continue
            }

            for (index, space) in spaces.enumerated() {
                if let spaceID = space["id64"] as? UInt64, spaceID == currentSpaceID {
                    return index + 1
                }
                if let managedSpaceID = space["ManagedSpaceID"] as? UInt64, managedSpaceID == currentSpaceID {
                    return index + 1
                }
            }
        }

        return nil
    }
}
