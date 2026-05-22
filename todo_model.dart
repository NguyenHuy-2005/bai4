//khai bao thuoc tinh
class Todo{
    String id;
    String title;
    bool isCompleted;

    Todo({required this.id,required this.title,this.isCompleted=false});

    //chuyen tu object sang map de luu xuong database
    Map<String,dynamic> toMap(){
        return{
            'id':id,
            'title':title,
            'isCompleted':isCompleted ? 1 : 0,
        };
    }

    //chuyen tu map sang object de chuyen du tu database len
    factory Todo.fromMap(Map<String,dynamic> map){
            return Todo(
                id:map['id'],
                title:map['title'],
                isCompleted:map['isCompleted']==1,
            );
    }
}