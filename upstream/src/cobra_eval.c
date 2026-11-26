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




/* First part of user prologue.  */
#line 7 "cobra_eval.y"

#include "cobra.h"

// parser for boolean and
// arithmetic expressions

#define YYMAXDEPTH 32000
#define YYSTYPE	Lexptr
#define YYDEBUG 0

static Lextok	*e_tree;
static int	 last_tok;
static void	 yyerror(const char *);
static int	 yylex(void);
static int	 parse_error;

extern YYSTYPE	 yylval;
extern int	 yyparse(void);

#line 91 "cobra_eval.c"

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


/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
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
    SIZE = 258,                    /* SIZE  */
    NR = 259,                      /* NR  */
    NAME = 260,                    /* NAME  */
    EOE = 261,                     /* EOE  */
    REGEX = 262,                   /* REGEX  */
    OR = 263,                      /* OR  */
    AND = 264,                     /* AND  */
    EQ = 265,                      /* EQ  */
    NE = 266,                      /* NE  */
    GT = 267,                      /* GT  */
    LT = 268,                      /* LT  */
    GE = 269,                      /* GE  */
    LE = 270,                      /* LE  */
    UMIN = 271                     /* UMIN  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif
/* Token kinds.  */
#define YYEMPTY -2
#define YYEOF 0
#define YYerror 256
#define YYUNDEF 257
#define SIZE 258
#define NR 259
#define NAME 260
#define EOE 261
#define REGEX 262
#define OR 263
#define AND 264
#define EQ 265
#define NE 266
#define GT 267
#define LT 268
#define GE 269
#define LE 270
#define UMIN 271

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef int YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);



/* Symbol kind.  */
enum yysymbol_kind_t
{
  YYSYMBOL_YYEMPTY = -2,
  YYSYMBOL_YYEOF = 0,                      /* "end of file"  */
  YYSYMBOL_YYerror = 1,                    /* error  */
  YYSYMBOL_YYUNDEF = 2,                    /* "invalid token"  */
  YYSYMBOL_SIZE = 3,                       /* SIZE  */
  YYSYMBOL_NR = 4,                         /* NR  */
  YYSYMBOL_NAME = 5,                       /* NAME  */
  YYSYMBOL_EOE = 6,                        /* EOE  */
  YYSYMBOL_REGEX = 7,                      /* REGEX  */
  YYSYMBOL_OR = 8,                         /* OR  */
  YYSYMBOL_AND = 9,                        /* AND  */
  YYSYMBOL_EQ = 10,                        /* EQ  */
  YYSYMBOL_NE = 11,                        /* NE  */
  YYSYMBOL_GT = 12,                        /* GT  */
  YYSYMBOL_LT = 13,                        /* LT  */
  YYSYMBOL_GE = 14,                        /* GE  */
  YYSYMBOL_LE = 15,                        /* LE  */
  YYSYMBOL_16_ = 16,                       /* '+'  */
  YYSYMBOL_17_ = 17,                       /* '-'  */
  YYSYMBOL_18_ = 18,                       /* '*'  */
  YYSYMBOL_19_ = 19,                       /* '/'  */
  YYSYMBOL_20_ = 20,                       /* '%'  */
  YYSYMBOL_21_ = 21,                       /* '.'  */
  YYSYMBOL_22_ = 22,                       /* '~'  */
  YYSYMBOL_23_ = 23,                       /* '!'  */
  YYSYMBOL_UMIN = 24,                      /* UMIN  */
  YYSYMBOL_25_ = 25,                       /* ':'  */
  YYSYMBOL_26_ = 26,                       /* '('  */
  YYSYMBOL_27_ = 27,                       /* ')'  */
  YYSYMBOL_YYACCEPT = 28,                  /* $accept  */
  YYSYMBOL_form = 29,                      /* form  */
  YYSYMBOL_expr = 30                       /* expr  */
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
typedef yytype_int8 yy_state_t;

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
#define YYFINAL  21
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   110

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  28
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  3
/* YYNRULES -- Number of rules.  */
#define YYNRULES  26
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  52

/* YYMAXUTOK -- Last valid token kind.  */
#define YYMAXUTOK   271


/* YYTRANSLATE(TOKEN-NUM) -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, with out-of-bounds checking.  */
#define YYTRANSLATE(YYX)                                \
  (0 <= (YYX) && (YYX) <= YYMAXUTOK                     \
   ? YY_CAST (yysymbol_kind_t, yytranslate[YYX])        \
   : YYSYMBOL_YYUNDEF)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex.  */
static const yytype_int8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,    23,     2,     2,     2,    20,     2,     2,
      26,    27,    18,    16,     2,    17,    21,    19,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,    25,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,    22,     2,     2,     2,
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
      15,    24
};

