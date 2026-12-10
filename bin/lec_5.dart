
void main() {

  // Task 1 — List: Student Names
  // Create a nullable list of student names.
  print ("task 01 :");
  
  // Requirements:
  // 1. Declare a nullable List<String>.
  List<String>? studentNames;

  // 2. Assign at least 5 student names to it.
  studentNames = ["hamed", 'medhat', 'mona', 'yusra', 'ragi'];
  print(' 2. assigned names to declared List "${studentNames ?? "no names"}"');

  // 3. Add a new student name.
  (studentNames ??= []).add('noha');
  print(' 3. the new List after adding \'noha\' "${studentNames ?? 'no List'}"');

  // 4. Remove one student name.
  studentNames?.remove('mona');
  print(' 4. the new List after removing \'mona\' "${studentNames ?? 'empty List'}"');
  
  // 5. Print the number of students.
  print(' 5. number of students is "${studentNames?.length ?? 'no List found'}"');

  // 6. Print the first student's name safely.
  print(' 6. first student name is "${studentNames?.firstOrNull ?? 'no students found'}"');

  // 7. Handle the case where the list is null without causing an error.
  print ("--------------------------------------------------------------------");

  // Task 2 — Set: Unique Numbers
  // Create a nullable set of integer numbers.
  print ("task 02 :");
  
  // Requirements:
  // 1. Declare a nullable Set<int>.
  Set<int>? integerNumbers;

  // 2. Add these numbers: 10, 20, 30, 10, 40, 20.
  integerNumbers = {10, 20, 30, 10, 40, 20};
  
  // 3. Print the set and observe whether duplicate values are stored.
  print(' 3. declared Set is "${integerNumbers ?? "no numbers neither Set"}"');
  
  // 4. Check whether the number 30 exists.
  print (' 4. existence of number 30 is "${integerNumbers?.contains(30) ?? 'no Set found'}"');

  // 5. Remove the number 20.
  print (' 5. remove of number 20 become "${integerNumbers?.remove(20) ?? 'Set not found'}"');

  // 6. Handle the case where the set is null safely.
  print ("--------------------------------------------------------------------");

  // Task 3 — Map: Product Prices
  // Concept: Map and null safety.
  // Create a map that stores product names and their prices.
  print ("task 03 :");
  
  // Requirements:
  // 1. Declare a nullable Map<String, double>.
  Map<String, double>? productPrices; 

  // 2. Add three products with their prices.
  productPrices = {"shoes": 5.236, "slipper": 6.258, "hat": 8.21};

  // 3. Print all product names.
  print(" 3. all available products : ${productPrices ?? "no products found"}");

  // 4. Print the price of one specific product.
  print(" 4. price of 'shoes' : ${productPrices?["shoes"] ?? "0.0 product and/or price not found"}");

  // 5. Try to access a product that does not exist.
  print(" 5. price of 'home' : ${productPrices?["home"] ?? "0.0 home is not listed"}");

  // 6. Use null safety to provide a default price of 0.0 
  //    when the product is not found or the map is null.
  print ("--------------------------------------------------------------------");

  // Task 4 — Greeting Function
  // Concept: Basic functions and nullable parameters.
  // Create a function named greetUser.
  print ("task 04 :");

  // Requirements:
  // 1. The function should accept a nullable String parameter representing a user's name.
  // 2. If the name is provided, print a personalized greeting.
  // 3. If the name is null, print a default greeting.
  // 4. Call the function three times:
  //    With your name.
  //    With another name.
  //    With null.
  greetingFunction("Mohamed");
  greetingFunction("Hassan");
  greetingFunction(null);
  print ("--------------------------------------------------------------------");

  // Task 5 — Calculate Age Function
  // Concept: Functions, nullable parameters, and null safety.
  // Create a function named calculateAge.
  print ("task 05 :");

  // Requirements:
  // 1. The function should accept a nullable integer 
  //    representing the user's birth year.
  // 2. If the birth year is provided, 
  //    calculate the user's approximate age using the current year, 2026.
  // 3. If the birth year is null, return 0.
  // 4. The function must return an integer.
  // 5. Call the function with different birth years, including null.
  // 6. Print the returned results.
  print(' i was born in 1998 and aged ${calculateAge(1998)} years old');
  print(' i was born in 1800 and aged ${calculateAge(null)} years old');
  print ("--------------------------------------------------------------------");
}

// -----------------------------------------------------------------
void greetingFunction (String? userName){

  print(" ezzayak ya '${userName ?? 'Guest'}'");
}
// -----------------------------------------------------------------
int calculateAge (int ? birthYear){
  return (2026 - (birthYear ?? 2026));
}
// -----------------------------------------------------------------