import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: HomeShell()));

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _section = 0;

  void _select(int index) {
    setState(() => _section = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context){
    return DefaultTabController(
      length: 3, 
      child: Scaffold(
        appBar: AppBar(
          title: Text(_section == 0 ? 'Messenger' : 'Profile'),
          bottom: _section == 0
          ? const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.chat), text: 'Chats',),
              Tab(icon: Icon(Icons.circle_outlined), text: 'Status',),
              Tab(icon: Icon(Icons.call), text: 'Calls'),
            ],
          )
          : null,
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                accountName: Text('Ali Khan'), 
                accountEmail: Text('ali@example.com')
              ),
              ListTile(
                leading: const Icon(Icons.chat),
                title: const Text('Messages'),
                selected: _section == 0,
                onTap: () => _select(0),
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Messages'),
                selected: _section == 1,
                onTap: () => _select(1),
              ),
              Divider(),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsPage())
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About'),
                onTap: () {
                  Navigator.pop(context);
                  showAboutDialog(
                    context: context,
                    applicationName: 'Messenger',
                    applicationVersion: '1.0',
                  );
                },
              ),

            ],
          ),
        ),
        body: _section == 0 
        ? const TabBarView(children: [ChatsTab(), StatusTab(), CallTab()],)
        : const ProfileBody()
      )
    );
  }


}

class ChatsTab extends StatelessWidget {
  const ChatsTab({super.key});
  static const _names = ['Ali', 'Sara', 'Omar', 'Hina', 'Zain'];

  @override
  Widget build(BuildContext context){
    return ListView.separated(
      itemCount: _names.length,
      separatorBuilder: (_, __) => const Divider(height: 1,),
      itemBuilder: (context, i) => ListTile(
        leading: CircleAvatar(child: Text(_names[i][0])),
        title: Text(_names[i]),
        subtitle: const Text('Tap to open chat'),
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tap to open chat'),),
          
        ),
      ),
    );
  }
}

class StatusTab extends StatelessWidget {
  const StatusTab({super.key});

  @override
  Widget build(BuildContext context){
    return const Center(child: Text('No status updates yet'));
  }
}

class CallTab extends StatelessWidget{
  const CallTab({super.key});

  @override
  Widget build(BuildContext context){
    return ListView(
      children: const [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.call_received),),
          title: Text('Sara'),
          subtitle: Text('Yesterday, 9:41 PM'),
          trailing: Icon(Icons.call),
        ),
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.call_made),),
          title: Text('Omar'),
          subtitle: Text('Yesterday, 2:10 PM'),
          trailing: Icon(Icons.call),
        ),
      ]
    );
  }
}

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius:40, child: Icon(Icons.person),),
          SizedBox(height: 12,),
          Text('Ali Khan', style: TextStyle(fontSize: 22),)
        ],
      ),
    );
  }
}

class DetailedPage extends StatelessWidget{
  const DetailedPage({super.key});

  @override 
  Widget build(BuildContext context){
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 40, child: Icon(Icons.person)),
          SizedBox(height: 12,),
          Text('Your Profile', style: TextStyle(fontSize: 22),)
        ],
      ),
    );
  }

  
}

class SettingsPage extends StatelessWidget{
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'),),
      body: const Center(child: Text('Setting Screen'),),
    );
  }
}