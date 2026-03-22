--Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
--Date        : Thu Mar 10 21:49:32 2022
--Host        : DEDIPPCX13 running 64-bit major release  (build 9200)
--Command     : generate_target design_1_wrapper.bd
--Design      : design_1_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_wrapper is
  port (
    m00_axi_aclk_1 : in STD_LOGIC;
    m00_axi_aresetn_0 : in STD_LOGIC;
    m00_axi_init_axi_txn_0 : in STD_LOGIC;
    m00_axi_init_axi_txn_1 : in STD_LOGIC;
    m00_axi_init_axi_txn_2 : in STD_LOGIC;
    m00_axi_init_axi_txn_3 : in STD_LOGIC;
    m00_axi_init_axi_txn_4 : in STD_LOGIC;
    m00_axi_init_axi_txn_5 : in STD_LOGIC;
    m00_axi_init_axi_txn_6 : in STD_LOGIC;
    m00_axi_init_axi_txn_7 : in STD_LOGIC
  );
end design_1_wrapper;

architecture STRUCTURE of design_1_wrapper is
  component design_1 is
  port (
    m00_axi_init_axi_txn_0 : in STD_LOGIC;
    m00_axi_init_axi_txn_1 : in STD_LOGIC;
    m00_axi_init_axi_txn_2 : in STD_LOGIC;
    m00_axi_init_axi_txn_3 : in STD_LOGIC;
    m00_axi_init_axi_txn_4 : in STD_LOGIC;
    m00_axi_init_axi_txn_5 : in STD_LOGIC;
    m00_axi_init_axi_txn_6 : in STD_LOGIC;
    m00_axi_init_axi_txn_7 : in STD_LOGIC;
    m00_axi_aclk_1 : in STD_LOGIC;
    m00_axi_aresetn_0 : in STD_LOGIC
  );
  end component design_1;
begin
design_1_i: component design_1
     port map (
      m00_axi_aclk_1 => m00_axi_aclk_1,
      m00_axi_aresetn_0 => m00_axi_aresetn_0,
      m00_axi_init_axi_txn_0 => m00_axi_init_axi_txn_0,
      m00_axi_init_axi_txn_1 => m00_axi_init_axi_txn_1,
      m00_axi_init_axi_txn_2 => m00_axi_init_axi_txn_2,
      m00_axi_init_axi_txn_3 => m00_axi_init_axi_txn_3,
      m00_axi_init_axi_txn_4 => m00_axi_init_axi_txn_4,
      m00_axi_init_axi_txn_5 => m00_axi_init_axi_txn_5,
      m00_axi_init_axi_txn_6 => m00_axi_init_axi_txn_6,
      m00_axi_init_axi_txn_7 => m00_axi_init_axi_txn_7
    );
end STRUCTURE;
