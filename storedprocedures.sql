
-- ==========================================
-- 1. CUSTOMER STAGING
-- ==========================================

CREATE OR REPLACE TRANSIENT TABLE
BANKING_DWH.SILVER.STG_CUSTOMER
(
    CUSTOMER_ID NUMBER,
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    EMAIL VARCHAR(100),
    PHONE VARCHAR(20),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    CUSTOMER_TYPE VARCHAR(30),

    CREATED_DATE TIMESTAMP_NTZ,
    LAST_MODIFIED_DATE TIMESTAMP_NTZ,
    INGESTION_DATE TIMESTAMP_NTZ,

    STAGED_AT TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);


-- ==========================================
-- 2. ACCOUNT STAGING
-- ==========================================

CREATE OR REPLACE TRANSIENT TABLE
BANKING_DWH.SILVER.STG_ACCOUNT
(
    ACCOUNT_ID NUMBER,
    CUSTOMER_ID NUMBER,
    BRANCH_ID NUMBER,
    ACCOUNT_NUMBER VARCHAR(30),
    ACCOUNT_TYPE VARCHAR(30),
    ACCOUNT_STATUS VARCHAR(20),
    OPENING_DATE DATE,

    CREATED_DATE TIMESTAMP_NTZ,
    LAST_MODIFIED_DATE TIMESTAMP_NTZ,
    INGESTION_DATE TIMESTAMP_NTZ,

    STAGED_AT TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);


-- ==========================================
-- 3. BRANCH STAGING
-- ==========================================

CREATE OR REPLACE TRANSIENT TABLE
BANKING_DWH.SILVER.STG_BRANCH
(
    BRANCH_ID NUMBER,
    BRANCH_NAME VARCHAR(100),
    CITY VARCHAR(50),
    STATE VARCHAR(50),
    BRANCH_MANAGER VARCHAR(100),

    CREATED_DATE TIMESTAMP_NTZ,
    LAST_MODIFIED_DATE TIMESTAMP_NTZ,
    INGESTION_DATE TIMESTAMP_NTZ,

    STAGED_AT TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);


-- ==========================================
-- 4. BANK TRANSACTION STAGING
-- ==========================================

CREATE OR REPLACE TRANSIENT TABLE
BANKING_DWH.SILVER.STG_BANK_TRANSACTION
(
    TRANSACTION_ID NUMBER,
    CUSTOMER_ID NUMBER,
    ACCOUNT_ID NUMBER,
    BRANCH_ID NUMBER,

    TRANSACTION_DATE TIMESTAMP_NTZ,
    TRANSACTION_TYPE VARCHAR(30),
    TRANSACTION_AMOUNT NUMBER(18,2),
    TRANSACTION_STATUS VARCHAR(20),
    CHANNEL VARCHAR(30),

    CREATED_DATE TIMESTAMP_NTZ,
    LAST_MODIFIED_DATE TIMESTAMP_NTZ,
    INGESTION_DATE TIMESTAMP_NTZ,

    STAGED_AT TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);
select * from banking_dwh.bronze.brz_customer

select * from BANKING_DWH.SILVER.STG_CUSTOMER


------push data from bronze into staging customer with only single rows





INSERT INTO BANKING_DWH.SILVER.STG_CUSTOMER(
CUSTOMER_ID,
FIRST_NAME,
LAST_NAME,
EMAIL,
PHONE,
CITY,
STATE,
CUSTOMER_TYPE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
STAGED_AT


)

WITH MY_CTE AS(
SELECT *,ROW_NUMBER() OVER (PARTITION BY CUSTOMER_ID ORDER BY INGESTION_DATE DESC) AS RN
FROM BANKING_DWH.BRONZE.BRZ_CUSTOMER
)

SELECT 
CUSTOMER_ID,
FIRST_NAME,
LAST_NAME,
EMAIL,
PHONE,
CITY,
STATE,
CUSTOMER_TYPE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
current_timestamp()

FROM MY_CTE WHERE RN=1


