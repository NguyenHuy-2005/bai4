import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper{
    static final DatabaseHelper _instance=DatabaseHelper._internal();
    factory DatabaseHelper()=>_instance;
    DatabaseHelper._internal();

    static Database? _database;

    Future<Database> get database async {
        if(_database !=null) return _database!;
        _database=await _initDatabase();
        return _database!;
    }

    //khoi tao database
    Future<Database> _initDatabase() async{
        //lay duong dan thu muc file tren  dien thoai
        String path=join(await getDatabasesPath(), 'todo_databse.db');
        return await openDatabase(path,
        version:1,
        onCreate: _onCreate,);
    }

    Future<void> _onCreate(Database db,int version) async{
            await db.execute('''
            CREATE TABLE todos(
            id TEXT PRIMARY KEY,
            title TEXT,
            isCompleted INTEGER) ''');
    }
}