#if YYDEBUG
/* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int8 yyrline[] =
{
       0,    42,    42,    44,    45,    46,    47,    48,    49,    50,
      51,    52,    53,    54,    55,    56,    57,    58,    59,    60,
      61,    62,    63,    64,    65,    66,    67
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
  "\"end of file\"", "error", "\"invalid token\"", "SIZE", "NR", "NAME",
  "EOE", "REGEX", "OR", "AND", "EQ", "NE", "GT", "LT", "GE", "LE", "'+'",
  "'-'", "'*'", "'/'", "'%'", "'.'", "'~'", "'!'", "UMIN", "':'", "'('",
  "')'", "$accept", "form", "expr", YY_NULLPTR
};

static const char *
yysymbol_name (yysymbol_kind_t yysymbol)
{
  return yytname[yysymbol];
}
#endif

#define YYPACT_NINF (-11)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-1)

#define yytable_value_is_error(Yyn) \
  0

/* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
   STATE-NUM.  */
static const yytype_int8 yypact[] =
{
      28,     8,   -11,   -11,   -11,    28,    -1,    28,    28,     6,
      28,     1,    67,   -11,     9,   -11,   -11,   -11,   -11,   -11,
      47,   -11,   -11,    28,    28,    28,    28,    28,    28,    28,
      28,    28,    28,    28,    28,    28,    19,   -11,    79,    90,
      24,    24,   -10,   -10,   -10,   -10,    -4,    -4,   -11,   -11,
     -11,   -11
};

/* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
   Performed when YYTABLE does not specify something else to do.  Zero
   means the default is an error.  */
static const yytype_int8 yydefact[] =
{
       0,     0,    19,    17,    18,     0,     0,     0,     0,     0,
       0,     0,     0,    20,     0,    23,    25,    24,    22,    26,
       0,     1,     2,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     3,    15,    16,
      13,    14,     9,    11,    10,    12,     4,     5,     6,     7,
       8,    21
};

/* YYPGOTO[NTERM-NUM].  */
static const yytype_int8 yypgoto[] =
{
     -11,   -11,    -5
};

/* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int8 yydefgoto[] =
{
       0,    11,    12
};

/* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
   positive, shift that token.  If negative, reduce the rule whose
   number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int8 yytable[] =
{
      15,    21,    17,    18,    16,    20,    31,    32,    33,    34,
      35,    19,    13,    36,    33,    34,    35,     0,    38,    39,
      40,    41,    42,    43,    44,    45,    46,    47,    48,    49,
      50,     1,     2,     3,    14,     4,    27,    28,    29,    30,
      31,    32,    33,    34,    35,     5,    51,     0,     0,     6,
       7,     8,     0,     9,    10,    23,    24,    25,    26,    27,
      28,    29,    30,    31,    32,    33,    34,    35,     0,     0,
       0,     0,     0,    22,    37,    23,    24,    25,    26,    27,
      28,    29,    30,    31,    32,    33,    34,    35,    24,    25,
      26,    27,    28,    29,    30,    31,    32,    33,    34,    35,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35
};

static const yytype_int8 yycheck[] =
{
       5,     0,     7,     8,     5,    10,    16,    17,    18,    19,
      20,     5,     4,     4,    18,    19,    20,    -1,    23,    24,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35,     3,     4,     5,    26,     7,    12,    13,    14,    15,
      16,    17,    18,    19,    20,    17,    27,    -1,    -1,    21,
      22,    23,    -1,    25,    26,     8,     9,    10,    11,    12,
      13,    14,    15,    16,    17,    18,    19,    20,    -1,    -1,
      -1,    -1,    -1,     6,    27,     8,     9,    10,    11,    12,
      13,    14,    15,    16,    17,    18,    19,    20,     9,    10,
      11,    12,    13,    14,    15,    16,    17,    18,    19,    20,
      10,    11,    12,    13,    14,    15,    16,    17,    18,    19,
      20
};

/* YYSTOS[STATE-NUM] -- The symbol kind of the accessing symbol of
   state STATE-NUM.  */
