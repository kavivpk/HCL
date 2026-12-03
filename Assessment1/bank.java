import java.util.*;
abstract class bankaccount {
    int accnum;
    double bal;
 public bankaccount(int accnum, double bal) {
        this.accnum = accnum;
        this.bal = bal;
    }
public abstract double calculatebal();
}
class saving extends bankaccount {
       double interest;
    public saving(int accnum, double bal, double interest) {
        super(accnum, bal);
        this.interest= interest;
    }
    public double calculatebal() {
        return bal + (bal * interest / 100);
    }
}
class current extends bankaccount {
      double draftlimit;
    public current(int accnum, double bal, double draftlimit) {
        super(accnum, bal);
        this.draftlimit = draftlimit;
    }
    @Override
    public double calculatebal() {
        return bal + draftlimit;
    }
}
public class bank{
    public static void main(String[] args) {
        Scanner sc=new Scanner(System.in);
        int n=sc.nextInt();
        int accnum=sc.nextInt();
        double bal=sc.nextDouble();
        bankaccount account;
        if (n==1) {
                 double interest=sc.nextDouble();
                 account=new saving(accnum,bal,interest);
           } 
        else {
                double draftlimit=sc.nextDouble();
                account=new current(accnum,bal,draftlimit);
        }
        System.out.printf("%.2f%n",account.calculatebal());
    }
}