SELECT * FROM  BANKING_DWH.SILVER.STG_CUSTOMER

-------SIMILARLY CREATE FOR ALL THE OTHER TABLES

SELECT * FROM BANKING_DWH.SILVER.STG_BANK_TRANSACTION

SELECT * FROM BANKING_DWH.BRONZE.BRZ_BANK_TRANSACTION

INSERT INTO BANKING_DWH.SILVER.STG_BANK_TRANSACTION(TRANSACTION_ID,
CUSTOMER_ID,
ACCOUNT_ID,
BRANCH_ID,

TRANSACTION_DATE,
TRANSACTION_TYPE,
TRANSACTION_AMOUNT,
TRANSACTION_STATUS,
CHANNEL,

CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,

STAGED_AT)
WITH MY_CTE AS(
SELECT *,ROW_NUMBER() OVER (PARTITION BY TRANSACTION_ID ORDER BY INGESTION_DATE DESC) AS RN
FROM BANKING_DWH.BRONZE.BRZ_BANK_TRANSACTION
)

SELECT 
TRANSACTION_ID,
CUSTOMER_ID,
ACCOUNT_ID,
BRANCH_ID,

TRANSACTION_DATE,
TRANSACTION_TYPE,
TRANSACTION_AMOUNT,
TRANSACTION_STATUS,
CHANNEL,

CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,

CURRENT_TIMESTAMP()

FROM MY_CTE WHERE RN=1


SELECT * FROM BANKING_DWH.SILVER.STG_BANK_TRANSACTION
SELECT * FROM BANKING_DWH.SILVER.STG_CUSTOMER






INSERT INTO BANKING_DWH.SILVER.STG_ACCOUNT
(
    ACCOUNT_ID,
    CUSTOMER_ID,
    BRANCH_ID,
    ACCOUNT_NUMBER,
    ACCOUNT_TYPE,
    ACCOUNT_STATUS,
    OPENING_DATE,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    STAGED_AT
)
WITH MY_CTE AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY ACCOUNT_ID
            ORDER BY INGESTION_DATE DESC
        ) AS RN
    FROM BANKING_DWH.BRONZE.BRZ_ACCOUNT
)
SELECT
    ACCOUNT_ID,
    CUSTOMER_ID,
    BRANCH_ID,
    ACCOUNT_NUMBER,
    ACCOUNT_TYPE,
    ACCOUNT_STATUS,
    OPENING_DATE,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    CURRENT_TIMESTAMP()
FROM MY_CTE
WHERE RN = 1;





INSERT INTO BANKING_DWH.SILVER.STG_BRANCH
(
    BRANCH_ID,
    BRANCH_NAME,
    CITY,
    STATE,
    BRANCH_MANAGER,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    STAGED_AT
)
WITH MY_CTE AS
(
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY BRANCH_ID
            ORDER BY INGESTION_DATE DESC
        ) AS RN
    FROM BANKING_DWH.BRONZE.BRZ_BRANCH
)
SELECT
    BRANCH_ID,
    BRANCH_NAME,
    CITY,
    STATE,
    BRANCH_MANAGER,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    CURRENT_TIMESTAMP()
FROM MY_CTE
WHERE RN = 1;




INSERT INTO BANKING_DWH.SILVER.STG_CUSTOMER
(
    CUSTOMER_ID,
    FIRST_NAME,
    LAST_NAME,
    EMAIL,
    PHONE,
    CITY,
    STATE,
    CUSTOMER_TYPE,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    STAGED_AT
)
SELECT
    CUSTOMER_ID,
    FIRST_NAME,
    LAST_NAME,
    EMAIL,
    PHONE,
    CITY,
    STATE,
    CUSTOMER_TYPE,
    CREATED_DATE,
    LAST_MODIFIED_DATE,
    INGESTION_DATE,
    CURRENT_TIMESTAMP()
FROM BANKING_DWH.BRONZE.STR_CUSTOMER
WHERE METADATA$ACTION = 'INSERT';


