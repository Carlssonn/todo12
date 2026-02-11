class Hero {
  final int _health;
  final int _damage;
  String? _superAbility;

  Hero(this._health, this._damage, this._superAbility);

  Hero.basic(this._health, this._damage);

  int get health => _health;
  int get damage => _damage;
  String? get superAbility => _superAbility;
}

class Boss {
  int _health;
  int _damage;
  String _defenceType;

  Boss(this._health, this._damage, this._defenceType);

  int get health => _health;
  int get damage => _damage;
  String get defenceType => _defenceType;

  set health(int value) => _health = value;
  set damage(int value) => _damage = value;
  set defenceType(String value) => _defenceType = value;
}

void main() {
  Boss boss = Boss(1000, 150, 'Magic');

  print('BOSS INFO');
  print('Health: ${boss.health}');
  print('Damage: ${boss.damage}');
  print('Defence Type: ${boss.defenceType}');
  print('---------------------');

  List<Hero> heroes = createHeroes();

  for (int i = 0; i < heroes.length; i++) {
    print('HERO ${i + 1}');
    print('Health: ${heroes[i].health}');
    print('Damage: ${heroes[i].damage}');
    print('Super Ability: ${heroes[i].superAbility}');
    print('---------------------');
  }
}


List<Hero> createHeroes() {
  Hero hero1 = Hero(250, 30, 'Fireball');
  Hero hero2 = Hero.basic(300, 25);
  Hero hero3 = Hero(200, 40, 'Invisibility');

  return [hero1, hero2, hero3];
}
