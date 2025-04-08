//
//  CKChecker.swift
//  
//
//  Created by dejaWorks on 13/05/2020.
//

import UIKit
import CloudKit
import DJWCKConfig

public class CKChecker:NSObject{

//    if let theClass: AnyClass = NSClassFromString("CKConst"){
//
//    }
    //let privateDatabase = CKContainer.default().privateCloudDatabase
//    #if canImport(DJWCKConfig)
//    #else
//    /// Temporary vars for stoping the compile errors
//    public class CKConst{
//        public static var containerID:String = "iCloud.com.dejaworks.com.ProjectUndefined"
//        
//        public class RecordType{
//            public static var globalNotification = "GlobalNotification"
//        }
//    }
//    #endif
    
    public override init() {
        super.init()
    }
    
    var theContainer:CKContainer  { return CKContainer(identifier: CKConst.containerID) }
    var publicDatabase:CKDatabase { return theContainer.publicCloudDatabase}
    var titles:[String] = []
    var recordIDs:[CKRecord.ID] = []
    
    public func fetchRecord() -> Void{
        
        print("📮 \(#function) in \(description)")
        let predicate = NSPredicate(value: true)
        
        let query = CKQuery(recordType: CKConst.RecordType.globalNotification, predicate: predicate)
        query.sortDescriptors = [NSSortDescriptor(key: "modificationDate", ascending: false)]
        
        let operation = CKQueryOperation(query: query)
        
        titles.removeAll()
        recordIDs.removeAll()
        
        operation.recordFetchedBlock = { record in
            self.titles.append(record["title"]!)
            self.recordIDs.append(record.recordID)
        }
        
        operation.queryCompletionBlock = { cursor, error in
            DispatchQueue.main.async {
                print("📮 Titles: \(self.titles)")
                print("📮 RecordIDs: \(self.recordIDs)")
                
                self.resetBadgeCounter()
            }
        }
        
        publicDatabase.add(operation)
        
    }
    public func resetBadgeCounter() {
        /* Trevor 2025 check 
        let badgeResetOperation = CKModifyBadgeOperation()//(badgeValue: 0)
        badgeResetOperation.modifyBadgeCompletionBlock = { (error) -> Void in
            if error != nil {
                print("📮 Error resetting badge: \(error)")
            }
            else {
                print("📮 applicationIconBadgeNumber set to 0 in \(self.description)")
//                Global.mainAsync ({
//                    UIApplication.shared.applicationIconBadgeNumber = 0
//                })
                
            }
        }
        theContainer.add(badgeResetOperation)
         */
    }
}



