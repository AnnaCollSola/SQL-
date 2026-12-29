/*
Tables used:

EMPLOYEES:
  | EMP_ID| F_NAME| L_NAME| SSN   | B_DATE    | SEX| ADDRESS                | JOB_ID| SALARY| MANAGER_ID| DEP_ID|
  | E1001 | John  | Thomas| 123456| 1976-01-09| M  | 5631 Rice, OakPark, IL | 100   | 100000| 30001     | 2     |
  | E1002 | Alice | James | 123457| 1972-07-31| F  | 980 Berry in, Elgin, IL| 200   | 80000 | 30002     | 5     |
  | E1003 | Steve | Wells | 123458| 1980-08-10| M  | 291 Springs, Gary, IL  | 300   | 50000 | 30002     | 5     |

JOB HISTORY:
  | EMP_ID| START_DATE| JOBS_ID| DEPT_ID|
  | E1001 | 2000-01-30| 100    | 2      |
  | E1002 | 2010-08-16| 200    | 5      |
  | E1003 | 2016-08-10| 300    | 5      |

JOBS:
  | JOB_IDENT| JOB_TITLE           | MIN_SALARY| MAX_SALARY|
  | 100      | Sr.Architect        | 60000     | 100000    |
  | 200      | Sr.SoftwareDeveloper| 60000     | 80000     |
  | 300      | Jr.SoftwareDeveloper| 40000     | 60000     |

DEPARTMENTS:
  | DEPT_ID_DEP| DEP_NAME            | MANAGER_ID| LOC_ID|
  | 2          | Architect Group     | 30001     | L0001 |
  | 5          | Software Development| 30002     | L0002 |
  | 7          | Design Team         | 30003     | L0003 |

LOCATIONS:
  | LOCT_ID| DEP_ID_LOC|
  | L0001  | 2         |
  | L0002  | 5         |
  | L0003  | 7         |

*/
-- Accessing multiple tables with subqueries:

-- Retrieve only the EMPLOYEES records corresponding to jobs in the JOBS table
SELECT * FROM EMPLOYEES WHERE JOB_ID IN (SELECT JOB_IDENT FROM JOBS);

-- Retrieve JOB information for employees earning over $70,000
SELECT * FROM JOBS WHERE JOB_IDENT IN (SELECT JOB_ID FROM EMPLOYEES WHERE SALARY>70000);
