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
            return Color("blueI")
        case .daily:
            return Color("yellowF")
        case .weekly:
            return Color("redSt")
        }
    }
    
    private var completedOpacity: Double {
        quest.status == .completed ? 0.6 : 1.0
    }
    
    @Environment(\.colorScheme) private var colorScheme

    private var frequencyBackgroundOpacity: Double {
        colorScheme == .dark ? 0.35 : 0.15
    }
    
    @State private var isShowingDetailSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4){
            Text(quest.title)
                .font(.headline)
                .opacity(completedOpacity)
            
            HStack{
                Text(quest.frequency.rawValue.capitalized)
                    .font(.system(size: 13, weight: .medium))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(frequencyColor.opacity(0.35))
                    .overlay {
                        RoundedRectangle(cornerRadius: 4)
                            .strokeBorder(
                                frequencyColor,
                                lineWidth: 1
                            )
                    }
                    .foregroundColor(Color("tagText"))
                    .cornerRadius(4)
                    .shadow(
                        color: .black.opacity(0.2),
                        radius: 2,
                        x: 0,
                        y: 1
                    )
            
                if let streak = quest.streak {
                    Text("Streak: \(streak)")
                        .font(.caption)
                        .foregroundColor(Color("streakText"))
                        .opacity(completedOpacity)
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

