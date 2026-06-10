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

#include "xsi.h"

struct XSI_INFO xsi_info;

char *IEEE_P_2592010699;
char *STD_STANDARD;
char *IEEE_P_3499444699;
char *IEEE_P_1242562249;
char *IEEE_P_3620187407;
char *IEEE_P_0774719531;


int main(int argc, char **argv)
{
    xsi_init_design(argc, argv);
    xsi_register_info(&xsi_info);

    xsi_register_min_prec_unit(-12);
    unisims_ver_m_00000000002123152668_0970595058_init();
    work_m_00000000002233440356_2777184432_init();
    work_m_00000000000611895078_1507288327_init();
    unisims_ver_m_00000000000236260522_2449448540_init();
    work_m_00000000001949408865_0654702122_init();
    work_m_00000000000674445089_0181637905_init();
    work_m_00000000003783572875_4099933181_init();
    work_m_00000000004134447467_2073120511_init();
    ieee_p_2592010699_init();
    ieee_p_3499444699_init();
    ieee_p_3620187407_init();
    work_a_2275041836_3212880686_init();
    work_a_0361700727_3212880686_init();
    work_a_0738337202_3212880686_init();
    work_a_3617257063_3212880686_init();
    work_a_3651607217_3212880686_init();
    ieee_p_1242562249_init();
    work_a_0832606739_3212880686_init();
    work_a_1818675528_3212880686_init();
    work_a_2007347262_3212880686_init();
    work_a_1275866601_3212880686_init();
    work_a_0380725995_3212880686_init();
    work_a_1991350011_3212880686_init();
    work_a_2384197092_3212880686_init();
    work_a_1659243674_3212880686_init();
    work_a_0392295830_3212880686_init();
    work_a_1241823955_3212880686_init();
    ieee_p_0774719531_init();
    work_a_1156359383_0391198516_init();
    work_a_0797546938_3037723417_init();
    work_a_2544104632_3212880686_init();
    work_a_2539928675_3212880686_init();
    work_a_3643668119_3212880686_init();
    work_a_0994609314_3212880686_init();
    work_a_4051562037_3212880686_init();
    work_a_1758868575_3212880686_init();
    work_a_3661981501_3212880686_init();
    work_a_2938765713_3212880686_init();
    work_a_1290070239_3212880686_init();
    work_a_1441605478_3212880686_init();
    work_a_1459899881_3212880686_init();
    work_a_1867640222_3212880686_init();


    xsi_register_tops("work_m_00000000003783572875_4099933181");
    xsi_register_tops("work_m_00000000004134447467_2073120511");

    IEEE_P_2592010699 = xsi_get_engine_memory("ieee_p_2592010699");
    xsi_register_ieee_std_logic_1164(IEEE_P_2592010699);
    STD_STANDARD = xsi_get_engine_memory("std_standard");
    IEEE_P_3499444699 = xsi_get_engine_memory("ieee_p_3499444699");
    IEEE_P_1242562249 = xsi_get_engine_memory("ieee_p_1242562249");
    IEEE_P_3620187407 = xsi_get_engine_memory("ieee_p_3620187407");
    IEEE_P_0774719531 = xsi_get_engine_memory("ieee_p_0774719531");

    return xsi_run_simulation(argc, argv);

}
