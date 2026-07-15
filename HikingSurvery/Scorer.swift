//
//  Scorer.swift
//  HikingSurvery
//
//  Created by Daniel Taboada  on 14/07/2026.
//

import Foundation
import NaturalLanguage


class Scorer{
    
    let tagger = NLTagger(tagSchemes: [.sentimentScore])
    
    func score(_ text: String) -> Double{
        
        var sentimientScore = 0.0
        tagger.string = text
        tagger.enumerateTags(
            in: text.startIndex..<text.endIndex,
            unit: .paragraph,
            scheme: .sentimentScore,
            options: []) { sentimentTag, _ in
                if let sentimentString = sentimentTag?.rawValue,
                   let score = Double(sentimentString){
                    sentimientScore = score
                    return true
                }
                return false
            }
        return sentimientScore
    }
}
