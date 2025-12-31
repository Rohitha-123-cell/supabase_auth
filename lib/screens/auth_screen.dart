import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'home_screen.dart';
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}
class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin=true;
  final _emailController=TextEditingController();
  final _passwordController=TextEditingController();
  final _usernameController=TextEditingController();
  bool _isLoading=false;
  Future<void>_auth()async{
    setState(() =>_isLoading=true);
    try{
      if(_isLogin){
        await Supabase.instance.client.auth.signInWithPassword(
          email:_emailController.text.trim(),
          password:_passwordController.text,
        );
      }else{
        await Supabase.instance.client.auth.signUp(
          email:_emailController.text.trim(),
          password:_passwordController.text,
          data:{'username':_usernameController.text.trim()},
        );
      }
      if(mounted){
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder:(_) => const HomeScreen()),
        );
      }
    } on AuthException catch (error){
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content:Text(error.message)));
    }catch(error){
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content:Text("Some thing went wrong")));
    }
    if(mounted) setState(()=> _isLoading=false);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title:Text(_isLogin ? 'Login':'Sign Up')),
      body:Padding(padding:const EdgeInsets.all(20.0),
        child:Column(mainAxisAlignment:MainAxisAlignment.center,
          children: [
            if(!_isLogin) ...[
              TextField(
                controller:_usernameController,
                decoration:const InputDecoration(labelText: 'Username'),
              ),const SizedBox(height:20,),
            ],
            TextField(controller:_emailController,
              decoration:const InputDecoration(labelText:"Email"),keyboardType: TextInputType.emailAddress,),const SizedBox(height:20,),
            TextField(controller:_passwordController,decoration:const InputDecoration(labelText:"password"),obscureText:true,),const SizedBox(height:30,),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: _auth,
              child: Text(_isLogin ? 'Login' : 'Sign Up'),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => setState(() => _isLogin = !_isLogin),
              child: Text(_isLogin
                  ? 'Need an account? Sign Up'
                  : 'Have an account? Login'),
            ),
          ],
        ),
      ),
    );
  }
}