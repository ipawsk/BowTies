
import UIKit
import CoreData

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?

  func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    ColorAttributeTransformer.register()
    
    //Save test bow tie
//    let bowtie = NSEntityDescription.insertNewObject(forEntityName: "BowTie", into: persistentContainer.viewContext) as! BowTie
//    bowtie.name = "My bow tie"
//    bowtie.lastWorn = Date()
//    saveContext()
//    
//    //Retrieve test bow tie
//    let request: NSFetchRequest<BowTie> = BowTie.fetchRequest()
//    
//    if let ties = try? persistentContainer.viewContext.fetch(request), let testName = ties.first?.name, let testLastWorn = ties.first?.lastWorn {
//      print("Name: \(testName), Last worn: \(testLastWorn)")
//    } else {
//      print ("Test Failed")
//    }
    return true
  }

  // MARK: UISceneSession Lifecycle

  func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
    return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
  }

  // MARK: - Core Data stack

  lazy var persistentContainer: NSPersistentContainer = {
    let container = NSPersistentContainer(name: "BowTies")
    container.loadPersistentStores { _, error in
      if let error = error as NSError? {
        fatalError("Unresolved error \(error), \(error.userInfo)")
      }
    }
    return container
  }()

  // MARK: - Core Data Saving support

  func saveContext () {
    let context = persistentContainer.viewContext
    if context.hasChanges {
      do {
        try context.save()
      } catch {
        // Replace this implementation with code to handle the error appropriately.
        // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
        let nserror = error as NSError
        fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
      }
    }
  }
}