SELECT * FROM BANKING_DWH.SILVER.STG_CUSTOMER



select * from banking_dwh.silver.stg_account



---------------------

INSERT INTO BANKING_DWH.SILVER.STG_ACCOUNT
(
ACCOUNT_ID,
CUSTOMER_ID,
BRANCH_ID,
ACCOUNT_NUMBER,
ACCOUNT_TYPE,
ACCOUNT_STATUS,
OPENING_DATE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
STAGED_AT
)
SELECT 

ACCOUNT_ID,
CUSTOMER_ID,
BRANCH_ID,
ACCOUNT_NUMBER,
ACCOUNT_TYPE,
ACCOUNT_STATUS,
OPENING_DATE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
CURRENT_TIMESTAMP()

FROM 
BANKING_DWH.BRONZE.STR_ACCOUNT
WHERE METADATA$ACTION = 'INSERT'


SELECT * FROM BANKING_DWH.SILVER.STG_ACCOUNT



SELECT *
FROM BANKING_DWH.SILVER.STG_CUSTOMER
WHERE CUSTOMER_ID = 101
ORDER BY STAGED_AT;







CREATE OR REPLACE PROCEDURE BANKING_DWH.SILVER.SP_LOAD_CUSTOMER_STAGING()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    INSERT INTO BANKING_DWH.SILVER.STG_CUSTOMER
    (
        CUSTOMER_ID,
        FIRST_NAME,
        LAST_NAME,
        EMAIL,
        PHONE,
        CITY,
        STATE,
        CUSTOMER_TYPE,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        STAGED_AT
    )
    SELECT
        CUSTOMER_ID,
        FIRST_NAME,
        LAST_NAME,
        EMAIL,
        PHONE,
        CITY,
        STATE,
        CUSTOMER_TYPE,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        CURRENT_TIMESTAMP()
    FROM BANKING_DWH.BRONZE.STR_CUSTOMER
    WHERE METADATA$ACTION = 'INSERT';

    RETURN 'Customer Stream successfully loaded into staging';

END;
$$;



CALL BANKING_DWH.SILVER.SP_LOAD_CUSTOMER_SILVER();


SELECT
    CUSTOMER_SK,
    CUSTOMER_ID,
    FIRST_NAME,
    CITY,
    EFFECTIVE_FROM,
    EFFECTIVE_TO,
    IS_CURRENT
FROM BANKING_DWH.SILVER.DIM_CUSTOMER
ORDER BY CUSTOMER_ID, EFFECTIVE_FROM;









CREATE OR REPLACE PROCEDURE
BANKING_DWH.SILVER.SP_LOAD_CUSTOMER_SILVER()

RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER

