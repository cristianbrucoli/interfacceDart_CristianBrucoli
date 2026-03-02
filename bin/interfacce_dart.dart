

// INTERFACCE

abstract class Attacker {
  void attack();
}

abstract class Damageable {
  void takeDamage(int amount);
}

abstract class Healer {
  void heal(int amount);
}

// PLAYER

class Player implements Attacker, Damageable, Healer {
  int hp;
  int attackPower;

  Player(this.hp, this.attackPower);

  @override
  void attack() {
    print("Player attacca e infligge $attackPower danni!");
  }

  @override
  void takeDamage(int amount) {
    hp -= amount;
    print("Player subisce $amount danni!");
  }

  @override
  void heal(int amount) {
    hp += amount;
    print("Player si cura di $amount HP!");
  }
}

// ENEMY

class Enemy implements Attacker, Damageable {
  int hp;
  int attackPower;

  Enemy(this.hp, this.attackPower);

  @override
  void attack() {
    print("Enemy attacca e infligge $attackPower danni!");
  }

  @override
  void takeDamage(int amount) {
    hp -= amount;
    print("Enemy subisce $amount danni!");
  }
}

// MAIN

void main() {
  Player player = Player(100, 20);
  Enemy enemy = Enemy(80, 15);

  print("HP iniziali -> Player: ${player.hp}, Enemy: ${enemy.hp}");
  print("-----");

  // Player attacca Enemy
  player.attack();
  enemy.takeDamage(player.attackPower);
  print("HP dopo attacco Player -> Player: ${player.hp}, Enemy: ${enemy.hp}");
  print("-----");

  // Enemy attacca Player
  enemy.attack();
  player.takeDamage(enemy.attackPower);
  print("HP dopo attacco Enemy -> Player: ${player.hp}, Enemy: ${enemy.hp}");
  print("-----");

  // Player si cura
  player.heal(10);
  print("HP dopo cura Player -> Player: ${player.hp}, Enemy: ${enemy.hp}");
}
