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
static const char *ng0 = "D:/Documentos/MEOSIA/Segundo/AC/Monociclo/MemCodigo.vhd";
extern char *IEEE_P_2592010699;
extern char *IEEE_P_1242562249;

int ieee_p_1242562249_sub_1657552908_1035706684(char *, char *, char *);
unsigned char ieee_p_2592010699_sub_1258338084_503743352(char *, char *, unsigned int , unsigned int );


char *work_a_3428517328_3212880686_sub_398720504_3057020925(char *t1)
{
    char t2[128];
    char t4[32];
    char t13[2048];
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
    char *t19;
    char *t20;
    int t21;
    int t22;
    int t23;
    int t24;
    char *t26;
    char *t27;
    int t28;
    unsigned int t29;
    unsigned int t30;
    unsigned char t31;

LAB0:    t5 = (t4 + 0U);
    t6 = (t5 + 0U);
    *((int *)t6) = 0;
    t6 = (t5 + 4U);
    *((int *)t6) = 63;
    t6 = (t5 + 8U);
    *((int *)t6) = 1;
    t7 = (63 - 0);
    t8 = (t7 * 1);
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
    t11 = (t1 + 4776);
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
    *((unsigned int *)t18) = 2048U;
    t19 = (t1 + 2568U);
    t20 = *((char **)t19);
    t21 = *((int *)t20);
    t22 = (t21 - 1);
    t23 = 0;
    t24 = t22;

LAB2:    if (t23 <= t24)
        goto LAB3;

LAB5:    t5 = (t1 + 9008);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (0 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9040);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (1 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9072);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (2 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9104);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (3 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9136);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (4 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9168);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (5 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9200);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (6 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9232);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (7 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9264);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (8 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9296);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (9 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9328);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (10 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9360);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (11 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9392);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (12 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9424);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (13 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9456);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (14 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9488);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (15 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9520);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t7 = (16 - 0);
    t8 = (t7 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t1 + 9552);
    t11 = (t9 + 56U);
    t12 = *((char **)t11);
    t11 = (t1 + 2568U);
    t14 = *((char **)t11);
    t7 = *((int *)t14);
    t10 = (t7 - 1);
    t21 = (t10 - 0);
    t8 = (t21 * 1);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t11 = (t12 + t30);
    memcpy(t11, t5, 32U);
    t5 = (t9 + 56U);
    t6 = *((char **)t5);
    t31 = (2048U != 2048U);
    if (t31 == 1)
        goto LAB7;

LAB8:    t0 = xsi_get_transient_memory(2048U);
    memcpy(t0, t6, 2048U);

LAB1:    return t0;
LAB3:    t19 = (t1 + 8976);
    t26 = (t9 + 56U);
    t27 = *((char **)t26);
    t28 = (t23 - 0);
    t8 = (t28 * 1);
    xsi_vhdl_check_range_of_index(0, 63, 1, t23);
    t29 = (32U * t8);
    t30 = (0 + t29);
    t26 = (t27 + t30);
    memcpy(t26, t19, 32U);

LAB4:    if (t23 == t24)
        goto LAB5;

LAB6:    t7 = (t23 + 1);
    t23 = t7;
    goto LAB2;

LAB7:    xsi_size_not_matching(2048U, 2048U, 0);
    goto LAB8;

LAB9:;
}

static void work_a_3428517328_3212880686_p_0(char *t0)
{
    char t13[16];
    char *t1;
    unsigned char t2;
    char *t3;
    char *t4;
    unsigned char t5;
    unsigned char t6;
    char *t7;
    char *t8;
    int t9;
    unsigned int t10;
    unsigned int t11;
    unsigned int t12;
    char *t14;
    char *t15;
    int t16;
    unsigned int t17;
    int t18;
    int t19;
    unsigned int t20;
    unsigned int t21;
    char *t22;
    char *t23;
    char *t24;
    char *t25;

LAB0:    xsi_set_current_line(59, ng0);
    t1 = (t0 + 992U);
    t2 = ieee_p_2592010699_sub_1258338084_503743352(IEEE_P_2592010699, t1, 0U, 0U);
    if (t2 != 0)
        goto LAB2;

LAB4:
LAB3:    t1 = (t0 + 4120);
    *((int *)t1) = 1;

LAB1:    return;
LAB2:    xsi_set_current_line(60, ng0);
    t3 = (t0 + 1352U);
    t4 = *((char **)t3);
    t5 = *((unsigned char *)t4);
    t6 = (t5 == (unsigned char)3);
    if (t6 != 0)
        goto LAB5;

LAB7:
LAB6:    goto LAB3;

LAB5:    xsi_set_current_line(61, ng0);
    t3 = (t0 + 1832U);
    t7 = *((char **)t3);
    t3 = (t0 + 1672U);
    t8 = *((char **)t3);
    t9 = (8 - 1);
    t10 = (7 - t9);
    t11 = (t10 * 1U);
    t12 = (0 + t11);
    t3 = (t8 + t12);
    t14 = (t13 + 0U);
    t15 = (t14 + 0U);
    *((int *)t15) = 7;
    t15 = (t14 + 4U);
    *((int *)t15) = 2;
    t15 = (t14 + 8U);
    *((int *)t15) = -1;
    t16 = (2 - 7);
    t17 = (t16 * -1);
    t17 = (t17 + 1);
    t15 = (t14 + 12U);
    *((unsigned int *)t15) = t17;
    t18 = ieee_p_1242562249_sub_1657552908_1035706684(IEEE_P_1242562249, t3, t13);
    t19 = (t18 - 0);
    t17 = (t19 * 1);
    t20 = (32U * t17);
    t21 = (0U + t20);
    t15 = (t0 + 4216);
    t22 = (t15 + 56U);
    t23 = *((char **)t22);
    t24 = (t23 + 56U);
    t25 = *((char **)t24);
    memcpy(t25, t7, 32U);
    xsi_driver_first_trans_delta(t15, t21, 32U, 0LL);
    goto LAB6;

}