AS
$$
BEGIN

    MERGE INTO BANKING_DWH.SILVER.DIM_CUSTOMER T

    USING
    (
        WITH LATEST_CUSTOMER AS
        (
            SELECT *
            FROM BANKING_DWH.SILVER.STG_CUSTOMER

            QUALIFY ROW_NUMBER() OVER
            (
                PARTITION BY CUSTOMER_ID
                ORDER BY
                    LAST_MODIFIED_DATE DESC,
                    INGESTION_DATE DESC,
                    STAGED_AT DESC
            ) = 1
        ),

        CHANGED_CUSTOMERS AS
        (
            SELECT S.*
            FROM LATEST_CUSTOMER S

            LEFT JOIN BANKING_DWH.SILVER.DIM_CUSTOMER D
                ON S.CUSTOMER_ID = D.CUSTOMER_ID
                AND D.IS_CURRENT = TRUE

            WHERE
                D.CUSTOMER_ID IS NULL

                OR
                (
                    S.LAST_MODIFIED_DATE >
                        D.SOURCE_LAST_MODIFIED_DATE

                    AND
                    (
                        S.FIRST_NAME IS DISTINCT FROM D.FIRST_NAME
                        OR S.LAST_NAME IS DISTINCT FROM D.LAST_NAME
                        OR S.EMAIL IS DISTINCT FROM D.EMAIL
                        OR S.PHONE IS DISTINCT FROM D.PHONE
                        OR S.CITY IS DISTINCT FROM D.CITY
                        OR S.STATE IS DISTINCT FROM D.STATE
                        OR S.CUSTOMER_TYPE IS DISTINCT FROM D.CUSTOMER_TYPE
                    )
                )
        )

        -- First source row: expire existing version
        SELECT
            *,
            'EXPIRE' AS ACTION_TYPE
        FROM CHANGED_CUSTOMERS

        UNION ALL

        -- Second source row: insert new version
        SELECT
            *,
            'INSERT' AS ACTION_TYPE
        FROM CHANGED_CUSTOMERS

    ) S

    ON T.CUSTOMER_ID = S.CUSTOMER_ID
       AND T.IS_CURRENT = TRUE
       AND S.ACTION_TYPE = 'EXPIRE'

    WHEN MATCHED THEN

        UPDATE SET
            T.EFFECTIVE_TO = S.LAST_MODIFIED_DATE,
            T.IS_CURRENT = FALSE

    WHEN NOT MATCHED
         AND S.ACTION_TYPE = 'INSERT' THEN

        INSERT
        (
            CUSTOMER_ID,
            FIRST_NAME,
            LAST_NAME,
            EMAIL,
            PHONE,
            CITY,
            STATE,
            CUSTOMER_TYPE,
            EFFECTIVE_FROM,
            EFFECTIVE_TO,
            IS_CURRENT,
            SOURCE_LAST_MODIFIED_DATE
        )

        VALUES
        (
            S.CUSTOMER_ID,
            S.FIRST_NAME,
            S.LAST_NAME,
            S.EMAIL,
            S.PHONE,
            S.CITY,
            S.STATE,
            S.CUSTOMER_TYPE,
            S.LAST_MODIFIED_DATE,
            NULL,
            TRUE,
            S.LAST_MODIFIED_DATE
        );

    RETURN 'Customer Silver SCD2 processing completed';

END;
$$;


CALL BANKING_DWH.SILVER.SP_LOAD_CUSTOMER_STAGING();




SELECT *
FROM BANKING_DWH.SILVER.STG_CUSTOMER
ORDER BY STAGED_AT DESC;








----------------------




CREATE OR REPLACE PROCEDURE BANKING_DWH.SILVER.LOAD_ACCOUNT_STAGING()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER

AS
$$
BEGIN
    
INSERT INTO BANKING_DWH.SILVER.STG_ACCOUNT
(
ACCOUNT_ID,
CUSTOMER_ID,
BRANCH_ID,
ACCOUNT_NUMBER,
ACCOUNT_TYPE,
ACCOUNT_STATUS,
OPENING_DATE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
STAGED_AT
)
SELECT 

ACCOUNT_ID,
CUSTOMER_ID,
BRANCH_ID,
ACCOUNT_NUMBER,
ACCOUNT_TYPE,
ACCOUNT_STATUS,
OPENING_DATE,
CREATED_DATE,
LAST_MODIFIED_DATE,
INGESTION_DATE,
CURRENT_TIMESTAMP()

FROM 
BANKING_DWH.BRONZE.STR_ACCOUNT
WHERE METADATA$ACTION = 'INSERT';

    RETURN 'ACCOUNT Stream successfully loaded into staging';

END;
$$;






