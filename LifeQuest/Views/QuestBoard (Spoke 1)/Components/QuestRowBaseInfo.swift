//
//  QuestRowBaseInfo.swift
//  LifeQuest
//
//  Created by Icy on 10/27/26.
//

import SwiftUI
 
struct QuestRowBaseInfo: View {
    
    let quest: Quest
    
    private var frequencyColor: Color {
        switch quest.frequency {
        case .oneOff:
            return Color.blueI
        case .daily:
            return Color.yellowF
        case .weekly:
            return Color.redS
        }
    }
    
    @State private var isShowingDetailSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4){
            Text(quest.title)
                .font(.headline)
            
            HStack{
                Text(quest.frequency.rawValue.capitalized)
                    .font(.caption)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(frequencyColor.opacity(0.2))
                    .foregroundColor(frequencyColor)
                    .cornerRadius(4)
                
                if let streak = quest.streak {
                    Text("Streak: \(streak)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
        .onTapGesture {
            isShowingDetailSheet = true
        }
        .accessibilityIdentifier("QuestRowBaseInfo_\(quest.title)")
        .sheet(isPresented: $isShowingDetailSheet){
            QuestDetailSheet(quest: quest)
        }
    }
}
 
#Preview {
    
    QuestRowBaseInfo(quest: .dailyMock)
    QuestRowBaseInfo(quest: .dailyMock)
    QuestRowBaseInfo(quest: .oneOffMock)
}

