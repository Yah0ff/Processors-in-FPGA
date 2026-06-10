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
static const char *ng0 = "D:/Documentos/MEOSIA/Segundo/AC/Monociclo/Op1.vhd";
extern char *IEEE_P_2592010699;



static void work_a_3711601272_3212880686_p_0(char *t0)
{
    char t22[16];
    char t24[16];
    char *t1;
    char *t2;
    unsigned char t3;
    unsigned char t4;
    char *t5;
    char *t6;
    char *t7;
    char *t8;
    char *t9;
    char *t10;
    char *t11;
    unsigned int t12;
    int t13;
    unsigned int t14;
    unsigned int t15;
    char *t16;
    int t17;
    unsigned int t18;
    unsigned int t19;
    char *t20;
    char *t21;
    char *t23;
    char *t25;
    char *t26;
    int t27;
    unsigned int t28;
    unsigned char t29;
    char *t30;
    char *t31;
    char *t32;
    char *t33;
    char *t34;
    char *t35;

LAB0:    xsi_set_current_line(14, ng0);
    t1 = (t0 + 1512U);
    t2 = *((char **)t1);
    t3 = *((unsigned char *)t2);
    t4 = (t3 == (unsigned char)2);
    if (t4 != 0)
        goto LAB3;

LAB4:
LAB5:    t10 = xsi_get_transient_memory(27U);
    memset(t10, 0, 27U);
    t11 = t10;
    if (-1 == 1)
        goto LAB7;

LAB8:    t12 = 5;

LAB9:    t13 = (t12 - 5);
    t14 = (t13 * 1);
    t15 = (1U * t14);
    t16 = (t11 + t15);
    t17 = (5 - 31);
    t18 = (t17 * -1);
    t18 = (t18 + 1);
    t19 = (1U * t18);
    memset(t16, (unsigned char)2, t19);
    t20 = (t0 + 1192U);
    t21 = *((char **)t20);
    t23 = ((IEEE_P_2592010699) + 4024);
    t25 = (t24 + 0U);
    t26 = (t25 + 0U);
    *((int *)t26) = 5;
    t26 = (t25 + 4U);
    *((int *)t26) = 31;
    t26 = (t25 + 8U);
    *((int *)t26) = 1;
    t27 = (31 - 5);
    t28 = (t27 * 1);
    t28 = (t28 + 1);
    t26 = (t25 + 12U);
    *((unsigned int *)t26) = t28;
    t26 = (t0 + 4724U);
    t20 = xsi_base_array_concat(t20, t22, t23, (char)97, t10, t24, (char)97, t21, t26, (char)101);
    t28 = (27U + 5U);
    t29 = (32U != t28);
    if (t29 == 1)
        goto LAB10;

LAB11:    t30 = (t0 + 3072);
    t31 = (t30 + 56U);
    t32 = *((char **)t31);
    t33 = (t32 + 56U);
    t34 = *((char **)t33);
    memcpy(t34, t20, 32U);
    xsi_driver_first_trans_fast_port(t30);

LAB2:    t35 = (t0 + 2992);
    *((int *)t35) = 1;

LAB1:    return;
LAB3:    t1 = (t0 + 1032U);
    t5 = *((char **)t1);
    t1 = (t0 + 3072);
    t6 = (t1 + 56U);
    t7 = *((char **)t6);
    t8 = (t7 + 56U);
    t9 = *((char **)t8);
    memcpy(t9, t5, 32U);
    xsi_driver_first_trans_fast_port(t1);
    goto LAB2;

LAB6:    goto LAB2;

LAB7:    t12 = 31;
    goto LAB9;

LAB10:    xsi_size_not_matching(32U, t28, 0);
    goto LAB11;

}


extern void work_a_3711601272_3212880686_init()
{
	static char *pe[] = {(void *)work_a_3711601272_3212880686_p_0};
	xsi_register_didat("work_a_3711601272_3212880686", "isim/CaminoDatos_isim_beh.exe.sim/work/a_3711601272_3212880686.didat");
	xsi_register_executes(pe);
}
