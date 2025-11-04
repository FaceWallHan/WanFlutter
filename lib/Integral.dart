/// coinCount : 451
/// rank : 7
/// userId : 2
/// username : "x**oyang"

class Integral {
  Integral({
    this.coinCount,
    this.rank,
    this.userId,
    this.username,
  });

  Integral.fromJson(dynamic json) {
    coinCount = json['coinCount'];
    rank = json['rank'];
    userId = json['userId'];
    username = json['username'];
  }

  num? coinCount;
  String? rank;
  num? userId;
  String? username;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['coinCount'] = coinCount;
    map['rank'] = rank;
    map['userId'] = userId;
    map['username'] = username;
    return map;
  }
}
