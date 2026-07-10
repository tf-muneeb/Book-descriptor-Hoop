class Book {
  final String title;
  final String author;
  final String description;
  bool isBookmarked;
  Book({
    required this.title,
    required this.author,
    required this.description,
    this.isBookmarked=false,
  });
}

List<Book> getBooks(){
  return [
    Book(
      title: 'The Midnight Library',
      author: 'Matt Haig',
      description: 'This book is about Nora Seed, a woman who finds herself burdened by life\'s endless regrets and decides to end it all, only to wake up in a mystical library between life and death. This story follows her journey through the infinite shelves, where each volume represents a completely different reality she could have lived if she had made alternative choices. By opening these pages, she is instantly transported into those parallel lives, experiencing firsthand what it would be like to be a rock star, a glaciologist, a mother, or a champion athlete. As she explores these various paths, Nora is forced to confront the true meaning of happiness and what actually makes a life worth living. It is a deeply moving summary of human regret, mental health, and ultimate self-acceptance.',
    ),
    Book(
      title: 'Where the Crawdads Sing',
      author: 'Delia Owens',
      description: 'This book is about Kya Clark, a fiercely independent and lonely girl known to the nearby townspeople as the "Marsh Girl," who grows up completely isolated in the wild coastal marshes of North Carolina. This story follows her remarkable survival from early childhood as she abandons society, teaches herself the secrets of nature, and finds companionship in the gulls and the land. However, her quiet life is shattered when a handsome local golden boy is found dead under mysterious circumstances, and the suspicious community immediately points the finger at her. The narrative beautifully blends a heartbreaking coming-of-age summary with a tense murder mystery and a courtroom drama. It deeply explores themes of abandonment, the human need for connection, and the untamed power of the natural world.',
    ),
    Book(
      title: 'The Night Circus',
      author: 'Erin Morgenstern',
      description: 'This book is about a magnificent, ethereal circus called Le Cirque des Rêves that arrives completely unannounced and only opens its gates to the public at night. This story follows two young illusionists, Celia and Marco, who have been bound since childhood by their enigmatic mentors into a fierce, magical duel where the circus serves as their grand arena. Unbeknownst to them, this dangerous game is a battle of endurance where only one magician can ultimately survive, threatening the lives of everyone involved in the production. As the competition intensifies, the two rivals unexpectedly fall deeply in love, creating a volatile situation where their passion sparks dangerous magical consequences. It is a stunning summary of imagination, dark sorcery, and a complex, star-crossed romance.',
    ),
    Book(
      title: 'The Song of Achilles',
      author: 'Madeline Miller',
      description: 'This book is about a profound and tragic reimagining of the Trojan War, told entirely from the perspective of Patroclus, an awkward and exiled young prince. This story follows his growing relationship with the golden prince Achilles, the son of a sea goddess, who is prophesied to become the greatest warrior of all Greece. Despite their completely different backgrounds and destinies, the two boys forge an unbreakable bond that eventually blossoms into a deep and fiercely loyal romantic relationship as they grow into men. When word arrives that Helen of Sparta has been kidnapped, Achilles is summoned to fulfill his glorious destiny in the siege of Troy, and Patroclus willingly follows him into danger. It is an emotional summary of love, fate, devastating pride, and the terrible costs of immortal fame.',
    ),
    Book(
      title: 'Project Hail Mary',
      author: 'Andy Weir',
      description: 'This book is about Ryland Grace, a former molecular biologist turned middle-school science teacher, who wakes up from a long coma as the lone survivor of a desperate space mission. This story follows his terrifying predicament as he realizes he has amnesia, cannot remember his own name, and is currently millions of miles away from Earth with two dead crewmates. As his memory slowly returns, he piece together a terrifying cosmic summary: an extinction-level solar parasite is threatening to destroy human life, and he is the only person left alive who can solve the science puzzle to save the planet. With time running out, he must rely on his scientific ingenuity and an unexpected, highly intelligent alien ally to survive. It is a thrilling summary of interstellar friendship, isolation, and hard science.',
    ),
    Book(
      title: 'Circe',
      author: 'Madeline Miller',
      description: 'This book is about the captivating life of Circe, an eccentric daughter of the mighty sun god Helios, who is born without the devastating beauty or immense power of her Titan family. This story follows her path to self-discovery as she turns to the mortal world for companionship and accidentally uncovers her latent gift for witchcraft, a dark art that can transform rivals into monsters. Threatened by her newfound power, the gods banish her to the lonely island of Aiaia, where she refines her occult crafts, tames wild beasts, and crosses paths with legendary mythological figures like Odysseus and Daedalus. The narrative provides a powerful feminist summary of a solitary woman carving out her own autonomy in a world ruled by cruel men and gods. It stands as a brilliant tale of survival, motherhood, and magic.',
    ),
    Book(
      title: 'The Book Thief',
      author: 'Markus Zusak',
      description: 'This book is about Liesel Meminger, a young foster girl growing up in Nazi Germany during the heights of World War II, whose harrowing journey is uniquely narrated by Death itself. This story follows her survival in a small town outside of Munich, where she discovers the profound power of language and literacy after stealing a book left at her brother\'s graveside. With the patient help of her accordion-playing foster father, she learns to read and begins sharing stolen books with her terrified neighbors during air raids and with the Jewish man hidden in her basement. It is a devastatingly beautiful summary of human cruelty contrasted with overwhelming kindness, demonstrating how words can both destroy a world and heal a broken soul. It remains a poignant look at love amidst horrific tragedy.',
    ),
    Book(
      title: 'The Seven Husbands of Evelyn Hugo',
      author: 'Taylor Jenkins Reid',
      description: 'This book is about Evelyn Hugo, an aging and intensely reclusive Old Hollywood movie icon who is finally ready to reveal the scandalous truths about her glamorous life to the public. This story follows her unexpected decision to choose an obscure, low-level magazine reporter named Monique Grant to write her final, uncensored biography. As Monique listens in absolute fascination, Evelyn details a sweeping summary of her ruthless rise to fame in the 1950s, the hidden sacrifices she made, and the seven distinct husbands she married along the way. However, as the legendary actress\'s tale approaches modern day, it becomes clear that Evelyn\'s history intersects with Monique\'s own life in a tragic way. It is a glittering, emotional summary of ambition, hidden sexuality, and the steep price of secrets.',
    ),
    Book(
      title: 'Normal People',
      author: 'Sally Rooney',
      description: 'This book is about Marianne Sheridan and Connell Waldron, two teenagers living in a small Irish town who share a highly complicated, secret relationship that spans several formative years. This story follows their shifting social dynamics, starting in high school where Connell is the popular football star and Marianne is a wealthy but intensely lonely outcast. The dynamic completely flips when they both attend Trinity College in Dublin, where Marianne becomes a highly sophisticated socialite while Connell struggles as a shy, alienated outsider. Throughout their college years, the narrative provides a raw, unflinching summary of intimacy, class differences, mental health struggles, and the magnetic pull that keeps drawing them back together. It is an honest summary of how one person can entirely alter your life.',
    ),
    Book(
      title: 'All the Light We Cannot See',
      author: 'Anthony Doerr',
      description: 'This book is about the converging lives of Marie-Laure LeBlanc, a blind French girl fleeing Nazi-occupied Paris, and Werner Pfennig, a brilliant German orphan whose talent for engineering sweeps him into the military. This story follows Marie-Laure as she and her father take refuge in a walled citadel by the sea, carrying a priceless, cursed museum diamond to keep it out of Nazi hands. Meanwhile, Werner is tracking down illegal resistance radio broadcasts, a path that inevitably leads him directly into Marie-Laure\'s path in the war-torn city. The novel is a beautifully intricate summary of human goodness thriving against the background of global destruction. It illuminates how people desperately try to be good to one another despite the horrors of total war.',
    ),
  ];
}