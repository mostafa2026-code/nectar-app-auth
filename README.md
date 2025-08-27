دا برنامج بسيط عن  تسجيل الدخزل او انشاء حساب اول مرة بيعمل validation لل input  اللي المستخدم بيكتبه زي  الايميل ولارقم السري وبيتنقل بحرية ما بين شاشة log in and sign up  وبعد ما يعمل login  او sign up بيروح على شاشة ال location اللي فيها المستخدم بيحدد الموقع بتاهة علشان الطلبات توصله فيه 
وكمان فيه شاشة splach فس الاول 
  topic search 
  buttom navigation bar 
  هو عبارة عن شريط اسفل الشاشة  بيساعة على التنقل من شاشة لشاشة
  ال synatax
   bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
دا من ناحية ال ui 
انا بقا من ناحيةة اللوجيك فانت لازم تعمل متغير وتباصيه للcurrentindax والمتغير دا تستخدمع علشان بعد ما تعمل ليست بالشاشات اللي عندك تستخدمه ك indax اللي هو نفس ال current infdax 
وال current indexبيتحدد قيمته على اساس الايكون اللي المستخدم داس عليها وهو بيتححرك ما بين الشاشات 