CALL BANKING_DWH.SILVER.LOAD_ACCOUNT_STAGING();








 
CREATE OR REPLACE PROCEDURE BANKING_DWH.SILVER.SP_LOAD_ACCOUNT_SILVER()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    MERGE INTO BANKING_DWH.SILVER.DIM_ACCOUNT T
    USING
    (
        WITH LATEST_ACCOUNT AS
        (
            SELECT
                ACCOUNT_ID,
                CUSTOMER_ID,
                BRANCH_ID,
                ACCOUNT_NUMBER,
                ACCOUNT_TYPE,
                ACCOUNT_STATUS,
                OPENING_DATE,
                LAST_MODIFIED_DATE
            FROM BANKING_DWH.SILVER.STG_ACCOUNT

            QUALIFY ROW_NUMBER() OVER
            (
                PARTITION BY ACCOUNT_ID
                ORDER BY
                    LAST_MODIFIED_DATE DESC,
                    INGESTION_DATE DESC,
                    STAGED_AT DESC
            ) = 1
        ),

        CHANGED_ACCOUNTS AS
        (
            SELECT S.*
            FROM LATEST_ACCOUNT S
            LEFT JOIN BANKING_DWH.SILVER.DIM_ACCOUNT D
                ON S.ACCOUNT_ID = D.ACCOUNT_ID
                AND D.IS_CURRENT = TRUE

            WHERE
                D.ACCOUNT_ID IS NULL
                OR
                (
                    S.LAST_MODIFIED_DATE >
                        COALESCE(
                            D.SOURCE_LAST_MODIFIED_DATE,
                            '1900-01-01'::TIMESTAMP_NTZ
                        )
                    AND
                    (
                        S.CUSTOMER_ID IS DISTINCT FROM D.CUSTOMER_ID
                        OR S.BRANCH_ID IS DISTINCT FROM D.BRANCH_ID
                        OR S.ACCOUNT_NUMBER IS DISTINCT FROM D.ACCOUNT_NUMBER
                        OR S.ACCOUNT_TYPE IS DISTINCT FROM D.ACCOUNT_TYPE
                        OR S.ACCOUNT_STATUS IS DISTINCT FROM D.ACCOUNT_STATUS
                        OR S.OPENING_DATE IS DISTINCT FROM D.OPENING_DATE
                    )
                )
        ),

        MERGE_SOURCE AS
        (
            -- Expire the existing current record
            SELECT
                ACCOUNT_ID,
                CUSTOMER_ID,
                BRANCH_ID,
                ACCOUNT_NUMBER,
                ACCOUNT_TYPE,
                ACCOUNT_STATUS,
                OPENING_DATE,
                LAST_MODIFIED_DATE,
                'EXPIRE' AS ACTION_TYPE
            FROM CHANGED_ACCOUNTS

            UNION ALL

            -- Insert the new account version
            SELECT
                ACCOUNT_ID,
                CUSTOMER_ID,
                BRANCH_ID,
                ACCOUNT_NUMBER,
                ACCOUNT_TYPE,
                ACCOUNT_STATUS,
                OPENING_DATE,
                LAST_MODIFIED_DATE,
                'INSERT' AS ACTION_TYPE
            FROM CHANGED_ACCOUNTS
        )

        SELECT * FROM MERGE_SOURCE

    ) S

    ON T.ACCOUNT_ID = S.ACCOUNT_ID
       AND T.IS_CURRENT = TRUE
       AND S.ACTION_TYPE = 'EXPIRE'

    WHEN MATCHED THEN
        UPDATE SET
            T.EFFECTIVE_TO = CURRENT_TIMESTAMP(),
            T.IS_CURRENT = FALSE

    WHEN NOT MATCHED
        AND S.ACTION_TYPE = 'INSERT'
    THEN INSERT
    (
        ACCOUNT_ID,
        CUSTOMER_ID,
        BRANCH_ID,
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE,
        ACCOUNT_STATUS,
        OPENING_DATE,
        EFFECTIVE_FROM,
        EFFECTIVE_TO,
        IS_CURRENT,
        SOURCE_LAST_MODIFIED_DATE,
        CREATED_AT
    )
    VALUES
    (
        S.ACCOUNT_ID,
        S.CUSTOMER_ID,
        S.BRANCH_ID,
        S.ACCOUNT_NUMBER,
        S.ACCOUNT_TYPE,
        S.ACCOUNT_STATUS,
        S.OPENING_DATE,
        CURRENT_TIMESTAMP(),
        NULL,
        TRUE,
        S.LAST_MODIFIED_DATE,
        CURRENT_TIMESTAMP()
    );

    RETURN 'Account SCD Type 2 processing completed successfully';

