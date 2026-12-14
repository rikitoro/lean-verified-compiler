import LeanVerifiedCompiler.Syntax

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
