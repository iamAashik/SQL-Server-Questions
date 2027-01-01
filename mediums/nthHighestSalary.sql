CREATE FUNCTION getNthHighestSalary(@N INT) RETURNS INT AS
BEGIN
    RETURN (
        /* Write your T-SQL query statement below. */
        SELECT MAX(salary)
        FROM (
            SELECT salary,
            DENSE_RANK() OVER(
            ORDER BY salary DESC
            ) AS sal_rank
            FROM Employee
        ) as T
        WHERE sal_rank = @N
    );
END