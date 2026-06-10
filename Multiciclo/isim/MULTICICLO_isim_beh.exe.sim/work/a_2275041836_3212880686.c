/**********************************************************************/
/*   ____  ____                                                       */
/*  /   /\/   /                                                       */
/* /___/  \  /                                                        */
/* \   \   \/                                                       */
/*  \   \        Copyright (c) 2003-2009 Xilinx, Inc.                */
/*  /   /          All Right Reserved.                                 */
/* /---/   /\                                                         */
/* \   \  /  \                                                      */
/*  \___\/\___\                                                    */
/***********************************************************************/

/* This file is designed for use with ISim build 0x7708f090 */

#define XSI_HIDE_SYMBOL_SPEC true
#include "xsi.h"
#include <memory.h>
#ifdef __GNUC__
#include <stdlib.h>
#else
#include <malloc.h>
#define alloca _alloca
#endif
static const char *ng0 = "D:/Documentos/MEOSIA/Segundo/AC/Multiciclo/ARCHIVO_DE_REGISTROS.vhd";
extern char *IEEE_P_2592010699;
extern char *IEEE_P_3620187407;

unsigned char ieee_p_2592010699_sub_1258338084_503743352(char *, char *, unsigned int , unsigned int );
unsigned char ieee_p_3620187407_sub_4042748798_3965413181(char *, char *, char *, char *, char *);
int ieee_p_3620187407_sub_514432868_3965413181(char *, char *, char *);


char *work_a_2275041836_3212880686_sub_1676783006_3057020925(char *t1)
{
    char t2[128];
    char t4[32];
    char t13[1024];
    char *t0;
    char *t5;
    char *t6;
    int t7;
    unsigned int t8;
    char *t9;
    int t10;
    char *t11;
    char *t12;
    char *t14;
    char *t15;
    char *t16;
    char *t17;
    char *t18;
    int t19;
    int t20;
    char *t21;
    char *t22;
    char *t23;
    char *t24;
    int t25;
    unsigned int t26;
    unsigned int t27;
    unsigned char t28;

LAB0:    t5 = (t4 + 0U);
    t6 = (t5 + 0U);
    *((int *)t6) = 31;
    t6 = (t5 + 4U);
    *((int *)t6) = 0;
    t6 = (t5 + 8U);
    *((int *)t6) = -1;
    t7 = (0 - 31);
    t8 = (t7 * -1);
    t8 = (t8 + 1);
    t6 = (t5 + 12U);
    *((unsigned int *)t6) = t8;
    t6 = (t4 + 16U);
    t9 = (t6 + 0U);
    *((int *)t9) = 31;
    t9 = (t6 + 4U);
    *((int *)t9) = 0;
    t9 = (t6 + 8U);
    *((int *)t9) = -1;
    t10 = (0 - 31);
    t8 = (t10 * -1);
    t8 = (t8 + 1);
    t9 = (t6 + 12U);
    *((unsigned int *)t9) = t8;
    t9 = (t2 + 4U);
    t11 = (t1 + 5024);
    t12 = (t9 + 88U);
    *((char **)t12) = t11;
    t14 = (t9 + 56U);
    *((char **)t14) = t13;
    xsi_type_set_default_value(t11, t13, 0);
    t15 = (t9 + 64U);
    t16 = (t11 + 80U);
    t17 = *((char **)t16);
    *((char **)t15) = t17;
    t18 = (t9 + 80U);
    *((unsigned int *)t18) = 1024U;
    t19 = 0;
    t20 = 31;

LAB2:    if (t19 <= t20)
        goto LAB3;

LAB5:    t5 = (t1 + 8409);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (29 - 31);
    t8 = (t7 * -1);
    t26 = (32U * t8);
    t27 = (0 + t26);
    t11 = (t12 + t27);
    memcpy(t11, t5, 32U);
    t5 = (t9 + 56U);
    t6 = *((char **)t5);
    t28 = (1024U != 1024U);
    if (t28 == 1)
        goto LAB7;

LAB8:    t0 = xsi_get_transient_memory(1024U);
    memcpy(t0, t6, 1024U);

LAB1:    return t0;
LAB3:    t21 = xsi_get_transient_memory(32U);
    memset(t21, 0, 32U);
    t22 = t21;
    memset(t22, (unsigned char)2, 32U);
    t23 = (t9 + 56U);
    t24 = *((char **)t23);
    t25 = (t19 - 31);
    t8 = (t25 * -1);
    xsi_vhdl_check_range_of_index(31, 0, -1, t19);
    t26 = (32U * t8);
    t27 = (0 + t26);
    t23 = (t24 + t27);
    memcpy(t23, t21, 32U);

LAB4:    if (t19 == t20)
        goto LAB5;

LAB6:    t7 = (t19 + 1);
    t19 = t7;
    goto LAB2;

LAB7:    xsi_size_not_matching(1024U, 1024U, 0);
    goto LAB8;

LAB9:;
}

