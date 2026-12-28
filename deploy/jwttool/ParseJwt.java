import io.jsonwebtoken.Jwts;
public class ParseJwt {
  public static void main(String[] a){
    System.out.println(Jwts.parser().setSigningKey("FenyuanLiquor2026SecretKeyForJwtAuth").parseClaimsJws(a[0]).getBody());
  }
}
