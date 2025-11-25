//  pages/homepage.dart
//
import 'package:flutter/material.dart';
import '../utils/tamplatePages.dart';
import '../const/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  Widget navIcon(IconData icon, int index) {
    final isSelected = selectedIndex == index;

    return IconButton(
      icon: Icon(
        icon,
        size: 28,
        color: isSelected
            ? LightMode
                  .colorPrimary // Selecionado
            : LightMode.colorTextPrimary, // Normal
      ),
      onPressed: () {
        setState(() {
          selectedIndex = index;
        });
      },
    );
  }

  // Home Template
  TemplatePage home() {
    return TemplatePage(
      header: AppBar(
        backgroundColor: LightMode.colorBgPrimary,
        title: Row(
          children: [
            Icon(Icons.circle, color: LightMode.colorPrimary),
            Text(
              " Premiora",
              style: TextStyle(
                color: LightMode.colorTextPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: LightMode.colorTextPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.chat, color: LightMode.colorTextPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
  width: MediaQuery.of(context).size.width,
  height: MediaQuery.of(context).size.height,
  color: LightMode.colorBgPrimary,
  child: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Barra de perfis horizontal
        SizedBox(
          height: 90, // altura da barra
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: 11, // 1 próprio usuário + 10 seguidores
            itemBuilder: (context, index) {
              final isSelf = index == 0;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: isSelf
                          ? LightMode.colorPrimary
                          : LightMode.colorBgSecondary,
                      child: Icon(
                        Icons.person,
                        color: isSelf ? LightMode.colorBgPrimary : LightMode.colorTextPrimary,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isSelf ? "Você" : "User$index",
                      maxLines: 1,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Conteúdo principal
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(
                "Home Page",
                style: TextStyle(color: LightMode.colorTextPrimary, fontSize: 20),
              ),
              Text(
                "Selected Index: $selectedIndex",
                style: TextStyle(color: LightMode.colorTextSecondary),
              ),
              const SizedBox(height: 500), // apenas para simular scroll
            ],
          ),
        ),
      ],
    ),
  ),
),

    );
  }

  TemplatePage search() {
    return TemplatePage(
      header: AppBar(
        backgroundColor: LightMode.colorBgPrimary,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: LightMode.colorBgSecondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            textAlignVertical:
                TextAlignVertical.center, // centraliza verticalmente
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: "Pesquisa",
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
        ),
      ),
      body: Center(child: Text("Search")),
    );
  }

  TemplatePage following() {
    return TemplatePage(body: Center(child: Text("Following")));
  }

  TemplatePage profile() {
    return TemplatePage(
      header: AppBar(
        backgroundColor: LightMode.colorBgPrimary,
        title: Text(
          "Username", // aqui você coloca o nome dinâmico
          style: TextStyle(
            color: LightMode.colorTextPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.chat, color: LightMode.colorTextPrimary),
            onPressed: () {
              // ação do chat
            },
          ),
          IconButton(
            icon: Icon(Icons.menu, color: LightMode.colorTextPrimary),
            onPressed: () {
              // ação do menu/configurações
            },
          ),
        ],
      ),
      body: Center(child: Text("Profile")),
    );
  }

  TemplatePage add() {
    return TemplatePage(body: Center(child: Text("Add")));
  }

  @override
  Widget build(BuildContext context) {
    // Lista de páginas
    final List<TemplatePage> pages = [
      home(),
      search(),
      add(),
      following(),
      profile(),
    ];

    return Scaffold(
      appBar: pages[selectedIndex].header != null
          ? PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: pages[selectedIndex].header!,
            )
          : null,
      body: pages[selectedIndex].body,
      bottomNavigationBar: Container(
        color: LightMode.colorBgSecondary,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navIcon(Icons.home, 0),
            navIcon(Icons.search, 1),
            navIcon(Icons.add_circle_outline, 2),
            navIcon(Icons.favorite, 3),
            navIcon(Icons.person, 4),
          ],
        ),
      ),
    );
  }
}
