//
//  ColorAttributeTransformer.swift
//  BowTies
//
//  Created by iPaw on 06/10/25.
//  Copyright © 2025 Razeware. All rights reserved.
//

import UIKit

class ColorAttributeTransformer: NSSecureUnarchiveFromDataTransformer {

  override static var allowedTopLevelClasses: [AnyClass] {//devuelve las clases que el transformador puede decodificar
    return [UIColor.self] //Regresa la matriz que contiene la clase de UIColor
  }
  
  static func register() { //Es para registrar la subclase
    let className = String(describing: ColorAttributeTransformer.self)
    let name = NSValueTransformerName(className) //ValueTransformer mantiene el mapeo de clave-valor donde la clave es su nombre
    let transformer = ColorAttributeTransformer()
    
    ValueTransformer.setValueTransformer(transformer, forName: name)
  }
}
