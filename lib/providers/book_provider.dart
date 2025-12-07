import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:myapp/models/book.dart';
import 'package:myapp/models/review.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookProvider with ChangeNotifier {
  final List<Book> _popularBooks = [
    Book(
        title: 'I\'m Glad I Woke Up',
        author: 'Hiroshi Kaito',
        coverUrl: 'assets/images/I\'m Glad I Woke UP.jpg',
        description:
            'A fourth-year high school girl who has spent her entire life single, holding herself to impossibly high standards that no one seems to meet. She’s used to quiet, predictable days—but everything changes the moment the new school year begins. Her attention is immediately drawn to a classmate who’s calm, intelligent, and always buried in a book. There’s something about him that makes her heart race and her curiosity soar. She knows, without a doubt, that this year will be far from boring. But as their paths begin to cross, questions arise: Can someone so seemingly perfect break through her walls? And what will happen when her carefully controlled life meets the unpredictability of first love?',
        initialRating: 4.8, rating: null),
    Book(
        title: 'A Study in Scarlet',
        author: 'Arthur Conan Doyle',
        coverUrl: 'assets/images/Sherlock Holmes A Study in Scarlet.jpg',
        description:
            'The novel that first introduced Sherlock Holmes and Dr. John Watson, A Study in Scarlet blends detective fiction with historical narrative. The story begins with Watson meeting Holmes and witnessing his brilliant deductive skills as they investigate a mysterious murder in an abandoned house. The case leads the pair into a tale of revenge rooted in events that unfolded years earlier among a religious sect in the American West. The book establishes Holmes’ scientific method, sharp observation, and logical reasoning, laying the foundation for all future stories.',
        initialRating: 5.0, rating: null),
    Book(
        title: 'The Adventures of Sherlock Holmes',
        author: 'Arthur Conan Doyle',
        coverUrl:
            'assets/images/The Adventures of Sherlock Holmes by Valerie Tripp - Macy\'s.jpg',
        description:
            'This is a collection of twelve short stories that showcase Sherlock Holmes’ most iconic investigative cases. Narrated by Dr. Watson, each story highlights Holmes’ deductive genius as he solves mysteries involving blackmail, stolen items, family secrets, and criminal conspiracies. The collection includes famous tales such as “A Scandal in Bohemia,” featuring the unforgettable Irene Adler. Together, the stories define the classic detective genre and present the duality of Victorian London—its elegance and its hidden darkness.',
        initialRating: 5.0, rating: null),
    Book(
        title: 'The Hound of the Baskervilles',
        author: 'Arthur Conan Doyle',
        coverUrl: 'assets/images/THE HOUND OF THE BASKERVILLES.jpg',
        description:
            'One of Holmes’ most celebrated novels, this mystery blends Gothic horror with rational detective work. Holmes and Watson investigate the legend of a supernatural hound said to haunt the Baskerville family on the moors of Devonshire. When Sir Charles Baskerville dies under mysterious circumstances, the detectives must uncover whether the cause is a terrifying curse or a human scheme. The foggy moorlands, eerie atmosphere, and escalating tension make this one of the greatest detective stories ever written.',
        initialRating: 5.0, rating: null),
    Book(
        title: 'The Lord of the Rings',
        author: 'J.R.R. Tolkien',
        coverUrl: 'assets/images/Reading _The Lord Of The Rings_.jpg',
        description:
            'A monumental epic fantasy trilogy, The Lord of the Rings follows Frodo Baggins, a humble hobbit who becomes the bearer of the One Ring—a powerful artifact forged by the Dark Lord Sauron. Joined by a fellowship of companions including humans, elves, dwarves, and hobbits, Frodo journeys across Middle-earth to destroy the Ring in the fires of Mount Doom. The story explores themes of good vs. evil, courage, temptation, friendship, and sacrifice, all set in one of literature’s most richly developed worlds.',
        initialRating: 4.9, rating: null),
    Book(
        title: 'The Hobbit',
        author: 'J.R.R. Tolkien',
        coverUrl: 'assets/images/The Hobbit.jpg',
        description:
            'A prelude to The Lord of the Rings, the novel tells the story of Bilbo Baggins, a hobbit who is unexpectedly swept into an adventure. Guided by the wizard Gandalf and thirteen dwarves, Bilbo sets out to reclaim the dwarves’ homeland from the dragon Smaug. Along the way, he encounters trolls, goblins, elves, giant spiders, and discovers a mysterious ring that shapes the future of Middle-earth. Light-hearted yet epic, it blends humor, bravery, and growth.',
        initialRating: 4.6, rating: null),
    Book(
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        coverUrl:
            'assets/images/Pride and Prejudice Norwegian (Norwegian Edition).jpg',
        description:
            'A witty and sharp social novel, this classic follows Elizabeth Bennet, a clever young woman navigating issues of class, marriage, and personal misunderstanding in 19th-century England. Her relationship with the reserved Mr. Darcy evolves from mutual dislike and misjudgment to deep respect and affection. Through humor and keen social observation, Austen critiques societal expectations and showcases the importance of integrity and emotional maturity.',
        initialRating: 4.7, rating: null),
    Book(
        title: 'To Kill a Mockingbird',
        author: 'Harper Lee',
        coverUrl: 'assets/images/To Kill a Mocking Bird.jpg',
        description:
            'Set in the racially divided American South during the 1930s, the novel is told through the innocent perspective of Scout Finch. Her father, Atticus Finch, is a lawyer defending a Black man falsely accused of raping a white woman. As Scout and her brother Jem grow up, they confront prejudice, injustice, and moral complexity. The book is both a powerful commentary on racism and a tender story about compassion, empathy, and the loss of innocence.',
        initialRating: 4.8, rating: null),
    Book(
        title: '1984',
        author: 'George Orwell',
        coverUrl: 'assets/images/1984.jpg',
        description:
            'A dystopian masterpiece, 1984 portrays a totalitarian state ruled by constant surveillance, mind control, and the suppression of truth. Winston Smith, an ordinary worker, begins to question the oppressive regime of Big Brother. As he seeks truth and personal freedom, he becomes entangled in a rebellion that may be doomed from the start. The novel explores themes of propaganda, individuality, and the dangers of unchecked political power.',
        initialRating: 4.9, rating: null),
  ];

  final List<Book> _otherBooks = [
    Book(
        title: 'The Catcher in the Rye',
        author: 'J.D. Salinger',
        coverUrl: 'assets/images/The catcher in the rye.jpg',
        description:
            'This coming-of-age novel follows Holden Caulfield, a disenchanted teenager wandering New York City after being expelled from school. Through his cynical and intimate narration, Holden expresses frustration with adult hypocrisy, loneliness, and his longing to protect innocence. The story has resonated with generations due to its raw portrayal of adolescent confusion and emotional struggle.',
        initialRating: 4.2, rating: null),
    Book(
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        coverUrl:
            'assets/images/The Great Gatsby_ Annotated classic includes Biography of F_ Scott Fitzgerald.jpg',
        description:
            'Set during the Jazz Age, the novel explores themes of ambition, wealth, and illusion through the mysterious millionaire Jay Gatsby. Narrated by Nick Carraway, the story reveals Gatsby’s obsessive love for Daisy Buchanan and the glamorous yet hollow world of the Roaring Twenties. Beneath the dazzling parties and luxury lies a sharp critique of the American Dream and the emptiness of materialistic pursuits.',
        initialRating: 4.3, rating: null),
    Book(
        title: 'Brave New World',
        author: 'Aldous Huxley',
        coverUrl: 'assets/images/aldous huxley - brave new world, 1932.jpg',
        description:
            'A dystopian classic envisioning a future where society is engineered for stability and pleasure at the cost of individuality and emotion. People are genetically designed, conditioned from birth, and encouraged to seek constant entertainment. When an outsider named John (“the Savage”) enters this carefully controlled world, he exposes the tension between freedom and comfort. The novel raises questions about technology, conformity, and what it means to be truly human.',
        initialRating: 4.4, rating: null),
    Book(
        title: 'Moby Dick',
        author: 'Herman Melville',
        coverUrl: 'assets/images/Herman Melville_ Moby Dick (1851).jpg',
        description:
            'An epic tale of obsession and the sea, the novel follows Ishmael, a sailor aboard the whaling ship Pequod. The ship’s captain, Ahab, is consumed by his desire for revenge against Moby Dick, a massive white whale who previously maimed him. The book combines adventure, philosophical reflection, and detailed observations of whaling culture to explore themes of fate, madness, and humanity’s struggle against nature.',
        initialRating: 4.1, rating: null),
    Book(
        title: 'War and Peace',
        author: 'Leo Tolstoy',
        coverUrl: 'assets/images/War and Peace.jpg',
        description:
            'A sweeping historical novel that blends personal drama with the grand events of the Napoleonic Wars. The story follows several Russian aristocratic families—most notably Pierre Bezukhov, Andrei Bolkonsky, and Natasha Rostova—as they experience love, loss, social change, and moral questioning. Tolstoy weaves together intimate human moments and detailed depictions of war, creating one of literature’s most profound explorations of life’s complexity.',
        initialRating: 4.0, rating: null),
    Book(
        title: 'The Adventures of Huckleberry Finn',
        author: 'Mark Twain',
        coverUrl: 'assets/images/Vintage Book_ The Adventures of Huckleberry Finn….jpg',
        description:
            'A cornerstone of American literature, the novel follows Huck Finn as he escapes his abusive father and travels down the Mississippi River with Jim, an enslaved man seeking freedom. Their journey exposes the moral contradictions and racial injustices of the pre–Civil War South. Through humor, sharp satire, and Huck’s evolving conscience, Twain delivers a powerful critique of societal hypocrisy.',
        initialRating: 4.2, rating: null),
    Book(
        title: 'The Odyssey',
        author: 'Homer',
        coverUrl: 'assets/images/One of the most celebrated epics of all time, The….jpg',
        description:
            'One of the oldest and most influential epic poems, The Odyssey recounts the long and perilous journey of the Greek hero Odysseus as he returns home from the Trojan War. Confronting monsters, gods, enchantresses, and natural disasters, Odysseus struggles against fate and temptation. Meanwhile, his wife Penelope and son Telemachus contend with suitors vying for their home. The poem explores perseverance, cunning, loyalty, and the longing for home.',
        initialRating: 4.5, rating: null),
    Book(
        title: 'Crime and Punishment',
        author: 'Fyodor Dostoevsky',
        coverUrl: 'assets/images/Crime and Punishment.jpg',
        description:
            'A psychological novel diving into the mind of Rodion Raskolnikov, a poverty-stricken student who commits a murder under the belief that extraordinary individuals may act above the law. Afterward, he spirals into guilt, paranoia, and philosophical dilemma. Through his interactions with family, investigators, and the compassionate Sonia, the novel examines morality, suffering, redemption, and the consequences of rationalizing wrongdoing.',
        initialRating: 4.6, rating: null),
    Book(
        title: 'Don Quixote',
        author: 'Miguel de Cervantes',
        coverUrl:
            'assets/images/Don Quixote of the Mancha retold by Judge Parry ; New York _ J_ Lane (1920).jpg',
        description:
            'Often considered the first modern novel, Don Quixote follows an aging gentleman who obsessed with chivalric tales and sets out to become a knight-errant. With his loyal squire Sancho Panza, he embarks on humorous and absurd adventures—most famously attacking windmills he believes to be giants. Beneath the comedic surface, the novel reflects on idealism, reality, and the tragedy of misplaced dreams.',
        initialRating: 4.1, rating: null),
    Book(
        title: 'Frankenstein',
        author: 'Mary Shelley',
        coverUrl: 'assets/images/Frankenstein _ Editorial Alma.jpg',
        description:
            'A groundbreaking work of science fiction and Gothic horror, the novel tells the story of Victor Frankenstein, a scientist who creates a living being from assembled body parts. Horrified by his own creation, Victor rejects the creature, leading to a tragic cycle of loneliness, revenge, and despair. Through alternating perspectives, the story explores themes of ambition, responsibility, isolation, and the consequences of playing god.',
        initialRating: 4.4, rating: null),
  ];

  List<Book> get popularBooks => _popularBooks;
  List<Book> get otherBooks => _otherBooks;

  List<Book> get favoriteBooks {
    final allBooks = [..._popularBooks, ..._otherBooks];
    return allBooks.where((book) => book.isFavorite).toList();
  }

  Future<void> toggleFavorite(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('currentUser');
    if (email == null) return;

    book.isFavorite = !book.isFavorite;

    final allBooks = [..._popularBooks, ..._otherBooks];
    final favoriteBookTitles =
        allBooks.where((b) => b.isFavorite).map((b) => b.title).toList();

    final userFavoritesKey = 'favorites_$email';
    await prefs.setStringList(userFavoritesKey, favoriteBookTitles);

    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('currentUser');
    if (email == null) {
      // Clear favorites if no user is logged in
      for (var book in _popularBooks) {
        book.isFavorite = false;
      }
      for (var book in _otherBooks) {
        book.isFavorite = false;
      }
      notifyListeners();
      return;
    }

    try {
      final userFavoritesKey = 'favorites_$email';
      final favoriteBookTitles = prefs.getStringList(userFavoritesKey) ?? [];

      final allBooks = [..._popularBooks, ..._otherBooks];
      for (var book in allBooks) {
        book.isFavorite = favoriteBookTitles.contains(book.title);
      }
    } catch (e) {
      // ignore: avoid_print
      print('Could not load favorites: $e');
      // If loading fails, proceed with default (no favorites)
      for (var book in _popularBooks) {
        book.isFavorite = false;
      }
      for (var book in _otherBooks) {
        book.isFavorite = false;
      }
    }

    notifyListeners();
  }

  Future<void> addReview(Book book, Review review) async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('currentUser');
    if (email == null) return;

    // Find the book in the provider's lists and add the review
    final allBooks = [..._popularBooks, ..._otherBooks];
    final bookIndex = allBooks.indexWhere((b) => b.title == book.title);
    if (bookIndex != -1) {
      allBooks[bookIndex].reviews.add(review);

      final bookReviewsKey = 'reviews_${book.title}';
      final reviewsJson = allBooks[bookIndex]
          .reviews
          .map((r) => jsonEncode(r.toJson()))
          .toList();
      await prefs.setStringList(bookReviewsKey, reviewsJson);

      notifyListeners();
    }
  }

  Future<void> loadReviews() async {
    final prefs = await SharedPreferences.getInstance();
    final allBooks = [..._popularBooks, ..._otherBooks];

    for (var book in allBooks) {
      final bookReviewsKey = 'reviews_${book.title}';
      try {
        final reviewsJson = prefs.getStringList(bookReviewsKey) ?? [];
        book.reviews.clear();
        for (var reviewJson in reviewsJson) {
          try {
            book.reviews.add(Review.fromJson(jsonDecode(reviewJson)));
          } catch (e) {
            // ignore: avoid_print
            print('Could not decode review: $e');
          }
        }
      } catch (e) {
        // ignore: avoid_print
        print('Could not load reviews for ${book.title}: $e');
        book.reviews.clear();
      }
    }
    notifyListeners();
  }

  Future<void> init() async {
    await loadFavorites();
    await loadReviews();
  }
}
