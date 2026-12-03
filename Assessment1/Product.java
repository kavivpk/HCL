import java.util.*;
class Productt{
    int id;
    String name;
    double price;
    Productt(int id, String name, double price){
        this.id=id;
        this.name=name;
        this.price=price;
    }
    double calculate(){
        return 0.0;
    }
}
class Electronic extends Productt {
    Electronic(int id,String name,double price){
        super(id,name,price);}
    double calculate(){
        return price*12/100;
    } }
class Clothing extends Productt{
    Clothing(int id, String name, double price) {
        super(id, name, price);
    }
    double calculate(){
        return price*20/100;
    }}
class Grocery extends Productt{ 
    Grocery(int id, String name, double price){
        super(id, name, price);
    }
    double calculate(){
        return price*5/100;}
}
public class Product{
    public static void main(String[] args){
        Scanner sc=new Scanner(System.in);
        int type=sc.nextInt();
        int id=sc.nextInt();
        String name=sc.next();
        double price=sc.nextDouble();
        Productt product;
        if (type==1){
            product=new Electronic(id,name,price);
        }
        else if(type==2){
            product=new Clothing(id,name,price);}
        else{
            product=new Grocery(id,name,price);
        }
        double discount = product.calculate();
        double finalPrice = price - discount;
        System.out.println("Product ID: " + product.id);
        System.out.println("Product Name: " + product.name);
        System.out.printf("Discount: %.2f%n", discount);
        System.out.printf("Final Price: %.2f%n", finalPrice);
    }
}