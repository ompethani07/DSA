class Solution {
  bool isBoomerang(List<List<int>> points) {
    // Point 1: A(x1, y1)
    int x1 = points[0][0];
    int y1 = points[0][1];
    
    // Point 2: B(x2, y2)
    int x2 = points[1][0];
    int y2 = points[1][1];
    
    // Point 3: C(x3, y3)
    int x3 = points[2][0];
    int y3 = points[2][1];

    // Using the cross-multiplication formula:
    // (y2 - y1) * (x3 - x2) != (y3 - y2) * (x2 - x1)
    
    int lhs = (y2 - y1) * (x3 - x2);
    int rhs = (y3 - y2) * (x2 - x1);

    // If LHS != RHS, it means the slopes are different -> Boomerang!
    return lhs != rhs;
  }
}