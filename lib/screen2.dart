import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(500),
                    child: Image.network(
                      "https://scontent.fdac152-1.fna.fbcdn.net/v/t1.6435"
                          "-1/120048769_2794734820804505_5027745583221039386_n.jpg?stp=dst-jpg_s"
                          "200x200_tt6&_nc_cat=106&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeGVh00VScuiPF"
                          "gEHy76hI8_YOYhA-fE1zJg5iED58TXMlsnLoCq71i6mdhs68A9HTBqGi1WRDOORDNewI-mSN"
                          "ML&_nc_ohc=I4vvMCdyiqQQ7kNvwHKSYdK&_nc_oc=AdkBsEafiKOyzNYUUOKNz6w7J5YB32"
                          "_y_rQ_5Hsb3Qbor4d89zmp6mZDQ-F40ippcNg&_nc_zt=24&_nc_ht=scontent.fdac152-1.f"
                          "na&_nc_gid=zWqlIEUD1wt72m7QAGUtlw&oh=00_Afg6tXUWC1WKZ91CybY2TO2dbQ_qRSCmKK2z"
                          "sRoFecnjfA&oe=692FD08B",
                      height: 100,
                      errorBuilder: (_, __, ___) {
                        return const Icon(Icons.image, size: 50);
                      },
                    ),
                  ),
                  const Text("SAGAR AHMMAD"),
                  const Text("sagarsir@gmail.com", style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
            Column(
              children: [
                ListTile(
                  tileColor: Colors.green,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  leading: const Icon(Icons.home),
                  title: const Text("Home"),
                  subtitle: const Text("Welcome to our new app 2025"),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),
                ),
                const ListTile(
                  leading: Icon(Icons.home),
                  title: Text("Home"),
                  subtitle: Text("Welcome to our new app"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
                const ListTile(
                  leading: Icon(Icons.home),
                  title: Text("Home"),
                  subtitle: Text("Welcome to our new app"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
                const ListTile(
                  leading: Icon(Icons.home),
                  title: Text("Home"),
                  subtitle: Text("Welcome to our new app"),
                  trailing: Icon(Icons.arrow_forward_ios_outlined),
                ),
              ],
            )
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {},
                child: const Text("Button"),
              ),
            ),
            TextButton(onPressed: () {}, child: const Text("New Button")),
            OutlinedButton(
              onPressed: () {
                DialogBox(context);
              },
              child: const Text("Another Buttonn"),
            ),
            InkWell(
              splashColor: Colors.black,
              onTap: (){
              DialogBox(context);
              },
              child: Text("Add To Card"),
            )
          ],
        ),
      ),
    );
  }

  void DialogBox(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        // ❌ Removed const — fixed context access for Yes/No buttons
        return AlertDialog(
          title: const Text("Hi !"),
          content: const Text("I am SAGAR AHMMAD."),
          actions: [
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog on Yes
              },
              child: const Text("Yes"),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog on No
              },
              child: const Text("No"),
            ),
          ],
        );
      },
    );
  }
}
