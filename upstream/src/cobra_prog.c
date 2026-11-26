/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison implementation for Yacc-like parsers in C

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

/* C LALR(1) parser skeleton written by Richard Stallman, by
   simplifying the original so-called "semantic" parser.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

/* All symbols defined below should begin with yy or YY, to avoid
   infringing on user name space.  This should be done even for local
   variables, as they might otherwise be expanded by user macros.
   There are some unavoidable exceptions within include files to
   define necessary library symbols; they are noted "INFRINGES ON
   USER NAME SPACE" below.  */

/* Identify Bison output, and Bison version.  */
#define YYBISON 30802

/* Bison version string.  */
#define YYBISON_VERSION "3.8.2"

/* Skeleton name.  */
#define YYSKELETON_NAME "yacc.c"

/* Pure parsers.  */
#define YYPURE 0

/* Push parsers.  */
#define YYPUSH 0

/* Pull parsers.  */
#define YYPULL 1


/* Substitute the variable and function names.  */
#define yyparse         xxparse
#define yylex           xxlex
#define yyerror         xxerror
#define yydebug         xxdebug
#define yynerrs         xxnerrs
#define yylval          xxlval
#define yychar          xxchar

/* First part of user prologue.  */
#line 7 "cobra_prog.y"

#include "cobra.h"
#include <regex.h>
#include <string.h>
#include <math.h>
#include "cobra_array.h"
#include "cobra_list.h"

// parser for inline programs

#define YYMAXDEPTH 32000
#define YYSTYPE	Lexptr
#define YYDEBUG 1
#define yyparse xxparse
#define NONE	-9
#define ISVAR	-7

typedef struct	Block	Block;
typedef struct	Cstack	Cstack;	// function call stack
typedef struct	Var_nm	Var_nm;	// variables: int, str, ptr
typedef struct	REX	REX;

struct Block {
	int	btyp;	// non-zero only for while-blocks
	Lextok *enter;
	Lextok *leave;
	Block  *nxt;
};

struct Cstack {
	const char *nm;
	Lextok	*formals;
	Lextok	*actuals;
	Lextok	*ra;	// return address
	Cstack	*nxt;
};

struct REX {
	regex_t *rexpr;
	char	*s;
	REX	*nxt;
};

struct Var_nm {
	Renum	rtyp;
	ulong	h2;		// name hash
	const char *nm;
		Prim	*pm;	// PTR
		char	*s;	// STR
		C_TYP	v;	// VAL
	int	cdepth;		// fct call depth where defined
	Var_nm	*nxt;
};

static char *nr_tbl[] = {
	"0", "1", "2", "3", "4",
	"5", "6", "7", "8", "9"
};

#ifndef MAX_STACK
  #define MAX_STACK	512	// recursive fct calls
#endif

static REX	*re_lst;
static REX	*re_free;

static Block	**block;
static Block	**b_free;	// freelist for block

static Cstack	**cstack;
static Cstack	**c_free;	// freelist for cstack

static Var_nm	**v_names;
static Var_nm	**v_free;	// freelist for v_names

static Function	*functions;
static Prim	none;
static Lextok	*p_tree;
static Lextok	*break_out;
static Lextok	*break_nm;
static Lextok	*in_fct_def;
static Lextok	**my_tree;	// thread local copies of p_tree
static Separate	*sep;		// thread local copies of globals
static Var_nm	*lab_lst;

static int	*has_lock;
static int	 nest;
static int	 p_lnr = 1;
static int	 p_seq = 1;
static int	 n_blocks;	// used during parsing
static int	 a_cnt;		// conservative cnt of nr of arrays
static int	 v_cnt;		// conservative cnt of nr of vars
static int	*t_stop;

static Block	*pop_context(int, int);
static Lextok	*mk_for(Lextok *, Lextok *, Lextok *, Lextok *);
static Lextok	*mk_foreach(Lextok *, Lextok *, Lextok *, Lextok *, Lextok *);
static Lextok	*new_lex(int, Lextok *, Lextok *);
static Var_nm	*mk_var(const char *, const int, const int);
static Var_nm	*check_var(const char *, const int);
static void	 set_break(void);

// to reduce the number of cache-misses in multicore mode
#ifndef NO_DUP
 #define DUP_TREES
#endif

static Lextok	*add_return(Lextok *);
#ifdef DEBUG
static void	dump_tree(Lextok *, int);
#endif

static char	*strrstr(const char *, const char *);
static int	yylex(void);
static void	add_fct(Lextok *);
static void	check_global(Lextok *);
static void	dump_graph(FILE *, Lextok *, char *);
static void	fixstr(Lextok *);
static void	handle_global(Lextok *);
static void	mk_fsm(Lextok *, const int);
static void	mk_lab(Lextok *, Lextok *);
static void	push_context(Lextok *, Lextok *, int, int);
static void	tok2txt(Lextok *, FILE *);
static void	yyerror(const char *);

int		*Cdepth; // shared with cobra_array.c

#line 206 "cobra_prog.c"

# ifndef YY_CAST
#  ifdef __cplusplus
#   define YY_CAST(Type, Val) static_cast<Type> (Val)
#   define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
#  else
#   define YY_CAST(Type, Val) ((Type) (Val))
#   define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
#  endif
# endif
# ifndef YY_NULLPTR
#  if defined __cplusplus
#   if 201103L <= __cplusplus
#    define YY_NULLPTR nullptr
#   else
#    define YY_NULLPTR 0
#   endif
#  else
#   define YY_NULLPTR ((void*)0)
#  endif
# endif

#include "cobra_prog.h"
/* Symbol kind.  */
enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,                      /* "end of file"  */
  YYSYMBOL_YYerror = 1,                    /* error  */
  YYSYMBOL_YYUNDEF = 2,                    /* "invalid token"  */
  YYSYMBOL_NR = 3,                         /* NR  */
  YYSYMBOL_STRING = 4,                     /* STRING  */
  YYSYMBOL_NAME = 5,                       /* NAME  */
  YYSYMBOL_IF = 6,                         /* IF  */
  YYSYMBOL_IF2 = 7,                        /* IF2  */
  YYSYMBOL_ELSE = 8,                       /* ELSE  */
  YYSYMBOL_ELIF = 9,                       /* ELIF  */
  YYSYMBOL_WHILE = 10,                     /* WHILE  */
  YYSYMBOL_FOR = 11,                       /* FOR  */
  YYSYMBOL_FOREACH = 12,                   /* FOREACH  */
  YYSYMBOL_IN = 13,                        /* IN  */
  YYSYMBOL_PRINT = 14,                     /* PRINT  */
  YYSYMBOL_ARG = 15,                       /* ARG  */
  YYSYMBOL_SKIP = 16,                      /* SKIP  */
  YYSYMBOL_GOTO = 17,                      /* GOTO  */
  YYSYMBOL_BREAK = 18,                     /* BREAK  */
  YYSYMBOL_CONTINUE = 19,                  /* CONTINUE  */
  YYSYMBOL_STOP = 20,                      /* STOP  */
  YYSYMBOL_NEXT_T = 21,                    /* NEXT_T  */
  YYSYMBOL_BEGIN = 22,                     /* BEGIN  */
  YYSYMBOL_END = 23,                       /* END  */
  YYSYMBOL_SIZE = 24,                      /* SIZE  */
  YYSYMBOL_RETRIEVE = 25,                  /* RETRIEVE  */
  YYSYMBOL_FUNCTION = 26,                  /* FUNCTION  */
  YYSYMBOL_CALL = 27,                      /* CALL  */
  YYSYMBOL_ROUND = 28,                     /* ROUND  */
  YYSYMBOL_BRACKET = 29,                   /* BRACKET  */
  YYSYMBOL_CURLY = 30,                     /* CURLY  */
  YYSYMBOL_LEN = 31,                       /* LEN  */
  YYSYMBOL_MARK = 32,                      /* MARK  */
  YYSYMBOL_SEQ = 33,                       /* SEQ  */
  YYSYMBOL_LNR = 34,                       /* LNR  */
  YYSYMBOL_RANGE = 35,                     /* RANGE  */
  YYSYMBOL_FNM = 36,                       /* FNM  */
  YYSYMBOL_FCT = 37,                       /* FCT  */
  YYSYMBOL_ITOSTR = 38,                    /* ITOSTR  */
  YYSYMBOL_ATOI = 39,                      /* ATOI  */
  YYSYMBOL_BOUND = 40,                     /* BOUND  */
  YYSYMBOL_MBND_D = 41,                    /* MBND_D  */
  YYSYMBOL_MBND_R = 42,                    /* MBND_R  */
  YYSYMBOL_NXT = 43,                       /* NXT  */
  YYSYMBOL_PRV = 44,                       /* PRV  */
  YYSYMBOL_JMP = 45,                       /* JMP  */
  YYSYMBOL_UNSET = 46,                     /* UNSET  */
  YYSYMBOL_RETURN = 47,                    /* RETURN  */
  YYSYMBOL_RE_MATCH = 48,                  /* RE_MATCH  */
  YYSYMBOL_FIRST_T = 49,                   /* FIRST_T  */
  YYSYMBOL_LAST_T = 50,                    /* LAST_T  */
  YYSYMBOL_TXT = 51,                       /* TXT  */
  YYSYMBOL_TYP = 52,                       /* TYP  */
  YYSYMBOL_NEWTOK = 53,                    /* NEWTOK  */
  YYSYMBOL_SUBSTR = 54,                    /* SUBSTR  */
  YYSYMBOL_GSUB = 55,                      /* GSUB  */
  YYSYMBOL_INT = 56,                       /* INT  */
  YYSYMBOL_FLOAT = 57,                     /* FLOAT  */
  YYSYMBOL_SPLIT = 58,                     /* SPLIT  */
  YYSYMBOL_SET_RANGES = 59,                /* SET_RANGES  */
  YYSYMBOL_CPU = 60,                       /* CPU  */
  YYSYMBOL_N_CORE = 61,                    /* N_CORE  */
  YYSYMBOL_SUM = 62,                       /* SUM  */
  YYSYMBOL_STRLEN = 63,                    /* STRLEN  */
  YYSYMBOL_STRCMP = 64,                    /* STRCMP  */
  YYSYMBOL_STRSTR = 65,                    /* STRSTR  */
  YYSYMBOL_STRRSTR = 66,                   /* STRRSTR  */
  YYSYMBOL_A_UNIFY = 67,                   /* A_UNIFY  */
  YYSYMBOL_LOCK = 68,                      /* LOCK  */
  YYSYMBOL_UNLOCK = 69,                    /* UNLOCK  */
  YYSYMBOL_ASSERT = 70,                    /* ASSERT  */
  YYSYMBOL_TERSE = 71,                     /* TERSE  */
  YYSYMBOL_TRUE = 72,                      /* TRUE  */
  YYSYMBOL_FALSE = 73,                     /* FALSE  */
  YYSYMBOL_VERBOSE = 74,                   /* VERBOSE  */
  YYSYMBOL_FCTS = 75,                      /* FCTS  */
  YYSYMBOL_MARKS = 76,                     /* MARKS  */
  YYSYMBOL_SAVE = 77,                      /* SAVE  */
  YYSYMBOL_RESTORE = 78,                   /* RESTORE  */
  YYSYMBOL_RESET = 79,                     /* RESET  */
  YYSYMBOL_SRC_LN = 80,                    /* SRC_LN  */
  YYSYMBOL_SRC_NM = 81,                    /* SRC_NM  */
  YYSYMBOL_HASH = 82,                      /* HASH  */
  YYSYMBOL_HASHARRAY = 83,                 /* HASHARRAY  */
  YYSYMBOL_ADD_PATTERN = 84,               /* ADD_PATTERN  */
  YYSYMBOL_DEL_PATTERN = 85,               /* DEL_PATTERN  */
  YYSYMBOL_IS_PATTERN = 86,                /* IS_PATTERN  */
  YYSYMBOL_CP_PSET = 87,                   /* CP_PSET  */
  YYSYMBOL_ADD_TOP = 88,                   /* ADD_TOP  */
  YYSYMBOL_ADD_BOT = 89,                   /* ADD_BOT  */
  YYSYMBOL_POP_TOP = 90,                   /* POP_TOP  */
  YYSYMBOL_POP_BOT = 91,                   /* POP_BOT  */
  YYSYMBOL_TOP = 92,                       /* TOP  */
  YYSYMBOL_BOT = 93,                       /* BOT  */
  YYSYMBOL_OBTAIN_EL = 94,                 /* OBTAIN_EL  */
  YYSYMBOL_RELEASE_EL = 95,                /* RELEASE_EL  */
  YYSYMBOL_UNLIST = 96,                    /* UNLIST  */
  YYSYMBOL_LLENGTH = 97,                   /* LLENGTH  */
  YYSYMBOL_GLOBAL = 98,                    /* GLOBAL  */
  YYSYMBOL_LIST2SET = 99,                  /* LIST2SET  */
  YYSYMBOL_DISAMBIGUATE = 100,             /* DISAMBIGUATE  */
  YYSYMBOL_WITH = 101,                     /* WITH  */
  YYSYMBOL_OPEN = 102,                     /* OPEN  */
  YYSYMBOL_CLOSE = 103,                    /* CLOSE  */
  YYSYMBOL_GETS = 104,                     /* GETS  */
  YYSYMBOL_PUTS = 105,                     /* PUTS  */
  YYSYMBOL_UNLINK = 106,                   /* UNLINK  */
  YYSYMBOL_EXEC = 107,                     /* EXEC  */
  YYSYMBOL_108_ = 108,                     /* '='  */
  YYSYMBOL_OR = 109,                       /* OR  */
  YYSYMBOL_AND = 110,                      /* AND  */
  YYSYMBOL_B_OR = 111,                     /* B_OR  */
  YYSYMBOL_B_AND = 112,                    /* B_AND  */
  YYSYMBOL_B_XOR = 113,                    /* B_XOR  */
  YYSYMBOL_EQ = 114,                       /* EQ  */
  YYSYMBOL_NE = 115,                       /* NE  */
  YYSYMBOL_GT = 116,                       /* GT  */
  YYSYMBOL_LT = 117,                       /* LT  */
  YYSYMBOL_GE = 118,                       /* GE  */
  YYSYMBOL_LE = 119,                       /* LE  */
  YYSYMBOL_LSH = 120,                      /* LSH  */
  YYSYMBOL_RSH = 121,                      /* RSH  */
  YYSYMBOL_EXP = 122,                      /* EXP  */
  YYSYMBOL_123_ = 123,                     /* '+'  */
  YYSYMBOL_124_ = 124,                     /* '-'  */
  YYSYMBOL_125_ = 125,                     /* '*'  */
  YYSYMBOL_126_ = 126,                     /* '/'  */
  YYSYMBOL_127_ = 127,                     /* '%'  */
  YYSYMBOL_128_ = 128,                     /* '~'  */
  YYSYMBOL_129_ = 129,                     /* '!'  */
  YYSYMBOL_130_ = 130,                     /* '^'  */
  YYSYMBOL_UMIN = 131,                     /* UMIN  */
  YYSYMBOL_132_ = 132,                     /* '@'  */
  YYSYMBOL_INCR = 133,                     /* INCR  */
  YYSYMBOL_DECR = 134,                     /* DECR  */
  YYSYMBOL_135_ = 135,                     /* '.'  */
  YYSYMBOL_136_ = 136,                     /* '{'  */
  YYSYMBOL_137_ = 137,                     /* '}'  */
  YYSYMBOL_138_ = 138,                     /* '('  */
  YYSYMBOL_139_ = 139,                     /* ')'  */
  YYSYMBOL_140_ = 140,                     /* ':'  */
  YYSYMBOL_141_ = 141,                     /* ';'  */
  YYSYMBOL_142_ = 142,                     /* ','  */
  YYSYMBOL_143_ = 143,                     /* '['  */
  YYSYMBOL_144_ = 144,                     /* ']'  */
  YYSYMBOL_145_ = 145,                     /* '#'  */
  YYSYMBOL_YYACCEPT = 146,                 /* $accept  */
  YYSYMBOL_all = 147,                      /* all  */
  YYSYMBOL_c_prog = 148,                   /* c_prog  */
  YYSYMBOL_prog = 149,                     /* prog  */
  YYSYMBOL_cmpnd_stmnt = 150,              /* cmpnd_stmnt  */
  YYSYMBOL_stmnt = 151,                    /* stmnt  */
  YYSYMBOL_152_1 = 152,                    /* $@1  */
  YYSYMBOL_opt_type = 153,                 /* opt_type  */
  YYSYMBOL_b_stmnt = 154,                  /* b_stmnt  */
  YYSYMBOL_src_ln = 155,                   /* src_ln  */
  YYSYMBOL_t_ref = 156,                    /* t_ref  */
  YYSYMBOL_params = 157,                   /* params  */
  YYSYMBOL_actuals = 158,                  /* actuals  */
  YYSYMBOL_glob_nm = 159,                  /* glob_nm  */
  YYSYMBOL_glob_list = 160,                /* glob_list  */
  YYSYMBOL_par_list = 161,                 /* par_list  */
  YYSYMBOL_optelse = 162,                  /* optelse  */
  YYSYMBOL_args = 163,                     /* args  */
  YYSYMBOL_b_name = 164,                   /* b_name  */
  YYSYMBOL_expr = 165,                     /* expr  */
  YYSYMBOL_n_or_s = 166,                   /* n_or_s  */
  YYSYMBOL_optcond = 167,                  /* optcond  */
  YYSYMBOL_s_ref = 168,                    /* s_ref  */
  YYSYMBOL_p_ref = 169,                    /* p_ref  */
  YYSYMBOL_p_lhs = 170,                    /* p_lhs  */
  YYSYMBOL_opt_dot = 171,                  /* opt_dot  */
  YYSYMBOL_e_list = 172,                   /* e_list  */
  YYSYMBOL_fld = 173                       /* fld  */
};
typedef enum yysymbol_kind_t yysymbol_kind_t;




#ifdef short
# undef short
#endif

/* On compilers that do not define __PTRDIFF_MAX__ etc., make sure
   <limits.h> and (if available) <stdint.h> are included
   so that the code can choose integer types of a good width.  */

#ifndef __PTRDIFF_MAX__
# include <limits.h> /* INFRINGES ON USER NAME SPACE */
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stdint.h> /* INFRINGES ON USER NAME SPACE */
#  define YY_STDINT_H
# endif
#endif

/* Narrow types that promote to a signed type and that can represent a
   signed or unsigned integer of at least N bits.  In tables they can
   save space and decrease cache pressure.  Promoting to a signed type
   helps avoid bugs in integer arithmetic.  */

#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif

#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif

/* Work around bug in HP-UX 11.23, which defines these macros
   incorrectly for preprocessor constants.  This workaround can likely
   be removed in 2023, as HPE has promised support for HP-UX 11.23
   (aka HP-UX 11i v2) only through the end of 2022; see Table 2 of
   <https://h20195.www2.hpe.com/V2/getpdf.aspx/4AA4-7673ENW.pdf>.  */
#ifdef __hpux
# undef UINT_LEAST8_MAX
# undef UINT_LEAST16_MAX
# define UINT_LEAST8_MAX 255
# define UINT_LEAST16_MAX 65535
#endif

#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif

#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif

#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
#  define YYPTRDIFF_T __PTRDIFF_TYPE__
#  define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
#  ifndef ptrdiff_t
#   include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  endif
#  define YYPTRDIFF_T ptrdiff_t
#  define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
#  define YYPTRDIFF_T long
#  define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif

#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
#  define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
#  define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  define YYSIZE_T size_t
# else
#  define YYSIZE_T unsigned
# endif
#endif

#define YYSIZE_MAXIMUM                                  \
  YY_CAST (YYPTRDIFF_T,                                 \
           (YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1)  \
            ? YYPTRDIFF_MAXIMUM                         \
            : YY_CAST (YYSIZE_T, -1)))

#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))


/* Stored state numbers (used for stacks). */
typedef yytype_int16 yy_state_t;

/* State numbers in computations.  */
typedef int yy_state_fast_t;

#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> /* INFRINGES ON USER NAME SPACE */
#   define YY_(Msgid) dgettext ("bison-runtime", Msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(Msgid) Msgid
# endif
#endif


#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
#  define YY_ATTRIBUTE_PURE
# endif
#endif

#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
#  define YY_ATTRIBUTE_UNUSED
# endif
#endif

/* Suppress unused-variable warnings by "using" E.  */
#if ! defined lint || defined __GNUC__
# define YY_USE(E) ((void) (E))
#else
# define YY_USE(E) /* empty */
#endif

/* Suppress an incorrect diagnostic about yylval being uninitialized.  */
#if defined __GNUC__ && ! defined __ICC && 406 <= __GNUC__ * 100 + __GNUC_MINOR__
# if __GNUC__ * 100 + __GNUC_MINOR__ < 407
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")
# else
#  define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                           \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")              \
    _Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# endif
# define YY_IGNORE_MAYBE_UNINITIALIZED_END      \
    _Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value) /* Nothing. */
#endif

#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN                          \
    _Pragma ("GCC diagnostic push")                            \
    _Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END            \
    _Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif


#define YY_ASSERT(E) ((void) (0 && (E)))

#if !defined yyoverflow

/* The parser invokes alloca or malloc; define the necessary symbols.  */

# ifdef YYSTACK_USE_ALLOCA
#  if YYSTACK_USE_ALLOCA
#   ifdef __GNUC__
#    define YYSTACK_ALLOC __builtin_alloca
#   elif defined __BUILTIN_VA_ARG_INCR
#    include <alloca.h> /* INFRINGES ON USER NAME SPACE */
#   elif defined _AIX
#    define YYSTACK_ALLOC __alloca
#   elif defined _MSC_VER
#    include <malloc.h> /* INFRINGES ON USER NAME SPACE */
#    define alloca _alloca
#   else
#    define YYSTACK_ALLOC alloca
#    if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
#     include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
      /* Use EXIT_SUCCESS as a witness for stdlib.h.  */
#     ifndef EXIT_SUCCESS
#      define EXIT_SUCCESS 0
#     endif
#    endif
#   endif
#  endif
# endif

# ifdef YYSTACK_ALLOC
   /* Pacify GCC's 'empty if-body' warning.  */
#  define YYSTACK_FREE(Ptr) do { /* empty */; } while (0)
#  ifndef YYSTACK_ALLOC_MAXIMUM
    /* The OS might guarantee only one guard page at the bottom of the stack,
       and a page size can be as small as 4096 bytes.  So we cannot safely
       invoke alloca (N) if N exceeds 4096.  Use a slightly smaller number
       to allow for a few compiler-allocated temporary stack slots.  */
#   define YYSTACK_ALLOC_MAXIMUM 4032 /* reasonable circa 2006 */
#  endif
# else
#  define YYSTACK_ALLOC YYMALLOC
#  define YYSTACK_FREE YYFREE
#  ifndef YYSTACK_ALLOC_MAXIMUM
#   define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
#  endif
#  if (defined __cplusplus && ! defined EXIT_SUCCESS \
       && ! ((defined YYMALLOC || defined malloc) \
             && (defined YYFREE || defined free)))
#   include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
#   ifndef EXIT_SUCCESS
#    define EXIT_SUCCESS 0
#   endif
#  endif
#  ifndef YYMALLOC
#   define YYMALLOC malloc
#   if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
#  ifndef YYFREE
#   define YYFREE free
#   if ! defined free && ! defined EXIT_SUCCESS
void free (void *); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
# endif
#endif /* !defined yyoverflow */

#if (! defined yyoverflow \
     && (! defined __cplusplus \
         || (defined YYSTYPE_IS_TRIVIAL && YYSTYPE_IS_TRIVIAL)))

/* A type that is properly aligned for any stack member.  */
union yyalloc
{
  yy_state_t yyss_alloc;
  YYSTYPE yyvs_alloc;
};

/* The size of the maximum gap between one aligned stack and the next.  */
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)

/* The size of an array large to enough to hold all stacks, each with
   N elements.  */
# define YYSTACK_BYTES(N) \
     ((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE)) \
      + YYSTACK_GAP_MAXIMUM)

# define YYCOPY_NEEDED 1

/* Relocate STACK from its old location to the new one.  The
   local variables YYSIZE and YYSTACKSIZE give the old and new number of
   elements in the stack, and YYPTR gives the new location of the
   stack.  Advance YYPTR to a properly aligned location for the next
   stack.  */
# define YYSTACK_RELOCATE(Stack_alloc, Stack)                           \
    do                                                                  \
      {                                                                 \
        YYPTRDIFF_T yynewbytes;                                         \
        YYCOPY (&yyptr->Stack_alloc, Stack, yysize);                    \
        Stack = &yyptr->Stack_alloc;                                    \
        yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
        yyptr += yynewbytes / YYSIZEOF (*yyptr);                        \
      }                                                                 \
    while (0)

#endif

#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
/* Copy COUNT objects from SRC to DST.  The source and destination do
   not overlap.  */
# ifndef YYCOPY
#  if defined __GNUC__ && 1 < __GNUC__
#   define YYCOPY(Dst, Src, Count) \
      __builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
#  else
#   define YYCOPY(Dst, Src, Count)              \
      do                                        \
        {                                       \
          YYPTRDIFF_T yyi;                      \
          for (yyi = 0; yyi < (Count); yyi++)   \
            (Dst)[yyi] = (Src)[yyi];            \
        }                                       \
      while (0)
#  endif
# endif
#endif /* !YYCOPY_NEEDED */

/* YYFINAL -- State number of the termination state.  */
#define YYFINAL  52
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   2021

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  146
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  28
/* YYNRULES -- Number of rules.  */
#define YYNRULES  187
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  465

/* YYMAXUTOK -- Last valid token kind.  */
#define YYMAXUTOK   379


/* YYTRANSLATE(TOKEN-NUM) -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, with out-of-bounds checking.  */
#define YYTRANSLATE(YYX)                                \
  (0 <= (YYX) && (YYX) <= YYMAXUTOK                     \
   ? YY_CAST (yysymbol_kind_t, yytranslate[YYX])        \
   : YYSYMBOL_YYUNDEF)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex.  */
static const yytype_uint8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,   129,     2,   145,     2,   127,     2,     2,
     138,   139,   125,   123,   142,   124,   135,   126,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,   140,   141,
       2,   108,     2,     2,   132,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,   143,     2,   144,   130,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,   136,     2,   137,   128,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,    21,    22,    23,    24,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35,    36,    37,    38,    39,    40,    41,    42,    43,    44,
      45,    46,    47,    48,    49,    50,    51,    52,    53,    54,
      55,    56,    57,    58,    59,    60,    61,    62,    63,    64,
      65,    66,    67,    68,    69,    70,    71,    72,    73,    74,
      75,    76,    77,    78,    79,    80,    81,    82,    83,    84,
      85,    86,    87,    88,    89,    90,    91,    92,    93,    94,
      95,    96,    97,    98,    99,   100,   101,   102,   103,   104,
     105,   106,   107,   109,   110,   111,   112,   113,   114,   115,
     116,   117,   118,   119,   120,   121,   122,   131,   133,   134
};

#if YYDEBUG
/* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,   167,   167,   169,   171,   172,   180,   185,   191,   192,
     198,   202,   202,   220,   221,   223,   224,   226,   227,   228,
     229,   234,   235,   236,   237,   242,   243,   244,   245,   246,
     247,   248,   249,   250,   251,   252,   253,   254,   255,   256,
     257,   259,   264,   270,   271,   272,   273,   274,   275,   277,
     278,   279,   280,   281,   283,   284,   285,   286,   287,   288,
     290,   291,   293,   294,   295,   296,   297,   299,   300,   302,
     303,   306,   307,   309,   310,   313,   314,   317,   318,   319,
     322,   323,   326,   327,   330,   331,   332,   333,   334,   335,
     336,   337,   338,   339,   340,   341,   342,   343,   344,   345,
     346,   347,   348,   349,   350,   351,   352,   353,   354,   355,
     356,   357,   358,   359,   365,   367,   368,   369,   370,   371,
     372,   373,   374,   375,   376,   377,   378,   379,   380,   381,
     382,   383,   384,   385,   386,   387,   388,   389,   390,   391,
     392,   393,   394,   395,   396,   397,   398,   399,   400,   401,
     402,   403,   405,   406,   408,   409,   410,   412,   413,   415,
     416,   417,   418,   420,   429,   430,   442,   443,   455,   456,
     458,   459,   460,   461,   462,   463,   464,   465,   466,   467,
     468,   469,   470,   471,   472,   473,   474,   475
};
#endif

/** Accessing symbol of state STATE.  */
#define YY_ACCESSING_SYMBOL(State) YY_CAST (yysymbol_kind_t, yystos[State])

#if YYDEBUG || 0
/* The user-facing name of the symbol whose (internal) number is
   YYSYMBOL.  No bounds checking.  */
static const char *yysymbol_name (yysymbol_kind_t yysymbol) YY_ATTRIBUTE_UNUSED;

/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "\"end of file\"", "error", "\"invalid token\"", "NR", "STRING", "NAME",
  "IF", "IF2", "ELSE", "ELIF", "WHILE", "FOR", "FOREACH", "IN", "PRINT",
  "ARG", "SKIP", "GOTO", "BREAK", "CONTINUE", "STOP", "NEXT_T", "BEGIN",
  "END", "SIZE", "RETRIEVE", "FUNCTION", "CALL", "ROUND", "BRACKET",
  "CURLY", "LEN", "MARK", "SEQ", "LNR", "RANGE", "FNM", "FCT", "ITOSTR",
  "ATOI", "BOUND", "MBND_D", "MBND_R", "NXT", "PRV", "JMP", "UNSET",
  "RETURN", "RE_MATCH", "FIRST_T", "LAST_T", "TXT", "TYP", "NEWTOK",
  "SUBSTR", "GSUB", "INT", "FLOAT", "SPLIT", "SET_RANGES", "CPU", "N_CORE",
  "SUM", "STRLEN", "STRCMP", "STRSTR", "STRRSTR", "A_UNIFY", "LOCK",
  "UNLOCK", "ASSERT", "TERSE", "TRUE", "FALSE", "VERBOSE", "FCTS", "MARKS",
  "SAVE", "RESTORE", "RESET", "SRC_LN", "SRC_NM", "HASH", "HASHARRAY",
  "ADD_PATTERN", "DEL_PATTERN", "IS_PATTERN", "CP_PSET", "ADD_TOP",
  "ADD_BOT", "POP_TOP", "POP_BOT", "TOP", "BOT", "OBTAIN_EL", "RELEASE_EL",
  "UNLIST", "LLENGTH", "GLOBAL", "LIST2SET", "DISAMBIGUATE", "WITH",
  "OPEN", "CLOSE", "GETS", "PUTS", "UNLINK", "EXEC", "'='", "OR", "AND",
  "B_OR", "B_AND", "B_XOR", "EQ", "NE", "GT", "LT", "GE", "LE", "LSH",
  "RSH", "EXP", "'+'", "'-'", "'*'", "'/'", "'%'", "'~'", "'!'", "'^'",
  "UMIN", "'@'", "INCR", "DECR", "'.'", "'{'", "'}'", "'('", "')'", "':'",
  "';'", "','", "'['", "']'", "'#'", "$accept", "all", "c_prog", "prog",
  "cmpnd_stmnt", "stmnt", "$@1", "opt_type", "b_stmnt", "src_ln", "t_ref",
  "params", "actuals", "glob_nm", "glob_list", "par_list", "optelse",
  "args", "b_name", "expr", "n_or_s", "optcond", "s_ref", "p_ref", "p_lhs",
  "opt_dot", "e_list", "fld", YY_NULLPTR
};

static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
  return yytname[yysymbol];
}
#endif

#define YYPACT_NINF (-328)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-1)

#define yytable_value_is_error(Yyn) \
  0

/* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
   STATE-NUM.  */
static const yytype_int16 yypact[] =
{
    -115,   830,    54,  -328,   -28,   -73,   -52,   -33,    90,   737,
     101,  -328,  -328,  -328,  -328,   104,   113,   737,   -18,   -17,
     -15,   -14,   -10,    -7,    -5,    -3,     7,  -328,  -328,    12,
      13,    15,    16,    18,    19,    21,    22,   124,    23,   134,
     135,   144,   737,   737,   460,    25,  -328,   830,    26,    28,
      29,   -88,  -328,   737,   830,   737,   737,   737,   147,  -328,
      30,  -328,  -328,   -94,  -328,  -328,    31,    32,    33,    34,
      43,  -328,  -328,    53,    57,    58,    59,    62,  -328,  -328,
      63,    64,    65,    66,    67,  -328,  -328,  -328,  -328,    88,
      89,    96,   111,   112,   114,   115,   117,   118,   119,   737,
     737,   737,   737,   737,    14,   737,   158,   737,  -104,  1853,
      40,  -328,  -328,   120,    85,  1853,   737,   385,   127,   142,
     737,   143,   737,   737,   154,   503,   503,   254,   287,   291,
     292,   737,   297,   174,  -328,   176,   737,  -328,   315,   737,
    1853,  1853,  -328,  -328,  -328,  -328,  -328,  -328,  -328,  -328,
    -328,  -328,  -328,  -328,  -328,  -328,  -328,  -328,  -328,  -328,
      29,  -328,  -328,  -328,   737,   460,  -328,   620,  -328,  -328,
     182,  1853,   180,  -328,  -112,   -42,  1177,   310,   320,   737,
     322,   323,   737,   737,     1,   737,   737,   737,   737,   737,
      11,   737,   737,   737,   737,   737,   737,   737,   503,   503,
     327,   330,   197,   332,   333,   121,  -328,  -328,  -328,  -328,
    -328,  -328,  1203,  -328,  1853,   737,   737,   737,   737,   737,
     737,   737,   737,   737,   737,   737,   737,   737,   737,   737,
     737,   737,   737,   737,   737,   460,   334,   737,   153,  -116,
    -328,  1229,  -328,  -328,  1255,  -328,   189,   256,  -328,  -328,
    1853,   198,   199,   201,   202,   206,   207,  1281,   208,   204,
     124,   829,  -328,   737,  -328,   858,    29,   211,  1853,  -328,
     737,  -328,  -115,  -115,   345,   338,   214,   215,   213,  1307,
    1333,   220,   217,   219,   887,   916,  1359,  1385,   945,   223,
    1411,   974,  1003,  1032,  1437,  1463,  1061,   224,   245,   246,
     248,  -328,   252,   253,  -328,  -328,  -328,  -328,  -328,  1874,
    1891,   492,   492,   607,   607,   164,   164,   164,   164,   -87,
     -87,   -66,    17,    17,   263,   263,   263,   263,  -328,  -328,
     -89,  -328,   -55,   737,  -328,   737,  -328,  -328,   737,   737,
       2,     2,   737,   737,  -328,  -328,  -328,  -328,  -328,  -328,
     390,   737,  -328,   257,  1853,   387,  -328,   258,   394,  -328,
    -328,   737,  -328,  -328,  -328,   737,   737,   737,  -328,  -328,
      37,  -328,  -328,   737,   396,   397,  -328,  -328,   737,  -328,
     301,  -328,  -328,  -328,  -328,  -328,   398,  -328,  1489,  1515,
    1541,  1567,   269,   460,   264,  -328,   270,  1593,  1619,   266,
    1090,  -328,     5,  -328,  -115,   272,  1645,  1671,  1119,  1148,
     271,   275,  1697,   276,   277,  1723,     0,  -328,  -115,  -328,
    -328,  -328,  -328,  -328,   460,  -328,     2,     2,  -328,  -328,
    -328,   737,  -328,  -328,  -328,  -115,  -328,  -328,   737,   737,
     412,  -328,  -328,  -328,  -328,  -328,  -328,   737,  -328,  -328,
     279,   280,  1749,  -328,  1775,  1801,   281,  1827,  -328,  -328,
    -328,  -328,  -328,  -328,  -328
};

/* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
   Performed when YYTABLE does not specify something else to do.  Zero
   means the default is an error.  */
static const yytype_uint8 yydefact[] =
{
       0,     0,     0,     2,    82,     0,     0,     0,    15,     0,
       0,    56,    57,    59,    58,     0,     0,    55,     0,     0,
       0,     0,     0,     0,     0,     0,     0,    60,    61,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   164,     0,     8,     4,     0,     0,
     166,     0,     1,    69,     0,     0,     0,     0,     0,    16,
       0,   149,   108,    82,   159,   160,     0,     0,     0,     0,
       0,   161,   162,     0,     0,     0,     0,     0,   145,   148,
       0,     0,     0,     0,     0,   146,   150,   151,   147,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,    23,   166,    80,
     143,   144,    22,     0,    25,    54,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,    71,    73,    21,     0,    51,     0,     0,
      52,    53,   184,   173,   174,   178,   180,   185,   179,   183,
     176,   175,   170,   171,   172,   181,   182,   177,   186,   187,
     166,     3,     5,    14,     0,     0,   163,     0,    34,    35,
       0,   168,    70,    13,     0,     0,     0,     0,     0,    69,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,   105,   106,   104,   107,
     138,   139,     0,   140,    81,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,    67,     0,     0,    82,
      40,     0,    31,    32,     0,    27,     0,     0,    28,   158,
     157,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,    50,    49,   165,     0,   166,     0,    17,    33,
       0,    83,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,    82,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   126,     0,     0,   153,   152,   114,    84,   141,    91,
      92,    98,    99,    89,    90,    85,    87,    86,    88,   102,
     103,   100,    93,    94,    95,    96,    97,   101,   142,    75,
       0,    68,     0,     0,    38,     0,    39,    19,     0,     0,
       0,     0,     0,     0,    44,    45,    43,    46,    72,    74,
       0,     0,   167,     0,   169,    77,     7,     0,     0,   137,
     129,     0,   134,   135,   133,     0,     0,     0,   121,   122,
       0,   130,   128,     0,     0,     0,   127,   110,     0,   112,
     154,   124,   125,   123,   136,    11,     0,    24,     0,     0,
       0,     0,    64,    66,     0,    62,     0,     0,     0,     0,
       0,    18,     0,     6,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,   109,     0,    76,
      36,    37,    29,    30,     0,    65,     0,     0,    47,    48,
      26,     0,    78,    79,     9,     0,   131,   132,     0,     0,
       0,   115,   119,   118,   120,   111,   156,     0,    12,    63,
       0,     0,     0,    10,     0,     0,     0,     0,    41,    42,
      20,   113,   117,   116,   155
};

/* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -328,  -328,  -270,   374,    24,   371,  -328,  -328,  -328,  -328,
    -327,  -328,   249,   167,  -328,  -328,  -328,   293,     8,    -9,
    -328,  -328,   -97,  -323,     9,  -147,   -43,  -164
};

/* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
       0,     2,     3,    45,    46,    47,   418,    60,    48,    49,
     394,   330,   170,   134,   135,   331,   403,   107,   108,   171,
     306,   417,   251,   110,   111,   166,   172,   160
};

/* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
   positive, shift that token.  If negative, reduce the rule whose
   number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
     109,   266,   355,   356,   446,   281,   282,   392,   115,    50,
      51,     5,   174,   264,   396,     6,   282,   395,   395,   210,
     167,     1,   179,   334,    64,    65,   335,    55,   215,   252,
     270,   165,   271,   140,   141,   228,   229,   230,   231,   232,
     233,   410,   411,   234,   179,   168,   169,   175,   176,    55,
     385,    71,    72,   386,    52,    50,    51,   229,   230,   231,
     232,   233,    50,    51,   234,    56,   211,   216,   217,   218,
     219,   328,   220,   221,   222,   223,   224,   225,   226,   227,
     228,   229,   230,   231,   232,   233,    57,   270,   234,   387,
     205,   206,   207,   208,   209,    59,   212,   272,   214,   450,
     451,   297,   298,   395,   395,    58,   112,   238,   241,   113,
      53,   244,    54,   246,   247,    55,   250,   250,   114,   352,
     116,   117,   257,   118,   119,   304,   305,   261,   120,   133,
     109,   121,   432,   122,   434,   123,    44,   393,   447,   137,
     138,     1,   231,   232,   233,   124,    44,   234,   448,   139,
     125,   126,   177,   127,   128,   265,   129,   130,   268,   131,
     132,   136,   161,   213,   165,   453,   164,   163,   178,   180,
     181,   182,   183,   279,   280,   235,   284,   285,   286,   287,
     288,   184,   290,   291,   292,   293,   294,   295,   296,   250,
     250,   185,    50,   283,   332,   186,   187,   188,    50,   289,
     189,   190,   191,   192,   193,   194,   308,   309,   310,   311,
     312,   313,   314,   315,   316,   317,   318,   319,   320,   321,
     322,   323,   324,   325,   326,   327,   195,   196,   237,   425,
     216,   217,   218,   219,   197,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,   198,
     199,   234,   200,   201,   214,   202,   203,   204,   236,   253,
     449,   354,   216,   217,   218,   219,   242,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,   243,   245,   234,   226,   227,   228,   229,   230,   231,
     232,   233,   254,   248,   234,   333,   255,   256,   216,   217,
     218,   219,   258,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,   259,   260,   234,
     262,   269,   270,   274,   388,   275,   389,   277,   278,   390,
     391,   338,   299,   397,   398,   300,   301,   302,   303,   329,
     340,   341,   400,   342,   343,   344,   345,   347,   348,   353,
     357,   358,   406,   359,   360,   361,   407,   408,   409,   364,
      55,   365,   371,   379,   412,   216,   217,   218,   219,   415,
     220,   221,   222,   223,   224,   225,   226,   227,   228,   229,
     230,   231,   232,   233,   380,   381,   234,   382,    61,    62,
     239,   383,   384,   234,   399,   402,   401,   404,   339,   405,
     413,   414,   416,   419,   424,   430,   426,    64,    65,    66,
      67,   435,   427,   440,   441,   443,   444,   456,   458,   459,
     463,   162,   452,    68,    69,   173,   433,   349,   276,   454,
     455,     0,   263,    70,    71,    72,     0,     0,   457,    73,
      74,    75,    76,    77,     0,    78,    79,    80,    81,    82,
      83,    84,     0,     0,     0,     0,    85,    86,    87,    88,
       0,    89,     0,     0,     0,     0,     0,    90,    91,     0,
       0,    92,    93,     0,     0,     0,     0,    94,    95,    96,
       0,     0,    97,     0,     0,    98,     0,    99,   142,   143,
     144,   145,   146,   147,   148,   149,   150,   151,     0,     0,
     152,   153,   154,   155,   156,   157,    61,    62,    63,   100,
       0,   158,   159,   101,   102,   103,     0,   104,     0,     0,
      44,     0,     0,   105,   240,    64,    65,    66,    67,     0,
     106,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,    68,    69,     0,     0,     0,     0,     0,     0,     0,
       0,    70,    71,    72,     0,     0,     0,    73,    74,    75,
      76,    77,     0,    78,    79,    80,    81,    82,    83,    84,
       0,     0,     0,     0,    85,    86,    87,    88,     0,    89,
       0,     0,     0,     0,     0,    90,    91,     0,     0,    92,
      93,     0,     0,     0,     0,    94,    95,    96,     0,     0,
      97,     0,     0,    98,     0,    99,   220,   221,   222,   223,
     224,   225,   226,   227,   228,   229,   230,   231,   232,   233,
       0,     0,   234,    61,    62,    63,     0,   100,   249,     0,
       0,   101,   102,   103,     0,   104,     0,     0,    44,     0,
       0,   105,    64,    65,    66,    67,     0,     0,   106,     0,
       0,     0,     0,     0,     0,     0,     0,     0,    68,    69,
       0,     0,     0,     0,     0,     0,     0,     0,    70,    71,
      72,     0,     0,   267,    73,    74,    75,    76,    77,     0,
      78,    79,    80,    81,    82,    83,    84,     0,     0,     0,
       0,    85,    86,    87,    88,     0,    89,     0,     0,     0,
       0,     0,    90,    91,     0,     0,    92,    93,     0,     0,
       0,     0,    94,    95,    96,     0,     0,    97,     0,     0,
      98,     0,    99,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
      61,    62,    63,     0,   100,     0,     0,     0,   101,   102,
     103,     0,   104,     0,     0,    44,     0,     0,   105,    64,
      65,    66,    67,     0,     0,   106,     0,     0,     0,     0,
       0,     0,     0,     0,     0,    68,    69,     0,     0,     0,
       0,     0,     0,     0,     0,    70,    71,    72,     0,     0,
       0,    73,    74,    75,    76,    77,     0,    78,    79,    80,
      81,    82,    83,    84,     0,     0,     0,     0,    85,    86,
      87,    88,     0,    89,     0,     0,     0,     0,     0,    90,
      91,     0,     0,    92,    93,     0,     0,     0,     0,    94,
      95,    96,     0,     0,    97,     4,     5,    98,     0,    99,
       6,     7,     8,     0,     9,     0,     0,    10,    11,    12,
      13,    14,     0,     0,     0,     0,    15,     0,     0,     0,
       0,   100,     0,     0,     0,   101,   102,   103,     0,   104,
       0,     0,    44,     0,     0,   105,    16,    17,     0,     0,
       0,     0,   106,     0,     0,     0,     0,     0,     0,    18,
       0,     0,     0,     0,     0,     0,     0,    19,    20,    21,
      22,     0,     0,     0,     0,    23,     0,    24,    25,    26,
      27,    28,     0,     0,    29,    30,     0,     0,    31,    32,
      33,    34,     0,     0,     0,    35,    36,     0,    37,    38,
       0,     0,     0,    39,    40,    41,    42,    43,   216,   217,
     218,   219,     0,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,     0,    44,     0,   216,   217,   218,
     219,   350,   220,   221,   222,   223,   224,   225,   226,   227,
     228,   229,   230,   231,   232,   233,     0,     0,   234,     0,
       0,     0,     0,     0,     0,     0,   216,   217,   218,   219,
     351,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,     0,     0,     0,   216,   217,   218,   219,   366,
     220,   221,   222,   223,   224,   225,   226,   227,   228,   229,
     230,   231,   232,   233,     0,     0,   234,     0,     0,     0,
       0,     0,     0,     0,   216,   217,   218,   219,   367,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
       0,     0,     0,   216,   217,   218,   219,   370,   220,   221,
     222,   223,   224,   225,   226,   227,   228,   229,   230,   231,
     232,   233,     0,     0,   234,     0,     0,     0,     0,     0,
       0,     0,   216,   217,   218,   219,   373,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,     0,     0,
       0,   216,   217,   218,   219,   374,   220,   221,   222,   223,
     224,   225,   226,   227,   228,   229,   230,   231,   232,   233,
       0,     0,   234,     0,     0,     0,     0,     0,     0,     0,
     216,   217,   218,   219,   375,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,     0,     0,     0,   216,
     217,   218,   219,   378,   220,   221,   222,   223,   224,   225,
     226,   227,   228,   229,   230,   231,   232,   233,     0,     0,
     234,     0,     0,     0,     0,     0,     0,     0,   216,   217,
     218,   219,   431,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,     0,     0,     0,   216,   217,   218,
     219,   438,   220,   221,   222,   223,   224,   225,   226,   227,
     228,   229,   230,   231,   232,   233,     0,     0,   234,     0,
       0,     0,     0,     0,     0,     0,   216,   217,   218,   219,
     439,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   273,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,   216,   217,
     218,   219,   307,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,   216,   217,   218,   219,   336,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
     216,   217,   218,   219,   337,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,   216,   217,   218,   219,
     346,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   362,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,   216,   217,
     218,   219,   363,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,   216,   217,   218,   219,   368,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
     216,   217,   218,   219,   369,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,   216,   217,   218,   219,
     372,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   376,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,   216,   217,
     218,   219,   377,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,   216,   217,   218,   219,   420,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
     216,   217,   218,   219,   421,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,   216,   217,   218,   219,
     422,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   423,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,   216,   217,
     218,   219,   428,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,   216,   217,   218,   219,   429,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
     216,   217,   218,   219,   436,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,   216,   217,   218,   219,
     437,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   442,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,     0,     0,     0,     0,   216,   217,
     218,   219,   445,   220,   221,   222,   223,   224,   225,   226,
     227,   228,   229,   230,   231,   232,   233,     0,     0,   234,
       0,     0,     0,     0,   216,   217,   218,   219,   460,   220,
     221,   222,   223,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,     0,     0,   234,     0,     0,     0,     0,
     216,   217,   218,   219,   461,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234,     0,     0,     0,     0,   216,   217,   218,   219,
     462,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,     0,     0,   234,     0,     0,
       0,     0,   216,   217,   218,   219,   464,   220,   221,   222,
     223,   224,   225,   226,   227,   228,   229,   230,   231,   232,
     233,     0,     0,   234,   217,   218,   219,     0,   220,   221,
     222,   223,   224,   225,   226,   227,   228,   229,   230,   231,
     232,   233,   218,   219,   234,   220,   221,   222,   223,   224,
     225,   226,   227,   228,   229,   230,   231,   232,   233,     0,
       0,   234
};

static const yytype_int16 yycheck[] =
{
       9,   165,   272,   273,     4,     4,     5,     5,    17,     1,
       1,     6,    55,   160,   341,    10,     5,   340,   341,     5,
     108,   136,   138,   139,    22,    23,   142,   143,   132,   126,
     142,   135,   144,    42,    43,   122,   123,   124,   125,   126,
     127,     4,     5,   130,   138,   133,   134,    56,    57,   143,
     139,    49,    50,   142,     0,    47,    47,   123,   124,   125,
     126,   127,    54,    54,   130,   138,    52,   109,   110,   111,
     112,   235,   114,   115,   116,   117,   118,   119,   120,   121,
     122,   123,   124,   125,   126,   127,   138,   142,   130,   144,
      99,   100,   101,   102,   103,     5,   105,   139,   107,   426,
     427,   198,   199,   426,   427,   138,     5,   116,   117,     5,
     138,   120,   140,   122,   123,   143,   125,   126,     5,   266,
     138,   138,   131,   138,   138,     4,     5,   136,   138,     5,
     139,   138,   402,   138,   404,   138,   135,   135,   138,     5,
       5,   136,   125,   126,   127,   138,   135,   130,   418,     5,
     138,   138,     5,   138,   138,   164,   138,   138,   167,   138,
     138,   138,   137,     5,   135,   435,   138,   141,   138,   138,
     138,   138,   138,   182,   183,   135,   185,   186,   187,   188,
     189,   138,   191,   192,   193,   194,   195,   196,   197,   198,
     199,   138,   184,   184,   237,   138,   138,   138,   190,   190,
     138,   138,   138,   138,   138,   138,   215,   216,   217,   218,
     219,   220,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   233,   234,   138,   138,   143,   393,
     109,   110,   111,   112,   138,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,   138,
     138,   130,   138,   138,   263,   138,   138,   138,   138,     5,
     424,   270,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,   139,   139,   130,   120,   121,   122,   123,   124,   125,
     126,   127,     5,   139,   130,   142,     5,     5,   109,   110,
     111,   112,     5,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,   143,   142,   130,
       5,   139,   142,    13,   333,     5,   335,     5,     5,   338,
     339,   142,     5,   342,   343,     5,   139,     5,     5,     5,
     142,   142,   351,   142,   142,   139,   139,   139,   144,   138,
       5,    13,   361,   139,   139,   142,   365,   366,   367,   139,
     143,   142,   139,   139,   373,   109,   110,   111,   112,   378,
     114,   115,   116,   117,   118,   119,   120,   121,   122,   123,
     124,   125,   126,   127,   139,   139,   130,   139,     3,     4,
       5,   139,   139,   130,     4,     8,   139,   139,   142,     5,
       4,     4,   101,     5,   135,   139,   142,    22,    23,    24,
      25,   139,   142,   142,   139,   139,   139,     5,   139,   139,
     139,    47,   431,    38,    39,    54,   402,   260,   179,   438,
     439,    -1,   139,    48,    49,    50,    -1,    -1,   447,    54,
      55,    56,    57,    58,    -1,    60,    61,    62,    63,    64,
      65,    66,    -1,    -1,    -1,    -1,    71,    72,    73,    74,
      -1,    76,    -1,    -1,    -1,    -1,    -1,    82,    83,    -1,
      -1,    86,    87,    -1,    -1,    -1,    -1,    92,    93,    94,
      -1,    -1,    97,    -1,    -1,   100,    -1,   102,    28,    29,
      30,    31,    32,    33,    34,    35,    36,    37,    -1,    -1,
      40,    41,    42,    43,    44,    45,     3,     4,     5,   124,
      -1,    51,    52,   128,   129,   130,    -1,   132,    -1,    -1,
     135,    -1,    -1,   138,   139,    22,    23,    24,    25,    -1,
     145,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    38,    39,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    48,    49,    50,    -1,    -1,    -1,    54,    55,    56,
      57,    58,    -1,    60,    61,    62,    63,    64,    65,    66,
      -1,    -1,    -1,    -1,    71,    72,    73,    74,    -1,    76,
      -1,    -1,    -1,    -1,    -1,    82,    83,    -1,    -1,    86,
      87,    -1,    -1,    -1,    -1,    92,    93,    94,    -1,    -1,
      97,    -1,    -1,   100,    -1,   102,   114,   115,   116,   117,
     118,   119,   120,   121,   122,   123,   124,   125,   126,   127,
      -1,    -1,   130,     3,     4,     5,    -1,   124,   125,    -1,
      -1,   128,   129,   130,    -1,   132,    -1,    -1,   135,    -1,
      -1,   138,    22,    23,    24,    25,    -1,    -1,   145,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    38,    39,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    48,    49,
      50,    -1,    -1,    53,    54,    55,    56,    57,    58,    -1,
      60,    61,    62,    63,    64,    65,    66,    -1,    -1,    -1,
      -1,    71,    72,    73,    74,    -1,    76,    -1,    -1,    -1,
      -1,    -1,    82,    83,    -1,    -1,    86,    87,    -1,    -1,
      -1,    -1,    92,    93,    94,    -1,    -1,    97,    -1,    -1,
     100,    -1,   102,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
       3,     4,     5,    -1,   124,    -1,    -1,    -1,   128,   129,
     130,    -1,   132,    -1,    -1,   135,    -1,    -1,   138,    22,
      23,    24,    25,    -1,    -1,   145,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    38,    39,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    48,    49,    50,    -1,    -1,
      -1,    54,    55,    56,    57,    58,    -1,    60,    61,    62,
      63,    64,    65,    66,    -1,    -1,    -1,    -1,    71,    72,
      73,    74,    -1,    76,    -1,    -1,    -1,    -1,    -1,    82,
      83,    -1,    -1,    86,    87,    -1,    -1,    -1,    -1,    92,
      93,    94,    -1,    -1,    97,     5,     6,   100,    -1,   102,
      10,    11,    12,    -1,    14,    -1,    -1,    17,    18,    19,
      20,    21,    -1,    -1,    -1,    -1,    26,    -1,    -1,    -1,
      -1,   124,    -1,    -1,    -1,   128,   129,   130,    -1,   132,
      -1,    -1,   135,    -1,    -1,   138,    46,    47,    -1,    -1,
      -1,    -1,   145,    -1,    -1,    -1,    -1,    -1,    -1,    59,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    67,    68,    69,
      70,    -1,    -1,    -1,    -1,    75,    -1,    77,    78,    79,
      80,    81,    -1,    -1,    84,    85,    -1,    -1,    88,    89,
      90,    91,    -1,    -1,    -1,    95,    96,    -1,    98,    99,
      -1,    -1,    -1,   103,   104,   105,   106,   107,   109,   110,
     111,   112,    -1,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,    -1,   135,    -1,   109,   110,   111,
     112,   142,   114,   115,   116,   117,   118,   119,   120,   121,
     122,   123,   124,   125,   126,   127,    -1,    -1,   130,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     142,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   109,   110,   111,   112,   142,
     114,   115,   116,   117,   118,   119,   120,   121,   122,   123,
     124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   142,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   109,   110,   111,   112,   142,   114,   115,
     116,   117,   118,   119,   120,   121,   122,   123,   124,   125,
     126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   142,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   109,   110,   111,   112,   142,   114,   115,   116,   117,
     118,   119,   120,   121,   122,   123,   124,   125,   126,   127,
      -1,    -1,   130,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   142,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   109,
     110,   111,   112,   142,   114,   115,   116,   117,   118,   119,
     120,   121,   122,   123,   124,   125,   126,   127,    -1,    -1,
     130,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   142,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   109,   110,   111,
     112,   142,   114,   115,   116,   117,   118,   119,   120,   121,
     122,   123,   124,   125,   126,   127,    -1,    -1,   130,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     142,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   139,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   139,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   139,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     139,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   139,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   139,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   139,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     139,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   139,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   139,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   139,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     139,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   139,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   139,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   139,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     139,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,    -1,    -1,    -1,    -1,   109,   110,
     111,   112,   139,   114,   115,   116,   117,   118,   119,   120,
     121,   122,   123,   124,   125,   126,   127,    -1,    -1,   130,
      -1,    -1,    -1,    -1,   109,   110,   111,   112,   139,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,    -1,    -1,   130,    -1,    -1,    -1,    -1,
     109,   110,   111,   112,   139,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130,    -1,    -1,    -1,    -1,   109,   110,   111,   112,
     139,   114,   115,   116,   117,   118,   119,   120,   121,   122,
     123,   124,   125,   126,   127,    -1,    -1,   130,    -1,    -1,
      -1,    -1,   109,   110,   111,   112,   139,   114,   115,   116,
     117,   118,   119,   120,   121,   122,   123,   124,   125,   126,
     127,    -1,    -1,   130,   110,   111,   112,    -1,   114,   115,
     116,   117,   118,   119,   120,   121,   122,   123,   124,   125,
     126,   127,   111,   112,   130,   114,   115,   116,   117,   118,
     119,   120,   121,   122,   123,   124,   125,   126,   127,    -1,
      -1,   130
};

/* YYSTOS[STATE-NUM] -- The symbol kind of the accessing symbol of
   state STATE-NUM.  */
static const yytype_uint8 yystos[] =
{
       0,   136,   147,   148,     5,     6,    10,    11,    12,    14,
      17,    18,    19,    20,    21,    26,    46,    47,    59,    67,
      68,    69,    70,    75,    77,    78,    79,    80,    81,    84,
      85,    88,    89,    90,    91,    95,    96,    98,    99,   103,
     104,   105,   106,   107,   135,   149,   150,   151,   154,   155,
     164,   170,     0,   138,   140,   143,   138,   138,   138,     5,
     153,     3,     4,     5,    22,    23,    24,    25,    38,    39,
      48,    49,    50,    54,    55,    56,    57,    58,    60,    61,
      62,    63,    64,    65,    66,    71,    72,    73,    74,    76,
      82,    83,    86,    87,    92,    93,    94,    97,   100,   102,
     124,   128,   129,   130,   132,   138,   145,   163,   164,   165,
     169,   170,     5,     5,     5,   165,   138,   138,   138,   138,
     138,   138,   138,   138,   138,   138,   138,   138,   138,   138,
     138,   138,   138,     5,   159,   160,   138,     5,     5,     5,
     165,   165,    28,    29,    30,    31,    32,    33,    34,    35,
      36,    37,    40,    41,    42,    43,    44,    45,    51,    52,
     173,   137,   149,   141,   138,   135,   171,   108,   133,   134,
     158,   165,   172,   151,   172,   165,   165,     5,   138,   138,
     138,   138,   138,   138,   138,   138,   138,   138,   138,   138,
     138,   138,   138,   138,   138,   138,   138,   138,   138,   138,
     138,   138,   138,   138,   138,   165,   165,   165,   165,   165,
       5,    52,   165,     5,   165,   132,   109,   110,   111,   112,
     114,   115,   116,   117,   118,   119,   120,   121,   122,   123,
     124,   125,   126,   127,   130,   135,   138,   143,   165,     5,
     139,   165,   139,   139,   165,   139,   165,   165,   139,   125,
     165,   168,   168,     5,     5,     5,     5,   165,     5,   143,
     142,   165,     5,   163,   171,   165,   173,    53,   165,   139,
     142,   144,   139,   139,    13,     5,   158,     5,     5,   165,
     165,     4,     5,   170,   165,   165,   165,   165,   165,   170,
     165,   165,   165,   165,   165,   165,   165,   168,   168,     5,
       5,   139,     5,     5,     4,     5,   166,   139,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   173,     5,
     157,   161,   172,   142,   139,   142,   139,   139,   142,   142,
     142,   142,   142,   142,   139,   139,   139,   139,   144,   159,
     142,   142,   171,   138,   165,   148,   148,     5,    13,   139,
     139,   142,   139,   139,   139,   142,   142,   142,   139,   139,
     142,   139,   139,   142,   142,   142,   139,   139,   142,   139,
     139,   139,   139,   139,   139,   139,   142,   144,   165,   165,
     165,   165,     5,   135,   156,   169,   156,   165,   165,     4,
     165,   139,     8,   162,   139,     5,   165,   165,   165,   165,
       4,     5,   165,     4,     4,   165,   101,   167,   152,     5,
     139,   139,   139,   139,   135,   173,   142,   142,   139,   139,
     139,   142,   148,   150,   148,   139,   139,   139,   142,   142,
     142,   139,   139,   139,   139,   139,     4,   138,   148,   173,
     156,   156,   165,   148,   165,   165,     5,   165,   139,   139,
     139,   139,   139,   139,   139
};

/* YYR1[RULE-NUM] -- Symbol kind of the left-hand side of rule RULE-NUM.  */
static const yytype_uint8 yyr1[] =
{
       0,   146,   147,   148,   149,   149,   150,   150,   151,   151,
     151,   152,   151,   151,   151,   153,   153,   154,   154,   154,
     154,   154,   154,   154,   154,   154,   154,   154,   154,   154,
     154,   154,   154,   154,   154,   154,   154,   154,   154,   154,
     154,   154,   154,   154,   154,   154,   154,   154,   154,   154,
     154,   154,   154,   154,   154,   154,   154,   154,   154,   154,
     155,   155,   156,   156,   156,   156,   156,   157,   157,   158,
     158,   159,   159,   160,   160,   161,   161,   162,   162,   162,
     163,   163,   164,   164,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   165,   165,   165,   165,   165,   165,   165,   165,
     165,   165,   166,   166,   167,   167,   167,   168,   168,   169,
     169,   169,   169,   170,   170,   170,   171,   171,   172,   172,
     173,   173,   173,   173,   173,   173,   173,   173,   173,   173,
     173,   173,   173,   173,   173,   173,   173,   173
};

/* YYR2[RULE-NUM] -- Number of symbols on the right-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     1,     3,     1,     2,     6,     5,     1,     7,
       8,     0,     7,     3,     2,     0,     1,     3,     5,     4,
       8,     2,     2,     2,     5,     2,     6,     3,     3,     6,
       6,     3,     3,     4,     2,     2,     6,     6,     4,     4,
       3,     8,     8,     4,     4,     4,     4,     6,     6,     3,
       3,     2,     2,     2,     2,     1,     1,     1,     1,     1,
       1,     1,     1,     3,     1,     2,     1,     0,     1,     0,
       1,     1,     3,     1,     3,     1,     3,     0,     2,     2,
       1,     2,     1,     4,     3,     3,     3,     3,     3,     3,
       3,     3,     3,     3,     3,     3,     3,     3,     3,     3,
       3,     3,     3,     3,     2,     2,     2,     2,     1,     5,
       4,     6,     4,     8,     3,     6,     8,     8,     6,     6,
       6,     4,     4,     4,     4,     4,     3,     4,     4,     4,
       4,     6,     6,     4,     4,     4,     4,     4,     2,     2,
       2,     3,     3,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     1,     0,     4,     2,     1,     1,     1,
       1,     1,     1,     2,     1,     3,     0,     3,     1,     3,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     1,     1,     1,     1,     1
};


enum { YYENOMEM = -2 };

#define yyerrok         (yyerrstatus = 0)
#define yyclearin       (yychar = YYEMPTY)

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab
#define YYNOMEM         goto yyexhaustedlab


#define YYRECOVERING()  (!!yyerrstatus)

#define YYBACKUP(Token, Value)                                    \
  do                                                              \
    if (yychar == YYEMPTY)                                        \
      {                                                           \
        yychar = (Token);                                         \
        yylval = (Value);                                         \
        YYPOPSTACK (yylen);                                       \
        yystate = *yyssp;                                         \
        goto yybackup;                                            \
      }                                                           \
    else                                                          \
      {                                                           \
        yyerror (YY_("syntax error: cannot back up")); \
        YYERROR;                                                  \
      }                                                           \
  while (0)

/* Backward compatibility with an undocumented macro.
   Use YYerror or YYUNDEF. */
#define YYERRCODE YYUNDEF


/* Enable debugging if requested.  */
#if YYDEBUG

# ifndef YYFPRINTF
#  include <stdio.h> /* INFRINGES ON USER NAME SPACE */
#  define YYFPRINTF fprintf
# endif

# define YYDPRINTF(Args)                        \
do {                                            \
  if (yydebug)                                  \
    YYFPRINTF Args;                             \
} while (0)




# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)                    \
do {                                                                      \
  if (yydebug)                                                            \
    {                                                                     \
      YYFPRINTF (stderr, "%s ", Title);                                   \
      yy_symbol_print (stderr,                                            \
                  Kind, Value); \
      YYFPRINTF (stderr, "\n");                                           \
    }                                                                     \
} while (0)


/*-----------------------------------.
| Print this symbol's value on YYO.  |
`-----------------------------------*/

static void
yy_symbol_value_print (FILE *yyo,
                       yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  FILE *yyoutput = yyo;
  YY_USE (yyoutput);
  if (!yyvaluep)
    return;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YY_USE (yykind);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/*---------------------------.
| Print this symbol on YYO.  |
`---------------------------*/

static void
yy_symbol_print (FILE *yyo,
                 yysymbol_kind_t yykind, YYSTYPE const * const yyvaluep)
{
  YYFPRINTF (yyo, "%s %s (",
             yykind < YYNTOKENS ? "token" : "nterm", yysymbol_name (yykind));

  yy_symbol_value_print (yyo, yykind, yyvaluep);
  YYFPRINTF (yyo, ")");
}

/*------------------------------------------------------------------.
| yy_stack_print -- Print the state stack from its BOTTOM up to its |
| TOP (included).                                                   |
`------------------------------------------------------------------*/

static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
  YYFPRINTF (stderr, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      YYFPRINTF (stderr, " %d", yybot);
    }
  YYFPRINTF (stderr, "\n");
}

# define YY_STACK_PRINT(Bottom, Top)                            \
do {                                                            \
  if (yydebug)                                                  \
    yy_stack_print ((Bottom), (Top));                           \
} while (0)


/*------------------------------------------------.
| Report that the YYRULE is going to be reduced.  |
`------------------------------------------------*/

static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp,
                 int yyrule)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  /* The symbols being reduced.  */
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      YYFPRINTF (stderr, "   $%d = ", yyi + 1);
      yy_symbol_print (stderr,
                       YY_ACCESSING_SYMBOL (+yyssp[yyi + 1 - yynrhs]),
                       &yyvsp[(yyi + 1) - (yynrhs)]);
      YYFPRINTF (stderr, "\n");
    }
}

# define YY_REDUCE_PRINT(Rule)          \
do {                                    \
  if (yydebug)                          \
    yy_reduce_print (yyssp, yyvsp, Rule); \
} while (0)

/* Nonzero means print parse trace.  It is left uninitialized so that
   multiple parsers can coexist.  */
int yydebug;
#else /* !YYDEBUG */
# define YYDPRINTF(Args) ((void) 0)
# define YY_SYMBOL_PRINT(Title, Kind, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif /* !YYDEBUG */


/* YYINITDEPTH -- initial size of the parser's stacks.  */
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif

/* YYMAXDEPTH -- maximum size the stacks can grow to (effective only
   if the built-in stack extension method is used).

   Do not make this value too large; the results are undefined if
   YYSTACK_ALLOC_MAXIMUM < YYSTACK_BYTES (YYMAXDEPTH)
   evaluated with infinite-precision integer arithmetic.  */

#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif






/*-----------------------------------------------.
| Release the memory associated to this symbol.  |
`-----------------------------------------------*/