END;
$$;


CALL BANKING_DWH.SILVER.SP_LOAD_ACCOUNT_SILVER()



---------------------------------------------------------------------------



CREATE OR REPLACE PROCEDURE
BANKING_DWH.SILVER.SP_LOAD_BRANCH_SILVER()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    MERGE INTO BANKING_DWH.SILVER.DIM_BRANCH T
    USING
    (
        WITH LATEST_BRANCH AS
        (
            SELECT
                BRANCH_ID,
                BRANCH_NAME,
                CITY,
                STATE,
                BRANCH_MANAGER,
                LAST_MODIFIED_DATE
            FROM BANKING_DWH.SILVER.STG_BRANCH

            QUALIFY ROW_NUMBER() OVER
            (
                PARTITION BY BRANCH_ID
                ORDER BY LAST_MODIFIED_DATE DESC,
                         INGESTION_DATE DESC,
                         STAGED_AT DESC
            ) = 1
        ),

        CHANGED_BRANCH AS
        (
            SELECT S.*
            FROM LATEST_BRANCH S

            LEFT JOIN BANKING_DWH.SILVER.DIM_BRANCH D
                ON S.BRANCH_ID = D.BRANCH_ID
                AND D.IS_CURRENT = TRUE

            WHERE D.BRANCH_ID IS NULL

            OR
            (
                S.LAST_MODIFIED_DATE >
                COALESCE(
                    D.SOURCE_LAST_MODIFIED_DATE,
                    '1900-01-01'::TIMESTAMP_NTZ
                )

                AND
                (
                    S.BRANCH_NAME IS DISTINCT FROM D.BRANCH_NAME
                    OR S.CITY IS DISTINCT FROM D.CITY
                    OR S.STATE IS DISTINCT FROM D.STATE
                    OR S.BRANCH_MANAGER IS DISTINCT FROM D.BRANCH_MANAGER
                )
            )
        ),

        MERGE_SOURCE AS
        (
            SELECT *, 'EXPIRE' AS ACTION_TYPE
            FROM CHANGED_BRANCH

            UNION ALL

            SELECT *, 'INSERT' AS ACTION_TYPE
            FROM CHANGED_BRANCH
        )

        SELECT * FROM MERGE_SOURCE

    ) S

    ON T.BRANCH_ID = S.BRANCH_ID
       AND T.IS_CURRENT = TRUE
       AND S.ACTION_TYPE = 'EXPIRE'

    WHEN MATCHED THEN
        UPDATE SET
            T.EFFECTIVE_TO = CURRENT_TIMESTAMP(),
            T.IS_CURRENT = FALSE

    WHEN NOT MATCHED
         AND S.ACTION_TYPE = 'INSERT'
    THEN INSERT
    (
        BRANCH_ID,
        BRANCH_NAME,
        CITY,
        STATE,
        BRANCH_MANAGER,
        EFFECTIVE_FROM,
        EFFECTIVE_TO,
        IS_CURRENT,
        SOURCE_LAST_MODIFIED_DATE,
        CREATED_AT
    )
    VALUES
    (
        S.BRANCH_ID,
        S.BRANCH_NAME,
        S.CITY,
        S.STATE,
        S.BRANCH_MANAGER,
        CURRENT_TIMESTAMP(),
        NULL,
        TRUE,
        S.LAST_MODIFIED_DATE,
        CURRENT_TIMESTAMP()
    );

    RETURN 'Branch SCD2 completed successfully';

END;
$$;