static void work_a_2275041836_3212880686_p_0(char *t0)
{
    char t11[16];
    char *t1;
    unsigned char t2;
    unsigned char t3;
    char *t4;
    char *t5;
    unsigned char t6;
    unsigned char t7;
    char *t8;
    char *t9;
    char *t12;
    char *t13;
    int t14;
    unsigned int t15;
    unsigned char t16;
    char *t17;
    char *t18;
    int t19;
    int t20;
    unsigned int t21;
    unsigned int t22;
    char *t23;
    char *t24;
    char *t25;
    char *t26;
    char *t27;

LAB0:    xsi_set_current_line(36, ng0);
    t1 = (t0 + 1632U);
    t2 = ieee_p_2592010699_sub_1258338084_503743352(IEEE_P_2592010699, t1, 0U, 0U);
    if (t2 != 0)
        goto LAB2;

LAB4:
LAB3:    t1 = (t0 + 4288);
    *((int *)t1) = 1;

LAB1:    return;
LAB2:    xsi_set_current_line(37, ng0);
    t4 = (t0 + 1832U);
    t5 = *((char **)t4);
    t6 = *((unsigned char *)t5);
    t7 = (t6 == (unsigned char)3);
    if (t7 == 1)
        goto LAB8;

LAB9:    t3 = (unsigned char)0;

LAB10:    if (t3 != 0)
        goto LAB5;

LAB7:
LAB6:    goto LAB3;

LAB5:    xsi_set_current_line(38, ng0);
    t13 = (t0 + 1512U);
    t17 = *((char **)t13);
    t13 = (t0 + 1352U);
    t18 = *((char **)t13);
    t13 = (t0 + 7232U);
    t19 = ieee_p_3620187407_sub_514432868_3965413181(IEEE_P_3620187407, t18, t13);
    t20 = (t19 - 31);
    t15 = (t20 * -1);
    t21 = (32U * t15);
    t22 = (0U + t21);
    t23 = (t0 + 4400);
    t24 = (t23 + 56U);
    t25 = *((char **)t24);
    t26 = (t25 + 56U);
    t27 = *((char **)t26);
    memcpy(t27, t17, 32U);
    xsi_driver_first_trans_delta(t23, t22, 32U, 0LL);
    goto LAB6;

LAB8:    t4 = (t0 + 1352U);
    t8 = *((char **)t4);
    t4 = (t0 + 7232U);
    t9 = (t0 + 8441);
    t12 = (t11 + 0U);
    t13 = (t12 + 0U);
    *((int *)t13) = 0;
    t13 = (t12 + 4U);
    *((int *)t13) = 4;
    t13 = (t12 + 8U);
    *((int *)t13) = 1;
    t14 = (4 - 0);
    t15 = (t14 * 1);
    t15 = (t15 + 1);
    t13 = (t12 + 12U);
    *((unsigned int *)t13) = t15;
    t16 = ieee_p_3620187407_sub_4042748798_3965413181(IEEE_P_3620187407, t8, t4, t9, t11);
    t3 = t16;
    goto LAB10;

}

static void work_a_2275041836_3212880686_p_1(char *t0)
{
    char t5[16];
    char *t1;
    char *t2;
    char *t3;
    char *t6;
    char *t7;
    int t8;
    unsigned int t9;
    unsigned char t10;
    char *t11;
    char *t12;
    char *t13;
    char *t14;
    char *t15;
    char *t16;
    char *t17;
    char *t18;
    char *t19;
    int t20;
    int t21;
    unsigned int t22;
    unsigned int t23;
    char *t24;
    char *t25;
    char *t26;
    char *t27;
    char *t28;
    char *t29;
    char *t30;

LAB0:    xsi_set_current_line(43, ng0);
    t1 = (t0 + 1032U);
    t2 = *((char **)t1);
    t1 = (t0 + 7200U);
    t3 = (t0 + 8446);
    t6 = (t5 + 0U);
    t7 = (t6 + 0U);
    *((int *)t7) = 0;
    t7 = (t6 + 4U);
    *((int *)t7) = 4;
    t7 = (t6 + 8U);
    *((int *)t7) = 1;
    t8 = (4 - 0);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t7 = (t6 + 12U);
    *((unsigned int *)t7) = t9;
    t10 = ieee_std_logic_unsigned_equal_stdv_stdv(IEEE_P_3620187407, t2, t1, t3, t5);
    if (t10 != 0)
        goto LAB3;

LAB4:
LAB5:    t17 = (t0 + 2312U);
    t18 = *((char **)t17);
    t17 = (t0 + 1032U);
    t19 = *((char **)t17);
    t17 = (t0 + 7200U);
    t20 = ieee_p_3620187407_sub_514432868_3965413181(IEEE_P_3620187407, t19, t17);
    t21 = (t20 - 31);
    t9 = (t21 * -1);
    xsi_vhdl_check_range_of_index(31, 0, -1, t20);
    t22 = (32U * t9);
    t23 = (0 + t22);
    t24 = (t18 + t23);
    t25 = (t0 + 4464);
    t26 = (t25 + 56U);
    t27 = *((char **)t26);
    t28 = (t27 + 56U);
    t29 = *((char **)t28);
    memcpy(t29, t24, 32U);
    xsi_driver_first_trans_fast_port(t25);

LAB2:    t30 = (t0 + 4304);
    *((int *)t30) = 1;

LAB1:    return;
LAB3:    t7 = xsi_get_transient_memory(32U);
    memset(t7, 0, 32U);
    t11 = t7;
    memset(t11, (unsigned char)2, 32U);
    t12 = (t0 + 4464);
    t13 = (t12 + 56U);
    t14 = *((char **)t13);
    t15 = (t14 + 56U);
    t16 = *((char **)t15);
    memcpy(t16, t7, 32U);
    xsi_driver_first_trans_fast_port(t12);
    goto LAB2;

LAB6:    goto LAB2;

}