static const yytype_int8 yystos[] =
{
       0,     3,     4,     5,     7,    17,    21,    22,    23,    25,
      26,    29,    30,     4,    26,    30,     5,    30,    30,     5,
      30,     0,     6,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,     4,    27,    30,    30,
      30,    30,    30,    30,    30,    30,    30,    30,    30,    30,
      30,    27
};

/* YYR1[RULE-NUM] -- Symbol kind of the left-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr1[] =
{
       0,    28,    29,    30,    30,    30,    30,    30,    30,    30,
      30,    30,    30,    30,    30,    30,    30,    30,    30,    30,
      30,    30,    30,    30,    30,    30,    30
};

/* YYR2[RULE-NUM] -- Number of symbols on the right-hand side of rule RULE-NUM.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     3,     3,     3,     3,     3,     3,     3,
       3,     3,     3,     3,     3,     3,     3,     1,     1,     1,
       2,     4,     2,     2,     2,     2,     2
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
  case 2: /* form: expr EOE  */
#line 42 "cobra_eval.y"
                        { e_tree = yyvsp[-1]; return 1; }
#line 1210 "cobra_eval.c"
    break;

  case 3: /* expr: '(' expr ')'  */
#line 44 "cobra_eval.y"
                        { yyval = yyvsp[-1]; }
#line 1216 "cobra_eval.c"
    break;

  case 4: /* expr: expr '+' expr  */
#line 45 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1222 "cobra_eval.c"
    break;

  case 5: /* expr: expr '-' expr  */
#line 46 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1228 "cobra_eval.c"
    break;

  case 6: /* expr: expr '*' expr  */
#line 47 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1234 "cobra_eval.c"
    break;

  case 7: /* expr: expr '/' expr  */
#line 48 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1240 "cobra_eval.c"
    break;

  case 8: /* expr: expr '%' expr  */
#line 49 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1246 "cobra_eval.c"
    break;

  case 9: /* expr: expr GT expr  */
#line 50 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1252 "cobra_eval.c"
    break;

  case 10: /* expr: expr GE expr  */
#line 51 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1258 "cobra_eval.c"
    break;

  case 11: /* expr: expr LT expr  */
#line 52 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1264 "cobra_eval.c"
    break;

  case 12: /* expr: expr LE expr  */
#line 53 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1270 "cobra_eval.c"
    break;

  case 13: /* expr: expr EQ expr  */
#line 54 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1276 "cobra_eval.c"
    break;

  case 14: /* expr: expr NE expr  */
#line 55 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1282 "cobra_eval.c"
    break;

  case 15: /* expr: expr OR expr  */
#line 56 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1288 "cobra_eval.c"
    break;

  case 16: /* expr: expr AND expr  */
