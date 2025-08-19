abstract class LibraryItem {
  String title;
  String author;

  LibraryItem(this.title, this.author);

  // Polymorphism: كل كائن هيعمل override للطباعة
  void displayInfo();
}

// ---------------------
// Encapsulation
// ---------------------
class Book extends LibraryItem {
  int _pages; // خاصية خاصة (private)

  Book(super.title, super.author, int pages)
      : _pages = pages;

  // Getter
  int get pages => _pages;

  // Setter مع شرط
  set pages(int value) {
    if (value > 0) {
      _pages = value;
    } else {
      print("❌ عدد الصفحات لازم يكون أكبر من 0");
    }
  }

  @override
  void displayInfo() {
    print("📖 كتاب: $title بواسطة $author - عدد الصفحات: $_pages");
  }
}

// ---------------------
// Inheritance
// ---------------------
class Magazine extends LibraryItem {
  int issueNumber;

  Magazine(super.title, super.author, this.issueNumber);

  @override
  void displayInfo() {
    print("📰 مجلة: $title بواسطة $author - العدد رقم: $issueNumber");
  }
}

// ---------------------
// Main
// ---------------------
void main() {
  // إنشاء كائن من Book
  Book book1 = Book("OOP in Dart", "Nancy Aboessa", 250);
  book1.displayInfo();

  // استخدام ال Setter
  book1.pages = -10; // مش هيقبل القيمة
  book1.pages = 300; // هيقبل
  book1.displayInfo();

  // إنشاء كائن من Magazine
  Magazine mag1 = Magazine("Tech World", "Ahmed Ali", 42);
  mag1.displayInfo();

  // Polymorphism: تقدر تخزن الاتنين في List واحدة
  List<LibraryItem> items = [book1, mag1];
  for (var item in items) {
    item.displayInfo(); // نفس الدالة لكن التنفيذ مختلف
  }
}


