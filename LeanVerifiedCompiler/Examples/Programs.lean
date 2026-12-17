import LeanVerifiedCompiler.Model.Syntax
import LeanVerifiedCompiler.Model.Compile

namespace Source

-- x0 := x0 + x1; x0 := x0 + x2
def sum3 : Stmt :=
  .seq
    (.assign 0 (.binOp .add (.var 0) (.var 1)))
    (.assign 0 (.binOp .add (.var 0) (.var 2)))

-- if x0 then x0 := 0 else x0 := 1
def localNot : Stmt :=
  .ifElse (.var 0)
    (.assign 0 (.lit 0))
    (.assign 0 (.lit 1))

-- x0 := 0; while x2 do x0 := x0 + x1; x2 := x2 + (-1) end
def mul : Stmt :=
  .seq
    (.assign 0 (.lit 0))
    (.whileLoop (.var 2)
      (.seq
        (.assign 0 (.binOp .add (.var 0) (.var 1)))
        (.assign 2 (.binOp .add (.var 2) (.lit (-1))))))

#eval Compile.compileStmt Source.sum3
#eval Compile.compileStmt Source.localNot
#eval Compile.compileStmt Source.mul

end Source

namespace Gcd

def a : Nat := 0
def b : Nat := 1

def prog : Source.Stmt := s{
  while a - b do
    if b < a then
      a := a - b;
    else
      b := b - a;
    end
  end
}

end Gcd


namespace Julia
def i : Nat := 0 -- 反復回数（戻り値）
def zx : Nat := 1 -- z の実部
def zy : Nat := 2 -- z の虚部
def cx : Nat := 3 -- c の実部
def cy : Nat := 4 -- c の虚部
def xx : Nat := 5 -- zx^2 を固定小数点に戻したもの
def yy : Nat := 6 -- zy^2 を固定小数点に戻したもの
def prog : Source.Stmt := s{
  xx := zx * zx >> 13;
  yy := zy * zy >> 13;
  -- i < 200 かつ |z|^2 < 4
  while (i < 200) * (xx + yy < 32768) do
    -- zy' = 2 * zx * zy + cy
    zy := ((2 * zx * zy) >> 13) + cy;
    -- zx' = zx^2 - zy^2 + cx
    zx := xx - yy + cx;
    i := i + 1;
    xx := zx * zx >> 13;
    yy := zy * zy >> 13;
  end
}
end Julia
