late double salary;

void main () {
    String name = "John Doe";
    int age = 30;

    int? experience = 4;

    print(experience);
    print(salary = 1200.00);
    print("Olá, $name! Você tem $age anos.");

    final company = "Tech Solutions";
    // company = "New Tech Solutions"; // This will cause an error because 'company' is final and cannot be reassigned.
    // Final alter list, const not alter list
    const arr = [1, 2, 3];
    // arr.add(4); // This will cause an error because 'arr' is const and cannot be modified.
    final arr2 = [1, 2, 3];
    arr2.add(4); // This is allowed because 'arr2' is final but not const, so the list can be modified.
    print(arr2);

    late double bonus = calculateBonus(salary, experience ?? 0);
    print("O bônus calculado é: ${bonus}");

    print("O frete é: ${frete()}");

    bool ativo = true;

    if(ativo != false) {
        print("O usuário está ativo.");
    }
}

double frete() =>  50.0;

double calculateBonus(double salary, int? experience) {
    if (experience == null) {
        return 0.0;
    }
    return salary * 0.1 * experience;
}