CREATE OR REPLACE PROCEDURE
BANKING_DWH.SILVER.SP_LOAD_BRANCH_STAGING()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    INSERT INTO BANKING_DWH.SILVER.STG_BRANCH
    (
        BRANCH_ID,
        BRANCH_NAME,
        CITY,
        STATE,
        BRANCH_MANAGER,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        STAGED_AT
    )
    SELECT
        BRANCH_ID,
        BRANCH_NAME,
        CITY,
        STATE,
        BRANCH_MANAGER,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        CURRENT_TIMESTAMP()
    FROM BANKING_DWH.BRONZE.STR_BRANCH
    WHERE METADATA$ACTION = 'INSERT';

    RETURN 'Branch staging completed';

END;
$$;









CREATE OR REPLACE PROCEDURE
BANKING_DWH.SILVER.SP_LOAD_TRANSACTION_STAGING()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    INSERT INTO BANKING_DWH.SILVER.STG_BANK_TRANSACTION
    (
        TRANSACTION_ID,
        CUSTOMER_ID,
        ACCOUNT_ID,
        BRANCH_ID,
        TRANSACTION_DATE,
        TRANSACTION_TYPE,
        TRANSACTION_AMOUNT,
        TRANSACTION_STATUS,
        CHANNEL,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        STAGED_AT
    )
    SELECT
        TRANSACTION_ID,
        CUSTOMER_ID,
        ACCOUNT_ID,
        BRANCH_ID,
        TRANSACTION_DATE,
        TRANSACTION_TYPE,
        TRANSACTION_AMOUNT,
        TRANSACTION_STATUS,
        CHANNEL,
        CREATED_DATE,
        LAST_MODIFIED_DATE,
        INGESTION_DATE,
        CURRENT_TIMESTAMP()
    FROM BANKING_DWH.BRONZE.STR_BANK_TRANSACTION
    WHERE METADATA$ACTION = 'INSERT';

    RETURN 'Transaction staging completed';

END;
$$;











CREATE OR REPLACE PROCEDURE
BANKING_DWH.SILVER.SP_LOAD_TRANSACTION_FACT()
RETURNS VARCHAR
LANGUAGE SQL
EXECUTE AS OWNER
AS
$$
BEGIN

    MERGE INTO BANKING_DWH.SILVER.FACT_BANK_TRANSACTION T

    USING
    (
        SELECT
            TRANSACTION_ID,
            CUSTOMER_ID,
            ACCOUNT_ID,
            BRANCH_ID,
            TRANSACTION_DATE,
            TRANSACTION_TYPE,
            TRANSACTION_AMOUNT,
            TRANSACTION_STATUS,
            CHANNEL,
            LAST_MODIFIED_DATE,
            INGESTION_DATE

        FROM BANKING_DWH.SILVER.STG_BANK_TRANSACTION

        QUALIFY ROW_NUMBER() OVER
        (
            PARTITION BY TRANSACTION_ID
            ORDER BY LAST_MODIFIED_DATE DESC,
                     INGESTION_DATE DESC,
                     STAGED_AT DESC
        ) = 1

    ) S

    ON T.TRANSACTION_ID = S.TRANSACTION_ID

    WHEN NOT MATCHED THEN
        INSERT
        (
            TRANSACTION_ID,
            CUSTOMER_ID,
            ACCOUNT_ID,
            BRANCH_ID,
            TRANSACTION_DATE,
            TRANSACTION_TYPE,
            TRANSACTION_AMOUNT,
            TRANSACTION_STATUS,
            CHANNEL,
            SOURCE_LAST_MODIFIED_DATE,
            INGESTION_DATE,
            CREATED_AT
        )
        VALUES
        (
            S.TRANSACTION_ID,
            S.CUSTOMER_ID,
            S.ACCOUNT_ID,
            S.BRANCH_ID,
            S.TRANSACTION_DATE,
            S.TRANSACTION_TYPE,
            S.TRANSACTION_AMOUNT,
            S.TRANSACTION_STATUS,
            S.CHANNEL,
            S.LAST_MODIFIED_DATE,
            S.INGESTION_DATE,
            CURRENT_TIMESTAMP()
        );

    RETURN 'Transaction fact load completed';

END;
$$;