static void work_a_2275041836_3212880686_p_2(char *t0)
{
    char t5[16];
    char *t1;
    char *t2;
    char *t3;
    char *t6;
    char *t7;
    int t8;
    unsigned int t9;
    unsigned char t10;
    char *t11;
    char *t12;
    char *t13;
    char *t14;
    char *t15;
    char *t16;
    char *t17;
    char *t18;
    char *t19;
    int t20;
    int t21;
    unsigned int t22;
    unsigned int t23;
    char *t24;
    char *t25;
    char *t26;
    char *t27;
    char *t28;
    char *t29;
    char *t30;

LAB0:    xsi_set_current_line(44, ng0);
    t1 = (t0 + 1192U);
    t2 = *((char **)t1);
    t1 = (t0 + 7216U);
    t3 = (t0 + 8451);
    t6 = (t5 + 0U);
    t7 = (t6 + 0U);
    *((int *)t7) = 0;
    t7 = (t6 + 4U);
    *((int *)t7) = 4;
    t7 = (t6 + 8U);
    *((int *)t7) = 1;
    t8 = (4 - 0);
    t9 = (t8 * 1);
    t9 = (t9 + 1);
    t7 = (t6 + 12U);
    *((unsigned int *)t7) = t9;
    t10 = ieee_std_logic_unsigned_equal_stdv_stdv(IEEE_P_3620187407, t2, t1, t3, t5);
    if (t10 != 0)
        goto LAB3;

LAB4:
LAB5:    t17 = (t0 + 2312U);
    t18 = *((char **)t17);
    t17 = (t0 + 1192U);
    t19 = *((char **)t17);
    t17 = (t0 + 7216U);
    t20 = ieee_p_3620187407_sub_514432868_3965413181(IEEE_P_3620187407, t19, t17);
    t21 = (t20 - 31);
    t9 = (t21 * -1);
    xsi_vhdl_check_range_of_index(31, 0, -1, t20);
    t22 = (32U * t9);
    t23 = (0 + t22);
    t24 = (t18 + t23);
    t25 = (t0 + 4528);
    t26 = (t25 + 56U);
    t27 = *((char **)t26);
    t28 = (t27 + 56U);
    t29 = *((char **)t28);
    memcpy(t29, t24, 32U);
    xsi_driver_first_trans_fast_port(t25);

LAB2:    t30 = (t0 + 4320);
    *((int *)t30) = 1;

LAB1:    return;
LAB3:    t7 = xsi_get_transient_memory(32U);
    memset(t7, 0, 32U);
    t11 = t7;
    memset(t11, (unsigned char)2, 32U);
    t12 = (t0 + 4528);
    t13 = (t12 + 56U);
    t14 = *((char **)t13);
    t15 = (t14 + 56U);
    t16 = *((char **)t15);
    memcpy(t16, t7, 32U);
    xsi_driver_first_trans_fast_port(t12);
    goto LAB2;

LAB6:    goto LAB2;

}


extern void work_a_2275041836_3212880686_init()
{
	static char *pe[] = {(void *)work_a_2275041836_3212880686_p_0,(void *)work_a_2275041836_3212880686_p_1,(void *)work_a_2275041836_3212880686_p_2};
	static char *se[] = {(void *)work_a_2275041836_3212880686_sub_1676783006_3057020925};
	xsi_register_didat("work_a_2275041836_3212880686", "isim/MULTICICLO_isim_beh.exe.sim/work/a_2275041836_3212880686.didat");
	xsi_register_executes(pe);
	xsi_register_subprogram_executes(se);
}