static void
yydestruct (const char *yymsg,
            yysymbol_kind_t yykind, YYSTYPE *yyvaluep)
{
  YY_USE (yyvaluep);
  if (!yymsg)
    yymsg = "Deleting";
  YY_SYMBOL_PRINT (yymsg, yykind, yyvaluep, yylocationp);

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YY_USE (yykind);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/* Lookahead token kind.  */
int yychar;

/* The semantic value of the lookahead symbol.  */
YYSTYPE yylval;
/* Number of syntax errors so far.  */
int yynerrs;




/*----------.
| yyparse.  |
`----------*/

int
yyparse (void)
{
    yy_state_fast_t yystate = 0;
    /* Number of tokens to shift before error messages enabled.  */
    int yyerrstatus = 0;

    /* Refer to the stacks through separate pointers, to allow yyoverflow
       to reallocate them elsewhere.  */

    /* Their size.  */
    YYPTRDIFF_T yystacksize = YYINITDEPTH;

    /* The state stack: array, bottom, top.  */
    yy_state_t yyssa[YYINITDEPTH];
    yy_state_t *yyss = yyssa;
    yy_state_t *yyssp = yyss;

    /* The semantic value stack: array, bottom, top.  */
    YYSTYPE yyvsa[YYINITDEPTH];
    YYSTYPE *yyvs = yyvsa;
    YYSTYPE *yyvsp = yyvs;

  int yyn;
  /* The return value of yyparse.  */
  int yyresult;
  /* Lookahead symbol kind.  */
  yysymbol_kind_t yytoken = YYSYMBOL_YYEMPTY;
  /* The variables used to return semantic value and location from the
     action routines.  */
  YYSTYPE yyval;



#define YYPOPSTACK(N)   (yyvsp -= (N), yyssp -= (N))

  /* The number of symbols on the RHS of the reduced rule.
     Keep to zero when no symbol should be popped.  */
  int yylen = 0;

  YYDPRINTF ((stderr, "Starting parse\n"));

  yychar = YYEMPTY; /* Cause a token to be read.  */

  goto yysetstate;


/*------------------------------------------------------------.
| yynewstate -- push a new state, which is found in yystate.  |
`------------------------------------------------------------*/
yynewstate:
  /* In all cases, when you get here, the value and location stacks
     have just been pushed.  So pushing a state here evens the stacks.  */
  yyssp++;


/*--------------------------------------------------------------------.
| yysetstate -- set current state (the top of the stack) to yystate.  |
`--------------------------------------------------------------------*/
yysetstate:
  YYDPRINTF ((stderr, "Entering state %d\n", yystate));
  YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
  YY_IGNORE_USELESS_CAST_BEGIN
  *yyssp = YY_CAST (yy_state_t, yystate);
  YY_IGNORE_USELESS_CAST_END
  YY_STACK_PRINT (yyss, yyssp);

  if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
    YYNOMEM;
#else
    {
      /* Get the current used size of the three stacks, in elements.  */
      YYPTRDIFF_T yysize = yyssp - yyss + 1;

# if defined yyoverflow
      {
        /* Give user a chance to reallocate the stack.  Use copies of
           these so that the &'s don't force the real ones into
           memory.  */
        yy_state_t *yyss1 = yyss;
        YYSTYPE *yyvs1 = yyvs;

        /* Each stack pointer address is followed by the size of the
           data in use in that stack, in bytes.  This used to be a
           conditional around just the two extra args, but that might
           be undefined if yyoverflow is a macro.  */
        yyoverflow (YY_("memory exhausted"),
                    &yyss1, yysize * YYSIZEOF (*yyssp),
                    &yyvs1, yysize * YYSIZEOF (*yyvsp),
                    &yystacksize);
        yyss = yyss1;
        yyvs = yyvs1;
      }
# else /* defined YYSTACK_RELOCATE */
      /* Extend the stack our own way.  */
      if (YYMAXDEPTH <= yystacksize)
        YYNOMEM;
      yystacksize *= 2;
      if (YYMAXDEPTH < yystacksize)
        yystacksize = YYMAXDEPTH;

      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          YY_CAST (union yyalloc *,
                   YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
        if (! yyptr)
          YYNOMEM;
        YYSTACK_RELOCATE (yyss_alloc, yyss);
        YYSTACK_RELOCATE (yyvs_alloc, yyvs);
#  undef YYSTACK_RELOCATE
        if (yyss1 != yyssa)
          YYSTACK_FREE (yyss1);
      }
# endif

      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;

      YY_IGNORE_USELESS_CAST_BEGIN
      YYDPRINTF ((stderr, "Stack size increased to %ld\n",
                  YY_CAST (long, yystacksize)));
      YY_IGNORE_USELESS_CAST_END

      if (yyss + yystacksize - 1 <= yyssp)
        YYABORT;
    }
#endif /* !defined yyoverflow && !defined YYSTACK_RELOCATE */


  if (yystate == YYFINAL)
    YYACCEPT;

  goto yybackup;


/*-----------.
| yybackup.  |
`-----------*/
yybackup:
  /* Do appropriate processing given the current state.  Read a
     lookahead token if we need one and don't already have one.  */

  /* First try to decide what to do without reference to lookahead token.  */
  yyn = yypact[yystate];
  if (yypact_value_is_default (yyn))
    goto yydefault;

  /* Not known => get a lookahead token if don't already have one.  */

  /* YYCHAR is either empty, or end-of-input, or a valid lookahead.  */
  if (yychar == YYEMPTY)
    {
      YYDPRINTF ((stderr, "Reading a token\n"));
      yychar = yylex ();
    }

  if (yychar <= YYEOF)
    {
      yychar = YYEOF;
      yytoken = YYSYMBOL_YYEOF;
      YYDPRINTF ((stderr, "Now at end of input.\n"));
    }
  else if (yychar == YYerror)
    {
      /* The scanner already issued an error message, process directly
         to error recovery.  But do not keep the error token as
         lookahead, it is too special and may lead us to an endless
         loop in error recovery. */
      yychar = YYUNDEF;
      yytoken = YYSYMBOL_YYerror;
      goto yyerrlab1;
    }
  else
    {
      yytoken = YYTRANSLATE (yychar);
      YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
    }

  /* If the proper action on seeing token YYTOKEN is to reduce or to
     detect an error, take that action.  */
  yyn += yytoken;
  if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
    goto yydefault;
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (yytable_value_is_error (yyn))
        goto yyerrlab;
      yyn = -yyn;
      goto yyreduce;
    }

  /* Count tokens shifted since error; after three, turn off error
     status.  */
  if (yyerrstatus)
    yyerrstatus--;

  /* Shift the lookahead token.  */
  YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
  yystate = yyn;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END

  /* Discard the shifted token.  */
  yychar = YYEMPTY;
  goto yynewstate;


/*-----------------------------------------------------------.
| yydefault -- do the default action for the current state.  |
`-----------------------------------------------------------*/
yydefault:
  yyn = yydefact[yystate];
  if (yyn == 0)
    goto yyerrlab;
  goto yyreduce;


/*-----------------------------.
| yyreduce -- do a reduction.  |
`-----------------------------*/
yyreduce:
  /* yyn is the number of a rule to reduce with.  */
  yylen = yyr2[yyn];

  /* If YYLEN is nonzero, implement the default value of the action:
     '$$ = $1'.

     Otherwise, the following line sets YYVAL to garbage.
     This behavior is undocumented and Bison
     users should not rely upon it.  Assigning to YYVAL
     unconditionally makes the parser a bit smaller, and it avoids a
     GCC warning that YYVAL may be used uninitialized.  */
  yyval = yyvsp[1-yylen];


  YY_REDUCE_PRINT (yyn);
  switch (yyn)
    {
  case 2: /* all: c_prog  */
#line 167 "cobra_prog.y"
                         { p_tree = yyvsp[0]; return 1; }
#line 1985 "cobra_prog.c"
    break;

  case 3: /* c_prog: '{' prog '}'  */
#line 169 "cobra_prog.y"
                         { yyval = yyvsp[-1];  }
#line 1991 "cobra_prog.c"
    break;

  case 4: /* prog: stmnt  */
#line 171 "cobra_prog.y"
                         { yyval = yyvsp[0]; }
#line 1997 "cobra_prog.c"
    break;

  case 5: /* prog: stmnt prog  */
#line 172 "cobra_prog.y"
                         { yyval = new_lex(';', yyvsp[-1], yyvsp[0]);
			   n_blocks++;
			   if (yyvsp[-1]->typ == CALL
			   ||  yyvsp[-1]->typ == FUNCTION)
			   {	yyvsp[-1]->c = yyvsp[0];
			   }
			 }
#line 2009 "cobra_prog.c"
    break;

  case 6: /* cmpnd_stmnt: IF '(' expr ')' c_prog optelse  */
#line 180 "cobra_prog.y"
                                            {
			   yyvsp[-5]->lft = yyvsp[-3];	// cond
			   yyvsp[-5]->rgt = new_lex(0, yyvsp[-1], yyvsp[0]);
			   yyvsp[-5]->lnr = p_lnr;
			   yyval = yyvsp[-5]; }
#line 2019 "cobra_prog.c"
    break;

  case 7: /* cmpnd_stmnt: WHILE '(' expr ')' c_prog  */
#line 185 "cobra_prog.y"
                                    {
			   yyvsp[-4]->lft = yyvsp[-2];	// cond
			   yyvsp[-4]->rgt = yyvsp[0];	// body
			   n_blocks++;
			   yyval = yyvsp[-4]; }
#line 2029 "cobra_prog.c"
    break;

  case 8: /* stmnt: cmpnd_stmnt  */
#line 191 "cobra_prog.y"
                        { yyval = yyvsp[0]; }
#line 2035 "cobra_prog.c"
    break;

  case 9: /* stmnt: FOR '(' NAME IN NAME ')' c_prog  */
#line 192 "cobra_prog.y"
                                          {
			   n_blocks++; v_cnt++; a_cnt++;
			   // $5 is assumed to be an array name
			   // if not, this is a skip
			   set_break();
			   yyval = new_lex(';', mk_for(yyvsp[-4], yyvsp[-2], yyvsp[0], break_nm), break_out); }
#line 2046 "cobra_prog.c"
    break;

  case 10: /* stmnt: FOREACH opt_type '(' NAME IN NAME ')' c_prog  */
#line 198 "cobra_prog.y"
                                                       {
			    n_blocks++; v_cnt++;
			    set_break();
			    yyval = new_lex(';', mk_foreach(yyvsp[-6], yyvsp[-4], yyvsp[-2], yyvsp[0], break_nm), break_out); }
#line 2055 "cobra_prog.c"
    break;

  case 11: /* $@1: %empty  */
#line 202 "cobra_prog.y"
                                       { check_global(yyvsp[-3]); }
#line 2061 "cobra_prog.c"
    break;

  case 12: /* stmnt: FUNCTION NAME '(' params ')' $@1 c_prog  */
#line 202 "cobra_prog.y"
                                                                    {
			   in_fct_def = (Lextok *) 0;
			   yyvsp[-6]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]);

			   if ((!yyvsp[0]->rgt || !yyvsp[0]->rgt->typ)
			   &&   yyvsp[0]->typ != RETURN)
			   {	yyvsp[-6]->rgt = new_lex(';', yyvsp[0], new_lex(RETURN, 0, 0));
			   } else
			   {	if (yyvsp[0]->typ != WHILE)
				{	yyvsp[-6]->rgt = add_return(yyvsp[0]);
				} else // fixed after fix_while in find_fct
				{	yyvsp[-6]->rgt = yyvsp[0];
			   }	}

			   add_fct(yyvsp[-6]);
			   n_blocks++;
			   yyval = yyvsp[-6];
			}
#line 2084 "cobra_prog.c"
    break;

  case 13: /* stmnt: NAME ':' stmnt  */
#line 220 "cobra_prog.y"
                         { v_cnt++; mk_lab(yyvsp[-2], yyvsp[0]); yyval = yyvsp[0]; }
#line 2090 "cobra_prog.c"
    break;

  case 15: /* opt_type: %empty  */
#line 223 "cobra_prog.y"
                        { yyval = 0; }
#line 2096 "cobra_prog.c"
    break;

  case 16: /* opt_type: NAME  */
#line 224 "cobra_prog.y"
                        { yyval = yyvsp[0]; }
#line 2102 "cobra_prog.c"
    break;

  case 17: /* b_stmnt: p_lhs '=' expr  */
#line 226 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2108 "cobra_prog.c"
    break;

  case 18: /* b_stmnt: p_lhs '=' NEWTOK '(' ')'  */
#line 227 "cobra_prog.y"
                                   { yyvsp[-3]->lft = yyvsp[-4]; yyvsp[-3]->rgt = yyvsp[-2]; yyval = yyvsp[-3]; }
#line 2114 "cobra_prog.c"
    break;

  case 19: /* b_stmnt: ASSERT '(' expr ')'  */
#line 228 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2120 "cobra_prog.c"
    break;

  case 20: /* b_stmnt: src_ln '(' expr ',' expr ',' expr ')'  */
#line 229 "cobra_prog.y"
                                                {
				yyvsp[-7]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]);
				yyvsp[-7]->rgt = yyvsp[-1];
				yyval = yyvsp[-7];
			}
#line 2130 "cobra_prog.c"
    break;

  case 21: /* b_stmnt: GLOBAL glob_list  */
#line 234 "cobra_prog.y"
                                { yyval = yyvsp[-1]; handle_global(yyvsp[0]); }
#line 2136 "cobra_prog.c"
    break;

  case 22: /* b_stmnt: GOTO NAME  */
#line 235 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2142 "cobra_prog.c"
    break;

  case 23: /* b_stmnt: PRINT args  */
#line 236 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2148 "cobra_prog.c"
    break;

  case 24: /* b_stmnt: UNSET NAME '[' e_list ']'  */
#line 237 "cobra_prog.y"
                                    {
			   yyvsp[-4]->lft = yyvsp[-3];
			   yyvsp[-4]->rgt = yyvsp[-1];
			   yyval = yyvsp[-4];
			}
#line 2158 "cobra_prog.c"
    break;

  case 25: /* b_stmnt: UNSET NAME  */
#line 242 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2164 "cobra_prog.c"
    break;

  case 26: /* b_stmnt: LIST2SET '(' expr ',' STRING ')'  */