static void work_a_3428517328_3212880686_p_1(char *t0)
{
    char t11[16];
    char *t1;
    char *t2;
    unsigned char t3;
    unsigned char t4;
    char *t5;
    char *t6;
    int t7;
    unsigned int t8;
    unsigned int t9;
    unsigned int t10;
    char *t12;
    char *t13;
    int t14;
    unsigned int t15;
    int t16;
    int t17;
    unsigned int t18;
    unsigned int t19;
    char *t20;
    char *t21;
    char *t22;
    char *t23;
    char *t24;
    char *t25;
    char *t26;
    char *t27;
    char *t28;
    char *t29;
    char *t30;
    char *t31;
    char *t32;

LAB0:    xsi_set_current_line(66, ng0);
    t1 = (t0 + 1192U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t4 = (t3 == (unsigned char)3);
    if (t4 != 0)
        goto LAB3;

LAB4:
LAB5:    t25 = xsi_get_transient_memory(32U);
    memset(t25, 0, 32U);
    t26 = t25;
    memset(t26, (unsigned char)2, 32U);
    t27 = (t0 + 4280);
    t28 = (t27 + 56U);
    t29 = *((char **)t28);
    t30 = (t29 + 56U);
    t31 = *((char **)t30);
    memcpy(t31, t25, 32U);
    xsi_driver_first_trans_fast_port(t27);

LAB2:    t32 = (t0 + 4136);
    *((int *)t32) = 1;

LAB1:    return;
LAB3:    t1 = (t0 + 2152U);
    t5 = *((char **)t1);
    t1 = (t0 + 1512U);
    t6 = *((char **)t1);
    t7 = (8 - 1);
    t8 = (7 - t7);
    t9 = (t8 * 1U);
    t10 = (0 + t9);
    t1 = (t6 + t10);
    t12 = (t11 + 0U);
    t13 = (t12 + 0U);
    *((int *)t13) = 7;
    t13 = (t12 + 4U);
    *((int *)t13) = 2;
    t13 = (t12 + 8U);
    *((int *)t13) = -1;
    t14 = (2 - 7);
    t15 = (t14 * -1);
    t15 = (t15 + 1);
    t13 = (t12 + 12U);
    *((unsigned int *)t13) = t15;
    t16 = ieee_p_1242562249_sub_1657552908_1035706684(IEEE_P_1242562249, t1, t11);
    t17 = (t16 - 0);
    t15 = (t17 * 1);
    xsi_vhdl_check_range_of_index(0, 63, 1, t16);
    t18 = (32U * t15);
    t19 = (0 + t18);
    t13 = (t5 + t19);
    t20 = (t0 + 4280);
    t21 = (t20 + 56U);
    t22 = *((char **)t21);
    t23 = (t22 + 56U);
    t24 = *((char **)t23);
    memcpy(t24, t13, 32U);
    xsi_driver_first_trans_fast_port(t20);
    goto LAB2;

LAB6:    goto LAB2;

}


extern void work_a_3428517328_3212880686_init()
{
	static char *pe[] = {(void *)work_a_3428517328_3212880686_p_0,(void *)work_a_3428517328_3212880686_p_1};
	static char *se[] = {(void *)work_a_3428517328_3212880686_sub_398720504_3057020925};
	xsi_register_didat("work_a_3428517328_3212880686", "isim/CaminoDatos_isim_beh.exe.sim/work/a_3428517328_3212880686.didat");
	xsi_register_executes(pe);
	xsi_register_subprogram_executes(se);
}
