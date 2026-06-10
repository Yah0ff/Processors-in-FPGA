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

char *IEEE_P_1242562249;
char *STD_STANDARD;
char *IEEE_P_2592010699;
char *IEEE_P_3620187407;
char *IEEE_P_3499444699;
char *IEEE_P_0774719531;
char *UNISIM_P_0947159679;


int main(int argc, char **argv)
{
    xsi_init_design(argc, argv);
    xsi_register_info(&xsi_info);

    xsi_register_min_prec_unit(-12);
    ieee_p_2592010699_init();
    ieee_p_1242562249_init();
    unisim_p_0947159679_init();
    ieee_p_3499444699_init();
    ieee_p_3620187407_init();
    ieee_p_0774719531_init();
    work_a_2178422333_3212880686_init();
    work_a_0934441318_3212880686_init();
    work_a_3428517328_3212880686_init();
    work_a_2303728126_3212880686_init();
    work_a_3711601272_3212880686_init();
    work_a_3837245117_3212880686_init();
    work_a_3938698607_3212880686_init();
    work_a_0832606739_3212880686_init();
    work_a_2830650451_3212880686_init();
    work_a_1983273083_3212880686_init();
    work_a_0037077159_3212880686_init();
    work_a_4267007687_3212880686_init();
    work_a_3168556524_3212880686_init();
    work_a_0522702531_3212880686_init();
    work_a_0274918407_3212880686_init();
    work_a_1658150716_3212880686_init();
    work_a_1241823955_3212880686_init();
    work_a_1156359383_0391198516_init();
    work_a_1991350011_3212880686_init();
    work_a_2942971573_3212880686_init();
    work_a_1867640222_3212880686_init();
    work_a_0392295830_3212880686_init();
    work_a_2134987613_3212880686_init();
    work_a_3651607217_3212880686_init();
    work_a_0361700727_3212880686_init();
    work_a_0052992494_3212880686_init();


    xsi_register_tops("work_a_0052992494_3212880686");

    IEEE_P_1242562249 = xsi_get_engine_memory("ieee_p_1242562249");
    STD_STANDARD = xsi_get_engine_memory("std_standard");
    IEEE_P_2592010699 = xsi_get_engine_memory("ieee_p_2592010699");
    xsi_register_ieee_std_logic_1164(IEEE_P_2592010699);
    IEEE_P_3620187407 = xsi_get_engine_memory("ieee_p_3620187407");
    IEEE_P_3499444699 = xsi_get_engine_memory("ieee_p_3499444699");
    IEEE_P_0774719531 = xsi_get_engine_memory("ieee_p_0774719531");
    UNISIM_P_0947159679 = xsi_get_engine_memory("unisim_p_0947159679");

    return xsi_run_simulation(argc, argv);

}
