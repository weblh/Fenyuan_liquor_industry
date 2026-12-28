import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import java.util.*;
public class MintJwt {
  public static void main(String[] a){
    Map<String,Object> c=new HashMap<>();
    c.put("userId",1L); c.put("username","admin");
    Date now=new Date();
    String t=Jwts.builder().setClaims(c).setSubject("admin").setIssuedAt(now)
      .setExpiration(new Date(now.getTime()+7200000L))
      .signWith(SignatureAlgorithm.HS512,"FenyuanLiquor2026SecretKeyForJwtAuth").compact();
    System.out.println(t);
  }
}
