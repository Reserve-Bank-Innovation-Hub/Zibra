/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_XX_COBRA_PROG_H_INCLUDED
# define YY_XX_COBRA_PROG_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int xxdebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    NR = 258,                      /* NR  */
    STRING = 259,                  /* STRING  */
    NAME = 260,                    /* NAME  */
    IF = 261,                      /* IF  */
    IF2 = 262,                     /* IF2  */
    ELSE = 263,                    /* ELSE  */
    ELIF = 264,                    /* ELIF  */
    WHILE = 265,                   /* WHILE  */
    FOR = 266,                     /* FOR  */
    FOREACH = 267,                 /* FOREACH  */
    IN = 268,                      /* IN  */
    PRINT = 269,                   /* PRINT  */
    ARG = 270,                     /* ARG  */
    SKIP = 271,                    /* SKIP  */
    GOTO = 272,                    /* GOTO  */
    BREAK = 273,                   /* BREAK  */
    CONTINUE = 274,                /* CONTINUE  */
    STOP = 275,                    /* STOP  */
    NEXT_T = 276,                  /* NEXT_T  */
    BEGIN = 277,                   /* BEGIN  */
    END = 278,                     /* END  */
    SIZE = 279,                    /* SIZE  */
    RETRIEVE = 280,                /* RETRIEVE  */
    FUNCTION = 281,                /* FUNCTION  */
    CALL = 282,                    /* CALL  */
    ROUND = 283,                   /* ROUND  */
    BRACKET = 284,                 /* BRACKET  */
    CURLY = 285,                   /* CURLY  */
    LEN = 286,                     /* LEN  */
    MARK = 287,                    /* MARK  */
    SEQ = 288,                     /* SEQ  */
    LNR = 289,                     /* LNR  */
    RANGE = 290,                   /* RANGE  */
    FNM = 291,                     /* FNM  */
    FCT = 292,                     /* FCT  */
    ITOSTR = 293,                  /* ITOSTR  */
    ATOI = 294,                    /* ATOI  */
    BOUND = 295,                   /* BOUND  */
    MBND_D = 296,                  /* MBND_D  */
    MBND_R = 297,                  /* MBND_R  */
    NXT = 298,                     /* NXT  */
    PRV = 299,                     /* PRV  */
    JMP = 300,                     /* JMP  */
    UNSET = 301,                   /* UNSET  */
    RETURN = 302,                  /* RETURN  */
    RE_MATCH = 303,                /* RE_MATCH  */
    FIRST_T = 304,                 /* FIRST_T  */
    LAST_T = 305,                  /* LAST_T  */
    TXT = 306,                     /* TXT  */
    TYP = 307,                     /* TYP  */
    NEWTOK = 308,                  /* NEWTOK  */
    SUBSTR = 309,                  /* SUBSTR  */
    GSUB = 310,                    /* GSUB  */
    INT = 311,                     /* INT  */
    FLOAT = 312,                   /* FLOAT  */
    SPLIT = 313,                   /* SPLIT  */
    SET_RANGES = 314,              /* SET_RANGES  */
    CPU = 315,                     /* CPU  */
    N_CORE = 316,                  /* N_CORE  */
    SUM = 317,                     /* SUM  */
    STRLEN = 318,                  /* STRLEN  */
    STRCMP = 319,                  /* STRCMP  */
    STRSTR = 320,                  /* STRSTR  */
    STRRSTR = 321,                 /* STRRSTR  */
    A_UNIFY = 322,                 /* A_UNIFY  */
    LOCK = 323,                    /* LOCK  */
    UNLOCK = 324,                  /* UNLOCK  */
    ASSERT = 325,                  /* ASSERT  */
    TERSE = 326,                   /* TERSE  */
    TRUE = 327,                    /* TRUE  */
    FALSE = 328,                   /* FALSE  */
    VERBOSE = 329,                 /* VERBOSE  */
    FCTS = 330,                    /* FCTS  */
    MARKS = 331,                   /* MARKS  */
    SAVE = 332,                    /* SAVE  */
    RESTORE = 333,                 /* RESTORE  */
    RESET = 334,                   /* RESET  */
    SRC_LN = 335,                  /* SRC_LN  */
    SRC_NM = 336,                  /* SRC_NM  */
    HASH = 337,                    /* HASH  */
    HASHARRAY = 338,               /* HASHARRAY  */
    ADD_PATTERN = 339,             /* ADD_PATTERN  */
    DEL_PATTERN = 340,             /* DEL_PATTERN  */
    IS_PATTERN = 341,              /* IS_PATTERN  */
    CP_PSET = 342,                 /* CP_PSET  */
    ADD_TOP = 343,                 /* ADD_TOP  */
    ADD_BOT = 344,                 /* ADD_BOT  */
    POP_TOP = 345,                 /* POP_TOP  */
    POP_BOT = 346,                 /* POP_BOT  */
    TOP = 347,                     /* TOP  */
    BOT = 348,                     /* BOT  */
    OBTAIN_EL = 349,               /* OBTAIN_EL  */
    RELEASE_EL = 350,              /* RELEASE_EL  */
    UNLIST = 351,                  /* UNLIST  */
    LLENGTH = 352,                 /* LLENGTH  */
    GLOBAL = 353,                  /* GLOBAL  */
    LIST2SET = 354,                /* LIST2SET  */
    DISAMBIGUATE = 355,            /* DISAMBIGUATE  */
    WITH = 356,                    /* WITH  */
    OPEN = 357,                    /* OPEN  */
    CLOSE = 358,                   /* CLOSE  */
    GETS = 359,                    /* GETS  */
    PUTS = 360,                    /* PUTS  */
    UNLINK = 361,                  /* UNLINK  */
    EXEC = 362,                    /* EXEC  */
    OR = 363,                      /* OR  */
    AND = 364,                     /* AND  */
    B_OR = 365,                    /* B_OR  */
    B_AND = 366,                   /* B_AND  */
    B_XOR = 367,                   /* B_XOR  */
    EQ = 368,                      /* EQ  */
    NE = 369,                      /* NE  */
    GT = 370,                      /* GT  */
    LT = 371,                      /* LT  */
    GE = 372,                      /* GE  */
    LE = 373,                      /* LE  */
    LSH = 374,                     /* LSH  */
    RSH = 375,                     /* RSH  */
    EXP = 376,                     /* EXP  */
    UMIN = 377,                    /* UMIN  */
    INCR = 378,                    /* INCR  */
    DECR = 379                     /* DECR  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif
/* Token kinds.  */
#define YYEMPTY -2
#define YYEOF 0
#define YYerror 256
#define YYUNDEF 257
#define NR 258
#define STRING 259
#define NAME 260
#define IF 261
#define IF2 262
#define ELSE 263
#define ELIF 264
#define WHILE 265
#define FOR 266
#define FOREACH 267
#define IN 268
#define PRINT 269
#define ARG 270
#define SKIP 271
#define GOTO 272
#define BREAK 273
#define CONTINUE 274
#define STOP 275
#define NEXT_T 276
#define BEGIN 277
#define END 278
#define SIZE 279
#define RETRIEVE 280
#define FUNCTION 281
#define CALL 282
#define ROUND 283
#define BRACKET 284
#define CURLY 285
#define LEN 286
#define MARK 287
#define SEQ 288
#define LNR 289
#define RANGE 290
#define FNM 291
#define FCT 292
#define ITOSTR 293
#define ATOI 294
#define BOUND 295
#define MBND_D 296
#define MBND_R 297
#define NXT 298
#define PRV 299
#define JMP 300
#define UNSET 301
#define RETURN 302
#define RE_MATCH 303
#define FIRST_T 304
#define LAST_T 305
#define TXT 306
#define TYP 307
#define NEWTOK 308
#define SUBSTR 309
#define GSUB 310
#define INT 311
#define FLOAT 312
#define SPLIT 313
#define SET_RANGES 314
#define CPU 315
#define N_CORE 316
#define SUM 317
#define STRLEN 318
#define STRCMP 319
#define STRSTR 320
#define STRRSTR 321
#define A_UNIFY 322
#define LOCK 323
#define UNLOCK 324
#define ASSERT 325
#define TERSE 326
#define TRUE 327
#define FALSE 328
#define VERBOSE 329
#define FCTS 330
#define MARKS 331
#define SAVE 332
#define RESTORE 333
#define RESET 334
#define SRC_LN 335
#define SRC_NM 336
#define HASH 337
#define HASHARRAY 338
#define ADD_PATTERN 339
#define DEL_PATTERN 340
#define IS_PATTERN 341
#define CP_PSET 342
#define ADD_TOP 343
#define ADD_BOT 344
#define POP_TOP 345
#define POP_BOT 346
#define TOP 347
#define BOT 348
#define OBTAIN_EL 349
#define RELEASE_EL 350
#define UNLIST 351
#define LLENGTH 352
#define GLOBAL 353
#define LIST2SET 354
#define DISAMBIGUATE 355
#define WITH 356
#define OPEN 357
#define CLOSE 358
#define GETS 359
#define PUTS 360
#define UNLINK 361
#define EXEC 362
#define OR 363
#define AND 364
#define B_OR 365
#define B_AND 366
#define B_XOR 367
#define EQ 368
#define NE 369
#define GT 370
#define LT 371
#define GE 372
#define LE 373
#define LSH 374
#define RSH 375
#define EXP 376
#define UMIN 377
#define INCR 378
#define DECR 379

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef int YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE xxlval;


int xxparse (void);


#endif /* !YY_XX_COBRA_PROG_H_INCLUDED  */
