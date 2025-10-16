enum FoodType {
  fried,
  boiled,
  grilled,
  stirFried,
  healthy;

  String get ty {
    switch (this) {
      case FoodType.fried:
        return 'มังงะญี่ปุ่น';
      case FoodType.boiled:
        return 'มังงะจีน';
      case FoodType.grilled:
        return 'มังงะเกาหลี';
      case FoodType.stirFried:
        return 'นิยาย';
      case FoodType.healthy:
        return 'นิทาน';
    }
  }
}

class FoodMenu {
  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.image,
  });

  String name;
  String type;
  String component;
  int price;
  String image;
}

List<FoodMenu> emp = [
  FoodMenu(
    name: "จันทรานําพาสู่ต่างโลก",
    type: "มังงะญี่ปุ่น",
    component:
        "เด็กหนุ่มถูกพลังลึกลับพาไปต่างโลก ที่นี่เขาต้องเรียนรู้เวทมนตร์ ต่อสู้กับศัตรู และสร้างมิตรภาพเพื่อเอาชีวิตรอด",
    price: 199,
    image: 'assets/1.png',
  ),
  FoodMenu(
    name: "ไคจูหมายเลข 8",
    type: "มังงะญี่ปุ่น",
    component:
        "โลกเต็มไปด้วยสัตว์ประหลาดยักษ์ มนุษย์ต้องร่วมมือกันต่อสู้ เด็กหนุ่มคนหนึ่งค้นพบความลับของไคจูหมายเลข 8 ที่จะเปลี่ยนชะตาโลก",
    price: 299,
    image: 'assets/2.png',
  ),
  FoodMenu(
    name: "super cube",
    type: "มังงะจีน",
    component:
        "ลูกบาศก์ปริศนาที่ปรากฏในโรงเรียนมอบพลังพิเศษให้แก่นักเรียน แต่กลับนำมาซึ่งปัญหาและความท้าทายใหม่ ๆ ที่ต้องแก้ไขด้วยความกล้าหาญ",
    price: 199,
    image: 'assets/3.png',
  ),
  FoodMenu(
    name: "ong of the Long March",
    type: "มังงะจีน",
    component:
        "เจ้าหญิง Li Yong Ning สูญเสียครอบครัวและปลอมตัวเป็นนักกลยุทธ์ชายเพื่อแฝงตัวในราชสำนัก เธอวางแผนลับเพื่อแก้แค้นและฟื้นความยุติธรรม",
    price: 199,
    image: 'assets/4.png',
  ),
  FoodMenu(
    name: "ยอดสถาปนิกผู้พิทักษ์อาณาจักร",
    type: "มังงะเกาหลี",
    component:
        "สถาปนิกหนุ่มถูกส่งไปปกป้องอาณาจักรจากภัยพิบัติ ด้วยความสามารถในการสร้างสิ่งก่อสร้างและกลยุทธ์สุดฉลาด เขาต้องเอาชีวิตรอดและช่วยผู้คน",
    price: 299,
    image: 'assets/5.png',
  ),
  FoodMenu(
    name: "solo leveling",
    type: "มังงะเกาหลี",
    component:
        "นักล่าธรรมดากลายเป็นผู้แข็งแกร่งที่สุดหลังได้พลังพิเศษ การฝึกฝนและการต่อสู้ไม่หยุดยั้งทำให้เขาเข้าใกล้ความลับของโลกที่ซ่อนอยู่",
    price: 199,
    image: 'assets/6.png',
  ),
  FoodMenu(
    name: "Romance of the Three Kingdoms (สามก๊ก)",
    type: "นิยาย",
    component:
        "เรื่องราวสงคราม การวางกลยุทธ์ และความทะเยอทะยานของสามก๊กในยุคจีนโบราณ ชี้ให้เห็นความเฉลียวฉลาด ความกล้าหาญ และการเสียสละของบุคคลในประวัติศาสตร์",
    price: 560,
    image: 'assets/7.png',
  ),
  FoodMenu(
    name: "Overlord",
    type: "นิยาย",
    component:
        "ผู้เล่นเกมออนไลน์ติดอยู่ในโลกเสมือนจริง เขาต้องปรับตัว ใช้กลยุทธ์ครองอำนาจและปกครองผู้ติดตาม เพื่อเอาตัวรอดในโลกที่ไม่เหมือนเดิม",
    price: 150,
    image: 'assets/8.png',
  ),
  FoodMenu(
    name: "กระต่ายกับเต่า",
    type: "นิทาน",
    component:
        "กระต่ายตัวหนึ่งเยาะเย้ยเต่าช้า ๆ จึงท้าประลองวิ่ง แต่กระต่ายมั่นใจเกินไป จึงหยุดพักกลางทาง ในขณะที่เต่าเดินไปเรื่อย ๆ จนชนะการแข่งขัน",
    price: 99,
    image: 'assets/9.png',
  ),
  FoodMenu(
    name: "หมาป่ากับแกะ",
    type: "นิทาน",
    component:
        "หมาป่าหิวเดินมาพบแกะตัวหนึ่ง พยายามหาเหตุผลที่จะจับแกะ แกะพยายามอธิบายแต่สุดท้ายก็ถูกหมาป่ากิน",
    price: 99,
    image: 'assets/10.png',
  ),
];
