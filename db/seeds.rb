# Reset existing data
PatchNote.destroy_all
# Rating.update_all(positive_reviews: 0, negative_reviews: 0) # Keep current ratings

# Patch Notes with Translations
patches = [
  {
    version: "1.4.2",
    note_type: "hotfix",
    headline: "Zeeslag — Ghost Ship Fix & Rating Sync",
    headline_nl: "Zeeslag — Spookschip Oplossing & Beoordeling Sync",
    headline_es: "Zeeslag — Corrección de Barco Fantasma y Sincronización de Calificaciones",
    release_date: "2026-04-14",
    changes: [
      { 
        change_type: "fix", 
        description: "Zeeslag: Ships would occasionally vanish from the board but still block shots.",
        description_nl: "Zeeslag: Schepen verdwenen af en toe van het bord maar blokkeerden nog steeds schoten.",
        description_es: "Zeeslag: Los barcos ocasionalmente desaparecían del tablero pero seguían bloqueando disparos."
      },
      { 
        change_type: "fix", 
        description: "Ratings: Upvote / downvote counts were not persisting correctly.",
        description_nl: "Beoordelingen: Upvote / downvote tellingen bleven niet correct behouden.",
        description_es: "Calificaciones: Los recuentos de votos positivos / negativos no se mantenían correctamente."
      }
    ]
  },
  {
    version: "1.4.0",
    note_type: "major",
    headline: "Dynamic Ratings & Vertical Ship Placement",
    headline_nl: "Dynamische Beoordelingen & Verticale Schip Plaatsing",
    headline_es: "Calificaciones Dinámicas y Colocación Vertical de Barcos",
    release_date: "2026-04-10",
    changes: [
      { 
        change_type: "add", 
        description: "Ratings: Community ratings are now database-driven.",
        description_nl: "Beoordelingen: Communitybeoordelingen zijn nu database-gestuurd.",
        description_es: "Calificaciones: Las calificaciones de la comunidad ahora se basan en la base de datos."
      },
      { 
        change_type: "add", 
        description: "Zeeslag: Ships can now be placed vertically.",
        description_nl: "Zeeslag: Schepen kunnen nu verticaal worden geplaatst.",
        description_es: "Zeeslag: Los barcos ahora se pueden colocar verticalmente."
      }
    ]
  }
]

patches.each do |p|
  note = PatchNote.create!(
    version: p[:version],
    note_type: p[:note_type],
    headline: p[:headline],
    headline_nl: p[:headline_nl],
    headline_es: p[:headline_es],
    release_date: p[:release_date]
  )
  p[:changes].each do |c|
    note.patch_changes.create!(c)
  end
end

puts "Database seeded with translations! Added #{PatchNote.count} patch notes."