#line 243 "cobra_prog.y"
                                           { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2170 "cobra_prog.c"
    break;

  case 27: /* b_stmnt: FCTS '(' ')'  */
#line 244 "cobra_prog.y"
                                { yyval = yyvsp[-2]; }
#line 2176 "cobra_prog.c"
    break;

  case 28: /* b_stmnt: RESET '(' ')'  */
#line 245 "cobra_prog.y"
                                { yyval = yyvsp[-2]; }
#line 2182 "cobra_prog.c"
    break;

  case 29: /* b_stmnt: SAVE '(' expr ',' expr ')'  */
#line 246 "cobra_prog.y"
                                        { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2188 "cobra_prog.c"
    break;

  case 30: /* b_stmnt: RESTORE '(' expr ',' expr ')'  */
#line 247 "cobra_prog.y"
                                        { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2194 "cobra_prog.c"
    break;

  case 31: /* b_stmnt: LOCK '(' ')'  */
#line 248 "cobra_prog.y"
                                { yyval = yyvsp[-2]; }
#line 2200 "cobra_prog.c"
    break;

  case 32: /* b_stmnt: UNLOCK '(' ')'  */
#line 249 "cobra_prog.y"
                                { yyval = yyvsp[-2]; }
#line 2206 "cobra_prog.c"
    break;

  case 33: /* b_stmnt: NAME '(' actuals ')'  */
#line 250 "cobra_prog.y"
                                { yyval = new_lex(CALL, yyvsp[-3], yyvsp[-1]); }
#line 2212 "cobra_prog.c"
    break;

  case 34: /* b_stmnt: p_lhs INCR  */
#line 251 "cobra_prog.y"
                        { yyvsp[0]->lft = yyvsp[-1]; yyval = yyvsp[0]; }
#line 2218 "cobra_prog.c"
    break;

  case 35: /* b_stmnt: p_lhs DECR  */
#line 252 "cobra_prog.y"
                        { yyvsp[0]->lft = yyvsp[-1]; yyval = yyvsp[0]; }
#line 2224 "cobra_prog.c"
    break;

  case 36: /* b_stmnt: SET_RANGES '(' expr ',' expr ')'  */
#line 253 "cobra_prog.y"
                                           { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2230 "cobra_prog.c"
    break;

  case 37: /* b_stmnt: A_UNIFY '(' NAME ',' expr ')'  */
#line 254 "cobra_prog.y"
                                        { yyvsp[-5]->lft = yyvsp[-1]; yyvsp[-5]->rgt = yyvsp[-3]; yyval = yyvsp[-5]; }
#line 2236 "cobra_prog.c"
    break;

  case 38: /* b_stmnt: A_UNIFY '(' NAME ')'  */
#line 255 "cobra_prog.y"
                                { yyvsp[-3]->lft = 0; yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2242 "cobra_prog.c"
    break;

  case 39: /* b_stmnt: A_UNIFY '(' expr ')'  */
#line 256 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyvsp[-3]->rgt = 0; yyval = yyvsp[-3]; }
#line 2248 "cobra_prog.c"
    break;

  case 40: /* b_stmnt: A_UNIFY '(' ')'  */
#line 257 "cobra_prog.y"
                                { yyvsp[-2]->lft = 0; yyvsp[-2]->rgt = 0; yyval = yyvsp[-2]; }
#line 2254 "cobra_prog.c"
    break;

  case 41: /* b_stmnt: ADD_PATTERN '(' s_ref ',' t_ref ',' t_ref ')'  */
#line 259 "cobra_prog.y"
                                                        {
				yyvsp[-7]->lft = yyvsp[-5];
				yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
				yyval = yyvsp[-7];
			}
#line 2264 "cobra_prog.c"
    break;

  case 42: /* b_stmnt: DEL_PATTERN '(' s_ref ',' t_ref ',' t_ref ')'  */
#line 264 "cobra_prog.y"
                                                        {
				yyvsp[-7]->lft = yyvsp[-5];
				yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
				yyval = yyvsp[-7];
			}
#line 2274 "cobra_prog.c"
    break;

  case 43: /* b_stmnt: RELEASE_EL '(' expr ')'  */
#line 270 "cobra_prog.y"
                                        { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
#line 2280 "cobra_prog.c"
    break;

  case 44: /* b_stmnt: POP_TOP '(' NAME ')'  */
#line 271 "cobra_prog.y"
                                        { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
#line 2286 "cobra_prog.c"
    break;

  case 45: /* b_stmnt: POP_BOT '(' NAME ')'  */
#line 272 "cobra_prog.y"
                                        { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
#line 2292 "cobra_prog.c"
    break;

  case 46: /* b_stmnt: UNLIST '(' NAME ')'  */
#line 273 "cobra_prog.y"
                                        { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
#line 2298 "cobra_prog.c"
    break;

  case 47: /* b_stmnt: ADD_TOP '(' NAME ',' expr ')'  */
#line 274 "cobra_prog.y"
                                        { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2304 "cobra_prog.c"
    break;

  case 48: /* b_stmnt: ADD_BOT '(' NAME ',' expr ')'  */
#line 275 "cobra_prog.y"
                                        { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2310 "cobra_prog.c"
    break;

  case 49: /* b_stmnt: PUTS NAME args  */
#line 277 "cobra_prog.y"
                                { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
#line 2316 "cobra_prog.c"
    break;

  case 50: /* b_stmnt: GETS NAME NAME  */
#line 278 "cobra_prog.y"
                                { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
#line 2322 "cobra_prog.c"
    break;

  case 51: /* b_stmnt: CLOSE NAME  */
#line 279 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2328 "cobra_prog.c"
    break;

  case 52: /* b_stmnt: UNLINK expr  */
#line 280 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2334 "cobra_prog.c"
    break;

  case 53: /* b_stmnt: EXEC expr  */
#line 281 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2340 "cobra_prog.c"
    break;

  case 54: /* b_stmnt: RETURN expr  */
#line 283 "cobra_prog.y"
                        { yyvsp[-1]->lft = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2346 "cobra_prog.c"
    break;

  case 63: /* t_ref: NAME '.' fld  */
#line 294 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2352 "cobra_prog.c"
    break;

  case 65: /* t_ref: '.' fld  */
#line 296 "cobra_prog.y"
                                { yyvsp[-1]->lft =  0; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2358 "cobra_prog.c"
    break;

  case 67: /* params: %empty  */
#line 299 "cobra_prog.y"
                                { yyval =  0; }
#line 2364 "cobra_prog.c"
    break;

  case 69: /* actuals: %empty  */
#line 302 "cobra_prog.y"
                                { yyval = 0; }
#line 2370 "cobra_prog.c"
    break;

  case 72: /* glob_nm: NAME '[' ']'  */
#line 307 "cobra_prog.y"
                                { yyval = yyvsp[-2]; yyval->rgt = yyvsp[-1]; }
#line 2376 "cobra_prog.c"
    break;

  case 74: /* glob_list: glob_list ',' glob_nm  */
#line 310 "cobra_prog.y"
                                { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; }
#line 2382 "cobra_prog.c"
    break;

  case 76: /* par_list: params ',' NAME  */
#line 314 "cobra_prog.y"
                                { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; v_cnt++; }
#line 2388 "cobra_prog.c"
    break;

  case 77: /* optelse: %empty  */
#line 317 "cobra_prog.y"
                                { yyval = 0; }
#line 2394 "cobra_prog.c"
    break;

  case 78: /* optelse: ELSE c_prog  */
#line 318 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2400 "cobra_prog.c"
    break;

  case 79: /* optelse: ELSE cmpnd_stmnt  */
#line 319 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2406 "cobra_prog.c"
    break;

  case 81: /* args: args expr  */
#line 323 "cobra_prog.y"
                                { yyval = new_lex(ARG, yyvsp[-1], yyvsp[0]); }
#line 2412 "cobra_prog.c"
    break;

  case 82: /* b_name: NAME  */
#line 326 "cobra_prog.y"
                                { yyval = yyvsp[0]; v_cnt++; }
#line 2418 "cobra_prog.c"
    break;

  case 83: /* b_name: NAME '[' e_list ']'  */
#line 327 "cobra_prog.y"
                                { yyvsp[-2]->lft = yyvsp[-3]; yyvsp[-2]->rgt = yyvsp[-1]; yyval = yyvsp[-2]; a_cnt++; }
#line 2424 "cobra_prog.c"
    break;

  case 84: /* expr: '(' expr ')'  */
#line 330 "cobra_prog.y"
                                { yyval = yyvsp[-1]; }
#line 2430 "cobra_prog.c"
    break;

  case 85: /* expr: expr GT expr  */
#line 331 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2436 "cobra_prog.c"
    break;

  case 86: /* expr: expr GE expr  */
#line 332 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2442 "cobra_prog.c"
    break;

  case 87: /* expr: expr LT expr  */
#line 333 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2448 "cobra_prog.c"
    break;

  case 88: /* expr: expr LE expr  */
#line 334 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2454 "cobra_prog.c"
    break;

  case 89: /* expr: expr EQ expr  */
#line 335 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2460 "cobra_prog.c"
    break;

  case 90: /* expr: expr NE expr  */
#line 336 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2466 "cobra_prog.c"
    break;

  case 91: /* expr: expr OR expr  */
#line 337 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2472 "cobra_prog.c"
    break;

  case 92: /* expr: expr AND expr  */
#line 338 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2478 "cobra_prog.c"
    break;

  case 93: /* expr: expr '+' expr  */
#line 339 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2484 "cobra_prog.c"
    break;

  case 94: /* expr: expr '-' expr  */
#line 340 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2490 "cobra_prog.c"
    break;

  case 95: /* expr: expr '*' expr  */
#line 341 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2496 "cobra_prog.c"
    break;

  case 96: /* expr: expr '/' expr  */
#line 342 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2502 "cobra_prog.c"
    break;

  case 97: /* expr: expr '%' expr  */
#line 343 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2508 "cobra_prog.c"
    break;

  case 98: /* expr: expr B_OR expr  */
#line 344 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2514 "cobra_prog.c"
    break;

  case 99: /* expr: expr B_AND expr  */
#line 345 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2520 "cobra_prog.c"
    break;

  case 100: /* expr: expr EXP expr  */
#line 346 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2526 "cobra_prog.c"
    break;

  case 101: /* expr: expr '^' expr  */
#line 347 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyvsp[-1]->typ = B_XOR; yyval = yyvsp[-1]; }
#line 2532 "cobra_prog.c"
    break;

  case 102: /* expr: expr LSH expr  */
#line 348 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2538 "cobra_prog.c"
    break;

  case 103: /* expr: expr RSH expr  */
#line 349 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2544 "cobra_prog.c"
    break;

  case 104: /* expr: '!' expr  */
#line 350 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2550 "cobra_prog.c"
    break;

  case 105: /* expr: '-' expr  */
#line 351 "cobra_prog.y"
                                { yyvsp[-1]->typ = UMIN; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2556 "cobra_prog.c"
    break;

  case 106: /* expr: '~' expr  */
#line 352 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2562 "cobra_prog.c"
    break;

  case 107: /* expr: '^' expr  */
#line 353 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2568 "cobra_prog.c"
    break;

  case 108: /* expr: STRING  */
#line 354 "cobra_prog.y"
                                { fixstr(yyvsp[0]); yyval = yyvsp[0]; }
#line 2574 "cobra_prog.c"
    break;

  case 109: /* expr: CP_PSET '(' s_ref ')' optcond  */
#line 355 "cobra_prog.y"
                                        { yyvsp[-4]->lft = yyvsp[-2]; yyvsp[-4]->rgt = yyvsp[0]; yyval = yyvsp[-4]; }
#line 2580 "cobra_prog.c"
    break;

  case 110: /* expr: HASH '(' expr ')'  */
#line 356 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2586 "cobra_prog.c"
    break;

  case 111: /* expr: HASHARRAY '(' expr ',' expr ')'  */
#line 357 "cobra_prog.y"
                                          { yyvsp[-5]->lft = yyvsp[-3]; yyval->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2592 "cobra_prog.c"
    break;

  case 112: /* expr: IS_PATTERN '(' s_ref ')'  */
#line 358 "cobra_prog.y"
                                        { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2598 "cobra_prog.c"
    break;

  case 113: /* expr: SUBSTR '(' expr ',' expr ',' expr ')'  */
#line 359 "cobra_prog.y"
                                                {
				  yyvsp[-7]->lft = yyvsp[-5];
				  yyvsp[-7]->rgt = new_lex(0, yyvsp[-3], yyvsp[-1]);
				  yyval = yyvsp[-7];
				}
#line 2608 "cobra_prog.c"
    break;

  case 114: /* expr: OPEN expr n_or_s  */
#line 365 "cobra_prog.y"
                                { yyvsp[-2]->rgt = yyvsp[-1]; yyvsp[-2]->lft = yyvsp[0]; yyval = yyvsp[-2]; }
#line 2614 "cobra_prog.c"
    break;

  case 115: /* expr: SPLIT '(' expr ',' NAME ')'  */
#line 367 "cobra_prog.y"
                                                 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyvsp[-5]->s = ",";   yyval = yyvsp[-5]; }
#line 2620 "cobra_prog.c"
    break;

  case 116: /* expr: SPLIT '(' expr ',' STRING ',' NAME ')'  */
#line 368 "cobra_prog.y"
                                                 { yyvsp[-7]->lft = yyvsp[-5]; yyvsp[-7]->rgt = yyvsp[-1]; yyvsp[-7]->s = yyvsp[-3]->s; yyval = yyvsp[-7]; }
#line 2626 "cobra_prog.c"
    break;

  case 117: /* expr: GSUB '(' expr ',' expr ',' expr ')'  */
#line 369 "cobra_prog.y"
                                                 { yyvsp[-7]->lft = new_lex(0, yyvsp[-5], yyvsp[-3]); yyvsp[-7]->rgt = yyvsp[-1]; yyval = yyvsp[-7]; }
#line 2632 "cobra_prog.c"
    break;

  case 118: /* expr: STRSTR '(' expr ',' STRING ')'  */
#line 370 "cobra_prog.y"
                                                 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt =  0; yyvsp[-5]->s = yyvsp[-1]->s; yyval = yyvsp[-5];  }
#line 2638 "cobra_prog.c"
    break;

  case 119: /* expr: STRCMP '(' expr ',' expr ')'  */
#line 371 "cobra_prog.y"
                                                 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5];  }
#line 2644 "cobra_prog.c"
    break;

  case 120: /* expr: STRRSTR '(' expr ',' STRING ')'  */
#line 372 "cobra_prog.y"
                                                 { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt =  0; yyvsp[-5]->s = yyvsp[-1]->s; yyval = yyvsp[-5];  }
#line 2650 "cobra_prog.c"
    break;

  case 121: /* expr: INT '(' expr ')'  */
#line 373 "cobra_prog.y"
                                                 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2656 "cobra_prog.c"
    break;

  case 122: /* expr: FLOAT '(' expr ')'  */
#line 374 "cobra_prog.y"
                                                 { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2662 "cobra_prog.c"
    break;

  case 123: /* expr: LLENGTH '(' NAME ')'  */
#line 375 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3];}
#line 2668 "cobra_prog.c"
    break;

  case 124: /* expr: TOP '(' NAME ')'  */
#line 376 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2674 "cobra_prog.c"
    break;

  case 125: /* expr: BOT '(' NAME ')'  */
#line 377 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2680 "cobra_prog.c"
    break;

  case 126: /* expr: OBTAIN_EL '(' ')'  */
#line 378 "cobra_prog.y"
                                { yyval = yyvsp[-2]; }
#line 2686 "cobra_prog.c"
    break;

  case 127: /* expr: MARKS '(' expr ')'  */
#line 379 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2692 "cobra_prog.c"
    break;

  case 128: /* expr: STRLEN '(' expr ')'  */
#line 380 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2698 "cobra_prog.c"
    break;

  case 129: /* expr: SIZE '(' NAME ')'  */
#line 381 "cobra_prog.y"
                                { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2704 "cobra_prog.c"
    break;

  case 130: /* expr: SUM '(' p_lhs ')'  */
#line 382 "cobra_prog.y"
                                { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2710 "cobra_prog.c"
    break;

  case 131: /* expr: RETRIEVE '(' NAME ',' expr ')'  */
#line 383 "cobra_prog.y"
                                         { yyvsp[-5]->rgt = yyvsp[-3]; yyvsp[-5]->lft = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2716 "cobra_prog.c"
    break;

  case 132: /* expr: RE_MATCH '(' p_lhs ',' expr ')'  */
#line 384 "cobra_prog.y"
                                          { yyvsp[-5]->lft = yyvsp[-3]; yyvsp[-5]->rgt = yyvsp[-1]; yyval = yyvsp[-5]; }
#line 2722 "cobra_prog.c"
    break;

  case 133: /* expr: RE_MATCH '(' STRING ')'  */
#line 385 "cobra_prog.y"
                                  { yyvsp[-3]->lft = 0; yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2728 "cobra_prog.c"
    break;

  case 134: /* expr: ITOSTR '(' expr ')'  */
#line 386 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2734 "cobra_prog.c"
    break;

  case 135: /* expr: ATOI '(' expr ')'  */
#line 387 "cobra_prog.y"
                                { yyvsp[-3]->lft = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2740 "cobra_prog.c"
    break;

  case 136: /* expr: DISAMBIGUATE '(' NAME ')'  */
#line 388 "cobra_prog.y"
                                    { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 2746 "cobra_prog.c"
    break;

  case 137: /* expr: NAME '(' actuals ')'  */
#line 389 "cobra_prog.y"
                                { yyval = new_lex(CALL, yyvsp[-3], yyvsp[-1]); }
#line 2752 "cobra_prog.c"
    break;

  case 138: /* expr: '@' NAME  */
#line 390 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2758 "cobra_prog.c"
    break;

  case 139: /* expr: '@' TYP  */
#line 391 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2764 "cobra_prog.c"
    break;

  case 140: /* expr: '#' NAME  */
#line 392 "cobra_prog.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 2770 "cobra_prog.c"
    break;

  case 141: /* expr: b_name '@' expr  */
#line 393 "cobra_prog.y"
                                { yyvsp[-2]->core = yyvsp[0]; yyval = yyvsp[-2]; /* qualified name */ }
#line 2776 "cobra_prog.c"
    break;

  case 142: /* expr: p_ref '.' fld  */
#line 394 "cobra_prog.y"
                                { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; v_cnt++; }
#line 2782 "cobra_prog.c"
    break;

  case 154: /* optcond: %empty  */
#line 408 "cobra_prog.y"
                                { yyval = 0; }
#line 2788 "cobra_prog.c"
    break;

  case 155: /* optcond: WITH '(' expr ')'  */
#line 409 "cobra_prog.y"
                                { yyval = yyvsp[-1]; }
#line 2794 "cobra_prog.c"
    break;

  case 156: /* optcond: WITH STRING  */
#line 410 "cobra_prog.y"
                                { yyval = yyvsp[0]; }
#line 2800 "cobra_prog.c"
    break;

  case 158: /* s_ref: '*'  */
#line 413 "cobra_prog.y"
                                { yyval = new_lex(NAME, 0, 0); yyval->s = "*"; }
#line 2806 "cobra_prog.c"
    break;

  case 163: /* p_lhs: b_name opt_dot  */
#line 420 "cobra_prog.y"
                                { if (yyvsp[0] == 0)
				  {	yyval = yyvsp[-1];
				  } else
				  {	if (yyvsp[0]->lft == 0)
					{	yyval = new_lex('.', yyvsp[-1], yyvsp[0]->rgt);
					} else
					{	yyval = new_lex('.', yyvsp[-1], yyvsp[0]);
				  }	}
				}
#line 2820 "cobra_prog.c"
    break;

  case 164: /* p_lhs: '.'  */
#line 429 "cobra_prog.y"
                                { yyval = yyvsp[0]; }
#line 2826 "cobra_prog.c"
    break;

  case 165: /* p_lhs: '.' fld opt_dot  */
#line 430 "cobra_prog.y"
                                     {
				  if (yyvsp[0] == 0)
				  {	yyvsp[-2]->lft = 0;
					yyvsp[-2]->rgt = yyvsp[-1];
					yyval = yyvsp[-2];
				  } else
				  {	yyvsp[-2]->lft = 0;
					yyvsp[-2]->rgt = new_lex('.', yyvsp[-1], yyvsp[0]);
					yyval = yyvsp[-2];
				} }
#line 2841 "cobra_prog.c"
    break;

  case 166: /* opt_dot: %empty  */
#line 442 "cobra_prog.y"
                                { yyval = 0; }
#line 2847 "cobra_prog.c"
    break;

  case 167: /* opt_dot: '.' fld opt_dot  */
#line 443 "cobra_prog.y"
                                {
				  if (yyvsp[0] == 0)
				  {	yyvsp[-2]->lft = 0;
					yyvsp[-2]->rgt = yyvsp[-1];
					yyval = yyvsp[-2];
				  } else
				  {	yyvsp[-2]->lft = yyvsp[-1];
					yyvsp[-2]->rgt = yyvsp[0];
					yyval = yyvsp[-2];
				} }
#line 2862 "cobra_prog.c"
    break;

  case 169: /* e_list: e_list ',' expr  */
#line 456 "cobra_prog.y"
                                { yyval = yyvsp[-1]; yyval->lft = yyvsp[-2]; yyval->rgt = yyvsp[0]; }
#line 2868 "cobra_prog.c"
    break;


#line 2872 "cobra_prog.c"

      default: break;
    }
  /* User semantic actions sometimes alter yychar, and that requires
     that yytoken be updated with the new translation.  We take the
     approach of translating immediately before every use of yytoken.
     One alternative is translating here after every semantic action,
     but that translation would be missed if the semantic action invokes
     YYABORT, YYACCEPT, or YYERROR immediately after altering yychar or
     if it invokes YYBACKUP.  In the case of YYABORT or YYACCEPT, an
     incorrect destructor might then be invoked immediately.  In the
     case of YYERROR or YYBACKUP, subsequent parser actions might lead
     to an incorrect destructor call or verbose syntax error message
     before the lookahead is translated.  */
  YY_SYMBOL_PRINT ("-> $$ =", YY_CAST (yysymbol_kind_t, yyr1[yyn]), &yyval, &yyloc);

  YYPOPSTACK (yylen);
  yylen = 0;

  *++yyvsp = yyval;

  /* Now 'shift' the result of the reduction.  Determine what state
     that goes to, based on the state we popped back to and the rule
     number reduced by.  */
  {
    const int yylhs = yyr1[yyn] - YYNTOKENS;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }

  goto yynewstate;


/*--------------------------------------.
| yyerrlab -- here on detecting error.  |
`--------------------------------------*/
yyerrlab:
  /* Make sure we have latest lookahead translation.  See comments at
     user semantic actions for why this is necessary.  */
  yytoken = yychar == YYEMPTY ? YYSYMBOL_YYEMPTY : YYTRANSLATE (yychar);
  /* If not already recovering from an error, report this error.  */
  if (!yyerrstatus)
    {
      ++yynerrs;
      yyerror (YY_("syntax error"));
    }

  if (yyerrstatus == 3)
    {
      /* If just tried and failed to reuse lookahead token after an
         error, discard it.  */

      if (yychar <= YYEOF)
        {
          /* Return failure if at end of input.  */
          if (yychar == YYEOF)
            YYABORT;
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval);
          yychar = YYEMPTY;
        }
    }

  /* Else will try to reuse lookahead token after shifting the error
     token.  */
  goto yyerrlab1;


/*---------------------------------------------------.
| yyerrorlab -- error raised explicitly by YYERROR.  |
`---------------------------------------------------*/
yyerrorlab:
  /* Pacify compilers when the user code never invokes YYERROR and the
     label yyerrorlab therefore never appears in user code.  */
  if (0)
    YYERROR;
  ++yynerrs;

  /* Do not reclaim the symbols of the rule whose action triggered
     this YYERROR.  */
  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);
  yystate = *yyssp;
  goto yyerrlab1;


/*-------------------------------------------------------------.
| yyerrlab1 -- common code for both syntax error and YYERROR.  |
`-------------------------------------------------------------*/
yyerrlab1:
  yyerrstatus = 3;      /* Each real token shifted decrements this.  */

  /* Pop stack until we find a state that shifts the error token.  */
  for (;;)
    {
      yyn = yypact[yystate];
      if (!yypact_value_is_default (yyn))
        {
          yyn += YYSYMBOL_YYerror;
          if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYSYMBOL_YYerror)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }

      /* Pop the current state because it cannot handle the error token.  */
      if (yyssp == yyss)
        YYABORT;


      yydestruct ("Error: popping",
                  YY_ACCESSING_SYMBOL (yystate), yyvsp);
      YYPOPSTACK (1);
      yystate = *yyssp;
      YY_STACK_PRINT (yyss, yyssp);
    }

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END


  /* Shift the error token.  */
  YY_SYMBOL_PRINT ("Shifting", YY_ACCESSING_SYMBOL (yyn), yyvsp, yylsp);

  yystate = yyn;
  goto yynewstate;


/*-------------------------------------.
| yyacceptlab -- YYACCEPT comes here.  |
`-------------------------------------*/
yyacceptlab:
  yyresult = 0;
  goto yyreturnlab;


/*-----------------------------------.
| yyabortlab -- YYABORT comes here.  |
`-----------------------------------*/
yyabortlab:
  yyresult = 1;
  goto yyreturnlab;


/*-----------------------------------------------------------.
| yyexhaustedlab -- YYNOMEM (memory exhaustion) comes here.  |
`-----------------------------------------------------------*/
yyexhaustedlab:
  yyerror (YY_("memory exhausted"));
  yyresult = 2;
  goto yyreturnlab;


/*----------------------------------------------------------.
| yyreturnlab -- parsing is finished, clean up and return.  |
`----------------------------------------------------------*/
yyreturnlab:
  if (yychar != YYEMPTY)
    {
      /* Make sure we have latest lookahead translation.  See comments at
         user semantic actions for why this is necessary.  */
      yytoken = YYTRANSLATE (yychar);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval);
    }
  /* Do not reclaim the symbols of the rule whose action triggered
     this YYABORT or YYACCEPT.  */
  YYPOPSTACK (yylen);
  YY_STACK_PRINT (yyss, yyssp);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  YY_ACCESSING_SYMBOL (+*yyssp), yyvsp);
      YYPOPSTACK (1);
    }
#ifndef yyoverflow
  if (yyss != yyssa)
    YYSTACK_FREE (yyss);
#endif

  return yyresult;
}

#line 477 "cobra_prog.y"

static FILE *pfd;

static struct Keywords {
	char *s; int t;
} key[] = {

	{ "open", 	OPEN },
	{ "gets", 	GETS },
	{ "puts", 	PUTS },
	{ "close", 	CLOSE },
	{ "unlink",	UNLINK },

	{ "a_unify",	A_UNIFY },
	{ "add_pattern", ADD_PATTERN },
	{ "assert",	ASSERT },
	{ "atoi",	ATOI },
	{ "Begin",	BEGIN },
	{ "bound",	BOUND },
	{ "bracket",	BRACKET },
	{ "break",	BREAK },
	{ "continue",	CONTINUE },
	{ "core",	CPU },
	{ "cpu",	CPU },
	{ "curly",	CURLY },
	{ "del_pattern", DEL_PATTERN },
	{ "disambiguate", DISAMBIGUATE },
	{ "elif",	ELIF },
	{ "else",	ELSE },
	{ "End",	END },
	{ "exec",	EXEC },
	{ "false",	FALSE },
	{ "fct",	FCT },
	{ "fcts",	FCTS },
	{ "first_t",	FIRST_T },
	{ "fnm",	FNM },
	{ "for",	FOR },
	{ "foreach",	FOREACH },
	{ "function",	FUNCTION },
	{ "global",	GLOBAL },
	{ "goto",	GOTO },
	{ "gsub",	GSUB },
	{ "hash",	HASH },
	{ "hasharray",	HASHARRAY },
	{ "if",		IF },
	{ "in",		IN },
	{ "is_pattern",	IS_PATTERN },
	{ "itostr",	ITOSTR },
	{ "jmp",	JMP },
	{ "last_t",	LAST_T },
	{ "len",	LEN },
	{ "list2set",	LIST2SET },
	{ "list_add_top", ADD_TOP },	{ "list_push",    ADD_TOP },
	{ "list_add_bot", ADD_BOT },	{ "list_append",  ADD_BOT },
	{ "list_del_top", POP_TOP },	{ "list_pop",     POP_TOP },
	{ "list_del_bot", POP_BOT },	{ "list_chop",    POP_BOT },
	{ "list_get_top", TOP },	{ "list_top",         TOP },
	{ "list_get_bot", BOT },	{ "list_bot",         BOT },
	{ "list_new_tok", OBTAIN_EL },	{ "list_tok",   OBTAIN_EL },
	{ "list_rel_tok", RELEASE_EL },	{ "list_tok_rel", RELEASE_EL },
	{ "list_rel",	UNLIST },
	{ "list_len",	LLENGTH },
	{ "lnr",	LNR },
	{ "lock", 	LOCK },
	{ "marks",	MARKS },
	{ "mark",	MARK },
	{ "match",	RE_MATCH },
	{ "ncore",	N_CORE },
	{ "ncpu",	N_CORE },
	{ "newtok",	NEWTOK },
	{ "Next",	NEXT_T },
	{ "nxt",	NXT },
	{ "p_start",	JMP },
	{ "p_end",	BOUND },
	{ "p_bdef",	MBND_D },
	{ "p_bref",	MBND_R },
	{ "pattern_exists", IS_PATTERN },
	{ "print",	PRINT },
	{ "prv",	PRV },
	{ "pset",	CP_PSET },
	{ "range",	RANGE },
	{ "reset",	RESET },
	{ "restore",	RESTORE },
	{ "retrieve",	RETRIEVE },
	{ "return",	RETURN },
	{ "round",	ROUND },
	{ "save",	SAVE },
	{ "seq",	SEQ },
	{ "set_ranges",	SET_RANGES },
	{ "size",	SIZE },
	{ "split",	SPLIT },
	{ "src_ln",	SRC_LN },
	{ "src_nm",	SRC_NM },
	{ "Stop",	STOP },
	{ "strchr",	STRSTR },	// for backward compatibility
	{ "strstr",	STRSTR },
	{ "strcmp",	STRCMP },
	{ "strrchr",	STRRSTR },	// for backward compatibility
	{ "strrstr",	STRRSTR },
	{ "strlen",	STRLEN },
	{ "substr",	SUBSTR },
	{ "sum",	SUM },
	{ "terse",	TERSE },
	{ "tofloat",	FLOAT },
	{ "toint",	INT },
	{ "tostr",	ITOSTR },
	{ "true",	TRUE },
	{ "txt",	TXT },
	{ "type",	TYP },
	{ "typ",	TYP },
	{ "unlock",	UNLOCK },
	{ "unset",	UNSET },
	{ "verbose",	VERBOSE },
	{ "while",	WHILE },
	{ "with",	WITH },
	{ 0, 0 }
};

static struct Keywords ops[] = {	// for tok2txt only
	{ "&&", AND },
	{ "==", EQ },
	{ ">=", GE },
	{ ">",  GT },
	{ "<=", LE },
	{ "<",  LT },
	{ "!=", NE },
	{ "||", OR },
	{ "**", EXP },
	{ "|",  B_OR },
	{ "&",  B_AND },
	{ "^",  B_XOR },
	{ "++", INCR },
	{ "--", DECR },
	{ ">>", RSH },
	{ "<<", LSH },
	{ "@call", CALL },		// internal use
	{ "skip", SKIP },		// internal use
	{ "arg", ARG },			// internal use
	{ 0, 0}
};

static ulong
hash2_cum(const char *s, const int seq)	// cumulative
{	static uint64_t h = 0;
	static char t = 0;

	if (seq == 0)
	{	t = *s++;
		h = 0x88888EEFL ^ (0x88888EEFL << 31);
	} else	// add a space as separator
	{	h ^= ((h << 7) ^ (h >> (57))) + ' ';
	}
	while (*s != '\0')
	{	h ^= ((h << 7) ^ (h >> (57))) + *s++;
	}
	return ((h << 7) ^ (h >> (57))) ^ t;
}

static ulong
hash3(const char *s)	// debugging version of hash2
{
	if (sizeof(ulong) == 8)
	{	uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
		const char t = *s++;
		while (*s != '\0')
		{
			h ^= ((h << 7) ^ (h >> (57))) + *s++;
		}
		return ((h << 7) ^ (h >> (57))) ^ t;
	} else
	{	ulong h = 0x88888EEFL;
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 8) ^ (h >> (24))) + *s++;
		}
		return ((h << 7) ^ (h >> (25))) ^ t;
	}
}

static ulong
hash2(const char *s)
{
	if (sizeof(ulong) == 8)
	{	uint64_t h = 0x88888EEFL ^ (0x88888EEFL << 31);
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 7) ^ (h >> (57))) + *s++;
		}
		return ((h << 7) ^ (h >> (57))) ^ t;
	} else
	{	ulong h = 0x88888EEFL;
		const char t = *s++;

		while (*s != '\0')
		{	h ^= ((h << 8) ^ (h >> (24))) + *s++;
		}
		return ((h << 7) ^ (h >> (25))) ^ t;
	}
}

static void
set_break(void)
{
	break_out = new_lex(SKIP, 0, 0);
	break_nm  = new_lex(NAME, 0, 0);
	break_nm->s = (char *) emalloc(8*sizeof(char), 74);
	snprintf(break_nm->s, 8, "_L%d_", v_cnt);
	mk_lab(break_nm, break_out); // destination for break
}

static Lextok *
add_return(Lextok *p)
{	Lextok *e;

	if (!p->rgt)
	{	return p;
	}
	if (p->typ == '=')
	{	e = new_lex(RETURN, 0, 0);
		return new_lex(';', p, e);
	}
	if (p->rgt->typ == ';')
	{	p->rgt = add_return(p->rgt);
	} else if (p->rgt->typ != RETURN)
	{	e = new_lex(RETURN, 0, 0);
		p->rgt = new_lex(';', p->rgt, e);
	}
	return p;
}

static Lextok *
new_lex(int tp, Lextok *lft, Lextok *rgt)
{	Lextok *p;
	p = (Lextok *) emalloc(sizeof(Lextok), 73);
	p->typ = tp;
	p->lft = lft;
	p->rgt = rgt;
	p->lnr = p_lnr;
	p->tag = p_seq++;
	return p;
}

static void
replace_break(Lextok *b, Lextok *out)
{
	// replace break with jump to out
	// but not in enclosed statements

	if (!b)
	{	return;
	}
	if (b->typ == BREAK)
	{	b->typ = GOTO;
		b->lft = out;
	}
	replace_break(b->lft, out);
	if (b->typ != WHILE)
	{	replace_break(b->rgt, out);
	}
}

static void
replace_continue(Lextok *b, Lextok *stub)
{
	if (!b)
	{	return;
	}
	if (b->typ == CONTINUE)
	{	b->typ = ';';
		b->lft = stub->lft;
		b->rgt = stub->rgt;
	}
	replace_continue(b->lft, stub);
	replace_continue(b->rgt, stub);
}

static Lextok *
mk_foreach_token_in_pattern(Lextok *nm, Lextok *p, Lextok *body, Lextok *out)
{	static int ln = 0;

	// foreach (nm in p)
	// p->typ == NAME and p->s is the name of the pset variable
	// that points to a token with p_start and p_end set (jmp and bound)
	// with jmp.seq <= bound.seq

	Lextok *from = new_lex('.', p, new_lex(JMP,    0, 0));	// from = p.jmp
	Lextok *upto = new_lex('.', p, new_lex(BOUND,  0, 0));	// upto = p.bound

	Lextok *temp  = new_lex(NAME, 0, 0); temp->s = "temp";
	Lextok *init1 = new_lex('=', temp, upto);		// temp = upto
	Lextok *init2 = new_lex('=', nm, from);			// nm = from (loop init)

	Lextok *seq1 = new_lex('.',   nm, new_lex(SEQ, 0, 0));	// nm.seq
	Lextok *seq2 = new_lex('.', temp, new_lex(SEQ, 0, 0));	// temp.seq (p.bound.seq)
	Lextok *seq3 = new_lex('.', from, new_lex(SEQ, 0, 0));	// from.seq
	Lextok *nxt  = new_lex('.',   nm, new_lex(NXT, 0, 0));	// nm.nxt

	Lextok *cond = new_lex(LE, seq1, seq2);			// nm.seq <= temp.seq (p.bound.seq)
	Lextok *incr = new_lex('=', nm, nxt);			// nm = nm.nxt        (loop increment)

	Lextok *loop = new_lex(NAME, 0, 0);
	loop->s = (char *) emalloc(8*sizeof(char), 74);
	snprintf(loop->s, 8, "_%d@_", ln++);
	Lextok *gt  = new_lex(GOTO, loop, 0);			// goto _%d@_ (loop start)

	Lextok *s1  = new_lex(';', body, incr);			// body ; nm = nm.nxt
	Lextok *s2  = new_lex(';', s1, gt);			// body ; nm = nm.nxt ; goto loop
	Lextok *whl = new_lex(WHILE, cond, s2);			// while cond (nm.seq <= p.bound.seq)
	mk_lab(loop, whl);					// loop : while (nm.seq <= p.bound.seq)

	Lextok *both = new_lex(';', init2, whl);		// nm = from ; loop: while ...
	Lextok *prep = new_lex(';', init1, both);		// temp = upto ; nm = from ; loop: while ...
								// which is the complete loop
	// 'continue'
	Lextok *c_nxt  = new_lex('.', nm, new_lex(NXT, 0, 0));	// nm.nxt
	Lextok *c_incr = new_lex('=', nm, c_nxt);		// nm = nm.nxt
	Lextok *c_gt  = new_lex(GOTO, loop, 0);			// goto _%d@_ (loop start)
	Lextok *c_continue = new_lex(';', c_incr, c_gt);
	replace_continue(body, c_continue);

	// prepend a validity check:
	// if a pattern set is referenced that is empty or undefined
	// we check that the starting sequence number from.seq in seq3 is not zero

	Lextok *zero  = new_lex(NR, 0, 0);
	Lextok *brk   = new_lex(GOTO, out, 0);
	Lextok *cc    = new_lex(EQ, seq3, zero);
	Lextok *ff    = new_lex(IF, cc, brk);	// if (seq3 == 0) goto out
	Lextok *top   = new_lex(';', ff, prep);

	return top;
}

static Lextok *
mk_foreach(Lextok *opt_type, Lextok *nm, Lextok *p, Lextok *body, Lextok *out)
{	Lextok *whl, *seq, *cond, *asgn, *nxt, *zero, *loop;
	Lextok *s1, *s2, *gt;
	static int ln = 0;
	int is_set;

	if (opt_type)
	{	assert(opt_type->typ == NAME);
		if (strcmp(opt_type->s, "token") == 0)
		{	opt_type = 0;
		} else if (strcmp(opt_type->s, "pattern") == 0)
		{	;	// ok
		} else if (strcmp(opt_type->s, "index") == 0
		       ||  strcmp(opt_type->s, "element") == 0)
		{
			if (1)
			{	return mk_for(nm, p, body, out);
			} else
			{	fprintf(stderr, "error: foreach %s (...) should be: for (...)\n",
					opt_type->s);
				return new_lex(STOP, 0, 0);
			}
		} else
		{	fprintf(stderr, "error: usage: foreach [pattern token index] (...)\n");
			return new_lex(STOP, 0, 0);
	}	}

	if (!p || !p->s)
	{	fprintf(stderr, "foreach: bad format: missing name\n");
		return new_lex(STOP, 0, 0);
	}

	// replace 'break' with 'goto out' and 'continue' with 'skip'
	replace_break(body, out);

	// p is either a Set name or a Pattern from a set
	// if a pattern set p->s must exist before the inline program
	// starts -- i.e., it cannot be created first as part of
	// the inline program....

	is_set = is_pset(p->s);
	if (!is_set && !opt_type) // using foreach 'pattern' bypasses this check
	{	if (p->typ == NAME)
		{	return mk_foreach_token_in_pattern(nm, p, body, out);
		}
		fprintf(stderr, "error: unexpected type '%d' of '%s'\n", p->typ, p->s);
		return new_lex(STOP, 0, 0);
	}

	// mk_foreach_pattern_set:
	// printf("foreach %s\n", p->s);
	//	 a1   ;		pset(p)
	//	 nm   ;		nm = pset(p)
	// loop: whl  ;		nm.seq > 0
	//	 body ;
	//	 asgn ;		nm = nm.nxt
	//	 goto loop

	zero = new_lex(NR, 0, 0);

	Lextok *a1 = new_lex(CP_PSET, p, 0);
	Lextok *a2 = new_lex('=', nm, a1);		// creates var p->s

	seq  = new_lex('.', nm, new_lex(SEQ, 0, 0));	// nm.seq
	nxt  = new_lex('.', nm, new_lex(NXT, 0, 0));	// nm.nxt
	cond = new_lex(GT,  seq, zero);			// seq > 0
	asgn = new_lex('=', nm, nxt);			// nm = nm.nxt

	loop = new_lex(NAME, 0, 0);
	loop->s = (char *) emalloc(8*sizeof(char), 74);
	snprintf(loop->s, 8, "_@%d@_", ln++);		// start of loop

	gt  = new_lex(GOTO,  loop, 0);
	s1  = new_lex(';',   body, asgn);
	s2  = new_lex(';',   s1, gt);

	whl = new_lex(WHILE, cond, s2);
	mk_lab(loop, whl);

	Lextok *both = new_lex(';', a2, whl);

	// 'continue'
	Lextok *c_nxt  = new_lex('.', nm, new_lex(NXT, 0, 0));	// nm.nxt
	Lextok *c_incr = new_lex('=', nm, c_nxt);		// nm = nm.nxt
	Lextok *c_gt  = new_lex(GOTO, loop, 0);			// goto _%d@_ (loop start)
	Lextok *c_continue = new_lex(';', c_incr, c_gt);
	replace_continue(body, c_continue);

	return both;
}

static Lextok *
mk_for(Lextok *nm, Lextok *ar, Lextok *body, Lextok *out)
{	Lextok *mrk, *seq, *asgn1, *asgn2, *loop;
	Lextok *cond, *whl, *txt;
	Lextok *setv, *one, *incr, *zero;
	Lextok *s1, *s2, *s3, *s4, *gt;
	Lextok *tt, *asgn3, *c_gt, *c_skp, *c_continue;
	static int ln = 0;	// parse time only
	int ix = 0;

	// printf("for %s in %s\n", nm->s, ar->s);
	//	 asgn1 ;	nm.seq = size(ar);
	//	 asgn2 ;	nm.mark = 0;
	// loop: whl   ;	nm.mark < nm.seq
	//	 setv  ;	nm.txt = retrieve(ar, nm.mark)
	//	 incr  ;	nm.mark++
	//	 body  ;
	//	 goto loop

	one  = new_lex(NR, 0, 0); one->val = 1;		// 1
	zero = new_lex(NR, 0, 0); 			// 0

	replace_break(body, out);

	// target index variable
	(void) mk_var(nm->s, STR, ix);	// creates or casts nm to STR

	// loop info
	for (ix = 0; ix < Ncore; ix++)	// separate vars to support independent scans
	{	Var_nm *vn = mk_var("__tmp__", PTR, ix); // internal loop counts
		if (vn) { vn->rtyp = PTR; } // in case its an existing var
	}
	tt = new_lex(NAME, 0, 0); tt->s = "__tmp__";

	mrk   = new_lex('.', tt, new_lex(MARK, 0, 0));	// tt.mark
	seq   = new_lex('.', tt, new_lex(SEQ,  0, 0));	// tt.seq
	txt   = new_lex('.', tt, new_lex(TXT,  0, 0));	// tt.txt

	asgn1 = new_lex('=', seq, new_lex(SIZE, 0, ar));// seq = size(ar)
	asgn2 = new_lex('=', mrk, zero);		// mrk = 0
	asgn3 = new_lex('=', nm, txt);	// nm.s = tt.txt

	cond = new_lex(LT,  mrk, seq);			// mrk < seq
	incr = new_lex('=', mrk, new_lex('+', mrk, one)); // mrk++
	setv = new_lex('=', txt, new_lex(RETRIEVE, mrk, ar)); // txt = retrieve(ar, mrk)

	loop = new_lex(NAME, 0, 0);
	loop->s = (char *) emalloc(8*sizeof(char), 74);
	snprintf(loop->s, 8, "_@%d_", ln++);

	gt  = new_lex(GOTO,  loop, 0);	// shouldnt be needed
	s1  = new_lex(';',   body, gt);
	s2  = new_lex(';',   incr, s1);
	s3  = new_lex(';',   asgn3, s2);
	s4  = new_lex(';',   setv, s3);
	whl = new_lex(WHILE, cond,  s4);
	mk_lab(loop, whl);
	s4  = new_lex(';',  asgn2, whl);

	// 'continue'
	c_skp = new_lex(SKIP, 0, 0);		// shouldnt be needed
	c_gt  = new_lex(GOTO, loop, 0);		// goto _%d@_ (loop start)
	c_continue = new_lex(';', c_skp, c_gt);

	replace_continue(body, c_continue);

	return new_lex(';',  asgn1, s4);
}

static void
check_global(Lextok *nm)
{	// make sure function definitions are not nested
	if (nm
	&&  in_fct_def != NULL)
	{	fprintf(stderr, "fct def %s is nested in fct def %s\n",
			nm->s, in_fct_def->s);
		yyerror("nested function definition");
	}
	in_fct_def = nm;
}

static void
mk_lab(Lextok *t, Lextok *p)
{	Var_nm *n;

	// fprintf(stderr, "mk_lab '%s' ln %d -- fct: %s\n",
	//	t->s, p?p->lnr:-1, in_fct_def?in_fct_def->s:"global");
	assert(p);
	for (n = lab_lst; n; n = n->nxt)
	{	if (strcmp(n->nm, t->s) == 0)
		{	if (!no_match)
			{	Lextok *op = (Lextok *) n->pm;
				if (p
				&&  op
				&&  op->lnr != p->lnr)
				{	fprintf(stderr, "line %d: warning: label '%s' redefined\n",
						p->lnr, t->s);
			}	}
			if (n->pm != (Prim *) p)
			{	n->pm = (Prim *) p;
				n->cdepth = Cdepth[0];
			}
			return;
	}	}
	n = (Var_nm *) emalloc(sizeof(Var_nm), 75);	// mk_lab
	n->nm = t->s;
	n->pm = (Prim *) p; // slight abuse of type
	n->s = in_fct_def?in_fct_def->s:"global";
	n->cdepth = Cdepth[0];	// during parsing only
	n->nxt = lab_lst;
	lab_lst = n;
}

static Lextok *
find_label(char *s)
{	Var_nm *n;
	char *scp = in_fct_def?in_fct_def->s:"global";

	for (n = lab_lst; n; n = n->nxt)
	{	if (strcmp(n->nm, s) == 0)
		{	// current scope has to match that of the label
			assert(n->s != NULL);
			// fprintf(stderr, "find_lab '%s' scope: %s <-> %s\n", s, n->s, scp);
			if (strcmp(n->s, scp) == 0)
			{	return (Lextok *) n->pm;
			}
	}	}
	fprintf(stderr, "error: label '%s' undefined in current scope (%s)\n", s, scp);
	return (Lextok *) 0;
}

static void
expect(int if_t, int then_t, int else_t)
{	int n;

	n = fgetc(pfd);
	if (n == if_t)
	{	yylval->typ = then_t;
	} else
	{	ungetc(n, pfd);
		yylval->typ = else_t;
	}
}

static void
string(void)
{	int n, i = 0;

	yylval->typ = STRING;
	yylval->s = "";
	memset(yytext, 0, MAXYYTEXT);
	while ((n = fgetc(pfd)) != '"')
	{	if (n == '\\')
		{	yytext[i++] = (char) n;
			n = fgetc(pfd);
		}
		if (n == EOF || i > 1024)
		{	yyerror("unterminated string");
			break;
		}
		yytext[i++] = (char) n;
	}
	yytext[i] = '\0';
	yylval->s = emalloc(strlen(yytext)+1, 76);
	strcpy(yylval->s, yytext);
}

static void
fixstr(Lextok *t)
{	char *s;
	assert(t->typ == STRING);
	for (s = t->s; *s != '\0'; s++)
	{	if (*s == '\\')
		{	if (*(s+1) == 't')
			{	*s++ = ' ';
				*s = '\t';
			} else if (*(s+1) == '\\')
			{	s++;
			} else if (*(s+1) == 'n')
			{	if (*(s+2) == '\0')
				{	*s++ = '\n';
					*s = '\0';
				} else
				{	*s++ = ' ';
					*s = '\n';
	}	}	}	}
}

static int
prog_lex(void)
{	int n, i;
	static int deferred_if = 0;

	yylval = (Lextok *) emalloc(sizeof(Lextok), 77);
	yylval->lnr = p_lnr;
	yytext[0] = '\0';

	if (deferred_if)
	{	yylval->s = emalloc(strlen("if")+1, 78);
		strcpy(yylval->s, "if");
		yylval->typ = IF;
		deferred_if = 0;
	} else

	for (;;)
	{	n = fgetc(pfd);
		if (n == '\n')
		{	p_lnr++;
			yylval->lnr++;
		}
		if (isspace((uchar) n))
		{	continue;
		}
		if (isdigit((uchar) n))
		{
#ifdef C_FLOAT
			for (i = 0; isdigit((uchar) n) || n == '.'; i++)
#else
			for (i = 0; isdigit((uchar) n); i++)
#endif
			{	yytext[i] = (char) n;
				n = fgetc(pfd);
			}
			ungetc(n, pfd);
			yytext[i] = '\0';
#ifdef C_FLOAT
			if (strchr(yytext, '.') != NULL)
			{	yylval->s = emalloc(strlen(yytext)+1, 78);
				strcpy(yylval->s, yytext);
				yylval->typ = STRING;
			} else
#endif
			{	yylval->val = atoi(yytext);
				yylval->typ = NR;
			}
		} else if (isalpha((uchar) n))
		{	for (i = 0; isalnum((uchar) n) || n == '_'; i++)
			{	yytext[i] = (char) n;
				n = fgetc(pfd);
			}
			ungetc(n, pfd);
			yytext[i] = '\0';

			if (strcmp(yytext, "elif") == 0)	// version 5.0
			{	strcpy(yytext, "else");
				deferred_if++;
			}

			yylval->s = emalloc(strlen(yytext)+1, 78);
			strcpy(yylval->s, yytext);
			yylval->typ = NAME;
			for (i = 0; key[i].s; i++)
			{	if (strcmp(yytext, key[i].s) == 0)
				{	yylval->typ = key[i].t;
					break;
			}	}
		} else
		{	if (n == '#')
			{	n = fgetc(pfd);
				if (n == '\n' || n == '\r')
				{	p_lnr++;
					yylval->lnr++;
					continue;
				}
				if (n == '#' || isspace((uchar) n)) // comment
				{	while ((n = fgetc(pfd)) != '\n')
					{	if (n == EOF)
						{	break;
					}	}
					p_lnr++;
					yylval->lnr++;
					continue;
				}
				ungetc(n, pfd);
				yylval->typ = '#';
				break;
			}
			switch (n) {
			case '\\': yylval->typ = fgetc(pfd); break;
			case '"': string(); break;
			case '>':
				  n = fgetc(pfd);
				  switch (n) {
				  case '=': yylval->typ = GE; break;
				  case '>': yylval->typ = RSH; break;
				  default:  yylval->typ = GT; ungetc(n, pfd); break;
				  }
				  break;
			case '<':
				  n = fgetc(pfd);
				  switch (n) {
				  case '=': yylval->typ = LE; break;
				  case '<': yylval->typ = LSH; break;
				  default:  yylval->typ = LT; ungetc(n, pfd); break;
				  }
				  break;
			case '=': expect('=',  EQ,  n); break;
			case '!': expect('=',  NE,  n); break;
			case '*': expect('*', EXP,  n); break;
			case '|': expect('|',  OR,  B_OR); break;
			case '&': expect('&', AND, B_AND); break;
			case '+': expect('+', INCR, n); break;
			case '-': expect('-', DECR, n); break;
			default : yylval->typ = n; break;
		}	}
		break;
	}
	return yylval->typ;
}

static void
tok2txt(Lextok *t, FILE *x)
{	int i;
	char buf[1024], *s;

	if (!t || !x)
	{	return;
	}

	if (x != stdout && x != stderr)
	{	fprintf(x, "N%d:%d: ", t->tag, t->lnr);
	}

	for (i = 0; key[i].s; i++)
	{	if (t->typ == key[i].t)
		{	fprintf(x, "%s", key[i].s);
			break;
	}	}

	if (!t->s) { t->s = "?"; }

	if (t->typ == NAME || t->typ == STRING)
	{	strncpy(buf, t->s, sizeof(buf)-1);
		buf[sizeof(buf)-1] = '\0';
		for (s = buf; *s != '\0'; s++)
		{	if (*s == '\n')
			{	*s = ' ';
		}	}
		fprintf(x, " %s", buf);
	} else if (t->typ == NR)
	{	fprintf(x, " %d", t->val);
	} else if (t->typ == CALL)
	{	fprintf(x, "  %s()", t->lft->s);
	} else
	{	if (!key[i].s)
		{	for (i = 0; ops[i].s; i++)
			{	if (t->typ == ops[i].t)
				{	break;
			}	}
			if (ops[i].s)
			{	fprintf(x, "%s", ops[i].s);
			} else if (isprint(t->typ))
			{	if ((t->typ == '#'
				||   t->typ == '@')
				&&   t->rgt && t->rgt->s)
				{	fprintf(x, "%s", t->rgt->s);
				} else
				{	fprintf(x, "'%c'", t->typ);
				}
			} else
			{	fprintf(x, "%d", t->typ);
	}	}	}

	if (x == stdout || x == stderr)
	{	fprintf(x, "\n");
	}
}

static void
draw_ast(Lextok *t, FILE *x)
{
	if (!t || t->tag)
	{	return;
	}
	t->tag = p_seq++;

	fprintf(x, "n%d [label=\"", t->tag);
	tok2txt(t, x);
	fprintf(x, "\"];\n");

	if (t->lft)
	{	draw_ast(t->lft, x);
		fprintf(x, "n%d -> n%d [label=L];\n", t->tag, t->lft->tag);
	}
	if (t->rgt)
	{	draw_ast(t->rgt, x);
		fprintf(x, "n%d -> n%d [label=R];\n", t->tag, t->rgt->tag);
	}
}

static void
opt_fsm(Lextok *t)	// optimize the fsm a bit
{
	if (!t || (t->visit & 8))
	{	return;
	}
	t->visit |= 8;

	while (t->a && t->a->typ == SKIP)
	{	t->a = t->a->a;
	}

	while (t->b && t->b->typ == SKIP)
	{	t->b = t->b->a;
	}

	while (t->a && t->a->typ == ';' && !t->a->b)
	{	t->a = t->a->a;
	}

	opt_fsm(t->a);
	opt_fsm(t->b);
}

static void
draw_fsm(Lextok *t, FILE *x)
{
	if (!t || (t->visit & 4))
	{	return;
	}
	t->visit |= 4;

	if (!t->tag)
	{	t->tag = p_seq++;
	}

	fprintf(x, "n%d [label=\"", t->tag);
	tok2txt(t, x);
	fprintf(x, "\"];\n");

	if (t->typ == NEXT_T || t->typ == STOP)
	{	return;
	}
	if (t->typ == CALL)
	{	if (t->c)
		{	draw_fsm(t->c, x);
			fprintf(x, "n%d -> n%d [label=nxt];\n", t->tag, t->c->tag);
		}
		return;
	}

	if (t->a)
	{	draw_fsm(t->a, x);
		fprintf(x, "n%d -> n%d [label=nxt];\n", t->tag, t->a->tag);
	}
	if (t->b)
	{	draw_fsm(t->b, x);
		fprintf(x, "n%d -> n%d [label=else];\n", t->tag, t->b->tag);
	}
}

#if 0
static void
clr_tags(Lextok *t)
{
	if (!t || t->tag == 0)
	{	return;
	}
	t->tag = 0;
	clr_tags(t->lft);
	clr_tags(t->rgt);
}
#endif

#ifdef DEBUG
static void
indent(int level, const char *s)
{	int i;

	for (i = 0; i < level; i++)
	{	fprintf(stderr, "   ");
	}
	fprintf(stderr, "%s", s);
}

static void
dump_tree(Lextok *t, int i)
{
	if (!t || (t->visit&16))
	{	indent(i, "");
		fprintf(stderr, "<<%p::%d>> %s\n", (void *) t, t?t->typ:-1, t && t->typ == NAME?t->s:"");
		return;
	}
	t->visit |= 16;
	indent(i, "");

	fprintf(stderr, "<%p><%d> ", (void *) t, t?t->typ:-1);

	if (t->s) { fprintf(stderr, "%s%s ", t->f?"fct ":"", t->s); }
	tok2txt(t, stderr);
	if (t->lft)
	{	indent(i, "L:\n");
		dump_tree(t->lft, i+1);
	}
	if (t->rgt)
	{	indent(i, "R:\n");
		dump_tree(t->rgt, i+1);
	}
	if (t->a)
	{	indent(i, "a:\n");
		dump_tree(t->a, i+1);
	}
	if (t->b)
	{	indent(i, "b:\n");
		dump_tree(t->b, i+1);
	}
	if (t->c)
	{	indent(i, "c:\n");
		dump_tree(t->c, i+1);
	}
}
#endif

static void
dump_graph(FILE *fd, Lextok *t, char *tag)
{	int i;

	// similar to draw_fsm, but simpler

	if (!t || (t->visit&16))
	{	fprintf(fd, "N%p;\n", (void *) t);
		return;
	}
	t->visit |= 16;
	if (t && t->s && strchr(t->s, '\n'))
	{	if (t->s[0] != '\n')
		{ fprintf(fd, "N%p [label=\"%s %d %c..<nl> ", (void *) t, tag, t?t->typ:-1, t->s[0]);
		} else
		{ fprintf(fd, "N%p [label=\"%s %d %s ", (void *) t, tag, t?t->typ:-1, "...<nl>");
		}
	} else
	{	fprintf(fd, "N%p [label=\"%s %d %s ", (void *) t, tag, t?t->typ:-1, t && t->s?t->s:"");
	}
        for (i = 0; key[i].s; i++)
        {       if (t->typ == key[i].t)
                {       fprintf(fd, "%s", key[i].s);
                        break;
        }       }
	switch (t->typ) {	// needs more cases
	case NR: fprintf(fd, "NR %d", t->val); break;
	case EQ: fprintf(fd, "EQ"); break;
	case LE: fprintf(fd, "<="); break;
	case GE: fprintf(fd, ">="); break;
	case LT: fprintf(fd, "<"); break;
	case GT: fprintf(fd, ">"); break;
	case '.': fprintf(fd, "."); break;
	case ';': fprintf(fd, ";"); break;
	case '=': fprintf(fd, "="); break;
	case ARG: fprintf(fd, "arg"); break;
	case STRING: fprintf(fd, "str"); break;
	case SKIP: fprintf(fd, "skip"); break;
	case IF2: fprintf(fd, "if2"); break;
	case IF:  fprintf(fd, "if"); break;
	case GOTO: fprintf(fd, "goto"); break;
	}
	fprintf(fd, "\" shape=box];\n");

	if (t->lft)
	{	fprintf(fd, "N%p -> N%p;\n", (void *) t, (void *) t->lft);
		dump_graph(fd, t->lft, "L");
	}
	if (t->rgt)
	{	fprintf(fd, "N%p -> N%p;\n", (void *) t, (void *) t->rgt);
		dump_graph(fd, t->rgt, "R");
	}
}

#if 0
static void
clean_tree(Lextok *t)
{
	if (!t || (t->visit&64))
	{	return;
	}
	t->visit &= ~16;
	t->visit |= 64;

	if (t->lft)
	{	clean_tree(t->lft);
	}
	if (t->rgt)
	{	clean_tree(t->rgt);
	}
	if (t->a)
	{	clean_tree(t->a);
	}
	if (t->b)
	{	clean_tree(t->b);
	}
	if (t->c)
	{	clean_tree(t->c);
	}
}
#endif

static Lextok *
fix_while(Lextok *t)
{	// convert the WHILE into an IF2

	if (!t || (t->visit & 1))
	{	return t;
	}
	t->visit |= 1;
	t->lft = fix_while(t->lft);
	t->rgt = fix_while(t->rgt);

#if 0
           while                             ;d1 ';'
           /    \                           / \
        cond   body               .------>if t \
                                  |      /  \   \
                                  |   cond  f2   \
                                  |       t/  \   .
       create 5 extra nodes:      |       ;g3  .->skip e4
       returns top 1              |      / \
                                  |   body  .
                                  |         |
                                  .---------.
#endif
	if (t->typ == WHILE)
	{	Lextok *d = (Lextok *) emalloc(sizeof(Lextok), 79); // 1
		Lextok *e = (Lextok *) emalloc(sizeof(Lextok), 79); // 4
		Lextok *f = (Lextok *) emalloc(sizeof(Lextok), 79); // 2
		Lextok *g = (Lextok *) emalloc(sizeof(Lextok), 79); // 3

		d->tag = p_seq++; d->lnr = t->lnr; d->typ = ';';  // d1
		e->tag = p_seq++; e->lnr = t->lnr; e->typ = SKIP; // e4
		f->tag = p_seq++; f->lnr = t->lnr; f->typ = 0;    // f2
		g->tag = p_seq++; g->lnr = t->lnr; g->typ = ';';  // g3

		d->visit |= 1;
		e->visit |= 1;
		g->visit |= 1;

		d->lft = t;
		d->rgt = e;

		t->typ = IF2;	// keep cond on t->lft
		t->a   = g;	// replaced in mk_fsm
		// t->b   = e;	// causes problems

		g->lft = t->rgt;
		g->rgt = t;

		t->rgt = f;	// needed for mk_fsm
		f->lft = g;	// needed for mk_fsm
		// f->rgt = e;	// causes problems
		f->visit |= 1;

		return d;
	}

	if (t->typ == IF)
	{	t->a = t->rgt->lft;
		t->b = t->rgt->rgt;
	}
	return t;
}

static void
add_fct(Lextok *t)
{	Function *f;

	assert(t->lft && t->rgt);

	f = (Function *) emalloc(sizeof(Function), 80);
	f->nm	  = t->lft->lft;
	f->formal = t->lft->rgt;
	f->body	  = t->rgt;
	f->nxt	  = functions;
	functions = f;
}

static void
map_var(Prim **ref_p, Lextok *name, Lextok *expr, const int ix)
{	Var_nm *n;
	Rtype tmp;

	memset(&tmp, 0, sizeof(Rtype));

	assert(name->typ == NAME);		// name of formal param
	assert(ix >= 0 && ix < Ncore);

	Cdepth[ix]--;				// evaluate param in callers context
	eval_prog(ref_p, expr, &tmp, ix);
	Cdepth[ix]++;				// restore context

	if (expr->typ == NAME && is_aname(expr->s, ix))
	{	fprintf(stderr, "error: the basename of an associative array (%s) cannot be passed as a parameter\n",
			expr->s);
		show_error(stderr, expr->lnr);
	}

	n = mk_var(name->s, tmp.rtyp, ix);

	if (n->cdepth == 0)
	{	fprintf(stderr, "error: parameter name '%s' clashes with a global variable named '%s'\n",
			n->nm, n->nm);
	}

	if (sep[ix].Verbose>1)
	{	assert(ix >= 0 && ix < Ncore);
		printf("level %d, created parameter %s of type: ",
			Cdepth[ix], name->s);
		what_type(stdout, tmp.rtyp);
		printf(": ");
	}

	switch (tmp.rtyp) {
	case VAL:
		n->v  = tmp.val;
		if (sep[ix].Verbose>1)
		{
#ifdef C_FLOAT
			printf("%f\n", tmp.val); // verbose>1
#else
			printf("%d\n", tmp.val);
#endif
		}
		break;
	case STR:
#if 1
		n->s = tmp.s;
#else
		n->s = (char *) hmalloc(strlen(tmp.s) + 1, ix, 131);		// map_var
		strcpy(n->s, tmp.s);
#endif
		if (sep[ix].Verbose>1)
		{	printf("%s\n", tmp.s);
		}
		break;
	case PTR:
		if (tmp.ptr)
		{	n->pm = tmp.ptr;
		} else
		{	n->pm = &none;
			n->pm->seq = 0;
		}
		if (sep[ix].Verbose>1 && n->pm->fnm)
		{	printf("%s:%d\n",
				n->pm->fnm, n->pm->lnr);
		}
		break;
	default:
		fprintf(stderr, "line %d: error: unknown type for %s\n",
			name->lnr, name->s);
		break;
	}
}

static void
set_actuals(Prim **ref_p, const char *fnm, Lextok *formal, Lextok *actual, const int ix)
{	// formal -- names on right, tree on left
	// actual -- expr  on right, tree on left

	if (!formal || !actual)
	{	if (formal)
		{	fprintf(stderr, "error: %s(): missing parameter(s)\n", fnm); // allow?
		} else if (actual)
		{	fprintf(stderr, "error: %s(): too many parameters\n", fnm);
		}
		return;
	}
	// descend tree left to leafs
	if (formal->lft && actual->lft)
	{	set_actuals(ref_p, fnm, formal->lft, actual->lft, ix);
	}

	if (formal->rgt)
	{	if (actual->rgt)
		{	map_var(ref_p, formal->rgt, actual->rgt, ix);
		} else
		{	fprintf(stderr, "error: actual parameter for %s() missing\n", fnm);
			show_error(stderr, formal->rgt->lnr);
			sep[ix].T_stop++;
		}
	} else // if (!actual->rgt)
	{
	//	if (!actual->rgt || actual->typ == '.')
		{	map_var(ref_p, formal, actual, ix);
		}
	//	else
	//	{	fprintf(stderr, "error: too many parameters for %s() -- %d\n", fnm, actual->typ);
	//		show_error(stderr, actual->rgt->lnr);
	//		sep[ix].T_stop++;
	//	}
	}
}

static void
find_fct(Lextok *t, int ix)
{	Function *f;

	// fct name in t->lft
	// actual params, if any, in t->rgt
	// link call to formals and fct body

	assert(t && t->lft && t->lft->s);

	for (f = functions; f; f = f->nxt)
	{	if (strcmp(f->nm->s, t->lft->s) == 0)
		{	t->f = f;	// for access to f->formal
			t->a = f->body;

			if (t->a->typ == IF2
			&& !t->a->rgt->rgt)	// pending return fix
			{	t->a->rgt->rgt = new_lex(RETURN, 0, 0);
			}

			if (!f->has_fsm)
			{	Lextok *prev_fct = in_fct_def;
				f->has_fsm++;
			//	assert(in_fct_def == NULL);
				in_fct_def = t->lft;
				mk_fsm(f->body, ix);
				in_fct_def = prev_fct; // added 12/24
			//	assert(in_fct_def == t->lft);
				in_fct_def = (Lextok *) 0;
			}
			break;
	}	}
	if (!f)
	{	fprintf(stderr, "line %d: error: no such function '%s'\n",
			t->lnr, t->lft->s);
	}
}

static void
mk_fsm(Lextok *t, const int ix)
{	Block *b;

	if (!t || (t->visit & 2))
	{	return;
	}
	t->visit |= 2;

	assert(ix >= 0 && ix < Ncore);
	
	switch (t->typ) {
	case CALL:	// function call to t->lft->s
		if (!t->c && block[ix])
		{	t->c = block[ix]->leave;
		}
		push_context(0, t->c, ix, 0); // for value of t->c, for RETURN
		block[ix]->btyp = CALL;
		 find_fct(t, ix);	// sets t->f and t->a, calls mk_fsm once
		(void) pop_context(ix, 0);
		break;
	case ';':
		t->a = t->lft;
		push_context(t->lft, t->rgt, ix, 0);
		 mk_fsm(t->lft, ix);
		(void) pop_context(ix, 0);
		mk_fsm(t->rgt, ix);
		break;
	case IF:
	case IF2:
		t->a = t->rgt->lft;
		t->b = t->rgt->rgt;
		if (!t->b && block[ix])
		{	t->b = block[ix]->leave;
		}
		mk_fsm(t->rgt->lft, ix);	// then
		mk_fsm(t->rgt->rgt, ix);	// else
		break;
	case ELSE:
		t->a = t->rgt;
		mk_fsm(t->rgt, ix);
		break;
	case WHILE:	// replace with IF2
		mk_fsm(t->rgt, ix);
		break;
	case CONTINUE:	// repeat while
		b = block[ix];
		while (b && b->btyp != IF2)
		{	b = b->nxt;
		}
		if (!b)
		{	fprintf(stderr, "error:%d: continue outside while-loop\n", t->lnr);
			t->a = new_lex(STOP, 0, 0);
			break;
		}
		t->a = b->enter;
		t->b = 0;
		break;
	case BREAK:	// complete while
		b = block[ix];
		while (b && b->btyp != IF2)
		{	b = b->nxt;
		}
		if (!b)
		{	fprintf(stderr, "error:%d: break outside while-loop\n", t->lnr);
			for (b = block[ix]; b; b = b->nxt)
			{	printf("\t%d - %2d,%2d\n",
					b->btyp,
					b->enter?b->enter->tag:0,
					b->leave?b->leave->tag:0);
			}
			sep[ix].T_stop++;
			t->a = new_lex(STOP, 0, 0);
			break;
		}
		t->a = b->leave;
		t->b = 0;
		break;
	case GOTO:
		t->a = find_label(t->lft->s);
		if (!t->a)
		{	t->a = new_lex(STOP, 0, 0);
			sep[ix].T_stop++;
			show_error(stderr, t->lnr);	
		}
		t->b = 0;
		break;
	case FUNCTION:
		t->a = t->c;
		break;
	case RETURN:
		b = block[ix];
		while (b && b->btyp != CALL)
		{	b = b->nxt;
		}
		t->a = b?b->leave:0;
		t->b = 0;
		break;
	default:
		b = block[ix];
		if (!b)
		{	t->a = t->b = 0;
			break;
		}
		if (b->btyp == WHILE)
		{	t->a = b->enter;
		} else
		{	t->a = b->leave;
		}
		break;
	}
}

static void
yyerror(const char *s)
{
	printf("line %d: %s ", p_lnr, s);
	if (yylval)
	{	if (yylval->typ == EOF)
		{	printf("near EOF\n");
		} else
		{	tok2txt(yylval, stdout);
		}
	} else
	{	printf("near '%s'\n", yytext);
	}
	sep[0].T_stop++;
}

static int
yylex(void)
{	int n = prog_lex();

	if (p_debug == 1)
	{	tok2txt(yylval, stdout);
	}
	return n;
}

static void
eval_eq(int eq, Rtype *a, Rtype *rv)	// eq=1: EQ, eq=0: NE
{
	if (a->rtyp != rv->rtyp)
	{	// can happen for a failed array lookup
		// e.g. . == 0 or . != 0
		if (a->rtyp == VAL
		&&  rv->rtyp == STR
		&&  rv->s
		&&  isdigit((uchar) rv->s[0]))
		{	rv->rtyp = VAL;
#ifdef C_FLOAT
			rv->val = atof(rv->s);
#else
			rv->val = atoi(rv->s);
#endif
		} else if (rv->rtyp == VAL
		&& a->rtyp == STR
		&& a->s
		&& isdigit((uchar) a->s[0]))
		{	a->rtyp = VAL;
#ifdef C_FLOAT
			a->val = atof(a->s);
#else
			a->val = atoi(a->s);
#endif
		} else
		{	rv->rtyp = VAL;
			rv->val  = eq?0:1;
			return;
		}
	}
	rv->rtyp = VAL;
	switch (a->rtyp) {
	case STR:
		if (!a->s)
		{	a->s = "";
		}
		// V4.4: if we compare a token text (as a string) with another string
		// as in .txt == "\\"
		// the token could be a single character "\" but the comparison text
		// cannot be written to match that, it'll be "\\"
		// the next if handles this special case:
		if (a->s[0]  == '\\' && a->s[1]  == '\0'
		&&  rv->s[0] == '\\' && rv->s[1] == '\\' && rv->s[2] == '\0')
		{	rv->val = (eq)?1:0;
			break;
		}
		if (eq)
		{	rv->val = (strcmp(a->s, rv->s) == 0);
		} else
		{	rv->val = (strcmp(a->s, rv->s) != 0);
		}
		break;
	case VAL:
		if (eq)
		{	rv->val = (a->val == rv->val);
		} else
		{	rv->val = (a->val != rv->val);
		}
		break;
	case PTR:
		if (eq)
		{	rv->val = (a->ptr == rv->ptr);
		} else
		{	rv->val = (a->ptr != rv->ptr);
		}
		break;
	default:
		yyerror("bad eq/ne types");
		break;
	}
}

void
what_type(FILE *fd, Renum t)
{
	switch (t) {
	case VAL:
		fprintf(fd, "number");
		break;
	case STR:
		fprintf(fd, "string");
		break;
	case PTR:
		fprintf(fd, "pointer");
		break;
	case STP:
		fprintf(fd, "stop");
		break;
	case PRCD:
		fprintf(fd, "proceed");
		break;
	default:
		fprintf(fd, "-unknown-");
		break;
	}
}

#define Assert(s, e, q)	\
	if (!(e))	\
	{	if (Ncore > 1) fprintf(stderr, "(%d) ", ix);	\
		fprintf(stderr, "line %d: %s: expected %s, in ", q->lnr, s, #e); \
		tok2txt(q, stderr); \
		show_error(stderr, q->lnr); \
		rv->rtyp = STP; \
		sep[ix].T_stop++;	\
		return;		\
	}

static void
set_var(Lextok *q, Rtype *rv, const int ix)
{	Var_nm *n;

	assert(ix >= 0 && ix < Ncore);
	Assert("set_var", q->typ == NAME, q);
	n = mk_var(q->s, rv->rtyp, ix);

	if (!rv->rtyp)
	{	rv->rtyp = n->rtyp;
	}

	if (n->rtyp != rv->rtyp)
	{	if (sep[ix].Verbose>1)
		{	fprintf(stderr, "\nline %d: warning: type coercion '%s'",
				q->lnr, q->s);
			fprintf(stderr, " from "); what_type(stderr, n->rtyp);
			fprintf(stderr, " to "); what_type(stderr, rv->rtyp);
			fprintf(stderr, "\n");
		}
		n->rtyp = rv->rtyp;
	}

	if (rv->rtyp == n->rtyp)
	{	switch (n->rtyp) {
		case STR:
			n->s = rv->s;
			break;
		case VAL:
			n->v = rv->val;
			break;
		case PTR:
			if (rv->ptr)
			{	n->pm = rv->ptr;
			} else
			{	n->pm = &none;
				n->pm->seq = 0;
			}
			break;
		default:
			break;
		}
		return;
	}

	fprintf(stderr, "line %d: error: variable '%s' has type '",
		q->lnr, q->s);
	what_type(stderr, n->rtyp);
	fprintf(stderr, "' not '");
	what_type(stderr, rv->rtyp);
	fprintf(stderr, "'\n");
	sep[ix].T_stop++;
	rv->rtyp = STP;
}

static Var_nm *
get_var(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Var_nm *n = 0;
	Rtype tmp;

	if (q)
	{	assert(ix >= 0 && ix < Ncore);

		if (q->typ == NAME)
		{	if (q->core)	// qualified name
			{	eval_prog(ref_p, q->core, &tmp, ix);
				assert(tmp.rtyp == VAL);
				n = check_var(q->s, tmp.val);
			} else
			{	if (q->s)
				{	n = mk_var(q->s, 0, ix);
				} else
				{	return n;
			}	}
			rv->rtyp = n->rtyp;
		} else
		{	if (q->typ == '['	// array
			&&  q->lft
			&&  q->lft->typ == NAME) // index is q->rgt
			{	static Var_nm vtmp;
				// try to cover a case that fail otherwise
				// as in: Name[index].mark = 9
				eval_prog(ref_p, q, rv, ix);
				if (rv->rtyp == PTR)
				{	// if succeeds, and a PTR, we have
					// something that can be returned as
					// a dummy variable of type PTR, so
					// that it can be referenced elsewhere
					memset(&vtmp, 0, sizeof(Var_nm));
					vtmp.rtyp = PTR;
					vtmp.pm = rv->ptr;
					vtmp.nm = "noname";
					return &vtmp;	// dubious but static
				} else
				{	static Prim notoken;
					memset(&notoken, 0, sizeof(Prim));
					vtmp.rtyp = PTR;
					vtmp.pm = &notoken;
					vtmp.nm = "nothing";
					return &vtmp;		
				}
			}

			if (q->lft
			&&  q->lft->typ == NAME
			&&  q->rgt
			&&  (q->rgt->typ == JMP || q->rgt->typ == BOUND))
			{	// static Prim notoken;
				// memset(&notoken, 0, sizeof(Prim));
				// refers to an aatribute of a non-token name
				return get_var(ref_p, q->lft, rv, ix);	// new 2024/3/14
			}

			if (Ncore > 1) fprintf(stderr, "(%d) ", ix);
			fprintf(stderr, "line %d: unexpected variable type %d, in ", q->lnr, q->typ);
			tok2txt(q, stderr);
			show_error(stderr, q->lnr);
			rv->rtyp = STP;
			sep[ix].T_stop++;
		}
	}
#if 0
	if (n)
	{	printf("get_var %s, depth %d\n", n->nm, n->cdepth);
	}
#endif
	return n;
}

static void
split(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	// q->lft: source string to split on commas
	// q->rgt: name of target array,
	//  create if it doesn't exist, unset if it exists
	// returns nr of fields
	Rtype a, b, c;
	// q->s == string to split on, defaults to ","

	if (strlen(q->s) != 1)
	{	fprintf(stderr, "error: split argument '%s' is not a single character\n", q->s);
		rv->rtyp = STP;
		return;
	}

	assert(q->lft && q->rgt);
	eval_prog(ref_p, q->lft, &a, ix);
	eval_prog(ref_p, q->rgt, &b, ix);

	if (a.rtyp != STR)
	{	fprintf(stderr, "error: 1st arg of split is not a string\n");
		rv->rtyp = STP;
		return;
	}
	if (q->rgt->typ != NAME)
	{	fprintf(stderr, "error: 2nd arg of split is not a name %d, but %d\n", NAME, q->rgt->typ);
		rv->rtyp = STP;
		return;
	}

	rv->val = do_split(a.s, q->rgt->s, q->s, &c, ix);	// cobra_array.c
	rv->rtyp = VAL;						// nr of fields
}

static void
gsub(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	// q->lft->lft: text to be replaced
	// q->lft->rgt: replacement text
	// q->rgt: target string
	Rtype a, b, c;
	int cnt = 0;
	char *p, *r;

	assert(q->lft && q->lft->lft && q->lft->rgt && q->rgt);
	eval_prog(ref_p, q->lft->lft, &a, ix);
	if (a.rtyp != STR || strlen(a.s) == 0)
	{	fprintf(stderr, "error: 1st arg of gsub is not a string, or empty\n");
		rv->rtyp = STP;
		return;
	}
	eval_prog(ref_p, q->lft->rgt, &b, ix);
	if (b.rtyp != STR)
	{	fprintf(stderr, "error: 2nd arg of gsub is not a string\n");
		rv->rtyp = STP;
		return;
	}
	eval_prog(ref_p, q->rgt, &c, ix);
	if (b.rtyp != STR || strlen(c.s) == 0)
	{	fprintf(stderr, "error: 3rd arg of gsub is not a string\n");
		rv->rtyp = STP;
		return;
	}
	rv->rtyp = STR;

	p = c.s;
	while ((r = strstr(p, a.s)) != NULL)
	{	cnt++;
		p = r + strlen(a.s);
	}
	if (cnt == 0)
	{	rv->s = c.s;
		return;
	}
	rv->s = (char *) hmalloc(strlen(c.s) + cnt * (strlen(b.s) - strlen(a.s))  + 1, ix, 140);

	p = c.s;
	while (strlen(p) > 0 && (r = strstr(p, a.s)) != NULL)
	{	int d = *r;
		*r = '\0';
		strcat(rv->s, p);
		strcat(rv->s, b.s);
		*r = d;
		p = r + strlen(a.s);
	}
	if (strlen(p) > 0)
	{	strcat(rv->s, p);
	}
}

static char *
strrstr(const char *haystack, const char *needle)
{	char *p = NULL, *q;

	do {	q = p;
		p = strstr(haystack, needle);
	} while (p);

	return q;
}

static void
do_common(Prim **ref_p, Lextok *q, Rtype *rv, int which, const int ix)
{	Rtype a;
	char *ptr;
	// q->s == string to find

	if (q->s == 0 || strlen(q->s) == 0)
	{	fprintf(stderr, "error: %s bad argument '%s'\n",
			(which == STRSTR)?"strstr":"strrstr", q->s);
		rv->rtyp = STP;
		return;
	}

	assert(q->lft && !q->rgt);
	eval_prog(ref_p, q->lft, &a, ix);

	if (a.rtyp != STR)
	{	fprintf(stderr, "error: 1st arg of str[r]chr is not a string\n");
		rv->rtyp = STP;
		return;
	}
	if (which == STRSTR)
	{	ptr = strstr(a.s, q->s);
	} else
	{	ptr = strrstr(a.s, q->s);
	}

	if (!ptr)
	{	rv->val = 0;
	} else
	{	rv->val = 1 + (int) (ptr - a.s);
	}
	rv->rtyp = VAL;		// index of first or last match
}

static void
do_strstr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)	// index of q->s in q->lft
{
	do_common(ref_p, q, rv, STRSTR, ix);
}

static void
do_strrstr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
	do_common(ref_p, q, rv, STRRSTR, ix);
}

static void
do_strcmp(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Rtype a, b;

	assert(q->lft && q->rgt);
	eval_prog(ref_p, q->lft, &a, ix);
	if (a.rtyp != STR)
	{	fprintf(stderr, "error: 1st arg of strcmp is not a string\n");
		show_error(stderr, q->lnr);
		sep[ix].T_stop++;
		rv->rtyp = STP;
		return;
	}
	eval_prog(ref_p, q->rgt, &b, ix);
	if (b.rtyp != STR)
	{	fprintf(stderr, "error: 2nd arg of strcmp is not a string\n");
		show_error(stderr, q->lnr);
		sep[ix].T_stop++;
		rv->rtyp = STP;
		return;
	}
	rv->rtyp = VAL;
	rv->val  = strcmp(a.s, b.s);
}

static void
substr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	// q->lft: string
	// q->rgt->lft: starting index
	// q->rgt->rgt: nr of chars
	Rtype a, b, c;

	assert(q->lft && q->rgt);
	assert(q->rgt->lft && q->rgt->rgt);

	eval_prog(ref_p, q->lft, &a, ix);
	eval_prog(ref_p, q->rgt->lft, &b, ix);
	eval_prog(ref_p, q->rgt->rgt, &c, ix);

	rv->rtyp = STR;
	rv->s = "?";

	if (a.rtyp != STR)
	{	fprintf(stderr, "error: 1st arg of substr is not a string\n");
		rv->rtyp = STP;
		return;
	}

	if (b.rtyp != VAL
	||  c.rtyp != VAL)
	{	fprintf(stderr, "error: 2nd or 3rd arg of substr is not a value\n");
		rv->rtyp = STP;
		return;
	}

	if (strlen(a.s) <= b.val)
	{	rv->s = "";
		return;
	}
	rv->s = (char *) hmalloc((c.val+1) * sizeof(char), ix, 132);		// substr
	strncpy(rv->s, &a.s[(int) b.val], c.val);
	return;
}

static int
nr_marks_int(int a, const int ix)
{
	global_n = a;
	nr_marks_range((void *) &ix);
	return tokrange[ix]->param;
}

static char *
disambiguate(const char *s, const int ix)	// autosar checker support fct, rule M2-10-1
{	char *m, *om;
	const char *os = s;

	if (!s || *s == '\0') { return ""; }

	om = m = (char *) hmalloc(strlen(s)+1, ix, 69);

	while (*s != '\0')
	{	*m = (char) tolower((int) *s);
		switch (*s) {
		case '_': // skip
			m--;
			break;
		case 'O':		// uppercase O
		case 'o':		// lowercase o
			*m = '0';	// zero
			break;
		case 'I':
		case 'l':
			*m = '1';
			break;
		case 'S':
			*m = '5';
			break;
		case 'Z':
			*m = '2';
			break;
		case 'B':
			*m = '8';
			break;
		case 'r':
			if (*(s+1) == 'n')
			{	*m = 'm';
				s++;
			}
			break;	
		default:
			break;
		}
		m++;
		s++;
	}
	*m = '\0';

	if (verbose)
	{	printf("disambiguate: '%s' -> '%s'\n", os, om);
	}
	return om;
}

static void
print_args(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	FILE *tfd = (track_fd) ? track_fd : stdout;

	assert(ix >= 0 && ix < Ncore);
	if (!q)
	{	return;
	}
	switch (q->typ) {
	case ARG:
		print_args(ref_p, q->lft, rv, ix);
		print_args(ref_p, q->rgt, rv, ix);
		return;
	case MARKS:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("marks", rv->rtyp == VAL, q->lft);
		rv->val = nr_marks_int((int) rv->val, ix);
		fprintf(tfd, "%d", (int) rv->val);
		return;
	case INT:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("toint", rv->rtyp == STR, q->lft);
#ifdef C_FLOAT
		rv->val = (C_TYP) round(atof(rv->s));
#else
		rv->val = (C_TYP) atoi(rv->s);
#endif
		fprintf(tfd, "%d", (int) rv->val);
		return;
	case FLOAT:
#ifdef C_FLOAT
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("tofloat", rv->rtyp == STR, q->lft);
		rv->val = (C_TYP) atof(rv->s);
		fprintf(tfd, "%f", rv->val);
		return;
#else
		fprintf(stderr, "error: cobra was compiled with NOFLOAT\n");
		goto error_case;
#endif
	case SIZE:
		fprintf(tfd, "%d", q->rgt?array_sz(q->rgt->s, ix):0);
		return;
	case DISAMBIGUATE:
		{ Var_nm *n = get_var(ref_p, q->rgt, rv, ix);
		  Assert("disambiguate", rv->rtyp == STR, q->rgt);
		  fprintf(tfd, "%s",  disambiguate((char *) n->s, ix));
		}
		return;
	case RETRIEVE:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("retrieve", rv->rtyp == VAL, q->lft);
		fprintf(tfd, "%s", array_ix(q->rgt->s, (int) rv->val, ix));
		return;
	case SUBSTR:
		substr(ref_p, q, rv, ix);
		fprintf(tfd, "%s", rv->s);
		return;
	case SPLIT:
		split(ref_p, q, rv, ix);
		fprintf(tfd, "%s", rv->s);	// tab separated fields
		return;
	case GSUB:
		gsub(ref_p, q, rv, ix);
		fprintf(tfd, "%s", rv->s);
		return;
	case STRSTR:
		do_strstr(ref_p, q, rv, ix);
		fprintf(tfd, "%d", (int) rv->val);
		return;
	case STRRSTR:
		do_strrstr(ref_p, q, rv, ix);
		fprintf(tfd, "%d", (int) rv->val);
		return;
	case STRCMP:
		do_strcmp(ref_p, q, rv, ix);
		fprintf(tfd, "%d", (int) rv->val);
		return;
	case STRLEN:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("strlen", rv->rtyp == STR, q->lft);
		rv->rtyp = VAL;
		rv->val = (int) strlen(rv->s);
		break;
	case NAME:
		if (q->rgt)	// q.? on q->rgt
		{	eval_prog(ref_p, q->rgt, rv, ix);
		} else		// string variable
		{	eval_prog(ref_p, q, rv, ix);
		}
		break;
	default:
		eval_prog(ref_p, q, rv, ix);
		break;
	}

	switch (rv->rtyp) {
	case VAL:
#ifdef C_FLOAT
		if (((int) rv->val) == rv->val)
		{	fprintf(tfd, "%d", (int) rv->val);
		} else
		{	fprintf(tfd, "%.2f", rv->val);	// adjust precision
		}
#else
		fprintf(tfd, "%d", rv->val);
#endif
		break;
	case PTR:
		fprintf(tfd, "%p", (void *) rv->ptr);
		break;
	case STR:
		if (rv->s && strchr(rv->s, '\\'))
		{ char *s;
		  if (rv->s[1] == '\0')	// a single backslash character
		  {	fprintf(tfd, "\\");
		  } else
		  {	int in_single = 0;
			int in_double = 0;
			// print \\ as is, but drop the \ in front of
			// other characters like \n or \t
			// unless enclosed in quotes
			for (s = rv->s; *s != '\0'; s++)
		  	{	if (s == rv->s
				||  *(s-1) != '\\')
				{	if (*s == '"')
					{	in_double = 1 - in_double;
					} else if (*s == '\'')
					{	in_single = 1 - in_single;
				}	}
				if (in_single
				||  in_double
				||  *s != '\\'
				||  *(s+1) == '\\')
				{	fprintf(tfd, "%c", *s);
					if (*s == '\\')
					{	s++;
					}
		  }	}	}
		} else
		{ fprintf(tfd, "%s", rv->s);
		}
		break;
	default:
		break; // cannot happen
	}
}

static int
format_string(Lextok *q)
{	char *s;

	while (q && q->typ == ARG)
	{	q = q->lft;
	}

	if (q
	&&  q->typ == STRING)
	for (s = q->s; *s != '\0'; s++)
	{	if (*s == '%')
		{	s++;
			while (isdigit((int) *s)
			   ||  *s == '.')
			{	s++;
			}
			if (*s == 'd'
			||  *s == 's'
			||  *s == 'f')
			{	return 1;
	}	}	}

	return 0;
}

typedef struct ArgLst ArgLst;
struct ArgLst {
	Lextok *e;
	ArgLst *nxt;
};
static ArgLst *argfrst;
static ArgLst *arglast;
static int argcnt;

static void
addargs(Lextok *q)
{	ArgLst *n;

	if (q->typ == ARG)
	{	addargs(q->lft);
		addargs(q->rgt);
	} else
	{	argcnt++;
		n = (ArgLst *) emalloc(sizeof(ArgLst), 150);
		n->e = q;
		if (arglast)
		{	arglast->nxt = n;
			arglast = n;
		} else
		{	argfrst = arglast = n;
	}	}
}
static void convert2string(Prim **, Lextok *, Rtype *, const int);

static void
print_format(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	FILE *tfd = (track_fd) ? track_fd : stdout;
	ArgLst *w;
	char *s;
	int minwidth = 0;
	int precision = 0;
	char fms[64];

	arglast = argfrst = (ArgLst *) 0;
	argcnt = 0;
	addargs(q);

	assert(argcnt > 1 && argfrst->e && argfrst->e->typ == STRING);

	// if there are fewer arguments than format specifiers:
	//   the extra format specifiers are printed as is
	// formats recognized:
	//	%d, %s, %f
	//	%4d %4s %4f		minwidth of 4, padded on left with spaces
	//	%.4d %.4s %.4f		maxwidth of 4, for %f nr of decimals
	//	%5.4d %5.4s %5.4f	both

	s = argfrst->e->s;	// the format string
	w = argfrst->nxt;	// the first argument
	for ( ; *s != '\0'; s++)
	{	if (*s == '%' && w != NULL)
		{	minwidth = 0;
			precision = 0;
			 if (isdigit((int) *(s+1)))
			{	minwidth = atoi(s+1);
				while (isdigit((int) *(s+1)))
				{	s++;
			}	}
			if (*(s+1) == '.')
			{	s++;
				if (!isdigit((int) *(s+1)))
				{	fprintf(stderr, "error: format, unexpected '.'\n");
					show_error(stderr, q->lnr);
					return;
				}
				precision = atoi(s+1);
				while (isdigit((int) *(s+1)))
				{	s++;
			}	}
			if (minwidth)
			{	if (precision)
				{	sprintf(fms, "%%%d.%d", minwidth, precision);
				} else
				{	sprintf(fms, "%%%d", minwidth);
				}
			} else if (precision)
			{	sprintf(fms, "%%.%d", precision);
			} else
			{	strcpy(fms, "%");
			}
			switch (*(s+1)) {
			case 'd':
				strcat(fms, "d");
				eval_prog(ref_p, w->e, rv, ix);
				switch (rv->rtyp) {
				case VAL: fprintf(tfd, fms, (int) rv->val); break;
				case STR: fprintf(tfd, fms, (int) atoi(rv->s)); break;
				case PTR: fprintf(tfd, fms, (long) rv->ptr); break;
				default:  fprintf(tfd, fms, 0); break;
				}
				s++;
				w = w->nxt;
				argcnt--;
				continue;
			case 's':
				strcat(fms, "s");
				convert2string(ref_p, w->e, rv, ix);
				fprintf(tfd, fms, rv->s);
				s++;
				w = w->nxt;
				argcnt--;
				continue;
			case 'f':
				strcat(fms, "f");
				eval_prog(ref_p, w->e, rv, ix);
				switch (rv->rtyp) {
				case VAL: fprintf(tfd, fms, (float) rv->val); break;
				case STR: fprintf(tfd, fms, (float) atof(rv->s)); break;
				case PTR: fprintf(tfd, fms, (long) rv->ptr); break;
				default:  fprintf(tfd, fms, 0); break;
				}
				s++;
				w = w->nxt;
				argcnt--;
				continue;
			default:
				break;
		}	}
		if (*s != '\0')
		{	fprintf(tfd, "%c", *s);
		}
	}
	if (w)
	{	fprintf(stderr, "error: %d too many arguments for format\n", argcnt-1);
		show_error(stderr, q->lnr);
	}
}

static void
push_context(Lextok *ent, Lextok *out, int ix, int n)
{	Block *b;

	if (0 && sep[ix].P_debug == 2)
	{	printf("Push(%d:%d) N%d N%d\n", ix, n,
			ent?ent->tag:-1,
			out?out->tag:-1);
	}

	assert(ix >= 0 && ix < Ncore);

	if (b_free[ix])
	{	b = b_free[ix];
		b_free[ix] = b->nxt;
	} else
	{	if (Ncore != 1)
		{	b = (Block *) hmalloc(sizeof(Block), ix, 133);
		} else
		{	b = (Block *) emalloc(sizeof(Block), 81);
	}	}

	if (ent && ent->typ == IF2)
	{	b->btyp = IF2;
	} else
	{	b->btyp = 0;
	}
	b->enter  = ent;
	b->leave  = out;
	b->nxt    = block[ix];
	block[ix] = b;
}

static void
bfree(Block *b, int ix)
{
	assert(b);
	assert(ix >= 0 && ix < Ncore);

	b->nxt = b_free[ix];
	b_free[ix] = b;
}

static Block *
pop_context(int ix, int n)
{	Block *b;

	assert(ix >= 0 && ix < Ncore);

	if (!block[ix])
	{	return (Block *) 0;
	}
	b = block[ix];
	if (0 && sep[ix].P_debug == 2)
	{	printf("	Pop(%d:%d) N%d N%d", ix, n,
			b->enter?b->enter->tag:-1,
			b->leave?b->leave->tag:-1);
		if (b->btyp == WHILE)
		{	printf(" <while>");
		}
		printf("\n");
	}
	block[ix] = block[ix]->nxt;
	return b;
}

static void
str2val(Rtype *rv)
{
	if (rv->rtyp == STR
	&&  isdigit((uchar) rv->s[0]))
	{	rv->rtyp = VAL;
#ifdef C_FLOAT
		rv->val = atof(rv->s);
#else
		rv->val = atoi(rv->s);
#endif
	} else if (!rv->rtyp)
	{	rv->rtyp = VAL;
		rv->val  = 0;
	}
}

static void
val2str(Rtype *rv, const int ix)
{	int aw = 64;

	if (rv->rtyp == VAL)
	{	if (rv->val >= 0 && rv->val <= 9)
#ifdef C_FLOAT
		if (((int) rv->val) == rv->val)
#endif
		{       rv->s = nr_tbl[(int) rv->val];
			rv->rtyp = STR;
                        return;
                }
                if (rv->val >= 0)
                {       if (rv->val < 1000)
                        {       aw = 4;
                        } else if (rv->val < 10000000)
                        {       aw = 8;
                }       }
#ifdef C_FLOAT
		// was: if (has_lock[ix] == PRINT)
		if (((int) rv->val) == rv->val)
		{	rv->s = (char *) hmalloc(aw, ix, 135); // val2str
			snprintf(rv->s, aw, "%d", (int) rv->val);
		} else
		{	aw += 8;
			rv->s = (char *) hmalloc(aw, ix, 135);	// val2str
			snprintf(rv->s, aw, "%f", rv->val);
		}
#else
                rv->s = (char *) hmalloc(aw, ix, 135);  // val2str
                snprintf(rv->s, aw, "%d", rv->val);     // val2str
#endif
	} else if (!rv->rtyp)
	{	rv->s = "";
	}
	rv->rtyp = STR;
}

typedef struct R_S R_S;
struct R_S {
	char *s;
	R_S *nxt;
};

#define MAXSTR	4096
#define MINSTR	  16

static R_S *r_str[MAXSTR];
static R_S *r_free;

#ifdef RECYCLE_STR
static void
recycle_str(char *s, const int ix)
{	int n = strlen(s)+1;
	R_S *r;

	if (n >= MINSTR && n < MAXSTR)
	{	if (r_free != NULL)
		{	r = r_free;
			r_free = r_free->nxt;
		} else
		{	r = (R_S *) hmalloc(sizeof(R_S), ix, 150);
		}
		r->s = s;
		r->nxt = r_str[n];
		r_str[n] = r;
	}
}
#endif

static void
plus(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)	// strings or values
{	Rtype tmp;
	memset(&tmp, 0, sizeof(Rtype));

	assert(ix >= 0 && ix < Ncore);

	eval_prog(ref_p, q->lft, &tmp, ix);
	eval_prog(ref_p, q->rgt,   rv, ix);

	if (tmp.rtyp == STP
	||  rv->rtyp == STP)
	{	return;
	}

	if (!tmp.rtyp)
	{	tmp.rtyp = VAL;
		tmp.val = 0;
	}
	if (!rv->rtyp)
	{	rv->rtyp = VAL;
		rv->val = 0;
	}

	if (tmp.rtyp == VAL
	&&  rv->rtyp == STR)
	{	str2val(rv);
	} else if (tmp.rtyp == STR
	&&  rv->rtyp == VAL)
	{	val2str(rv, ix);
	}

	Assert("plus1", tmp.rtyp == rv->rtyp, q->lft);
	Assert("plus2", tmp.rtyp == VAL || tmp.rtyp == STR, q->rgt);

	if (tmp.rtyp == VAL)
	{	rv->val = tmp.val + rv->val;
	} else if (tmp.rtyp == STR)
	{	int n = strlen(tmp.s) + strlen(rv->s) + 1;
		char *s;
		if (n < MAXSTR && r_str[n] != NULL)
		{	R_S *r_p = r_str[n];
			s = r_str[n]->s;
			assert(strlen(s) == n-1);
			r_str[n] = r_str[n]->nxt;

			r_p->nxt = r_free;
			r_free = r_p;
		} else
		{	s = (char *) hmalloc(n, ix, 134);	// plus
		}
		snprintf(s, n, "%s%s", tmp.s, rv->s);		// plus
#ifdef RECYCLE_STR
		// noticed that some of these strings pointed to
		// are not always constant
		if (strlen(rv->s) >= MINSTR)
		{	recycle_str(rv->s, ix);
		}
		if (strlen(tmp.s) >= MINSTR)
		{	recycle_str(tmp.s, ix);
		}
#endif
		rv->s = s;
	} else
	{	fprintf(stderr, "line %d: error: invalid addition attempt\n", q->lnr);
		rv->rtyp = STP;
		sep[ix].T_stop++;
	}
}

static void
Binexp(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Rtype tmp;
				
	eval_prog(ref_p, q->lft, &tmp, ix);
	if (tmp.rtyp == STP) { return; }
	str2val(&tmp);
	if (tmp.rtyp != VAL)
	{	printf("%d Binexp='	lft: ", q->lnr);
		tok2txt(q->lft, stdout);
		printf(" 	'**'	rgt: ");
		tok2txt(q->rgt, stdout);
	}
	Assert("Binexp", tmp.rtyp == VAL, q->lft);
	eval_prog(ref_p, q->rgt, rv, ix);
	if (rv->rtyp == STP) { return; }
	str2val(rv);
	Assert("Binexp", rv->rtyp == VAL, q->rgt);
	rv->val = (C_TYP) pow( (double) tmp.val, (double) rv->val);
}

// for | & << >> ^
#define fbinop(op)				\
	eval_prog(ref_p, q->lft, &tmp, ix);	\
	if (tmp.rtyp == STP) { break; }		\
	str2val(&tmp); 				\
	if (tmp.rtyp != VAL) { \
		printf("%d binop='	lft: ", q->lnr); \
		tok2txt(q->lft, stdout); \
		printf(" 	'%s'	rgt: ", #op); \
		tok2txt(q->rgt, stdout); \
	} \
	Assert("binop1", tmp.rtyp == VAL, q->lft);	\
	eval_prog(ref_p, q->rgt, rv, ix);	\
	if (rv->rtyp == STP) { break; }		\
	str2val(rv); 				\
	Assert("binop2", rv->rtyp == VAL, q->rgt);	\
	rv->val = ((int)tmp.val) op ((int)rv->val)

#define binop(op)				\
	eval_prog(ref_p, q->lft, &tmp, ix);	\
	if (tmp.rtyp == STP) { break; }		\
	str2val(&tmp); 				\
	if (tmp.rtyp != VAL) { \
		printf("%d binop='	lft: ", q->lnr); \
		tok2txt(q->lft, stdout); \
		printf(" 	'%s'	rgt: ", #op); \
		tok2txt(q->rgt, stdout); \
	} \
	Assert("binop1", tmp.rtyp == VAL, q->lft);	\
	eval_prog(ref_p, q->rgt, rv, ix);	\
	if (rv->rtyp == STP) { break; }		\
	str2val(rv); 				\
	Assert("binop2", rv->rtyp == VAL, q->rgt);	\
	rv->val = tmp.val op rv->val

// for %
#define rfbinop(op)				\
	eval_prog(ref_p, q->lft, &tmp, ix);	\
	if (tmp.rtyp == STP) { break; }		\
	if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", #op); } \
	Assert("rbinop1", tmp.rtyp == VAL, q->lft);	\
	eval_prog(ref_p, q->rgt, rv, ix);	\
	if (rv->rtyp == STP) { break; }		\
	Assert("rbinop2", rv->rtyp == VAL && rv->val != 0, q->rgt); \
	rv->val = ((int)tmp.val) op ((int)rv->val)

#define rbinop(op)				\
	eval_prog(ref_p, q->lft, &tmp, ix);	\
	if (tmp.rtyp == STP) { break; }		\
	if (tmp.rtyp != VAL) { printf("rbinop='%s'\t", #op); } \
	Assert("rbinop1", tmp.rtyp == VAL, q->lft);	\
	eval_prog(ref_p, q->rgt, rv, ix);	\
	if (rv->rtyp == STP) { break; }		\
	Assert("rbinop2", rv->rtyp == VAL && rv->val != 0, q->rgt); \
	rv->val = tmp.val op rv->val

#define unop(op)				\
	eval_prog(ref_p, q->rgt, rv, ix);	\
	str2val(rv);				\
	Assert("unop", rv->rtyp == VAL, q->rgt);	\
	rv->val = op rv->val

static void
match_anywhere(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{	char *y;

	if (q->rgt->typ == NAME)
	{	rv->val = 0;
		y = p?p->txt:"";
		while ((y = strstr(y, q->rgt->s)) != NULL)
		{	rv->val++;
			y++;
		}
		return;
	}
	eval_prog(ref_p, q->rgt, rv, ix);
	switch (rv->rtyp) {
	case STR:
		rv->rtyp = VAL;
		rv->val = 0;
		y = p?p->txt:"";
		while ((y = strstr(y, rv->s)) != NULL)
		{	rv->val++;
			y++;
		}
		break;
	case VAL:
		rv->val = ~((int)(rv->val));
		break;
	default:
		assert(ix >= 0 && ix < Ncore);
	  	printf("bad arg to ~, saw: ");
		tok2txt(q->rgt, stdout);
		printf("\n");
		sep[ix].T_stop++;
		rv->rtyp = STP;
		break;
	}
}

static void
match_at_start(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{
	if (q->rgt->typ == NAME)
	{	rv->val = 0;
		if (strncmp(p?p->txt:"", q->rgt->s, strlen(q->rgt->s)) == 0)
		{	rv->val = 1;
		}
		return;
	}
	eval_prog(ref_p, q->rgt, rv, ix);
	if (rv->rtyp == STR)
	{	rv->rtyp = VAL;
		rv->val  = 0;
		if (strncmp(p?p->txt:"", rv->s, strlen(rv->s)) == 0)
		{	rv->val = 1;
		}
	} else
	{	rv->rtyp = STP;
	  	printf("bad arg to ^, saw: ");
		tok2txt(q->rgt, stdout);
		printf("\n");
		assert(ix >= 0 && ix < Ncore);
		sep[ix].T_stop++;
	}
}

static void
do_and(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Rtype tmp;
	memset(&tmp, 0, sizeof(Rtype));

	assert(ix >= 0 && ix < Ncore);
	eval_prog(ref_p, q->lft, &tmp, ix);
	Assert("lhs &&", tmp.rtyp == VAL, q->lft);
	if (!tmp.val)
	{	rv->val = 0;	// shortcut
		return;
	}
	eval_prog(ref_p, q->rgt, rv, ix);
	if (rv->rtyp == PTR
	&&  rv->ptr != NULL
	&&  q->rgt->typ == '[')
	{	rv->val = rv->ptr->mark;
		rv->rtyp = VAL;
	}
	Assert("rhs &&", rv->rtyp == VAL, q->rgt);
}

static void
do_or(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Rtype tmp;
	memset(&tmp, 0, sizeof(Rtype));

	assert(ix >= 0 && ix < Ncore);
	eval_prog(ref_p, q->lft, &tmp, ix);
	Assert("OR1", tmp.rtyp == VAL, q->lft);
	if (tmp.val)
	{	rv->val = 1;	// shortcut
		return;
	}
	eval_prog(ref_p, q->rgt, rv, ix);
	Assert("OR2", rv->rtyp == VAL, q->rgt);
}

#define LHS	q->lft
#define RHS	q->rgt

static void
do_incr_decr(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{	Rtype tmp;
	memset(&tmp, 0, sizeof(Rtype));
	assert(ix >= 0 && ix < Ncore);
	// LHS must store a value, like .mark or q.mark

	if (LHS->typ == '[')
	{	Assert("++/--", LHS->lft && (LHS->lft->typ == NAME), LHS->lft);

		tmp.s = derive_string(ref_p, LHS->rgt, ix, 0);
		tmp.rtyp = STR;

		if (LHS->core)
		{	fprintf(stderr, "error: invalid incr/decr of %s[%s] ^ expr\n",
				LHS->lft->s, tmp.s);
			rv->rtyp = STP;
			show_error(stderr, q->lnr);
			return;
		}

		if (!incr_aname_el(LHS->lft, &tmp, q->typ, rv, ix))	// do_incr LHS->lft->s: array name
		{	fprintf(stderr, "error: unexpected array type: expected value\n");
			show_error(stderr, q->lnr);
			rv->rtyp = STP;
		}
		return;
	}

	if (LHS->typ != '.'
	|| !LHS->rgt
	|| LHS->rgt->typ != MARK
	|| RHS)
	{	if (LHS->typ == NAME)
		{	Var_nm *n;
			n = get_var(ref_p, LHS, rv, ix);
			if (n->rtyp == 0)	// first use
			{	n->rtyp = VAL;
			}
			if (n->rtyp == STR && isdigit((uchar) n->s[0]))
			{	n->rtyp = VAL;
#ifdef C_FLOAT
				n->v = atof(n->s);
#else
				n->v = atoi(n->s);
#endif
			}
			if (n->rtyp == VAL)
			{	if (q->typ == INCR)
				{	rv->val = n->v + 1;
				} else if (q->typ == DECR)
				{	rv->val = n->v - 1;
				}
				n->v = rv->val;
				return;
			}
			fprintf(stderr, "line %d: error: invalid use of ++ or --, with lhs: ",
				LHS->lnr);
			tok2txt(LHS, stdout);
			fprintf(stderr, "	unexpected type: ");
			what_type(stderr, n->rtyp);
			fprintf(stderr, "\n");
		} else
		{	fprintf(stderr, "line %d: error: invalid use of ++ or -- with lhs: ",
				LHS->lnr);
			tok2txt(LHS, stderr);
		}
		rv->rtyp = STP;
		return;
	}

	eval_prog(ref_p, LHS, rv, ix);
	if (!rv->rtyp)
	{	rv->rtyp = VAL;
		rv->val  = 0;
	}
	Assert("INCR/DECR", rv->rtyp == VAL, LHS);

	if (q->typ == INCR)
	{	rv->val++;
	} else if (q->typ == DECR)
	{	rv->val--;
	}
	if (LHS->lft)	// q.mark++ or q.mark--
	{	int oval = rv->val;	// value to be assigned
		Var_nm *n = get_var(ref_p, LHS->lft, rv, ix);	// overwrites rv->val

		if (!n)
		{	rv->rtyp = STP;
			return;
		}

		if (!n->rtyp)
		{	rv->rtyp = n->rtyp = PTR; // from context
		}

		if (rv->rtyp == VAL)	// stores a value
		{	n->v = oval;	// was missing before, 8/12/24 was rv->val
			return;		// was missing before
		}

		if (rv->rtyp == PTR)
		{	Prim *z = n->pm;
			if (z)
			{	z->mark = oval;	// 8/12/24 was rv->val
				return;
			}
			fprintf(stderr, "line %d: error: incr/decr of invalid ref '%s.%s'\n",
				LHS->lnr, LHS->lft->s, LHS->rgt->s);
		} else
		{	fprintf(stderr, "line %d: error: unexpected type '", LHS->lnr);
			what_type(stderr, rv->rtyp);
			fprintf(stderr, "' in incr/decr '%s.%s'\n",
				LHS->lft->s, LHS->rgt->s);
		}
		rv->rtyp = STP;
		sep[ix].T_stop++;
		return;
	}

	if (p)	// .mark++ or .mark--
	{	p->mark = rv->val;
	}
}


static void
do_assignment(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{	Rtype tmp;
	Prim *pp;
	Lextok *qq;
	Var_nm dummy;
	memset(&tmp, 0, sizeof(Rtype));

	// restrict lhs to [q].mark = ... or . = ... or name = name:
	// LHS can be .mark or . or name
	// RHS can be .nxt, .prv, .bound, .jmp
	assert(ix >= 0 && ix < Ncore);

	if (!RHS)
	{	fprintf(stderr, "line %d: error: missing rhs in assignment\n", q->lnr);
		rv->rtyp = STP;
		return;
	}
	if (!LHS)
	{	fprintf(stderr, "line %d: error: missing lhs in assignment", q->lnr);
		rv->rtyp = STP;
		return;
	}

	if (LHS->typ == '[')
	{	Assert("set", LHS->lft && (LHS->lft->typ == NAME), LHS->lft);
		assert(RHS);
		eval_prog(ref_p, RHS, rv, ix);
		tmp.s = derive_string(ref_p, LHS->rgt, ix, 0);
		tmp.rtyp = STR;

		if (LHS->core)
		{	fprintf(stderr, "error: invalid assignment to %s[%s] ^ expr\n",
				LHS->lft->s, tmp.s);
			rv->rtyp = STP;
			show_error(stderr, q->lnr);
			return;
		}

		if (sep[ix].Verbose>2)
		{
#ifdef C_FLOAT
			fprintf(stderr, "type %d val %f %s[%s]\n",
				rv->rtyp, rv->val, LHS->lft->s, tmp.s);
#else
			fprintf(stderr, "type %d val %d %s[%s]\n",
				rv->rtyp, rv->val, LHS->lft->s, tmp.s);
#endif
		}

		// lft->s: basename
		// tmp: index
		// rv: value, string, or ptr to store
		set_aname(LHS->lft, &tmp, rv, ix);
		return;
	}

	if (LHS->typ == NAME)		// q = ... lhs
	{	eval_prog(ref_p, RHS, rv, ix);
		set_var(LHS, rv, ix);
		return;
	}

	if (LHS->typ != '.' || (LHS->lft && !LHS->rgt))
	{	printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ",
			q->lnr);
		tok2txt(LHS, stdout);
		rv->rtyp = STP;
		return;
	}

	if (LHS->rgt)	// .mark = ... , q.mark = ..., .txt = ..., q.txt = ...
	{	if (LHS->rgt->typ == TXT
		||  LHS->rgt->typ == TYP
		||  LHS->rgt->typ == FNM)
		{	eval_prog(ref_p, RHS, rv, ix);
			Assert("rhs = (a)", rv->rtyp == STR, RHS);
			if (LHS->lft)	// q.mark = ...
			{	Var_nm *n;

				switch (LHS->lft->typ) {
				case END:
				case BEGIN:
				case FIRST_T:
				case LAST_T:
					eval_prog(ref_p, LHS->lft, rv, ix);
					Assert("special", rv->rtyp == PTR, LHS->lft);
					n = &dummy;
					n->pm = rv->ptr;
					break;
				default:
					n = get_var(ref_p, LHS->lft, rv, ix);
					break;
				}

				if (rv->rtyp == 0)	// uninitialized
				{	rv->rtyp = PTR;
				}
				if (rv->rtyp == PTR)
				{	switch (LHS->rgt->typ) {
					case TXT:
						n->pm->txt = rv->s;
						n->pm->len = strlen(rv->s);
						break;
					case TYP:
						n->pm->typ = rv->s;
						break;
					case FNM:
						n->pm->fnm = rv->s;
						break;
					}
					return;
				}
				fprintf(stderr, "line %d: error: unexpected type '", LHS->lnr);
				what_type(stderr, rv->rtyp);
				fprintf(stderr, "' (%d) in assignment to '%s.%s'\n",
					rv->rtyp, LHS->lft->s, LHS->rgt->s);
				show_error(stderr, LHS->lnr);
			} else if (p)
			{	switch (LHS->rgt->typ) {
				case TXT:
					p->txt = rv->s;
					p->len = strlen(rv->s);
					break;
				case TYP:
					p->typ = rv->s;
					break;
				case FNM:
					p->fnm = rv->s;
					break;
			}	}
			return;
 		}

		if (LHS->rgt->typ == BOUND
		||  LHS->rgt->typ == PRV
		||  LHS->rgt->typ == NXT
		||  LHS->rgt->typ == JMP)
		{	Var_nm *n;
			eval_prog(ref_p, RHS, rv, ix);
			if (rv->rtyp != PTR)
			{	fprintf(stderr, "line %d: bad rhs in asgn (type %d), saw ", RHS->lnr, rv->rtyp);
				tok2txt(RHS, stderr);
				rv->rtyp = STP;
				show_error(stderr, RHS->lnr);
				return;
			}
			if (!LHS->lft)	// eg: .bound = ptr;
			{	n = &dummy;
				n->pm = p;
			} else
			{	n = get_var(ref_p, LHS->lft, &tmp, ix);
				if (!n->rtyp)			// new variable
				{	n->rtyp = PTR;		// its the q in q.mark
				}
				if (n->rtyp != PTR || !n->pm)
				{	fprintf(stderr, "line %d: error: type error in assignment to %s '",
						LHS->lnr, n->nm);
					what_type(stderr, n->rtyp);
					fprintf(stderr, "' in '%s.%s'\n", LHS->lft->s, LHS->rgt->s);
					rv->rtyp = STP;
					return;
			}	}
			switch (LHS->rgt->typ) {
			case BOUND:
				n->pm->bound = rv->ptr;
				break;
			case PRV:
				n->pm->prv = rv->ptr;
				break;
			case NXT:
				n->pm->nxt = rv->ptr;
				break;
			case JMP:
				n->pm->jmp = rv->ptr;
				break;
			}
			return;
		}

		pp = p;
		qq = LHS->rgt;

		if (LHS->typ == '.'
		&&  LHS->lft
		&&  LHS->lft->typ == NAME)	// use the token pointed to by LHS->lft
		{	Var_nm *vn;
			vn = get_var(ref_p, LHS->lft, rv, ix);
			if (!vn)
			{	fprintf(stderr, "error: no such variable\n");
				goto bad;
			}
			if (vn->rtyp != PTR)
			{	fprintf(stderr, "error: wrong variable type of %s (saw %d, expecting token ref %d)\n",
					vn->nm, vn->rtyp, PTR);
				goto bad;
			}
			pp = (Prim *) vn->pm;
		}

more:
		if (qq->typ == '.' && pp)
		{	if (qq->lft)
			{	switch (qq->lft->typ) {
				case JMP:	pp = pp->jmp; break;
				case BOUND:	pp = pp->bound; break;
				case NXT:	pp = pp->nxt; break;
				case PRV:	pp = pp->prv; break;
				default:
bad:					fprintf(stderr, "error: bad dot chain on lhs of asgn\n");
					show_error(stderr, qq->lnr);
					rv->rtyp = STP;
					return;
			}	}

			if (!pp)
			{	fprintf(stderr, "error: pp\n");
				goto bad;
			}

			if (qq->rgt->typ == '.')
			{	qq = qq->rgt;
				goto more;
			}

			eval_prog(ref_p, RHS, rv, ix);

			switch (qq->rgt->typ) {
			case FNM: case TYP: case TXT:
				if (rv->rtyp != STR)
				{	fprintf(stderr, "error: type of rhs should be string\n");
					goto bad;
				}
				break;

			case LNR:   case SEQ:   case MARK: case LEN:
			case CURLY: case ROUND: case BRACKET:
				if (rv->rtyp != VAL)
				{	fprintf(stderr, "error: type of rhs should be integer\n");
					goto bad;
				}
				break;

			case JMP: case BOUND: case NXT: case PRV:
				if (rv->rtyp != PTR)
				{	fprintf(stderr, "error: type of rhs should be token ref\n");
					goto bad;
				}
				break;
			}

			switch (qq->rgt->typ) {
			case FNM:	pp->fnm = rv->s; break;
			case TYP:	pp->typ = rv->s; break;
			case TXT:	pp->txt = rv->s; break;

			case LNR:	pp->lnr = rv->val; break;
			case SEQ:	pp->seq = rv->val; break;
			case MARK:	pp->mark = rv->val; break;
			case CURLY:	pp->curly = rv->val; break;
			case ROUND:	pp->round = rv->val; break;
			case BRACKET:	pp->bracket = rv->val; break;
			case LEN:	pp->len = rv->val; break;

			case JMP:	pp->jmp = rv->ptr; break;
			case BOUND:	pp->bound = rv->ptr; break;
			case NXT:	pp->nxt = rv->ptr; break;
			case PRV:	pp->prv = rv->ptr; break;

			default:	fprintf(stderr, "error: unexpected type %d\n", qq->rgt->typ);
					goto bad;
			}
			return;
		}

		if (LHS->rgt->typ != MARK
		&&  LHS->rgt->typ != LEN
		&&  LHS->rgt->typ != ROUND
		&&  LHS->rgt->typ != CURLY
		&&  LHS->rgt->typ != BRACKET
		&&  LHS->rgt->typ != LNR
		&&  LHS->rgt->typ != SEQ)
		{	fprintf(stderr, "line %d: error: bad lhs in asgn, saw: .",LHS->lnr);
			tok2txt(LHS->rgt, stderr);
			show_error(stderr, LHS->lnr);
			rv->rtyp = STP;
			return;
		}

		eval_prog(ref_p, RHS, rv, ix);
		if (rv->rtyp == STR && isdigit((uchar) rv->s[0]))
		{	rv->rtyp = VAL;
#ifdef C_FLOAT
			rv->val = atof(rv->s);
#else
			rv->val = atoi(rv->s);
#endif
		} else if (rv->rtyp != VAL)
		{	printf("token: '%s'\n", rv->s);
		}
		Assert("rhs = (2)", rv->rtyp == VAL, RHS);
		// rhs is VAL

		if (LHS->lft)	// get the q in q.mark = ...
		{	Var_nm *n = get_var(ref_p, LHS->lft, &tmp, ix);

			if (!n)
			{	rv->rtyp = STP;
				return;
			}
			if (!n->rtyp)			// new variable
			{	n->rtyp = PTR;		// its the q in q.mark
			}
			if (!n->pm)
			{	n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 135); // do_assignment
				n->pm->fnm = n->pm->txt = n->pm->typ = "";
				n->pm->len = 0;
				n->pm->seq = -1;
			}

			if (n->rtyp == PTR)
			{	switch (LHS->rgt->typ) {
				case MARK:
					n->pm->mark = rv->val;
					break;
				case SEQ:
					n->pm->seq = rv->val;
					break;
				case LEN:
					n->pm->len = rv->val;
					break;
				case ROUND:
					n->pm->round = rv->val;
					break;
				case CURLY:
					n->pm->curly = rv->val;
					break;
				case BRACKET:
					n->pm->bracket = rv->val;
					break;
				case LNR:
					n->pm->lnr = rv->val;
					break;
				}
				return;
			}

			if (n->rtyp != VAL)
			{	fprintf(stderr, "line %d: error: type error in assignment to %s '",
					LHS->lnr, n->nm);
				what_type(stderr, tmp.rtyp);
				fprintf(stderr, "' in '%s.%s'\n", LHS->lft->s, LHS->rgt->s);
				rv->rtyp = STP;
				return;
			}
			switch (n->rtyp) {
			case VAL:
				n->v = rv->val;
				// fprintf(stderr, "%d: when can this happen? %s.%s\n",
				//	LHS->lnr, LHS->lft->s, LHS->rgt->s);
				break;
			case STP:
			case PRCD:
				break;
			case STR:
			case PTR:	// cant happen, intercepted above
			default:
				fprintf(stderr, "cannot happen, unknown type in assignment\n");
				rv->rtyp = STP;
				break;
			}
		} else if (p)	// .mark = ...
		{	switch (LHS->rgt->typ) {
			case MARK:
				p->mark = rv->val;
				break;
			case LNR:
				p->lnr = rv->val;
				break;
			case SEQ:
				p->seq = rv->val;
				break;
			case LEN:
				p->len = rv->val;
				break;
			case ROUND:
				p->round = rv->val;
				break;
			case CURLY:
				p->curly = rv->val;
				break;
			case BRACKET:
				p->bracket = rv->val;
				break;
			default:
				printf("cannot happen -- unknown typ in assign\n");
				break;
		}	}
		return;
	}

	// last case: !LHS->lft && !LHS->rgt, eg: . = ...

	eval_prog(ref_p, RHS, rv, ix);
	Assert("rhs = (3)", rv->rtyp == PTR, RHS);

	if (!(*ref_p) || !rv->ptr)
	{	if (p == tokrange[ix]->upto
		&&  RHS->typ == '.'
		&&  RHS->rgt->typ == NXT)
		{	// stay on last token
			return;
		}
		if (p == tokrange[ix]->from
		&&  RHS->typ == '.'
		&&  RHS->rgt->typ == PRV)
		{	// stay on first token
			return;
		}
		sep[ix].T_stop++;
		rv->rtyp = STP;
	} else
	{	*ref_p = rv->ptr;
	}
}

#undef LHS
#undef RHS

static void
get_field(Prim *p, Lextok *q, Rtype *rv)
{
	assert(q != NULL);

	if (q->typ == '.'
	&&  q->lft == NULL
	&&  q->rgt != NULL)
	{	q = q->rgt;
	}

	switch (q->typ) {
	case    FNM: rv->rtyp = STR; rv->s   = p?p->fnm:"";  break;
	case    TYP: rv->rtyp = STR; rv->s   = p?p->typ:"";  break;
	case    TXT: rv->rtyp = STR; rv->s   = p?p->txt:"";  break;

	case	 LNR: rv->rtyp = VAL; rv->val = p?p->lnr:0; break;
	case     SEQ: rv->rtyp = VAL; rv->val = p?p->seq:0; break;
	case    MARK: rv->rtyp = VAL; rv->val = p?p->mark:0; break;

	case   CURLY: rv->rtyp = VAL; rv->val = p?p->curly:0; break;
	case   ROUND: rv->rtyp = VAL; rv->val = p?p->round:0; break;
	case BRACKET: rv->rtyp = VAL; rv->val = p?p->bracket:0; break;
	case     LEN: rv->rtyp = VAL; rv->val = p?p->len:0; break;

	case    FCT: rv->rtyp = STR; rv->s   = fct_which(p); break;

	case    JMP: rv->rtyp = PTR; rv->ptr = p?p->jmp:p;  break;
	case  BOUND: rv->rtyp = PTR; rv->ptr = p?p->bound:p; break;
	case MBND_D: rv->rtyp = PTR; rv->ptr = p?p->mbnd[0]:p; break;
	case MBND_R: rv->rtyp = PTR; rv->ptr = p?p->mbnd[1]:p; break;
	case    NXT: rv->rtyp = PTR; rv->ptr = p?p->nxt:p;   break;
	case    PRV: rv->rtyp = PTR; rv->ptr = p?p->prv:p;   break;

	default:
		     rv->rtyp = STP;
		     fprintf(stderr, "error: bad dot chain, saw type %d (%p)\n", q->typ, (void *) q->lft);
		     show_error(stderr, q->lnr);
		     break;
	}
}

static void
do_dot(Prim **ref_p, Lextok *q, Rtype *rv, const int ix, Prim *p)
{
	if (!q->lft && !q->rgt)
	{	rv->rtyp = PTR;
		rv->ptr = p;
	} else if (!q->lft)
	{	eval_prog(ref_p, q->rgt, rv, ix);
	} else // q->lft	e.g.:	q.txt
	{	Var_nm *n = 0, dummy;
		assert(ix >= 0 && ix < Ncore);

		if (q->rgt->typ == '.') // chain
		{	if (q->lft->typ != NAME)
			{	fprintf(stderr, "error: bad dot-chain, saw type %d\n", q->lft->typ);
				rv->rtyp = STP;
				return;
			}
			n = get_var(ref_p, q->lft, rv, ix);
			if (n->rtyp != PTR)
			{	if (0)
				{	fprintf(stderr, "%s returns non-ptr, type %d\n",
						q->lft->s, n->rtyp);
				}
fallback:			rv->rtyp = VAL;
				rv->val = 0;
				return;
			}
			p = (Prim *) n->pm;

			// evaluates to a field of p, find which field
			q = q->rgt;	// the '.'
			if (!q->rgt)
			{	fprintf(stderr, "error: cannot happen: no field spec\n");
				rv->rtyp = STP;
				return;
			}

again:			if (q->typ == '.')
			{	if (!q->lft)
				{	get_field(p, q->rgt, rv);
					return;
				}
				get_field(p, q->lft, rv);
				if (rv->rtyp != PTR)
				{	if (0)
					{	fprintf(stderr, "%s returns non-ptr (typ %d)\n",
							q->lft->s, rv->rtyp);
					}
					goto fallback;
				}
				p = rv->ptr;
				// check which field of p, given by p->rgt
				q = q->rgt;
				if (q->typ != '.')
				{	get_field(p, q, rv);
					return;
				}
				goto again;
			}
			get_field(p, q, rv);
			return;
		} else
		{	switch (q->lft->typ) {
			case END:
			case BEGIN:
			case FIRST_T:
			case LAST_T:
				eval_prog(ref_p, q->lft, rv, ix);
				Assert("dodot", rv->rtyp == PTR, q->lft);
				n = &dummy;
				n->pm = rv->ptr;
				break;
			case '.':
				eval_prog(ref_p, q->lft, rv, ix);
				if (rv->rtyp == PTR)
				{	n = &dummy;
					n->pm = rv->ptr;
				}
				break;
			default:
				n = get_var(ref_p, q->lft, rv, ix);
				break;
		}	}

		if (!n)
		{	return;
		}

		switch (rv->rtyp) {
		case VAL:
			assert(n != NULL);
			rv->val = n->v;
			break;
		case STR:
			rv->s = (char *) n->s;
			break;
		case PTR:
			rv->ptr = n->pm;
			if (rv->ptr)
			{	Prim *z = n->pm;
				eval_prog(&z, q->rgt, rv, ix);
				break;
			}
			rv->val  = 0;	// assume uninitialized ptr ref
			rv->rtyp = VAL;
			break;
		default:	// STP oor PRCD
			break;
	}	}
}

static void
doindent(void)
{	int i;
	for (i = 0; i < nest; i++)
	{	printf("  ");
	}
}

static void
convert2string(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{
	assert(q->typ != ',');
	eval_prog(ref_p, q, rv, ix);

	switch (rv->rtyp) {
	case STR:
		return;
	case PTR:
		rv->val = rv->ptr->seq;	// was ->mark before
		rv->rtyp = VAL;
		// fall thru
	case VAL:
		val2str(rv, ix);
		return;

	case STP:
	case PRCD:
	default:
		fprintf(stderr, "line %d: error: unexpected type of index (%d)\n",
			q->lnr, rv->rtyp);
		assert(ix >= 0 && ix < Ncore);
		sep[ix].T_stop++;
		rv->s = "?";
		break;
	}
	rv->rtyp = STR;
}

char *
derive_string(Prim **ref_p, Lextok *q, const int ix, const char *usethis) // q: comma separated list
{	Rtype tmp;
	char *s, *t, *r;
	int   n;

	memset(&tmp, 0, sizeof(Rtype));

	if (q->typ != ',')	// leaf
	{	convert2string(ref_p, q, &tmp, ix);
		if (usethis && strlen(tmp.s) < SZ_STATS)
		{	r = (char *) usethis;
		} else
		{	if (tmp.rtyp == VAL)
			{	r = tmp.s;	// V4.4: tmp.s was newly allocated
			} else
			{	r = (char *) hmalloc(strlen(tmp.s) + 1, ix, 137);	// derive_string 1
		}	}
		strcpy(r, tmp.s);
	} else
	{	s = derive_string(ref_p, q->rgt, ix, 0);
		t = derive_string(ref_p, q->lft, ix, 0);
		if (strlen(t) == 0) { printf("%s:%d: OH NO!!, unexpected error\n", (*ref_p)->fnm, (*ref_p)->lnr); }
		n = strlen(t)+strlen(s)+2;
		r = (char *) hmalloc(n, ix, 138);			// derive_string 2
		snprintf(r, n, "%s,%s", t, s);
	}
	return r;
}

static int ncommas;

static void
count_commas(Lextok *p)
{
	if (!p)
	{	return;
	}
	if (p->typ == ',')
	{	ncommas++;
	}
	count_commas(p->rgt);
	count_commas(p->lft);
}

static int
bad_param_counts(const char *s, Lextok *f, Lextok *a, int ix)
{	int nf, na;

	lock_print(ix);
	 ncommas = 0;
	 count_commas(f);
	 nf = ncommas;
	 ncommas = 0;
	 count_commas(a);
	 na = ncommas;
	unlock_print(ix);

	if (na != nf)
	{	fprintf(stderr, "error: too %s parameters in fct call of %s()\n",
			(na>nf)?"many":"few", s);
		show_error(stderr, a->lnr);
#ifdef DEBUG
		fprintf(stderr, "%d---f\n", nf);
		dump_tree(f, 0); // -DDEBUG
		fprintf(stderr, "%d---a\n", na);
		dump_tree(a, 0);
		exit(0);
#endif
	}
	return (na != nf);
}

static void
cpush(Prim **ref_p, const char *s, Lextok *formals, Lextok *actuals, Lextok *ra, const int ix)
{	Cstack *cframe;
	static int warned = 0;

	assert(ix >= 0 && ix < Ncore);
	for (cframe = cstack[ix]; cframe; cframe = cframe->nxt)
	{	if (strcmp(cframe->nm, s) == 0)
		{	if (!warned && sep[ix].Verbose>1)
			{	printf("line %d: warning: recursive call of %s()\n",
					actuals?actuals->lnr:0, s);
				warned = 1;
			}
			break;
	}	}
	if (Cdepth[ix] >= MAX_STACK)	// protect against infinite recursion
	{	fprintf(stderr, "error: max stackdepth of %d exceeded\n", MAX_STACK);
giveup:		sep[ix].T_stop++;
		return;
	}

	if (c_free[ix])
	{	cframe = c_free[ix];
		c_free[ix] = c_free[ix]->nxt;
	} else
	{	cframe = (Cstack *) hmalloc(sizeof(Cstack), ix, 139);
	}

	if (bad_param_counts(s, formals, actuals, ix))
	{	goto giveup;
	}

	cframe->nm = s;
	cframe->ra = ra;
	cframe->formals = formals;
	cframe->actuals = actuals;
	cframe->nxt = cstack[ix];
	cstack[ix] = cframe;
	Cdepth[ix]++;	// fct call

	set_actuals(ref_p, s, formals, actuals, ix);
}

static Lextok *
cpop(const char *s, const int ix)
{	Cstack *c;

	assert(ix >= 0 && ix < Ncore);
	if (cstack[ix] && (!s || strcmp(cstack[ix]->nm, s) == 0))
	{	c = cstack[ix];
		cstack[ix] = cstack[ix]->nxt;
		c->nxt = c_free[ix];
		c_free[ix] = c;
		Cdepth[ix]--;		// fct return
		rm_aname("", 0, ix);	// all non-array vars now out of scope
		return c->ra;
	}
	fprintf(stderr, "error(%d): cannot happen: POP %s fails\n", ix, s?s:"");
	return 0;
}

static void
unwind_stack(const int ix)
{
	assert(ix >= 0 && ix < Ncore);
	while (cstack[ix])
	{	(void) cpop(0, ix);
	}
}

static int
ref_at_type(Prim *p, const char *s)
{
	if (strcmp(s, "no") == 0)
	{	return inverse;
	}
	if (strcmp(s, "ir") == 0)
	{	return inside_range;
	}
	if (strcmp(s, "and") == 0)
	{	return and_mode;
	}
	if (strcmp(s, "top") == 0)
	{	return top_only;
	}
	if (strcmp(s, "up") == 0)
	{	return top_up;
	}
	if (!p)
	{	return 0;
	}
	if (strcmp(s, "const") == 0)
	{	return (strncmp(p->typ, "const", 5) == 0);
	}
	return (strcmp(p->typ, s) == 0);
}

static int
prog_regstart(const char *s)
{	REX *r;
	int n;

	if (re_free)
	{	r = re_free;
		re_free = r->nxt;
	} else
	{	r = (REX *) emalloc(sizeof(REX), 82);
		r->rexpr = (regex_t *) emalloc(sizeof(regex_t), 82);
	}

	n = regcomp(r->rexpr, s, REG_NOSUB|REG_EXTENDED);
	if (n != 0)	// compile
	{	char ebuf[64];
		regerror(n, r->rexpr, ebuf, sizeof(ebuf));
		printf("%s\n", ebuf);
		return 0;
	}
	r->s = (char *) emalloc(strlen(s)+1, 82);
	strcpy(r->s, s);
	r->nxt = re_lst;
	re_lst = r;
	return 1;
}

static int
prog_regmatch(const char *q, const char *s)
{	REX *t;

	for (t = re_lst; t; t = t->nxt)
	{	if (strcmp(t->s, s) == 0)
		{	break;
	}	}
	if (!t)
	{	if (!prog_regstart(s))
		{	return 0;
		}
		t = re_lst;
	}
	return (regexec(t->rexpr, q, 0,0,0) == 0);
}
#if 0
static void
prog_regstop(void)
{	REX *t;

	for (t = re_lst; t; t = t->nxt)
	{	regfree(t->rexpr);
	}
	re_free = re_lst;
	re_lst  = 0;
}
#endif

// End RegEx

static char *
set_pre(Prim **ref_p, Lextok *t, int ix, int txt)
{	Prim *w = *ref_p;
	Rtype tmp;
	char *s;

	memset(&tmp, 0, sizeof(Rtype));

	assert(t->rgt && t->rgt->typ == STRING);
	if (!t->lft)
	{	if (!w)
		{	return "";
		}
		return txt?w->txt:w->typ;
	}
	eval_prog(ref_p, t->lft, &tmp, ix);
	assert(tmp.rtyp == STR);
	s = (char *) hmalloc(strlen(tmp.s)+1, ix, 140);	// set_pre
	strcpy(s, tmp.s);
	return s;
}


static int
re_matches(Prim **ref_p, Lextok *t, int cid)
{	Rtype rr;
	char *v;
	char *s;
	int isre = 0;
	int istxt = 1;
	int rv;

	if (t->rgt->typ != STRING)
	{	static Lextok nt, tt;
		eval_prog(ref_p, t->rgt, &rr, cid);
		if (rr.rtyp != STR)
		{	fprintf(stderr, "match: 2nd arg must be a string\n");
			return 0;
		}
		tt.lft = t->lft;
		tt.rgt = &nt;
		nt.typ = STRING;
		nt.s = rr.s;
		t = &tt;
	}
	s = t->rgt->s;

	if (*s == '\\')
	{	s++;
	} else if (*s == '/')
	{	s++;
		isre++;
	} else if (*s == '@')
	{	s++;
		istxt = 0;
	}

	do_lock(cid, 7);	// re_matches (cobra_prog.y)

	v = set_pre(ref_p, t, cid, istxt);
	if (isre)
	{	rv = prog_regmatch(v, s);
	} else
	{	if (!istxt
		&&  strcmp(v, "const") == 0)
		{	rv = (strncmp(v, "const", 5) == 0);
		} else
		{	rv = (strcmp(v, s) == 0);
	}	}

	do_unlock(cid, 7);

	return rv;
}

static int
sum_var(const char *s)
{	Var_nm *n;
	int i, j, sum = 0;
	ulong h2 = hash2(s);

	// sum a variable's value across all cores

	for (i = 0; i < Ncore; i++)
	{	for (n = v_names[i]; n; n = n->nxt)	// mk_var
		{	if (n->h2 > h2)
			{	break;
			}
			if (n->h2 == h2
			&&  strcmp(n->nm, s) == 0)
			{	j = 0;
				switch (n->rtyp) {
				case VAL:
					j = n->v;
					break;
				case STR:
					if (isdigit((uchar) n->s[0]))
					{
#ifdef C_FLOAT
						j = atof(n->s);
#else
						j = atoi(n->s);
#endif
					} else if (strlen(n->s) > 0)
					{	j = 1;
					}
					break;
				case PTR:
					if (n->pm && n->pm->lnr > 0)
					{	j = 1;
					}
					break;
				default:
					break;
				}
				sum += j;
	}	}	}

	return sum;
}

static int
do_sum(Prim **ref_p, Lextok *q, Rtype *rv, int ix)
{	char *s;

	// q->lft is array name
	// q->rgt is array index, if any
	// or q->typ == NAME

	rv->rtyp = VAL;

	if (q->typ == NAME)
	{	return sum_var(q->s);
	}

	if (q->typ == '[')
	{	s = derive_string(ref_p, q->rgt, ix, 0);
		return array_sum_el(q->lft->s, s);
	}

	fprintf(stderr, "%d: bad arg for sum, saw: ", q->lnr);
	tok2txt(q, stderr);
	show_error(stderr, q->lnr);
	rv->rtyp = STP;

	return 0;
}

static int
save_int(int a, char *b, Rtype *rv, const int ix)
{
	if (strcmp(b, "|") == 0
	||  strcmp(b, "&") == 0
	||  strcmp(b, "^") == 0
	||  strlen(b) == 0)
	{	global_n = a;
		global_t = b;
		save_range((void *) &ix);
		return tokrange[ix]->param;
	}
	rv->rtyp = STP;
	printf("usage: save(n, \"\" or \"|\" or \"&\" or \"^\"\n");
	return 0;
}

static int
restore_int(int a, char *b, Rtype *rv, const int ix)
{	char as[32];

	sprintf(as, "%d", a);
	if (strcmp(b, "|") == 0
	||  strcmp(b, "&") == 0
	||  strcmp(b, "^") == 0
	||  strlen(b) == 0)
	{	global_n = a;
		global_t = b;
		restore_range((void *) &ix);
		return tokrange[ix]->param;
	}
	rv->rtyp = STP;
	printf("usage: restore(n, \"\" or \"|\" or \"&\" or \"^\"\n");
	return 0;
}

static void
fcts_int(const int ix)
{	Prim *z;
	int n;

	if (!flist)
	{	flist = (FHtab **) emalloc(Ncore * sizeof(FHtab *), 83);
		fct_defs_range((void *) &ix);
	}

	for (n = 0; n < NAHASH; n++)
	{	z = flist[ix]->fht[n]->p;	// fct name
		if (z->jmp)
		{	z = z->jmp;
			if (z->prv)
			{	z->prv->mark++;
			} else
			{	z->mark++;
			}
		} else
		{	z->mark++;
	}	}
}

void
reset_int(const int ix)
{
	(void) clear_range((void *) &ix);
}

static void
new_scalar(char *s, int ix)
{	Var_nm *g = mk_var(s, 0, ix);

	if (g)
	{	if (verbose)
		{	printf("global scalar %s\n", s);
		}
		g->cdepth = 0;
	} else
	{	fprintf(stderr, "error: global decl of %s failed, cpu %d\n", s, ix);
	}
}

static void
new_global(Lextok *q)
{	int i;
	if (q->typ != NAME)
	{	printf("new_global: unexpected type %d\n", q->typ);
		return;
	}
	for (i = 0; i < Ncore; i++)
	{	if (q->rgt && q->rgt->typ == '[')
		{	new_array(q->s, i);
		} else
		{	new_scalar(q->s, i);
	}	}
}

static void
handle_global(Lextok *t)
{
	if (!t)
	{	return;
	}

	handle_global(t->lft);

	if (t->typ == ',')
	{	new_global(t->rgt);
	} else if (t->typ == NAME)
	{	new_global(t);
	}
}

static void
bad_ref(const Var_nm *n, const Rtype *rv, const Lextok *from)
{
	if (!n)
	{	fprintf(stderr, "error: '%s' not found\n", from->s);
	} else if (rv->rtyp != PTR)
	{	fprintf(stderr, "error: '%s' bad token ref, type %d\n",
			from->s, rv->rtyp);
	}
}

static Prim *
handle_arg(Prim **ref_p, Lextok *from, Rtype *rv, const int ix)
{	Var_nm *n;

	if (!from)
	{	fprintf(stderr, "error: add/del_pattern (internal error)\n");
		return NULL;
	}

	if (from->typ != NAME)	// new 3/20/2024
	{	eval_prog(ref_p, from, rv, ix);
		if (rv->rtyp == PTR)
		{	return rv->ptr;
		}
		fprintf(stderr, "error: bad add/del_pattern call\n");
		return NULL;
	}

	if (from->typ != NAME)
	{	fprintf(stderr, "error: bad add/del_pattern command\n");
		return NULL;
	}
	n = get_var(ref_p, from, rv, ix);
	if (!n || rv->rtyp != PTR || !n->pm)
	{	bad_ref(n, rv, from);
		return NULL;
	}

	return n->pm;
}

static int
get_cumulative(Prim **ref_p, Lextok *q, Rtype *rv, int with_start, const int ix)
{	int cntr, nb = 0;
	ulong cumulative;
	int na, sv = 0;	// default start value

	// 0: retrieve array size and the optional start index

	na = array_sz(q->lft->s, ix);
	if (na <= 0)
	{	return 1;	// not an array
	}

	if (with_start)
	{	eval_prog(ref_p, q->rgt, rv, ix);
		if (rv->rtyp == STR && isdigit((int) (rv->s[0])))
		{	rv->val = atoi(rv->s); // must be int
		} else if (rv->rtyp != VAL)
		{	return 2;	// not start value given
		}
		sv = rv->val;

		// 1: find the starting index in the array
#if 1
		nb = na-sv-1;
		rv->s = array_ix(q->lft->s, nb, ix);
		rv->rtyp = STR;
#else
		for (cntr = 0, nb = na-1; cntr < na; cntr++, nb--)
		{	rv->s = array_ix(q->lft->s, nb, ix);
			if (atoi(rv->s) == sv)	// must be int
			{	break;	// found
		}	}
		if (cntr == na)	// not found
		{	printf("error: index %d not found in array %s\n", sv, q->lft->s);
			return 3;
		}
#endif
		assert(nb >= 0 && nb < na);
	}

	// printf("'%s' is an array of size: %d -- start @ %d found at %d\n", q->lft->s, na, sv, nb);

	// 2: compute the cumulative hash over the array elements
	//    backwards from nb, modulo na

	eval_aname(ref_p, q, rv, ix); 		// retrieve string stored
	assert(rv->rtyp == STR);
	cumulative = hash2_cum(rv->s, 0);	// initialize and first call

	for (cntr = 1; cntr < na; cntr++)
	{	nb = (nb == 0)? na-1 : nb-1;
		rv->s = array_ix(q->lft->s, nb, ix);
		rv->rtyp = STR;
		eval_aname(ref_p, q, rv, ix); // retrieve string stored
		assert(rv->rtyp == STR);
		cumulative = hash2_cum(rv->s, cntr);
	}
	rv->val = cumulative;
	rv->rtyp = VAL;

	return 0;
}

static void
name_to_set(Prim **ref_p, Lextok *q, Rtype *rv, int ix)
{	Var_nm *v;
	Lextok *n = q->lft;

	switch (n->typ) {
	case STRING:
		rv->ptr = cp_pset(n->s, q->rgt, ix);;
		rv->rtyp = PTR;
		break;
	case NAME:
		rv->ptr = cp_pset(n->s, q->rgt, ix);
		if (rv->ptr == NULL)	// could be a var
		{	v = get_var(ref_p, n, rv, ix);
			if (rv->rtyp == STR)
			{	rv->ptr = cp_pset(v->s, q->rgt, ix);
			}
			if (verbose && !rv->ptr)
			{	fprintf(stderr, "warning: no such set '%s'\n", (v && v->s)?v->s:n->s);
		}	}
		rv->rtyp = PTR;
		break;
	default:
		fprintf(stderr, "error: pset arg is not a name, variable, or string'\n");
		rv->ptr = NULL;
		rv->rtyp = STP;

		show_error(stderr, q->lnr);
		unwind_stack(ix);
		sep[ix].T_stop++; 
	}
}

void
set_string_type(Lextok *c, char *s)
{
	if (c)
	{	c->typ = STRING;
		c->s = s;
	}
}

enum tok_eval {		// cobra_eval.c
	eSIZE = 258,
	eNR = 259,
	eNAME = 260,
	eOR = 263,
	eAND = 264,
	eEQ = 265,
	eNE = 266,
	eGT = 267,
	eLT = 268,
	eGE = 269,
	eLE = 270,
	eUMIN = 271
};

static int
tok_prog2eval(int t)
{
	switch (t) {
	case SIZE:	t = eSIZE; break;
	case NR:	t = eNR; break;
	case NAME:	t = eNAME; break;
	case OR:	t = eOR; break;
	case AND:	t = eAND; break;
	case EQ:	t = eEQ; break;
	case NE:	t = eNE; break;
	case GT:	t = eGT; break;
	case LT:	t = eLT; break;
	case GE:	t = eGE; break;
	case LE:	t = eLE; break;
	}
	return t;
}

static void
convert_prog2eval(Lextok *p)
{
	if (!p)
	{	return;
	}
	p->typ = tok_prog2eval(p->typ);
	convert_prog2eval(p->lft);
	convert_prog2eval(p->rgt);
}

void
slice_set(Named *x, Lextok *constraint, int commandline)
{	Prim *p, *last_p = (Prim *) 0;

	if (!constraint
	||  !x
	||  !x->cloned)
	{	return;
	}

	for (p = x->cloned; p; p = p->nxt)
	{	Rtype irv;
		irv.val = 0;
		irv.rtyp = VAL;

		if (constraint->typ == STRING)				// ps = A with "string"
		{	Prim *s = p->jmp;	// p_start
			Prim *e = p->bound;	// p_end
			while (s->seq <= e->seq)
			{	if (strcmp(s->txt, constraint->s) == 0)
				{	irv.val = 1;
					break;		// keep
				}
				s = s->nxt;
			}
		} else
		{	if (commandline)				// ps command
			{	Prim *s = p->jmp;
				Prim *e = p->bound;
				convert_prog2eval(constraint);		// ps = A with (constraint)
				while (s->seq <= e->seq)
				{	irv.val = evaluate(s, constraint, 0, 0);
					if (irv.val != 0)
					{	break;	// keep
					}
					s = s->nxt;
				}
			} else						// inline program
			{	Prim *s = p->jmp;
				Prim *e = p->bound;

				while (s->seq <= e->seq)
				{	eval_prog(&s, constraint, &irv, 0);	// pset(A) with (constraint)
					if (irv.val > 0)
					{	break;	// keep
					}
					s = s->nxt;
		}	}	}

		if (irv.rtyp != VAL)
		{	fprintf(stderr, "pset %s: bad constraint\n", x->nm);
			break;
		}
		if (irv.val == 0)	// delete from list
		{	if (!last_p)
			{	x->cloned = x->cloned->nxt;
				if (x->cloned)
				{	x->cloned->prv = (Prim *) 0;
				}
			} else
			{	last_p->nxt = p->nxt;
				if (p->nxt)
				{	p->nxt->prv = last_p;
			}	}
			continue; // dont change last_p
		}
		last_p = p;
	}
}

static void
convert_list2set(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Var_nm *lst;
	Prim *nm;

	if (!q
	||  !q->lft
	||  !q->rgt
	||  q->rgt->typ != STRING
	||  q->lft->typ != NAME)
	{	fprintf(stderr, "error: usage list2set listname \"setname\"\n");
		goto out;
	}

	lst = get_var(ref_p, q->lft, rv, ix);

	if (!lst
	||  !lst->pm
	||  lst->rtyp != PTR)
	{	fprintf(stderr, "error: no list '%s'\n", q->lft->s);
out:		if (q)
		{	show_error(stderr, q->lnr);
		}
		rv->rtyp = STOP;
		return;
	}

	for (nm = lst->pm; nm; nm = nm->nxt)
	{	add_pattern(q->rgt->s, "list2set", nm->jmp, nm->bound, ix);
	}
}

static void
dot_chain(Prim *p, Lextok *q, Rtype *rv, int ix)
{	Prim *pp = (Prim *) 0;

	assert(q->typ == '.' && q->rgt);

	if (q->lft)
	{	switch (q->lft->typ) {	// must be JMP, BOUND, NXT, or PRV
		case    JMP: pp = p?p->jmp:p;  break;
		case  BOUND: pp = p?p->bound:p; break;
		case    NXT: pp = p?p->nxt:p;   break;
		case    PRV: pp = p?p->prv:p;   break;
		default:
			fprintf(stderr, "error: bad dot chain\n");
			show_error(stderr, q->lnr);
			unwind_stack(ix);
			sep[ix].T_stop++; 
			rv->rtyp = STP;
			return;
		}
	
		p = pp;
		if (p && q->rgt->typ == '.')
		{	dot_chain(p, q->rgt, rv, ix);
			return;
		}
	}
	get_field(p, q->rgt, rv);
}

void
eval_prog(Prim **ref_p, Lextok *q, Rtype *rv, const int ix)
{	Prim  *p;
	Rtype tmp;

	memset(&tmp, 0, sizeof(Rtype));
	assert(ix >= 0 && ix < Ncore);
	assert(sep != NULL);
	sep[ix].Nest++;
next:
	if (!q || sep[ix].T_stop)
	{	if (sep[ix].P_debug == 2)
		{	nest = sep[ix].Nest;
			doindent();
			printf("--%s\n", !q?"path ends":"stopped");
		}
		sep[ix].Nest--;
		if (!rv->rtyp)
		{	rv->rtyp = VAL;
			rv->val  = 0;
		}
		return;		// the only return from the function
	}

	p        = *ref_p;
	rv->rtyp = VAL;		// default type
	rv->val  = 0;		// default value
	p_lnr    = q->lnr;

	if (sep[ix].Verbose > 2)
	{	lock_other(ix);
		fprintf(stderr, "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
			ix, p->seq, p->lnr, q->typ);
		tok2txt(q, stdout);
		fflush(stdout);
		unlock_other(ix);
	}
	if (sep[ix].P_debug == 2)
	{	doindent();
		printf("%d | %d | %d ::%d:'%s:%d: %s:%s'\t",
			q->tag,
			q->a?q->a->tag:0,
			q->b?q->b->tag:0,
			p->seq, p->fnm, p->lnr,
			p->typ, p->txt);
		tok2txt(q, stdout);
	}
	switch (q->typ) {
	case     NR: rv->val = q->val; break;
	case   TRUE: rv->val = 1; break;
	case  FALSE: rv->val = 0; break;
	case    '#': rv->val = !strcmp(p?p->txt:"", q->rgt->s); break;
	case    '@': rv->val = ref_at_type(p, q->rgt->s); break; 
	case    CPU: rv->val = ix; break;
	case N_CORE: rv->val = Ncore; break;

	case   BEGIN: rv->ptr = tokrange[ix]->from; rv->rtyp = PTR; break;
	case     END: rv->ptr = tokrange[ix]->upto; rv->rtyp = PTR; break;
	case FIRST_T: rv->ptr = prim; rv->rtyp = PTR; break;
	case  LAST_T: rv->ptr = plst; rv->rtyp = PTR; break;

	case MARKS:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("marks", rv->rtyp == VAL, q->lft);
		rv->val = nr_marks_int((int) rv->val, ix);
		break;

	case INT:
		eval_prog(ref_p, q->lft, rv, ix);	
		Assert("int", rv->rtyp == STR, q->lft);
		sprintf(rv->s, "%d", (int) round(atof(rv->s)));
		break;
#ifdef C_FLOAT
	case FLOAT:
		eval_prog(ref_p, q->lft, rv, ix);	
		Assert("tofloat", rv->rtyp == STR, q->lft);
		sprintf(rv->s, "%f", atof(rv->s));
		break;
#endif

	case  SIZE:
		Assert("size", q->rgt && q->rgt->typ == NAME, q->rgt);
		rv->val = array_sz(q->rgt->s, ix);
		break;

	case SUM:
		rv->val = do_sum(ref_p, q->rgt, rv, ix);
		break;

	case RETRIEVE:
		Assert("retrieve", q->rgt && q->rgt->typ == NAME, q->rgt);
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("index2", rv->rtyp == VAL, q->lft);
		rv->rtyp = STR;
		rv->s = array_ix(q->rgt->s, (int) rv->val, ix);
		break;

	case SET_RANGES:
		{	Prim *a, *b;
			eval_prog(ref_p, q->lft, rv, ix);	// from
			Assert("set_range1", rv->rtyp == PTR, q->lft);
			a = rv->ptr;
			eval_prog(ref_p, q->rgt, rv, ix);	// upto
			Assert("set_range2", rv->rtyp == PTR, q->rgt);
			b = rv->ptr;
			set_ranges(a, b, 10);
		}
		rv->rtyp = VAL;
		rv->val  = 0;
		break;

	case SUBSTR:
		substr(ref_p, q, rv, ix);
		break;

	case LIST2SET:
		convert_list2set(ref_p, q, rv, ix);
		break;

	case SPLIT:
		split(ref_p, q, rv, ix);
		break;

	case GSUB:
		gsub(ref_p, q, rv, ix);
		break;

	case STRSTR:
		do_strstr(ref_p, q, rv, ix);
		break;

	case STRRSTR:
		do_strrstr(ref_p, q, rv, ix);
		break;

	case STRCMP:
		do_strcmp(ref_p, q, rv, ix);
		break;

	case STRLEN:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("strlen", rv->rtyp == STR, q->lft);
		rv->rtyp = VAL;
		rv->val  = strlen(rv->s);
		break;

	case OPEN:	// fp = open "fnm" [rwa]
		{ char *str;
		  if (!q->lft || !q->rgt)
		  {	fprintf(stderr, "error: missing arg to open\n");
			goto error_case;
		  }
		  if (q->rgt->typ != STRING)
		  {	eval_prog(ref_p, q->rgt, rv, ix);
			if (rv->rtyp != STR)
			{	fprintf(stderr, "error: args to 'open' should be strings\n");
				goto error_case;
			}
			str = rv->s;
		  } else
		  {	str = q->rgt->s;
		  }
		  if ((q->lft->typ != NAME
		  &&  q->lft->typ != STRING)
		  || (strcmp(q->lft->s, "r") != 0
		  &&  strcmp(q->lft->s, "w") != 0
		  &&  strcmp(q->lft->s, "a") != 0))
		  {	fprintf(stderr, "error: the second arg to 'open' should be r, w, or a\n");
			goto error_case;
		  }
		  rv->rtyp = PTR;
		  rv->ptr = (Prim *) fopen((const char *) str, (const char *) q->lft->s);
		  if (rv->ptr == NULL)
		  {	fprintf(stderr, "error: 'open %s %s' failed\n", str, q->lft->s);
			goto error_case;
		  }
		}
		break;

	case CLOSE:
		if (!q->rgt
		||   q->rgt->typ != NAME)
		{	fprintf(stderr, "error: arg to 'close' must be a varname\n");
			goto error_case;
		}
		{ Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
		  Assert("close", vn != NULL, q->rgt);
		  rv->rtyp = VAL;
		  rv->val = fclose((FILE *) vn->pm);
		  if (rv->val != 0)
		  {	fprintf(stderr, "error: close %s failed\n", q->rgt->s);
			goto error_case;
		}
		}
		break;

	case UNLINK:
		if (!q->lft)
		{	fprintf(stderr, "error: arg to 'unlink' missing\n");
			goto error_case;
		}
		eval_prog(ref_p, q->lft, rv, ix);
		if (rv->rtyp != STR)
		{	fprintf(stderr, "error: arg to 'unlink' must be a string\n");
			goto error_case;
		}
		rv->rtyp = VAL;
		rv->val = unlink((const char *) rv->s);
		break;

	case EXEC:
		if (!q->lft)
		{	fprintf(stderr, "error: arg to 'exec' missing\n");
			goto error_case;
		}
		eval_prog(ref_p, q->lft, rv, ix);
		if (rv->rtyp != STR)
		{	fprintf(stderr, "error: arg to 'exec' must be a string\n");
			goto error_case;
		}
		rv->rtyp = VAL;
		rv->val = system((const char *) rv->s);
		if (rv->val < 0)
		{	fprintf(stderr, "error: exec '%s' failed\n", rv->s);
			goto error_case;
		}
		break;

	case PUTS:
		if (!q->rgt
		||  !q->lft
		||   q->rgt->typ != NAME)
		{	fprintf(stderr, "error: bad syntax 'puts' command\n");
			goto error_case;
		}
		{ Var_nm *vn = get_var(ref_p, q->rgt, rv, ix);
		  if (vn == NULL || vn->rtyp != PTR)
		  {	fprintf(stderr, "error: puts bad file descriptor\n");
			goto error_case;
		  }
		  Assert("puts", has_lock[ix] == 0, q);
		  lock_print(ix);
		  has_lock[ix] = PUTS;
		   FILE *ofd;
		   ofd = track_fd;
		   track_fd = (FILE *) vn->pm;
		   if (format_string(q->lft))
		   {	print_format(ref_p, q->lft, rv, ix);
		   } else
		   {	print_args(ref_p, q->lft, rv, ix);
		   }
		   track_fd = ofd;
		  has_lock[ix] = 0;
		  unlock_print(ix);
		}
		break;

	case GETS:
		if (!q->rgt
		||  !q->lft
		||   q->rgt->typ != NAME
		||   q->lft->typ != NAME)
		{	fprintf(stderr, "error: bad syntax 'gets' command\n");
			goto error_case;
		}
		{ Var_nm *vn1 = get_var(ref_p, q->rgt, rv, ix);
		  Assert("gets", vn1 != NULL, q->rgt);
		  Var_nm *vn2 = get_var(ref_p, q->lft, rv, ix);
		  Assert("gets", vn2 != NULL, q->lft);
		  if (strlen(vn2->s) < 512)
		  {	vn2->s = (char *) hmalloc(512, ix, 144);
		  }
		  vn2->rtyp = STR;
		  char *tptr = fgets(vn2->s, 512, (FILE *) vn1->pm);
		  if (tptr == NULL)
		  {	strcpy(vn2->s, "EOF");		
		  } else
		  {	int nlen = strlen(vn2->s);
		  	if (vn2->s[nlen-1] == '\n'
			||  vn2->s[nlen-1] == '\r')
			{	vn2->s[nlen-1] = '\0';
		  }	}
		  rv->rtyp = VAL;
		  rv->val = 0;
		}
		break;

	case FCTS:
		fcts_int(ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;

	case RESET:
		reset_int(ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;

	case SAVE:	// eg: save(2, "|")
		{	int tv;
			eval_prog(ref_p, q->lft, rv, ix);
			Assert("save", rv->rtyp == VAL, q->lft);
			tv = rv->val;
			eval_prog(ref_p, q->rgt, rv, ix);
			Assert("save", rv->rtyp == STR, q->rgt);
			rv->rtyp = VAL;
			rv->val = save_int(tv, rv->s, rv, ix);
		}
		break;

	case RESTORE:
		{	int tv;
			eval_prog(ref_p, q->lft, rv, ix);
			Assert("restore", rv->rtyp == VAL, q->lft);
			tv = rv->val;
			eval_prog(ref_p, q->rgt, rv, ix);
			Assert("restore", rv->rtyp == STR, q->rgt);
			rv->rtyp = VAL;
			rv->val = restore_int(tv, rv->s, rv, ix);
		}
		break;

	case RE_MATCH:
		rv->rtyp = VAL;
		rv->val  = re_matches(ref_p, q, ix);
		break;

	case ITOSTR:
		convert2string(ref_p, q->lft, rv, ix);
		break;

	case ATOI:
		eval_prog(ref_p, q->lft, rv, ix);
		if (rv->rtyp != VAL)
		{	Assert("atoi", rv->rtyp == STR, q->lft);
			rv->rtyp = VAL;
#ifdef C_FLOAT
			rv->val = atof(rv->s);
#else
			rv->val = atoi(rv->s);
#endif
		}
		break;

	case '[':
		if (q->rgt && q->rgt->typ == ',')
		{	rv->rtyp = STR;
			rv->s = derive_string(ref_p, q->rgt, ix, 0); // '['
		} else
		{	Assert(q->lft?q->lft->s:"?", q->lft && (q->lft->typ == NAME), q->lft);
			Assert("[", q->rgt, q);
			convert2string(ref_p, q->rgt, rv, ix); // index
		}
		eval_aname(ref_p, q, rv, ix); // '[' array name, index value
		break;

	case  OR: do_or( ref_p, q, rv, ix); break;
	case AND: do_and(ref_p, q, rv, ix); break;
#ifdef C_FLOAT
 #define Binop		fbinop
 #define rBinop		rfbinop
#else
 #define Binop		binop
 #define rBinop		rbinop
#endif
	case  B_OR: Binop(|); break;
	case B_AND: Binop(&); break;

	case EXP: Binexp(ref_p, q, rv, ix); break;

	case LSH: Binop(<<); break;
	case RSH: Binop(>>); break;

	case B_XOR: Binop(^); break;

	case  GT: binop(>);  break;
	case  LT: binop(<);  break;
	case  GE: binop(>=); break;
	case  LE: binop(<=); break;
	case '+': plus(ref_p, q, rv, ix); break;
	case '-': binop(-); break;
	case '*': binop(*);  break;
	case '/': rbinop(/);  break;
	case '%': rBinop(%);  break;
	case UMIN: unop(-);  break;
	case '!':  unop(!);  break;

	case '~': match_anywhere(ref_p, q, rv, ix, p); break;
	case '^': match_at_start(ref_p, q, rv, ix, p); break;

	case	RANGE:
		  if (p
		  &&  p->jmp
		  &&  p->bound
		  &&  p->bound->seq >= p->jmp->seq
		  &&  p->jmp->seq > 0
		  &&  strcmp(p->jmp->fnm, p->bound->fnm) == 0
		  &&  strcmp(p->txt, "Pattern") == 0) // start of pattern
		  {	rv->val = p->bound->lnr - p->jmp->lnr;
			break;
		  }
		  if (p && (p->bound || p->jmp))
		  {	Prim *d = p->bound?p->bound:p->jmp;
			if (strcmp(d->fnm, p->fnm) == 0)
			{	rv->val = d->lnr - p->lnr;
				break;
		  }	}
		  rv->val = 0;
		  break;

	case EQ: eval_prog(ref_p, q->lft, &tmp, ix);
		 eval_prog(ref_p, q->rgt, rv, ix);
		 eval_eq(1, &tmp, rv);
		 break;

	case NE: eval_prog(ref_p, q->lft, &tmp, ix);
		 eval_prog(ref_p, q->rgt, rv, ix);
		 eval_eq(0, &tmp, rv);
		 break;

	case '.':
		 if (!q->lft && q->rgt)
		 {	q = q->rgt;
			if (q->typ == '.') // chain on the current token p
			{	dot_chain(p, q, rv, ix); // Prim *p, dotexpr q, sets rv
				break;
			}
			goto next; // avoid recursion
		 }
		 do_dot(ref_p, q, rv, ix, p);
		 break;

	case PRINT:
		Assert("puts", has_lock[ix] != PRINT, q);
		if (has_lock[ix] != PUTS) // we dont already own the lock w puts
		{	lock_print(ix);	  // dont call lock twice in same proc
			has_lock[ix] = PRINT;
		}	// puts calls print_args, but print_args doesnt call puts

		if (format_string(q->lft))
		{	print_format(ref_p, q->lft, rv, ix);
		} else
		{	print_args(ref_p, q->lft, rv, ix);
		}
		fflush(stdout);
		if (has_lock[ix] != PUTS)
		{	has_lock[ix] = 0;
			unlock_print(ix);
		}
		break;

	case NAME:
		{ Var_nm *n = get_var(ref_p, q, rv, ix);
		  switch (rv->rtyp) {
		  case VAL:
			rv->val = n->v;
			break;
		  case STR:
			rv->s = (char *) n->s;
			break;
		  case PTR:
			rv->ptr = n->pm;
			break;
		  default:
			break;
		  }
		}
		break;

	case    FCT: case     FNM: case     TYP:
	case    TXT: case     JMP: case   BOUND:
	case MBND_D: case  MBND_R: case     NXT:
	case    PRV: case   ROUND: case BRACKET:
	case   CURLY: case    LEN: case     LNR:
	case    MARK: case    SEQ:
		get_field(p, q, rv);
		break;

	case STRING: rv->rtyp = STR; rv->s   = q->s; break;

	case INCR:
	case DECR: do_incr_decr(ref_p,  q, rv, ix, p); break;
	case  '=': do_assignment(ref_p, q, rv, ix, p); p = *ref_p; break;

	case IF:
	case IF2:
		eval_prog(ref_p, q->lft, rv, ix);
		if (rv->rtyp == STP)
		{	break;
		}
		Assert("if", rv->rtyp == VAL, q->lft);
		if (rv->val)		// then part
		{	if (sep[ix].P_debug == 2)
			{	doindent();
				printf("Then\n");
			}
			if (q->rgt && q->rgt->typ == GOTO
			&&  q->a && q->a->typ == NAME)
			{
				q->a = find_label(q->a->s); // 3/15/2024
			}
			q = q->a;
			goto next;
		} else if (q->b)	// else part
		{	if (sep[ix].P_debug == 2)
			{	doindent();
				printf("Else\n");
			}
			if (q->rgt && q->rgt->typ == GOTO
			&&  q->b && q->b->typ == NAME)
			{
				q->b = find_label(q->b->s); // 3/15/2024
			}
			q = q->b;
			goto next;
		} else			// no else
		{	rv->rtyp = PRCD;
			if (sep[ix].P_debug == 2)
			{	doindent();
				printf("Up\n");
		}	}
		break;

	case BREAK:
		if (!q->a)
		{	rv->rtyp = PRCD;
			if (sep[ix].P_debug == 2)
			{	doindent();
				printf("Up (break/return)\n");
		}	}
	case ';':
	case CONTINUE:
	case ELSE:
	case SKIP:
	case GOTO:
		break;

	case ADD_PATTERN:	// name q->lft, from q->rgt->lft, upto q->rgt->rgt
	case DEL_PATTERN:
		if (q->lft
		&&  q->rgt
		&&  q->rgt->lft
		&&  q->rgt->rgt)
		{	Prim *f, *u;	

			f = handle_arg(ref_p, q->rgt->lft, rv, ix); // from
			u = handle_arg(ref_p, q->rgt->rgt, rv, ix); // upto

			if (f && u)
			{	char *tmp_nm = "unknown";
				if (q->lft->typ == STRING)
				{	tmp_nm = q->lft->s;
				} else if (q->lft->typ == NAME)
				{	tmp_nm = q->lft->s;
					if (!is_pset(q->lft->s))
					{	Var_nm *n = get_var(ref_p, q->lft, rv, ix);
						if (rv->rtyp == STR)
						{	tmp_nm = n->s;
						}
					}
				} else
				{	goto error_case;
				}
				if (verbose)
				{	printf("%s_pattern to set '%s' from %s:%d upto %s:%d\n",
						(q->typ == ADD_PATTERN) ? "add" : "del",
						tmp_nm, f->fnm, f->lnr, u->fnm, u->lnr);
				}
				if (q->typ == ADD_PATTERN)
				{	add_pattern(tmp_nm, 0, f, u, ix);
				} else
				{	del_pattern(tmp_nm, f, u, ix);
				}
				break;
			}
		}
	error_case:
		show_error(stderr, q->lnr);
		unwind_stack(ix);
		sep[ix].T_stop++; 
		rv->rtyp = STP;
		break;
	case CP_PSET:
		name_to_set(ref_p, q, rv, ix);	// sets rv->ptr and rv->rtyp
		break;

	case HASHARRAY:
		if (q->lft->typ == NAME)
		{	// associative array of na elements
			// return incremental hash over all string elements stored
			// starting at index rv->val

			if (get_cumulative(ref_p, q, rv, 1, ix) == 0)
			{	break;
		}	} // else, an error code was returned and reported

		fprintf(stderr, "error: hash arg %s is not an array of strings\n", q->lft->s);
		show_error(stderr, q->lnr);
		unwind_stack(ix);
		sep[ix].T_stop++; 
		rv->rtyp = STP;	
		break;

	case HASH:	// V 4.5
		eval_prog(ref_p, q->lft, rv, ix);
		if (rv->rtyp == STR)
		{	ulong h1 = hash3(rv->s);
			rv->val = h1;
			rv->rtyp = VAL;
			break;
		}
		if (q->lft->typ == NAME)
		{	Var_nm *n = get_var(ref_p, q->lft, rv, ix);
			if (rv->rtyp == STR)
			{	ulong h1 = hash3(n->s);
				rv->val = h1;
				rv->rtyp = VAL;
				break;
			} // else, it is not a scalar var
			if (get_cumulative(ref_p, q, rv, 0, ix) == 0)
			{	break; // default start value 0
		}	}

		fprintf(stderr, "error: hash arg %s does not evaluate to a string'\n", q->lft->s);
		show_error(stderr, q->lnr);
		unwind_stack(ix);
		sep[ix].T_stop++; 
		rv->rtyp = STP;	
		break;

	case IS_PATTERN:	// Kenneth McLarney
		rv->rtyp = VAL;
		if (q->lft->typ == STRING)
		{	rv->val = setexists(q->lft->s);
		} else if (q->lft->typ == NAME)
		{	rv->val = setexists(q->lft->s);
			if (rv->val == 0)	// check if var
			{	Var_nm *n = get_var(ref_p, q->lft, rv, ix);
				if (rv->rtyp == STR)
				{	rv->val = setexists(n->s);
				} else
				{	rv->val = 0;
				}
				rv->rtyp = VAL; // restore
			}
		} else
		{	fprintf(stderr, "error: arg is not a var, name, or string'\n");
			show_error(stderr, q->lnr);
			unwind_stack(ix);
			sep[ix].T_stop++; 
			rv->rtyp = STP;
		}
		break;

	case ASSERT:
		eval_prog(ref_p, q->lft, rv, ix);
		Assert("assert", rv->rtyp == VAL, q->lft);
		if (rv->val == 0)
		{	fprintf(stderr, "%s:%d: assertion violated at: ",
				p->fnm, p->lnr);
			Prim *z = p;
			while (z->prv && z->lnr == z->prv->lnr) { z = z->prv; }
			while (z)
			{	fprintf(stderr, "%s", z->txt);
				z = z->nxt;
				if (!z || z->lnr != p->lnr)
				{	break;
			}	}
			fprintf(stderr, "\n");
//			dump_tree(q->lft, 0);
			if (0) fprintf(stderr, "%d: [seq %d ln %d] EVAL_PROG typ %3d ",
				ix, p->seq, p->lnr, q->typ);

			show_error(stderr, q->lnr);
			unwind_stack(ix);
			sep[ix].T_stop++; 
			rv->rtyp = STP;
			break;
		}
		break;

	case SRC_NM:
	case SRC_LN:	// V 4.5
		{	int from_nr, upto_nr;
			char *from_fnm;

			Assert("src_ln0", q->lft && q->lft->lft && q->lft->rgt && q->rgt, q);

			eval_prog(ref_p, q->rgt, rv, ix);	// upto
			Assert("src_ln3", rv->rtyp == VAL, q->rgt);
			upto_nr = rv->val;

			eval_prog(ref_p, q->lft->rgt, rv, ix);	// from
			Assert("src_ln2", rv->rtyp == VAL, q->lft->rgt);
			from_nr = rv->val;
			Assert("src_ln2", from_nr <= upto_nr, q->lft->rgt);

			eval_prog(ref_p, q->lft->lft, rv, ix);	// fnm
			Assert("src_ln1", rv->rtyp == STR, q->lft->lft);
			from_fnm = rv->s;
			if (q->typ == SRC_NM) // numbered
			{	show_line(stdout, from_fnm, -1, from_nr, upto_nr, 0);
			} else
			{	unnumbered++;	// could already be 1
				show_line(stdout, from_fnm, -1, from_nr, upto_nr, 0);
				unnumbered--;
			}
		}
		break;

	case TERSE:
		rv->val = no_display;
		break;

	case VERBOSE:
		rv->val = sep[ix].Verbose;
		break;

	case ',':	// associate array index, list of exprs
			// replace with single string
		rv->rtyp = STR;
		rv->s = derive_string(ref_p, q, ix, 0);
		break;

	case NEXT_T: unwind_stack(ix); sep[ix].T_stop++; rv->rtyp = PRCD; break;
	case STOP:   unwind_stack(ix); sep[ix].T_stop++; rv->rtyp = STP;  break;

	case WHILE:		// replaced with IF2
		assert(0);	// not reachable
		break;
	case FUNCTION:	// function definition
		break;
	case CALL:	// function call, body in q->a, actuals in q->rgt
		if (!q->f)	// fct call in expr
		{	find_fct(q, ix);	// sets q->f and q->a, calls mk_fsm once
		}
#if 0
		assert(q->f);	// was set in mk_fsm
		assert(q->a);
#endif	
		if (!q->f || !q->a)
		{	rv->rtyp = STP;
		} else
		{	cpush(ref_p, q->f->nm->s, q->f->formal, q->rgt, q->c, ix);
			if (sep[ix].T_stop != 0)
			{	rv->rtyp = STP;
			} else
			{	q = q->a;
				goto next;
		}	}
		q = 0;
		break;

	case RETURN:
		if (q->lft)
		{	eval_prog(ref_p, q->lft, rv, ix);
		} else
		{	rv->rtyp = VAL;
			rv->val  = 0;
		}
		// q->a value was set in mk_fsm
		q->a = cpop(0, ix);
		break;

	case UNSET:
		rm_aname_el(ref_p, q, ix);
		break;

	case LOCK:
		do_lock(ix, 6);	// lock()
		break;
	case UNLOCK:
		do_unlock(ix, 6);
		break;

	case A_UNIFY:
		{ Lextok zz, yy;
		  if (q->lft)
		  {	eval_prog(ref_p, q->lft, rv, ix);
			Assert("a_unify", rv->rtyp == VAL, q->lft);
		  } else
		  {	rv->rtyp = VAL;
			rv->val = 0;
		  }
		  zz.lft = &yy;
		  zz.rgt = q->rgt;
		  yy.val = rv->val;
		  yy.typ = NR;
		  array_unify(&zz, ix);
		}
		break;

	case NEWTOK:
		rv->ptr = (Prim *) hmalloc(sizeof(Prim), ix, 141);		// newtok
		rv->ptr->seq = 0;
		rv->ptr->txt = rv->ptr->typ = rv->ptr->fnm = "";
		rv->ptr->len = 0;
		rv->rtyp = PTR;
		break;

	case DISAMBIGUATE:
		// q->rgt->s is of type NAME (a variable)
		// a variable that should be of type STR
		{ Var_nm *n = get_var(ref_p, q->rgt, rv, ix);
		  Assert("disambiguate", rv->rtyp == STR, q->rgt);
		  rv->s = disambiguate((char *) n->s, ix);
		}
		break;

	// list functions
	case TOP:
		//Assert("top", q->lft != NULL, q);
		rv->rtyp = PTR;
		rv->ptr = top(q->lft->s, ix);
		break;
	case BOT:
		//Assert("bot", q->lft != NULL, q);
		rv->rtyp = PTR;
		rv->ptr = bot(q->lft->s, ix);
		break;
	case OBTAIN_EL:
		rv->rtyp = PTR;
		rv->ptr = obtain_el(ix);
		break;
	case RELEASE_EL:
		eval_prog(ref_p, q->lft, rv, ix);
		//Assert("release_el", rv->rtyp == PTR, q->lft);
		release_el(rv->ptr, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	case POP_TOP:
		//Assert("pop_top", q->lft != NULL, q);
		pop_top(q->lft->s, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	case POP_BOT:
		//Assert("pop_bot", q->lft != NULL, q);
		pop_bot(q->lft->s, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	case UNLIST:
		//Assert("unlist", q->lft != NULL, q);
		unlist(q->lft->s, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	case LLENGTH:
		//Assert("unlist", q->lft != NULL, q);
		rv->rtyp = VAL;
		rv->val = llength(q->lft->s, ix);
		break;
	case ADD_TOP:
		eval_prog(ref_p, q->rgt, rv, ix);
		//Assert("add_top1", rv->rtyp == PTR, q->rgt);
		//Assert("add_top2", q->lft != NULL, q);
		add_top(q->lft->s, rv->ptr, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	case ADD_BOT:
		eval_prog(ref_p, q->rgt, rv, ix);
		//Assert("add_bot1", rv->rtyp == PTR, q->rgt);
		//Assert("add_bot2", q->lft != NULL, q);
		add_bot(q->lft->s, rv->ptr, ix);
		rv->rtyp = VAL;
		rv->val = 0;
		break;
	// end list functions

	case GLOBAL:
		break;
	case FOR:
	default:
		printf("line %d: cannot happen: %d (%s) ", q->lnr, q->typ, q->s);
		tok2txt(q, stdout);
		rv->rtyp = STP;
		break;
	}

	if (rv->rtyp == STP
	||  rv->rtyp == PRCD
	|| !q)
	{	q = 0;
	} else
	{	switch (q->typ) {
		case ';':
		case '=':
		case ADD_PATTERN:
		case DEL_PATTERN:
		case ASSERT:
		case INCR:
		case DECR:
		case OPEN:
		case CLOSE:
		case GETS:
		case PUTS:
		case UNLINK:
		case EXEC:
		case PRINT:
		case BREAK:
		case CONTINUE:
		case GLOBAL:
		case LIST2SET:
		case GOTO:
		case SKIP:
		case ELSE:
		case UNSET:
		case FUNCTION:
		case RETURN:
		case A_UNIFY:
		case LOCK:
		case UNLOCK:
		case FCTS:
		case SAVE:
		case RESET:
		case SRC_LN:
		case SRC_NM:

		case TOP:
		case BOT:
		case ADD_TOP:
		case ADD_BOT:
		case POP_TOP:
		case POP_BOT:
		case OBTAIN_EL:
		case RELEASE_EL:
		case UNLIST:
		case LLENGTH:

		case RESTORE:
			q = q->a;
			break;
		case CALL:
			break;
		default:
			q = 0;
			break;
		}
	}
	if (sep[ix].P_debug == 2)
	{	doindent();
		printf("--end eval_prog rv: '");
		what_type(stdout, rv->rtyp);
#ifdef C_FLOAT
		printf("' val %f --> str: %s\n",
			rv->val, (rv->rtyp == STR)?rv->s:"");
#else
		printf("' val %d --> str: %s\n",
			rv->val, (rv->rtyp == STR)?rv->s:"");
#endif
	}
	goto next;
}

static Var_nm *
check_var(const char *s, const int ix)
{	static Var_nm dummy;
	Var_nm *n, *g = &dummy;
	ulong h2 = hash2(s);

	assert(ix >= 0 && ix < Ncore);
	for (n = v_names[ix]; n; n = n->nxt)	// check_var
	{	if (n->h2 > h2)
		{	break;
		}
		if (n->h2 == h2
		&&  strcmp(n->nm, s) == 0)
		{	if (n->cdepth == Cdepth[ix])
			{	return n;	// found
			}
			if (n->cdepth == 0)
			{	g = n;
	}	}	}

	return g;
}

static Var_nm *
mk_var(const char *s, const int t, const int ix)
{	Var_nm *n, *g = (Var_nm *) 0;
	Var_nm *lastn = NULL;
	ulong h2 = hash2(s);

	assert(ix >= 0 && ix < Ncore);
	for (n = v_names[ix]; n; lastn = n, n = n->nxt)	// mk_var
	{	if (n->h2 > h2)
		{	break;
		}
		if (n->h2 == h2
		&&  strcmp(n->nm, s) == 0)
		{	if (n->cdepth == Cdepth[ix])
			{	return n;	// found
			}
			if (n->cdepth == 0)
			{	g = n;
	}	}	}

	if (g)
	{	// printf("mk_var: global match %s depth %d\n", g->nm, g->cdepth);
		return g;	// global match
	}

	if (v_free[ix])
	{	n = v_free[ix];
		n->rtyp = n->v = 0;
		v_free[ix] = v_free[ix]->nxt;
		// n->pm may be pointing to a token from the actual
		// input sequence, which should not be reused
		if (!n->pm
		||   n->pm->seq != ISVAR)
		{	n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 142);	// mk_var
		}
	} else
	{	n = (Var_nm *) hmalloc(sizeof(Var_nm), ix, 143);
		n->pm = (Prim *) hmalloc(sizeof(Prim), ix, 143);	// mk_var
	}

	n->pm->fnm = n->pm->txt = n->pm->typ = "";
	n->pm->len = 0;
	n->pm->seq = ISVAR;	// to identify origin
	n->nm = s;
	n->h2 = h2;
	n->rtyp = t;
	n->s  = "";
	n->cdepth = Cdepth[ix];

	if (lastn)
	{	n->nxt = lastn->nxt;
		lastn->nxt = n;
	} else
	{	n->nxt = v_names[ix];
		v_names[ix] = n;
	}
	return n;
}

void
rm_var(const char *s, int one, const int ix)
{	Var_nm *n, *nxt, *lst = (Var_nm *) 0;
	ulong h2 = hash2(s);

	assert(ix >= 0 && ix < Ncore);
	for (n = v_names[ix]; n; n = nxt)		// rm_var
	{	nxt = n->nxt;
		if (one && n->h2 > h2)
		{	break;
		}
		if ((one && n->h2 == h2 && strcmp(n->nm, s) == 0
			 && n->cdepth == Cdepth[ix])
		||  (!one && n->cdepth > Cdepth[ix]))
		{	if (lst)
			{	lst->nxt = nxt;
			} else
			{	v_names[ix] = nxt;
			}
			n->nxt = v_free[ix];
			v_free[ix]  = n;
		} else
		{	lst = n;
	}	}
}

static void
ini_vars(void)
{	static int vmax = 0;
	static int nmax = 0;
	int i;

	if (Ncore > vmax)
	{	vmax = Ncore;
		v_names = (Var_nm **) 0;
		cstack  = (Cstack **) 0;
		Cdepth  = (int *)     0;
		t_stop  = (int *)     0;
	}
		
	if (!v_names)
	{	v_names = (Var_nm **) emalloc(NCORE * sizeof(Var_nm *), 84);
		v_free  = (Var_nm **) emalloc(NCORE * sizeof(Var_nm *), 84);
	}

	if (!cstack)
	{	cstack = (Cstack **) emalloc(NCORE * sizeof(Cstack *), 84);
		c_free = (Cstack **) emalloc(NCORE * sizeof(Cstack *), 84);
	}

	if (!Cdepth)
	{	Cdepth = (int *) emalloc(NCORE * sizeof(int), 84);
	}
	if (!has_lock)
	{	has_lock = (int *) emalloc(NCORE * sizeof(int), 84);
	}

	if (!t_stop)
	{	t_stop = (int *) emalloc(NCORE * sizeof(int), 84);
	}
	if (!sep || nmax < NCORE)
	{	nmax = NCORE;
		my_tree = (Lextok **) emalloc(NCORE * sizeof(Lextok *), 84);
		sep = (Separate *) emalloc(NCORE * sizeof(Separate), 84);
		for (i = 0; i < NCORE; i++)
		{	sep[i].Nest    = nest;
			sep[i].T_stop  = t_stop[i];
	}	}
	// the following can change during a run
	for (i = 0; i < NCORE; i++)
	{	sep[i].Verbose = verbose;
		sep[i].P_debug = p_debug;
	}
	ini_arrays();
	ini_lists();
}

static void
mk_varpool(void)
{	Var_nm *n;
	int i, k;

	// avoid having to call emalloc in mk_var
	// during multi-core program runs

	for (i = 0; i < Ncore; i++)
	{	k = v_cnt;
		for (n = v_free[i]; n; n = n->nxt)
		{	k--;
		}
		while (k-- >= 0)
		{	n = (Var_nm *) emalloc(sizeof(Var_nm), 85); // mk_varpool
			n->pm = &none;
			none.seq = NONE;	// to know source
			n->nxt = v_free[i];
			v_free[i] = n;
		}
		prepopulate(a_cnt, i);
	}
}

static void
ini_blocks(void)
{	Block *b;
	int have_blocks, i;
	static int maxb = 0;

	if (!block || Ncore > maxb)
	{	block  = (Block **) emalloc(NCORE * sizeof(Block *), 86);
		b_free = (Block **) emalloc(NCORE * sizeof(Block *), 86);
		if (Ncore > maxb)
		{	maxb = Ncore;
		}
	} else
	{	for (i = 0; i < Ncore; i++)
		{	while ((b = pop_context(i, 5)) != NULL)	// cleanup
			{	bfree(b, i);
				printf("recover block %d\n", i); // shouldnt happen
	}	}	}


	for (i = 0; i < Ncore; i++)
	{	have_blocks = 0;
		for (b = b_free[i]; b; b = b->nxt)
		{	have_blocks++;
		}
		while (have_blocks++ < n_blocks + 2)
		{	b = (Block *) emalloc(sizeof(Block), 87);
			bfree(b, i);
	}	}
}

#ifdef DUP_TREES
static Lextok *
dup_tree(Lextok *p, int ix)
{	Lextok *n;

	// tbd: doesnt work, suspect jumps
	// arent correctly preserved
	if (!p)
	{	return NULL;
	}
	if (p->visit & 32)
	{	return p;
	}
	p->visit |= 32;

	n = (Lextok *) hmalloc(sizeof(Lextok), ix, 88);
	memcpy(n, p, sizeof(Lextok));

	if (p->s)
	{	n->s = (char *) hmalloc(strlen(p->s)+1, ix, 89);
		strcpy(n->s, p->s);
	}

	n->a = dup_tree(p->a, ix);
	n->b = dup_tree(p->b, ix);
	n->c = dup_tree(p->c, ix);
	n->core = dup_tree(p->core, ix);

	// leave n->f as is

	n->lft = dup_tree(p->lft, ix);
	n->rgt = dup_tree(p->rgt, ix);

	return n;
}
#endif

static void
clr_marks(Lextok *p)
{
	if (!p || p->visit == 0)
	{	return;
	}
	p->visit = 0;
	clr_marks(p->a);
	clr_marks(p->b);
	clr_marks(p->c);
	clr_marks(p->core);
	clr_marks(p->lft);
	clr_marks(p->rgt);
}

// externally visible functions:

int
exec_prog(Prim **q, int ix)
{	Rtype rv;

	assert(ix >= 0 && ix < Ncore);
	sep[ix].T_stop = 0;
	memset(&rv, 0, sizeof(Rtype));

	if (showprog == 1 && ix == 0)
	{	FILE *fd = fopen(CobraDot, "a");

		if (!fd)
		{	fprintf(stderr, "cannot create '%s'\n", CobraDot);
		} else
		{	fprintf(fd, "digraph prog {\n");
			fprintf(fd, "node [margin=0 fontsize=8];\n");
			fprintf(fd, "start [shape=plaintext];\n");
			fprintf(fd, "start -> N%p;\n", (void *) p_tree);
			clr_marks(p_tree);
			dump_graph(fd, p_tree, "U");
			fprintf(fd, "}\n");
			fclose(fd);
			if (!json_format)
			{	printf("wrote '%s'\n", CobraDot);
			}
			if (system(ShowDot) < 0)
			{	perror(ShowDot);
			}
 #if 0
			sleep(1); // before the dot file is removed
 #else
			exit(0);
 #endif
		}
 #ifdef DEBUG
		clr_marks(p_tree);
		dump_tree(p_tree, 0);
 #endif
	}

	assert(my_tree != NULL && my_tree[ix] != NULL);
	eval_prog(q, my_tree[ix], &rv, ix);

	if (sep[ix].P_debug == 2)
	{	printf("===%d\n", rv.rtyp);
	}

	switch (rv.rtyp) {
	case STP:
		return -1;
	case PRCD:
		return -2;
	default:
		break;
	}

	return rv.val;
}

static int
streamable(Lextok *t)
{
	if (!stream_override
	&&  t
	&&  !(t->visit & 4))
	{	t->visit |= 4;
		switch (t->typ) {
#if 0
		case FIRST_T:
		case LAST_T:
		case BEGIN:
		case END:
#endif
		case PRV:
		case JMP:
		case N_CORE:
			fprintf(stderr, "script contains .jmp or .prv and is therefore not streamable:\n");
			show_error(stderr, t->lnr);
			return 0;
		case CALL:
			if (!streamable(t->c))
			{	return 0;
			}
		default:
			if (!streamable(t->lft)
			||  !streamable(t->rgt))
			{	return 0;
	}	}	}

	return 1;
}

int
prep_prog(FILE *nfd)
{	static int uniq = 0;	// parse time only
	int ix;

	pfd = nfd;		// prog_fd
	n_blocks = 1;
	p_lnr = 1;
	v_cnt = 0;

	ini_vars();

	sep[0].T_stop = 0;
	if (!xxparse() || sep[0].T_stop)
	{	fprintf(stderr, "[%d]\n", sep[0].T_stop);
		show_error(stderr, p_lnr);
		return 0;
	}

	mk_varpool();

	none.fnm = none.typ = none.txt = "";
	ini_blocks();

	if (!showprog && (preserve || p_debug == 3))
	{	FILE *x = fopen(CobraDot, "a");
		if (!x)
		{	printf("cannot create '%s'\n", CobraDot);
		} else
		{	fprintf(x, "digraph X%d {\n", uniq++);
			draw_ast(p_tree, x);
			fprintf(x, "}\n");
			fclose(x);
			if (preserve)
			{	printf("wrote: %s\n", CobraDot);
			}
			if (p_debug == 3 && system(ShowDot) < 0)
			{	perror(ShowDot);
			}
			sleep(1);
	}	}

	p_tree = fix_while(p_tree);			// visit |= 1

	mk_fsm(p_tree, 0);				// visit |= 2
	opt_fsm(p_tree);				// visit |= 8

	// dump_tree(p_tree, 0);
#ifdef DUP_TREES
	// reduce cache misses
	my_tree[0] = p_tree;

	for (ix = 1; ix < Ncore; ix++)
	{	my_tree[ix] = dup_tree(p_tree, ix);
		clr_marks(p_tree);
	}
#else
	for (ix = 0; ix < Ncore; ix++)
	{	my_tree[ix] = p_tree;
	}

#endif

	if (stream == 1
	&& !streamable(p_tree))
	{	return 0;
	}

	if (!showprog && (preserve || p_debug == 4))
	{	FILE *x = fopen(FsmDot, "a");
		if (!x)
		{	printf("cannot create '%s'\n", FsmDot);
		} else
		{	fprintf(x, "digraph X%d {\n", uniq++);
			draw_fsm(p_tree, x);		// visit |= 4
			fprintf(x, "}\n");
			fclose(x);
			if (preserve)
			{	printf("wrote: %s\n", FsmDot);
			}
			if (p_debug == 4 && system(ShowFsm) < 0)
			{	perror("ShowFsm");
			}
			sleep(1);	// in case there's more than one
			exit(0);	// version 5.0
	}	}

	return 1;
}

void
stop_threads(void)
{	int i;

	for (i = 0; i < Ncore; i++)
	{	sep[i].T_stop++;
	}
}

static int
has_stop_cmd(Lextok *p)
{
	if (!p || (p->visit & 128))
	{	return 0;
	}
	p->visit |= 128;
	if (p->typ == STOP)
	{	return p->lnr+1;
	}
	return	has_stop_cmd(p->lft)
	||	has_stop_cmd(p->rgt)
	||	has_stop_cmd(p->a)
	||	has_stop_cmd(p->b)
	||	has_stop_cmd(p->c);
}

int
has_stop(void)
{
	return has_stop_cmd(p_tree);
}
