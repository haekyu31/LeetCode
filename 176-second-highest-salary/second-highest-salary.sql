SELECT IFNULL(
    (SELECT DISTINCT salary
     FROM (
         SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rk
         FROM Employee
     ) ranked
     WHERE rk = 2),
    NULL
) AS SecondHighestSalary;