#line 57 "cobra_eval.y"
                        { yyvsp[-1]->lft = yyvsp[-2]; yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1294 "cobra_eval.c"
    break;

  case 17: /* expr: NAME  */
#line 58 "cobra_eval.y"
                        { yyval = yyvsp[0]; }
#line 1300 "cobra_eval.c"
    break;

  case 18: /* expr: REGEX  */
#line 59 "cobra_eval.y"
                        { yyval = yyvsp[0]; set_regex(yyvsp[0]->s+1); }
#line 1306 "cobra_eval.c"
    break;

  case 19: /* expr: NR  */
#line 60 "cobra_eval.y"
                        { yyval = yyvsp[0]; }
#line 1312 "cobra_eval.c"
    break;

  case 20: /* expr: SIZE NR  */
#line 61 "cobra_eval.y"
                        { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1318 "cobra_eval.c"
    break;

  case 21: /* expr: SIZE '(' NR ')'  */
#line 62 "cobra_eval.y"
                                { yyvsp[-3]->rgt = yyvsp[-1]; yyval = yyvsp[-3]; }
#line 1324 "cobra_eval.c"
    break;

  case 22: /* expr: '!' expr  */
#line 63 "cobra_eval.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1330 "cobra_eval.c"
    break;

  case 23: /* expr: '-' expr  */
#line 64 "cobra_eval.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1336 "cobra_eval.c"
    break;

  case 24: /* expr: '~' expr  */
#line 65 "cobra_eval.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; }
#line 1342 "cobra_eval.c"
    break;

  case 25: /* expr: '.' NAME  */
#line 66 "cobra_eval.y"
                                { yyvsp[-1]->s = yyvsp[0]->s; yyval = yyvsp[-1]; }
#line 1348 "cobra_eval.c"
    break;

  case 26: /* expr: ':' NAME  */
#line 67 "cobra_eval.y"
                                { yyvsp[-1]->rgt = yyvsp[0]; yyval = yyvsp[-1]; /* pe expression */ }
#line 1354 "cobra_eval.c"
    break;


#line 1358 "cobra_eval.c"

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

#line 69 "cobra_eval.y"

static int iscan;

#define Expect(x, y, z)			\
	if (b_cmd[iscan+1] == x)	\
	{	iscan += 2;		\
		yylval->typ = y;	\
		return y;		\
	} else				\
	{	iscan++;		\
		yylval->typ = z;	\
		return z;		\
	}

static int
isregexp(const char *s)
{	const char *t = s;

	while (*s != '\0'
	&& !isspace((uchar) *s))
	{	s++;
	}
	return (int) (s-t);
}

static int
eval_lex(void)
{	int p;

	yylval = (Lextok *) emalloc(sizeof(Lextok), 10);

	while (isspace((uchar) b_cmd[iscan]))
	{	iscan++;
	}
	yylval->s = "";
	yylval->typ = b_cmd[iscan];
	switch (b_cmd[iscan]) {
	case '/':
		if ((last_tok == EQ || last_tok == NE)
		&&  (p = isregexp(&b_cmd[iscan])) > 0)
		{	yylval->s = emalloc((p+1)*sizeof(char), 11);
			strncpy(yylval->s, &b_cmd[iscan], p+1);
			yylval->typ = REGEX;
			iscan += p;
			return REGEX;
		}
		// else fall thru
	case '*': 
	case '+': case '-':
	case '%': case '.':
	case '(': case ')':
	case ':':	// possible pe expression
		return b_cmd[iscan++];
	case '\\':
		iscan++;
		if (b_cmd[iscan] == '|')	// watch for \|\| from cobra_te.c
		{	if (b_cmd[iscan+1] == '\\'
			&&  b_cmd[iscan+2] == '|')
			{	iscan += 3;
				yylval->typ = OR;
				return OR;
		}	}
		// else fall through
	case '{': case '}':
	case '[': case ']':
		// special case of strings
		// since these have no special
		// meaning in eval exprs
		yylval->s = emalloc(2*sizeof(char), 12);
		yylval->s[0] = b_cmd[iscan++];
		yylval->typ = NAME;
		return NAME;
	case '"':
		p = ++iscan;
		while (b_cmd[iscan] != '"'
		  &&   b_cmd[iscan] != '\0'
		  &&   b_cmd[iscan] != '\n')
		{	if (b_cmd[iscan] == '\\')
			{	iscan++;
			}
			iscan++;
		}
		if (b_cmd[iscan] == '\0'
		||  b_cmd[iscan] == '\n')
		{	yylval->typ = EOE;
			return EOE;
		}
		b_cmd[iscan] = '\0';
		yylval->s = emalloc(strlen(&b_cmd[p])+1, 13);
		strcpy(yylval->s, &b_cmd[p]);	// safe
		b_cmd[iscan++] = '"';
		yylval->typ = NAME;
		return NAME;
	case '\n':
	case '\0':
		yylval->typ = EOE;
		return EOE;
	case '|':
		Expect('|', OR, '|');
		break;
	case '&':
		Expect('&', AND, '&');
		break;
	case '=':
		Expect('=', EQ, '=');
		break;
	case '!':
		Expect('=', NE, '!');
		break;
	case '>':
		Expect('=', GE, GT);
		break;
	case '<':
		Expect('=', LE, LT);
		break;
	default:
		break;
	}

	if (isdigit((uchar) b_cmd[iscan]))
	{	while (isdigit((uchar) b_cmd[iscan]))
		{	yylval->val *= 10;
			yylval->val += b_cmd[iscan++] - '0';
		}
		yylval->typ = NR;
		return NR;
	}

	if (strncmp(&b_cmd[iscan], "size", strlen("size")) == 0)
	{	iscan += (int) strlen("size");
		yylval->typ = SIZE;
		return SIZE;
	}
	if (isalpha((uchar) b_cmd[iscan])
	||  b_cmd[iscan] == '_')
	{	p = iscan;
		while ((isalpha((uchar) b_cmd[iscan])
		&&    !isspace((uchar) b_cmd[iscan]))
		||      isdigit((uchar) b_cmd[iscan])
		||	b_cmd[iscan] == '_'
		||      b_cmd[iscan] == '.')
		{	iscan++;
		}
		yylval->s = emalloc((iscan-p+1)*sizeof(char), 14);
		strncpy(yylval->s, &b_cmd[p], iscan-p);
		yylval->typ = NAME;
		return NAME;
	}

	printf("expr: cannot parse: '%s'\n", &b_cmd[iscan]);
	return '?';
}

static void
yyerror(const char *s)
{	int i;
	printf("expr: %s\n%s\n", s, yytext);
	for (i = 0; i < iscan; i++)
	{	printf(" ");
	}
	printf("^\n<%d>", yytext[iscan]);
	iscan = 0;
	parse_error++;
}

static int
lookup(const Prim *q, const char *s)
{	// .txt and .fnm handled elsewhere

	assert(q && s);
	if (strcmp(s, "lnr") == 0)
	{	return q->lnr;
	}
	if (strcmp(s, "curly") == 0)
	{	return q->curly;
	}
	if (strcmp(s, "round") == 0)
	{	return q->round;
	}
	if (strcmp(s, "bracket") == 0)
	{	return q->bracket;
	}
	if (strcmp(s, "len") == 0)
	{	return q->len;
	}
	if (strcmp(s, "seq") == 0)
	{	return q->seq;
	}
	if (strcmp(s, "mark") == 0)
	{	return q->mark;
	}
	if (strcmp(s, "range") == 0)
	{	if (q->bound || q->jmp)
		{	Prim *dest = q->bound?q->bound:q->jmp;
			if (strcmp(dest->fnm, q->fnm) == 0)
			{	return dest->lnr - q->lnr;
		}	}
		return 0;
	}
	printf("expr: unknown symbol .%s\n", s);
	return 0;
}

static const char *
tokenname(int n)
{	static char c_tmp[8];

	switch (n) {
	case SIZE: return "SIZE";
	case   NR: return "NR";
	case NAME: return "NAME";
	case  EOE: return "EOE";
	case   OR: return "||";
	case  AND: return "&&";
	case   NE: return "!=";
	case   EQ: return "==";
	case   LE: return "<=";
	case   GE: return ">=";
	case   LT: return "<";
	case   GT: return ">";
	case UMIN: return "-";
	case REGEX: return "RE";
	}
	snprintf(c_tmp, sizeof(c_tmp), "%c", n);
	return c_tmp;
}

enum {
	fnm_t     = 1,
	typ_t     = 2,
	txt_t     = 3,
	fct_t     = 4,

	lnr_t     = 10,
	seq_t     = 11,
	mark_t    = 12,
	curly_t   = 13,
	round_t   = 14,
	bracket_t = 15,
	len_t     = 16,

	nxt_t     = 20,
	prv_t     = 21,
	bound_t   = 22,
	jmp_t     = 23
};

static char *
dot_derive(const Prim *q, int e)
{
	switch (e) {
	case fnm_t: return q->fnm;
	case txt_t: return q->txt;
	case typ_t: return q->typ;
	case fct_t: return fct_which(q);
	default:    break;
	}
	return q->txt;
}

#define numeric_cmp(op) \
	switch (e) {	\
	case lnr_t:	return (q->lnr     op r->lnr)?0:1;	\
	case seq_t:	return (q->seq     op r->seq)?0:1;	\
	case mark_t:	return (q->mark    op r->mark)?0:1;	\
	case curly_t:	return (q->curly   op r->curly)?0:1;	\
	case round_t:	return (q->round   op r->round)?0:1;	\
	case bracket_t:	return (q->bracket op r->bracket)?0:1;	\
	case len_t:	return (q->len     op r->len)?0:1;	\
	case txt_t:	return (atoi(q->txt) op atoi(r->txt))?0:1; \
	default:	\
		fprintf(stderr, "error: invalid use of %s in constraint\n", #op); \
		break;	\
	}


static int
field_cmp(const int op, const Prim *q, const Prim *r, int e)
{	// like strcmp, return 0 when equal, non-zero otherwise

	if (!q || !r)
	{	return 1;
	}

	switch (op) {
	case EQ:
	case NE:
		switch (e) {
		case fnm_t:	return strcmp(q->fnm, r->fnm);
		case typ_t:	return strcmp(q->typ, r->typ);
		case txt_t:	return strcmp(q->txt, r->txt);
		case fct_t:	return strcmp(fct_which(q), fct_which(r));

		case nxt_t:	return (q->nxt   == r)?0:1;
		case prv_t:	return (q->prv   == r)?0:1;
		case bound_t:	return (q->bound == r)?0:1;
		case jmp_t:	return (q->jmp   == r)?0:1;

		case lnr_t:
		case seq_t:
		case mark_t:
		case curly_t:
		case round_t:
		case bracket_t:
		case len_t:
			if (op == EQ)
			{	numeric_cmp(==);
			} else
			{	numeric_cmp(!=);
			}
			break;
		default:
			break;
		}
		break;

	case GT: numeric_cmp(>);  break; // if not numeric, complain
	case LT: numeric_cmp(<);  break;
	case GE: numeric_cmp(>=); break;
	case LE: numeric_cmp(<=); break;
	default:
		break;
	}
	fprintf(stderr, "error: invalid operator (%d) in constraint\n", op);
	return 1;
}

static int
field_type(const char *s)
{
	switch (s[0]) {
	case 'b':
		if (strcmp(s, "bound") == 0)
		{	return bound_t;
		}
		return (strcmp(s, "bracket") == 0)?bracket_t:0;
	case 'c':
		return (strcmp(s, "curly")   == 0)?curly_t:0;
	case 'f':	
		if (strcmp(s, "fct") == 0)
		{	return fct_t;
		}
		return (strcmp(s, "fnm")     == 0)?fnm_t:0;
	case 'j':
		return (strcmp(s, "jmp")     == 0)?jmp_t:0;
	case 'l':
		if (strcmp(s, "len") == 0)
		{	return len_t;
		}
		return (strcmp(s, "lnr")  == 0)?lnr_t:0;
	case 'm':
		return (strcmp(s, "mark")  == 0)?mark_t:0;
	case 'n':
		return (strcmp(s, "nxt")   == 0)?nxt_t:0;
	case 'p':
		return (strcmp(s, "prv")   == 0)?prv_t:0;
	case 'r':
		return (strcmp(s, "round") == 0)?round_t:0;
	case 's':
		return (strcmp(s, "seq")   == 0)?seq_t:0;
	case 't':
		if (strcmp(s, "txt") == 0)
		{	return txt_t;
		}
		return (strncmp(s, "typ", 3) == 0)?typ_t:0;
	default:
		break;
	}
	return 0;
}

// dot_match can be called indirectly (via evaluate)
// from cobra_te.c to evaluate a constraint in a pattern
// if it contains bound variables, names, or regular expressions

#if 0
static void
dt(Lextok *t, int i)
{

	if (t->s) { printf("'%s' ", t->s); }
	if (t->lft)
	{	printf("L: "); dt(t->lft, i+1);
	}
	if (t->rgt)
	{	printf("R: "); dt(t->rgt, i+1);
	}
}
#endif

static int
dot_match(const Prim *q, const int op, Lextok *lft, Lextok *rgt, int ix)
{	char *a = (char *) 0;
	char *b = (char *) 0;
	Prim *r = (Prim *) 0;
	int e = 0, le = 0, re = 0;

	if (lft->typ == '.')
	{	le = field_type(lft->s);
		if (!le)
		{	fprintf(stderr, "bad field type '%s'\n", lft->s);
			return -1;
	}	}
	if (rgt->typ == '.')
	{	re = field_type(rgt->s);
		if (!re)
		{	fprintf(stderr, "bad field type '%s'\n", rgt->s);
			return -1;
	}	}

	if (lft->typ == ':')			// lhs is bound var
	{	if (rgt->typ == ':')		// rhs as well
		{	e = 0;
		} else if (rgt->typ == '.')
		{	r = bound_prim(lft->rgt->s, ix); // origin
			e = re;			// cmp bound fields below
		}
		if (lft->rgt && (a = strchr(lft->rgt->s, '.')))
		{	// lhs bound var contains a field like :x.len
			*a = '\0';
			r = bound_prim(lft->rgt->s, ix);
			if (r) { e = field_type(a+1); }
		}

		else if (lft->rgt && lft->rgt->typ == NAME)
		{	r = bound_prim(lft->rgt->s, ix);	// get the ref
		}
	} else  if (rgt->typ == ':')	// rhs is bound var
	{	if (lft->typ == '.')	// rhs refers to token field
		{	r = bound_prim(rgt->rgt->s, ix);	// origin
			e = le;				// lhs ref
		}

		else if (rgt->rgt && rgt->rgt->typ == NAME)
		{	r = bound_prim(rgt->rgt->s, ix);	// get the ref
	}	}


	if (rgt->typ == ':'
	&&  rgt->rgt
	&& (a = strchr(rgt->rgt->s, '.')))
	{	// rhs bound var contains a field like :x.len
		*a = '\0';
		r = bound_prim(rgt->rgt->s, ix);
		if (r) { e = field_type(a+1); }
	}

	// q is the current token that a constraint applies to
	// r is a ref to the location where a bound var is defined
	// e is the field type to use in the comparison
	// e is zero if both lhs and rhs are bound vars or one is a regex
	if (e)
	{	return field_cmp(op, q, r, e);
		// now supports also >,<,>=,<= if field types are numeric
	}

	// two dot fields, bound vars, or one is a regex
	switch (lft->typ) {
	case '.':	a = dot_derive(q, le); break;
	case ':':	a = bound_text(lft->rgt->s, ix); break;
	case REGEX:	a = rgt->s; // ignored: there should be just one regex
	default:	a = lft->s; break;
	}

	switch (rgt->typ) {
	case '.':	b = dot_derive(q, re); break;
	case ':':	b = bound_text(rgt->rgt->s, ix); break;
	case REGEX:	return regex_match(0, a);
	default:	b = rgt->s; break;	// 4.0: was: a = rgt->s
	}
	if (lft->typ == REGEX)
	{	return regex_match(0, b);
	}

	if (!a || !b)
	{	return -1;
	}

	return strcmp(a, b);
}

static int
yylex(void)
{	int n = eval_lex();

	if (0)
	{	printf("yylex: %s <%d>", tokenname(n), n);
		if (n == NAME
		||  n == REGEX)
		{	printf(" = '%s'", yylval->s);
		}
		printf("\n");
	}
	last_tok = n;
	return n;
}

// externally visible function:

#define binop(op)	(evaluate(q, n->lft, te_call, ix) op evaluate(q, n->rgt, te_call, ix))

#define is_bound(n)	(n->rgt->typ == ':' || n->lft->typ == ':')

static int
do_bound(const Prim *q, const Lextok *n, const int op, const int te_call, int ix)
{
	// there is at least one side is a bound variable
	// because is_bound() is true
	// provided bindings were defined

	if (te_call)
	{	switch (op) {
		case LT:
		case LE:
		case GT:
		case GE: return dot_match(q, op, n->lft, n->rgt, ix);
		case EQ: return (dot_match(q, EQ, n->lft, n->rgt, ix) == 0);
		case NE: return (dot_match(q, NE, n->lft, n->rgt, ix) != 0);
		default: break; // cannot happen
	}	}

	return 0; // no bound vars defined
}

static int
bound_reference(char *s, int ix)
{	Prim *r;
	char *p;
	int e = -1;

	p = strchr(s, '.'); // eg :x.curly
	if (p)
	{	*p = '\0';
		r = bound_prim(s, ix);
		p++;
		if (r)
		{	e = field_type(p);
			if (0)
			printf("%s:%d: '%s' Bound variable reference :%s . %s -- type %d --> %d\n",
				r->fnm, r->lnr, r->txt, s, p, e, r->curly);
			p--;
			*p = '.';	// for next evaluation
			switch (e) {	// only integer fields
			case lnr_t:	return r->lnr;
			case seq_t:	return r->seq;
			case mark_t:	return r->mark;
			case round_t:	return r->round;
			case bracket_t:	return r->bracket;
			case len_t:	return r->len;
			case curly_t:	return r->curly;
			default:	fprintf(stderr,
						"error: bad field (non-int) of bound var in constraint (%s)\n",
						s);
					return -1;
		}	}
		p--;
		*p = '.';	// for next evaluation
	}
	return 0;
}

int	// also called in cobra_te.c
evaluate(const Prim *q, const Lextok *n, int te_call, int ix)
{	int rval = 0;

	if (n)
	{	switch (n->typ) {
		case '+':  rval = binop(+); break;
		case '!':  rval = !evaluate(q, n->rgt, te_call, ix); break;
		case '-':  if (n->lft)
			   {	rval = binop(-);
			   } else
			   {	rval = -evaluate(q, n->rgt, te_call, ix);
			   }
			   break;
		case '*':  rval = binop(*); break;
		case '/':
			   rval = evaluate(q, n->rgt, te_call, ix);
			   if (rval == 0)
			   {	// division by zero
				fprintf(stderr, "error: divsion by zero\n");
			   } else
			   {	rval = (evaluate(q, n->lft, te_call, ix) / rval);
			   }
			   break;
		case '%':
			   rval = evaluate(q, n->rgt, te_call, ix);
			   if (rval == 0)
			   {	// division by zero
				fprintf(stderr, "error: modulo of zero\n");
			   } else
			   {	rval = (evaluate(q, n->lft, te_call, ix) % rval);
			   }
			   break;
		case  OR:  rval = binop(||); break;
		case AND:  rval = binop(&&); break;
		case  EQ:
			   if (is_bound(n))
			   {	rval = do_bound(q, n, EQ, te_call, ix);
				break;
			   }
			   if (n->rgt->typ == NAME
			   ||  n->rgt->typ == REGEX
			   ||  n->lft->typ == NAME
			   ||  n->lft->typ == REGEX)
			   {	rval = (dot_match(q, EQ, n->lft, n->rgt, ix) == 0);
			   } else
			   {	rval = binop(==);
			   }
			   break;
		case  NE:
			   if (is_bound(n))
			   {	rval = do_bound(q, n, NE, te_call, ix);
				break;
			   }
			   if (n->rgt->typ == NAME
			   ||  n->rgt->typ == REGEX
			   ||  n->lft->typ == NAME
			   ||  n->lft->typ == REGEX)
			   {	rval = (dot_match(q, NE, n->lft, n->rgt, ix) != 0);
			   } else
			   {	rval = binop(!=);
			   }
			   break;
		case  GT:
			   if (is_bound(n))
			   {	rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
			   } else
			   {	rval = binop(>);
			   }
			   break;
		case  LT:
			   if (is_bound(n))
			   {	rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
			   } else
			   {	rval = binop(<);
			   }
			   break;
		case  GE:
			   if (is_bound(n))
			   {	rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
			   } else
			   {	rval = binop(>=);
			   }
			   break;
		case  LE:
			   if (is_bound(n))
			   {	rval = (dot_match(q, n->typ, n->lft, n->rgt, ix) == 0);
			   } else
			   {	rval = binop(<=);
			   }
			   break;

		case '.':  if (!n->s && n->rgt && n->rgt->s)
			   {	rval = lookup(q, n->rgt->s);
			   } else
			   {	rval = lookup(q, n->s);
			   }
			   break;
		case NR:   rval = n->val; break;
		case SIZE: rval = nr_marks(n->rgt->val); break;
		case ':':
			   if (n->rgt
			   &&  n->rgt->s
			   &&  strchr(n->rgt->s, '.') != NULL)
			   {	rval = bound_reference(n->rgt->s, ix);
				// n->rgt can be a bound variable reference, eg :x.curly
			   	// which should return an integer value and not a string
			   } else
			   {	fprintf(stderr, "%s:%d (%s) invalid use of ':', expect int, saw string (%s %s)\n",
					q->fnm, q->lnr, q->txt, n->lft?n->lft->s:"", n->rgt?n->rgt->s:"");
			   }
			   break;
		default:   fprintf(stderr, "expr: unknown type %d\n", n->typ);
			   break;
	}	}
	return rval;
}

Lextok *
prep_eval(void)
{	Lextok *rval = NULL;

	parse_error = 0;
	iscan = 0;
	if (yyparse())
	{	rval = e_tree;
	}
	iscan = 0;
	return rval;
}

int
do_eval(const Prim *q, const int ix)
{
	if (parse_error)
	{	return 0;
	}

	return evaluate(q, e_tree, 0, ix);
}
