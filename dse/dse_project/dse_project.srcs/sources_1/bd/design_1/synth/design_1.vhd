--Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
--Date        : Sat Mar  7 14:19:12 2026
--Host        : DESKTOP-EU76RSN running 64-bit major release  (build 9200)
--Command     : generate_target design_1.bd
--Design      : design_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m00_couplers_imp_2957UQ is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_arid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_arready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_arvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_awid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_awready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_awvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_bid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    M_AXI_bready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    M_AXI_rlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_rready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_wready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    S_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    S_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end m00_couplers_imp_2957UQ;

architecture STRUCTURE of m00_couplers_imp_2957UQ is
  signal m00_couplers_to_m00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_m00_couplers_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_m00_couplers_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_m00_couplers_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m00_couplers_to_m00_couplers_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m00_couplers_to_m00_couplers_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_m00_couplers_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_m00_couplers_ARREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_m00_couplers_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_m00_couplers_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_m00_couplers_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_m00_couplers_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m00_couplers_to_m00_couplers_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m00_couplers_to_m00_couplers_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_m00_couplers_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_m00_couplers_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_m00_couplers_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal m00_couplers_to_m00_couplers_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_m00_couplers_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_m00_couplers_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal m00_couplers_to_m00_couplers_RLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_m00_couplers_RVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_m00_couplers_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_m00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_m00_couplers_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
begin
  M_AXI_araddr(31 downto 0) <= m00_couplers_to_m00_couplers_ARADDR(31 downto 0);
  M_AXI_arburst(1 downto 0) <= m00_couplers_to_m00_couplers_ARBURST(1 downto 0);
  M_AXI_arcache(3 downto 0) <= m00_couplers_to_m00_couplers_ARCACHE(3 downto 0);
  M_AXI_arid(11 downto 0) <= m00_couplers_to_m00_couplers_ARID(11 downto 0);
  M_AXI_arlen(7 downto 0) <= m00_couplers_to_m00_couplers_ARLEN(7 downto 0);
  M_AXI_arlock(0) <= m00_couplers_to_m00_couplers_ARLOCK(0);
  M_AXI_arprot(2 downto 0) <= m00_couplers_to_m00_couplers_ARPROT(2 downto 0);
  M_AXI_arqos(3 downto 0) <= m00_couplers_to_m00_couplers_ARQOS(3 downto 0);
  M_AXI_arsize(2 downto 0) <= m00_couplers_to_m00_couplers_ARSIZE(2 downto 0);
  M_AXI_arvalid(0) <= m00_couplers_to_m00_couplers_ARVALID(0);
  M_AXI_awaddr(31 downto 0) <= m00_couplers_to_m00_couplers_AWADDR(31 downto 0);
  M_AXI_awburst(1 downto 0) <= m00_couplers_to_m00_couplers_AWBURST(1 downto 0);
  M_AXI_awcache(3 downto 0) <= m00_couplers_to_m00_couplers_AWCACHE(3 downto 0);
  M_AXI_awid(11 downto 0) <= m00_couplers_to_m00_couplers_AWID(11 downto 0);
  M_AXI_awlen(7 downto 0) <= m00_couplers_to_m00_couplers_AWLEN(7 downto 0);
  M_AXI_awlock(0) <= m00_couplers_to_m00_couplers_AWLOCK(0);
  M_AXI_awprot(2 downto 0) <= m00_couplers_to_m00_couplers_AWPROT(2 downto 0);
  M_AXI_awqos(3 downto 0) <= m00_couplers_to_m00_couplers_AWQOS(3 downto 0);
  M_AXI_awsize(2 downto 0) <= m00_couplers_to_m00_couplers_AWSIZE(2 downto 0);
  M_AXI_awvalid(0) <= m00_couplers_to_m00_couplers_AWVALID(0);
  M_AXI_bready(0) <= m00_couplers_to_m00_couplers_BREADY(0);
  M_AXI_rready(0) <= m00_couplers_to_m00_couplers_RREADY(0);
  M_AXI_wdata(31 downto 0) <= m00_couplers_to_m00_couplers_WDATA(31 downto 0);
  M_AXI_wlast(0) <= m00_couplers_to_m00_couplers_WLAST(0);
  M_AXI_wstrb(3 downto 0) <= m00_couplers_to_m00_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid(0) <= m00_couplers_to_m00_couplers_WVALID(0);
  S_AXI_arready(0) <= m00_couplers_to_m00_couplers_ARREADY(0);
  S_AXI_awready(0) <= m00_couplers_to_m00_couplers_AWREADY(0);
  S_AXI_bid(14 downto 0) <= m00_couplers_to_m00_couplers_BID(14 downto 0);
  S_AXI_bresp(1 downto 0) <= m00_couplers_to_m00_couplers_BRESP(1 downto 0);
  S_AXI_bvalid(0) <= m00_couplers_to_m00_couplers_BVALID(0);
  S_AXI_rdata(31 downto 0) <= m00_couplers_to_m00_couplers_RDATA(31 downto 0);
  S_AXI_rid(14 downto 0) <= m00_couplers_to_m00_couplers_RID(14 downto 0);
  S_AXI_rlast(0) <= m00_couplers_to_m00_couplers_RLAST(0);
  S_AXI_rresp(1 downto 0) <= m00_couplers_to_m00_couplers_RRESP(1 downto 0);
  S_AXI_rvalid(0) <= m00_couplers_to_m00_couplers_RVALID(0);
  S_AXI_wready(0) <= m00_couplers_to_m00_couplers_WREADY(0);
  m00_couplers_to_m00_couplers_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m00_couplers_to_m00_couplers_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m00_couplers_to_m00_couplers_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m00_couplers_to_m00_couplers_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m00_couplers_to_m00_couplers_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m00_couplers_to_m00_couplers_ARLOCK(0) <= S_AXI_arlock(0);
  m00_couplers_to_m00_couplers_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m00_couplers_to_m00_couplers_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m00_couplers_to_m00_couplers_ARREADY(0) <= M_AXI_arready(0);
  m00_couplers_to_m00_couplers_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m00_couplers_to_m00_couplers_ARVALID(0) <= S_AXI_arvalid(0);
  m00_couplers_to_m00_couplers_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m00_couplers_to_m00_couplers_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m00_couplers_to_m00_couplers_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m00_couplers_to_m00_couplers_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m00_couplers_to_m00_couplers_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m00_couplers_to_m00_couplers_AWLOCK(0) <= S_AXI_awlock(0);
  m00_couplers_to_m00_couplers_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m00_couplers_to_m00_couplers_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m00_couplers_to_m00_couplers_AWREADY(0) <= M_AXI_awready(0);
  m00_couplers_to_m00_couplers_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m00_couplers_to_m00_couplers_AWVALID(0) <= S_AXI_awvalid(0);
  m00_couplers_to_m00_couplers_BID(14 downto 0) <= M_AXI_bid(14 downto 0);
  m00_couplers_to_m00_couplers_BREADY(0) <= S_AXI_bready(0);
  m00_couplers_to_m00_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  m00_couplers_to_m00_couplers_BVALID(0) <= M_AXI_bvalid(0);
  m00_couplers_to_m00_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  m00_couplers_to_m00_couplers_RID(14 downto 0) <= M_AXI_rid(14 downto 0);
  m00_couplers_to_m00_couplers_RLAST(0) <= M_AXI_rlast(0);
  m00_couplers_to_m00_couplers_RREADY(0) <= S_AXI_rready(0);
  m00_couplers_to_m00_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  m00_couplers_to_m00_couplers_RVALID(0) <= M_AXI_rvalid(0);
  m00_couplers_to_m00_couplers_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m00_couplers_to_m00_couplers_WLAST(0) <= S_AXI_wlast(0);
  m00_couplers_to_m00_couplers_WREADY(0) <= M_AXI_wready(0);
  m00_couplers_to_m00_couplers_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m00_couplers_to_m00_couplers_WVALID(0) <= S_AXI_wvalid(0);
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m01_couplers_imp_1S6EJ8J is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m01_couplers_imp_1S6EJ8J;

architecture STRUCTURE of m01_couplers_imp_1S6EJ8J is
  component design_1_auto_pc_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_0;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m01_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m01_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m01_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m01_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m01_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m01_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m01_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m01_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m01_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m01_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m01_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m01_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m01_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m01_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m01_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m01_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m01_couplers_WVALID : STD_LOGIC;
  signal m01_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m01_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m01_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m01_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m01_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m01_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m01_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m01_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m01_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m01_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m01_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m01_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m01_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m01_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m01_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m01_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m01_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m01_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m01_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m01_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m01_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m01_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m01_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m01_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m01_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m01_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m01_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m01_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m01_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m01_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m01_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m01_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m01_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m01_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m01_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m01_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m01_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m01_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m01_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m01_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m01_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m01_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m01_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m01_couplers_to_auto_pc_WREADY;
  auto_pc_to_m01_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m01_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m01_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m01_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m01_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m01_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m01_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m01_couplers_WREADY <= M_AXI_wready;
  m01_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m01_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m01_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m01_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m01_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m01_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m01_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m01_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m01_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m01_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m01_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m01_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m01_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m01_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m01_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m01_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m01_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m01_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m01_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m01_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m01_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m01_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m01_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m01_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m01_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m01_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m01_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m01_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_0
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m01_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m01_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m01_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m01_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m01_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m01_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m01_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m01_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m01_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m01_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m01_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m01_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m01_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m01_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m01_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m01_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m01_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m01_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m01_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m01_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m01_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m01_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m01_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m01_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m01_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m01_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m01_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m01_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m01_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m01_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m01_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m01_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m01_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m01_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m01_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m01_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m01_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m01_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m01_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m01_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m01_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m01_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m01_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m01_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m01_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m01_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m01_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m01_couplers_to_auto_pc_RLAST,
      s_axi_rready => m01_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m01_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m01_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m01_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m01_couplers_to_auto_pc_WLAST,
      s_axi_wready => m01_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m01_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m01_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m02_couplers_imp_3TSXVL is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m02_couplers_imp_3TSXVL;

architecture STRUCTURE of m02_couplers_imp_3TSXVL is
  component design_1_auto_pc_1 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_1;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m02_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m02_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m02_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m02_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m02_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m02_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m02_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m02_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m02_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m02_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m02_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m02_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m02_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m02_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m02_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m02_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m02_couplers_WVALID : STD_LOGIC;
  signal m02_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m02_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m02_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m02_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m02_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m02_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m02_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m02_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m02_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m02_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m02_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m02_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m02_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m02_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m02_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m02_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m02_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m02_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m02_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m02_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m02_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m02_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m02_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m02_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m02_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m02_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m02_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m02_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m02_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m02_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m02_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m02_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m02_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m02_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m02_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m02_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m02_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m02_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m02_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m02_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m02_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m02_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m02_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m02_couplers_to_auto_pc_WREADY;
  auto_pc_to_m02_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m02_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m02_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m02_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m02_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m02_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m02_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m02_couplers_WREADY <= M_AXI_wready;
  m02_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m02_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m02_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m02_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m02_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m02_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m02_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m02_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m02_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m02_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m02_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m02_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m02_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m02_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m02_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m02_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m02_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m02_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m02_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m02_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m02_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m02_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m02_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m02_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m02_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m02_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m02_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m02_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_1
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m02_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m02_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m02_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m02_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m02_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m02_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m02_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m02_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m02_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m02_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m02_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m02_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m02_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m02_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m02_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m02_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m02_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m02_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m02_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m02_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m02_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m02_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m02_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m02_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m02_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m02_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m02_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m02_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m02_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m02_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m02_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m02_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m02_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m02_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m02_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m02_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m02_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m02_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m02_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m02_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m02_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m02_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m02_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m02_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m02_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m02_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m02_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m02_couplers_to_auto_pc_RLAST,
      s_axi_rready => m02_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m02_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m02_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m02_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m02_couplers_to_auto_pc_WLAST,
      s_axi_wready => m02_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m02_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m02_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m03_couplers_imp_1QVFSKG is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m03_couplers_imp_1QVFSKG;

architecture STRUCTURE of m03_couplers_imp_1QVFSKG is
  component design_1_auto_pc_2 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_2;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m03_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m03_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m03_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m03_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m03_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m03_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m03_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m03_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m03_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m03_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m03_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m03_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m03_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m03_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m03_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m03_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m03_couplers_WVALID : STD_LOGIC;
  signal m03_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m03_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m03_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m03_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m03_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m03_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m03_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m03_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m03_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m03_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m03_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m03_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m03_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m03_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m03_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m03_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m03_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m03_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m03_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m03_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m03_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m03_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m03_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m03_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m03_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m03_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m03_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m03_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m03_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m03_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m03_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m03_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m03_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m03_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m03_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m03_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m03_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m03_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m03_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m03_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m03_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m03_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m03_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m03_couplers_to_auto_pc_WREADY;
  auto_pc_to_m03_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m03_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m03_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m03_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m03_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m03_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m03_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m03_couplers_WREADY <= M_AXI_wready;
  m03_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m03_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m03_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m03_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m03_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m03_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m03_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m03_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m03_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m03_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m03_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m03_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m03_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m03_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m03_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m03_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m03_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m03_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m03_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m03_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m03_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m03_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m03_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m03_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m03_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m03_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m03_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m03_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_2
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m03_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m03_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m03_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m03_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m03_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m03_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m03_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m03_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m03_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m03_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m03_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m03_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m03_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m03_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m03_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m03_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m03_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m03_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m03_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m03_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m03_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m03_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m03_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m03_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m03_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m03_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m03_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m03_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m03_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m03_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m03_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m03_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m03_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m03_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m03_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m03_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m03_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m03_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m03_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m03_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m03_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m03_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m03_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m03_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m03_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m03_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m03_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m03_couplers_to_auto_pc_RLAST,
      s_axi_rready => m03_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m03_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m03_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m03_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m03_couplers_to_auto_pc_WLAST,
      s_axi_wready => m03_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m03_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m03_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m04_couplers_imp_114J5W is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m04_couplers_imp_114J5W;

architecture STRUCTURE of m04_couplers_imp_114J5W is
  component design_1_auto_pc_3 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_3;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m04_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m04_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m04_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m04_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m04_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m04_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m04_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m04_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m04_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m04_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m04_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m04_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m04_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m04_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m04_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m04_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m04_couplers_WVALID : STD_LOGIC;
  signal m04_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m04_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m04_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m04_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m04_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m04_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m04_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m04_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m04_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m04_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m04_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m04_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m04_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m04_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m04_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m04_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m04_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m04_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m04_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m04_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m04_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m04_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m04_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m04_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m04_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m04_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m04_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m04_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m04_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m04_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m04_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m04_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m04_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m04_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m04_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m04_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m04_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m04_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m04_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m04_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m04_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m04_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m04_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m04_couplers_to_auto_pc_WREADY;
  auto_pc_to_m04_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m04_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m04_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m04_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m04_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m04_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m04_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m04_couplers_WREADY <= M_AXI_wready;
  m04_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m04_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m04_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m04_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m04_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m04_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m04_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m04_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m04_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m04_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m04_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m04_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m04_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m04_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m04_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m04_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m04_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m04_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m04_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m04_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m04_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m04_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m04_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m04_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m04_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m04_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m04_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m04_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_3
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m04_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m04_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m04_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m04_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m04_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m04_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m04_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m04_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m04_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m04_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m04_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m04_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m04_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m04_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m04_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m04_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m04_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m04_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m04_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m04_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m04_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m04_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m04_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m04_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m04_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m04_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m04_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m04_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m04_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m04_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m04_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m04_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m04_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m04_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m04_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m04_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m04_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m04_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m04_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m04_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m04_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m04_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m04_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m04_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m04_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m04_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m04_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m04_couplers_to_auto_pc_RLAST,
      s_axi_rready => m04_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m04_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m04_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m04_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m04_couplers_to_auto_pc_WLAST,
      s_axi_wready => m04_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m04_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m04_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m05_couplers_imp_1TQAY91 is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m05_couplers_imp_1TQAY91;

architecture STRUCTURE of m05_couplers_imp_1TQAY91 is
  component design_1_auto_pc_4 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_4;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m05_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m05_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m05_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m05_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m05_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m05_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m05_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m05_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m05_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m05_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m05_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m05_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m05_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m05_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m05_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m05_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m05_couplers_WVALID : STD_LOGIC;
  signal m05_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m05_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m05_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m05_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m05_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m05_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m05_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m05_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m05_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m05_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m05_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m05_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m05_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m05_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m05_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m05_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m05_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m05_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m05_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m05_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m05_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m05_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m05_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m05_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m05_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m05_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m05_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m05_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m05_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m05_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m05_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m05_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m05_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m05_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m05_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m05_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m05_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m05_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m05_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m05_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m05_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m05_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m05_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m05_couplers_to_auto_pc_WREADY;
  auto_pc_to_m05_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m05_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m05_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m05_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m05_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m05_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m05_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m05_couplers_WREADY <= M_AXI_wready;
  m05_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m05_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m05_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m05_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m05_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m05_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m05_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m05_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m05_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m05_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m05_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m05_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m05_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m05_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m05_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m05_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m05_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m05_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m05_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m05_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m05_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m05_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m05_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m05_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m05_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m05_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m05_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m05_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_4
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m05_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m05_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m05_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m05_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m05_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m05_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m05_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m05_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m05_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m05_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m05_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m05_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m05_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m05_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m05_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m05_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m05_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m05_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m05_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m05_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m05_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m05_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m05_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m05_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m05_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m05_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m05_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m05_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m05_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m05_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m05_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m05_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m05_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m05_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m05_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m05_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m05_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m05_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m05_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m05_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m05_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m05_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m05_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m05_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m05_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m05_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m05_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m05_couplers_to_auto_pc_RLAST,
      s_axi_rready => m05_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m05_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m05_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m05_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m05_couplers_to_auto_pc_WLAST,
      s_axi_wready => m05_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m05_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m05_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity m06_couplers_imp_1RSQKN is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end m06_couplers_imp_1RSQKN;

architecture STRUCTURE of m06_couplers_imp_1RSQKN is
  component design_1_auto_pc_5 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_5;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_m06_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m06_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_m06_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_m06_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m06_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_m06_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_m06_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_m06_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m06_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_m06_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m06_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_m06_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_m06_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_m06_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_m06_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_m06_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_m06_couplers_WVALID : STD_LOGIC;
  signal m06_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m06_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m06_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m06_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m06_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal m06_couplers_to_auto_pc_ARREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m06_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal m06_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m06_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m06_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m06_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m06_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal m06_couplers_to_auto_pc_AWREGION : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m06_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal m06_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m06_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal m06_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal m06_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m06_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal m06_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal m06_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal m06_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal m06_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal m06_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_auto_pc_m_axi_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_m06_couplers_ARADDR(31 downto 0);
  M_AXI_arvalid <= auto_pc_to_m06_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_m06_couplers_AWADDR(31 downto 0);
  M_AXI_awvalid <= auto_pc_to_m06_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_m06_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_m06_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_m06_couplers_WDATA(31 downto 0);
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_m06_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_m06_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= m06_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= m06_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= m06_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= m06_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= m06_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= m06_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= m06_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= m06_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= m06_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= m06_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= m06_couplers_to_auto_pc_WREADY;
  auto_pc_to_m06_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_m06_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_m06_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_m06_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_m06_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_m06_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_m06_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_m06_couplers_WREADY <= M_AXI_wready;
  m06_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  m06_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  m06_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  m06_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  m06_couplers_to_auto_pc_ARLEN(7 downto 0) <= S_AXI_arlen(7 downto 0);
  m06_couplers_to_auto_pc_ARLOCK(0) <= S_AXI_arlock(0);
  m06_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  m06_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  m06_couplers_to_auto_pc_ARREGION(3 downto 0) <= S_AXI_arregion(3 downto 0);
  m06_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  m06_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  m06_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  m06_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  m06_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  m06_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  m06_couplers_to_auto_pc_AWLEN(7 downto 0) <= S_AXI_awlen(7 downto 0);
  m06_couplers_to_auto_pc_AWLOCK(0) <= S_AXI_awlock(0);
  m06_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  m06_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  m06_couplers_to_auto_pc_AWREGION(3 downto 0) <= S_AXI_awregion(3 downto 0);
  m06_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  m06_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  m06_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  m06_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  m06_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  m06_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  m06_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  m06_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_5
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_m06_couplers_ARADDR(31 downto 0),
      m_axi_arprot(2 downto 0) => NLW_auto_pc_m_axi_arprot_UNCONNECTED(2 downto 0),
      m_axi_arready => auto_pc_to_m06_couplers_ARREADY,
      m_axi_arvalid => auto_pc_to_m06_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_m06_couplers_AWADDR(31 downto 0),
      m_axi_awprot(2 downto 0) => NLW_auto_pc_m_axi_awprot_UNCONNECTED(2 downto 0),
      m_axi_awready => auto_pc_to_m06_couplers_AWREADY,
      m_axi_awvalid => auto_pc_to_m06_couplers_AWVALID,
      m_axi_bready => auto_pc_to_m06_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_m06_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_m06_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_m06_couplers_RDATA(31 downto 0),
      m_axi_rready => auto_pc_to_m06_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_m06_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_m06_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_m06_couplers_WDATA(31 downto 0),
      m_axi_wready => auto_pc_to_m06_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_m06_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_m06_couplers_WVALID,
      s_axi_araddr(31 downto 0) => m06_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => m06_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => m06_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => m06_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => m06_couplers_to_auto_pc_ARLEN(7 downto 0),
      s_axi_arlock(0) => m06_couplers_to_auto_pc_ARLOCK(0),
      s_axi_arprot(2 downto 0) => m06_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => m06_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => m06_couplers_to_auto_pc_ARREADY,
      s_axi_arregion(3 downto 0) => m06_couplers_to_auto_pc_ARREGION(3 downto 0),
      s_axi_arsize(2 downto 0) => m06_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => m06_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => m06_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => m06_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => m06_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => m06_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => m06_couplers_to_auto_pc_AWLEN(7 downto 0),
      s_axi_awlock(0) => m06_couplers_to_auto_pc_AWLOCK(0),
      s_axi_awprot(2 downto 0) => m06_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => m06_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => m06_couplers_to_auto_pc_AWREADY,
      s_axi_awregion(3 downto 0) => m06_couplers_to_auto_pc_AWREGION(3 downto 0),
      s_axi_awsize(2 downto 0) => m06_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => m06_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => m06_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => m06_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => m06_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => m06_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => m06_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => m06_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => m06_couplers_to_auto_pc_RLAST,
      s_axi_rready => m06_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => m06_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => m06_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => m06_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wlast => m06_couplers_to_auto_pc_WLAST,
      s_axi_wready => m06_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => m06_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => m06_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity s00_couplers_imp_1UWKW8W is
  port (
    M_ACLK : in STD_LOGIC;
    M_ARESETN : in STD_LOGIC;
    M_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_arid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_arready : in STD_LOGIC;
    M_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_arvalid : out STD_LOGIC;
    M_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_awid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_awready : in STD_LOGIC;
    M_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_awvalid : out STD_LOGIC;
    M_AXI_bid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_bready : out STD_LOGIC;
    M_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_bvalid : in STD_LOGIC;
    M_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_rid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_rlast : in STD_LOGIC;
    M_AXI_rready : out STD_LOGIC;
    M_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_rvalid : in STD_LOGIC;
    M_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_wlast : out STD_LOGIC;
    M_AXI_wready : in STD_LOGIC;
    M_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_wvalid : out STD_LOGIC;
    S_ACLK : in STD_LOGIC;
    S_ARESETN : in STD_LOGIC;
    S_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_arlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_arready : out STD_LOGIC;
    S_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_arvalid : in STD_LOGIC;
    S_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_awlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_awready : out STD_LOGIC;
    S_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S_AXI_awvalid : in STD_LOGIC;
    S_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_bready : in STD_LOGIC;
    S_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_bvalid : out STD_LOGIC;
    S_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_rlast : out STD_LOGIC;
    S_AXI_rready : in STD_LOGIC;
    S_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXI_rvalid : out STD_LOGIC;
    S_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S_AXI_wid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S_AXI_wlast : in STD_LOGIC;
    S_AXI_wready : out STD_LOGIC;
    S_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S_AXI_wvalid : in STD_LOGIC
  );
end s00_couplers_imp_1UWKW8W;

architecture STRUCTURE of s00_couplers_imp_1UWKW8W is
  component design_1_auto_pc_6 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axi_awid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wlast : out STD_LOGIC;
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    m_axi_arid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_arvalid : out STD_LOGIC;
    m_axi_arready : in STD_LOGIC;
    m_axi_rid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_rlast : in STD_LOGIC;
    m_axi_rvalid : in STD_LOGIC;
    m_axi_rready : out STD_LOGIC
  );
  end component design_1_auto_pc_6;
  signal S_ACLK_1 : STD_LOGIC;
  signal S_ARESETN_1 : STD_LOGIC;
  signal auto_pc_to_s00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal auto_pc_to_s00_couplers_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_pc_to_s00_couplers_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_pc_to_s00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_pc_to_s00_couplers_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_ARREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_pc_to_s00_couplers_ARVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal auto_pc_to_s00_couplers_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal auto_pc_to_s00_couplers_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal auto_pc_to_s00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_pc_to_s00_couplers_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_AWREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal auto_pc_to_s00_couplers_AWVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal auto_pc_to_s00_couplers_BREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_BVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal auto_pc_to_s00_couplers_RLAST : STD_LOGIC;
  signal auto_pc_to_s00_couplers_RREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal auto_pc_to_s00_couplers_RVALID : STD_LOGIC;
  signal auto_pc_to_s00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal auto_pc_to_s00_couplers_WLAST : STD_LOGIC;
  signal auto_pc_to_s00_couplers_WREADY : STD_LOGIC;
  signal auto_pc_to_s00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal auto_pc_to_s00_couplers_WVALID : STD_LOGIC;
  signal s00_couplers_to_auto_pc_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_auto_pc_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_auto_pc_ARLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_auto_pc_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_ARREADY : STD_LOGIC;
  signal s00_couplers_to_auto_pc_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_auto_pc_ARVALID : STD_LOGIC;
  signal s00_couplers_to_auto_pc_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_auto_pc_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_auto_pc_AWLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_auto_pc_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_AWREADY : STD_LOGIC;
  signal s00_couplers_to_auto_pc_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_auto_pc_AWVALID : STD_LOGIC;
  signal s00_couplers_to_auto_pc_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_auto_pc_BREADY : STD_LOGIC;
  signal s00_couplers_to_auto_pc_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_BVALID : STD_LOGIC;
  signal s00_couplers_to_auto_pc_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_auto_pc_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_auto_pc_RLAST : STD_LOGIC;
  signal s00_couplers_to_auto_pc_RREADY : STD_LOGIC;
  signal s00_couplers_to_auto_pc_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_auto_pc_RVALID : STD_LOGIC;
  signal s00_couplers_to_auto_pc_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_auto_pc_WID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_auto_pc_WLAST : STD_LOGIC;
  signal s00_couplers_to_auto_pc_WREADY : STD_LOGIC;
  signal s00_couplers_to_auto_pc_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_auto_pc_WVALID : STD_LOGIC;
  signal NLW_auto_pc_m_axi_arregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_auto_pc_m_axi_awregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  M_AXI_araddr(31 downto 0) <= auto_pc_to_s00_couplers_ARADDR(31 downto 0);
  M_AXI_arburst(1 downto 0) <= auto_pc_to_s00_couplers_ARBURST(1 downto 0);
  M_AXI_arcache(3 downto 0) <= auto_pc_to_s00_couplers_ARCACHE(3 downto 0);
  M_AXI_arid(11 downto 0) <= auto_pc_to_s00_couplers_ARID(11 downto 0);
  M_AXI_arlen(7 downto 0) <= auto_pc_to_s00_couplers_ARLEN(7 downto 0);
  M_AXI_arlock(0) <= auto_pc_to_s00_couplers_ARLOCK(0);
  M_AXI_arprot(2 downto 0) <= auto_pc_to_s00_couplers_ARPROT(2 downto 0);
  M_AXI_arqos(3 downto 0) <= auto_pc_to_s00_couplers_ARQOS(3 downto 0);
  M_AXI_arsize(2 downto 0) <= auto_pc_to_s00_couplers_ARSIZE(2 downto 0);
  M_AXI_arvalid <= auto_pc_to_s00_couplers_ARVALID;
  M_AXI_awaddr(31 downto 0) <= auto_pc_to_s00_couplers_AWADDR(31 downto 0);
  M_AXI_awburst(1 downto 0) <= auto_pc_to_s00_couplers_AWBURST(1 downto 0);
  M_AXI_awcache(3 downto 0) <= auto_pc_to_s00_couplers_AWCACHE(3 downto 0);
  M_AXI_awid(11 downto 0) <= auto_pc_to_s00_couplers_AWID(11 downto 0);
  M_AXI_awlen(7 downto 0) <= auto_pc_to_s00_couplers_AWLEN(7 downto 0);
  M_AXI_awlock(0) <= auto_pc_to_s00_couplers_AWLOCK(0);
  M_AXI_awprot(2 downto 0) <= auto_pc_to_s00_couplers_AWPROT(2 downto 0);
  M_AXI_awqos(3 downto 0) <= auto_pc_to_s00_couplers_AWQOS(3 downto 0);
  M_AXI_awsize(2 downto 0) <= auto_pc_to_s00_couplers_AWSIZE(2 downto 0);
  M_AXI_awvalid <= auto_pc_to_s00_couplers_AWVALID;
  M_AXI_bready <= auto_pc_to_s00_couplers_BREADY;
  M_AXI_rready <= auto_pc_to_s00_couplers_RREADY;
  M_AXI_wdata(31 downto 0) <= auto_pc_to_s00_couplers_WDATA(31 downto 0);
  M_AXI_wlast <= auto_pc_to_s00_couplers_WLAST;
  M_AXI_wstrb(3 downto 0) <= auto_pc_to_s00_couplers_WSTRB(3 downto 0);
  M_AXI_wvalid <= auto_pc_to_s00_couplers_WVALID;
  S_ACLK_1 <= S_ACLK;
  S_ARESETN_1 <= S_ARESETN;
  S_AXI_arready <= s00_couplers_to_auto_pc_ARREADY;
  S_AXI_awready <= s00_couplers_to_auto_pc_AWREADY;
  S_AXI_bid(11 downto 0) <= s00_couplers_to_auto_pc_BID(11 downto 0);
  S_AXI_bresp(1 downto 0) <= s00_couplers_to_auto_pc_BRESP(1 downto 0);
  S_AXI_bvalid <= s00_couplers_to_auto_pc_BVALID;
  S_AXI_rdata(31 downto 0) <= s00_couplers_to_auto_pc_RDATA(31 downto 0);
  S_AXI_rid(11 downto 0) <= s00_couplers_to_auto_pc_RID(11 downto 0);
  S_AXI_rlast <= s00_couplers_to_auto_pc_RLAST;
  S_AXI_rresp(1 downto 0) <= s00_couplers_to_auto_pc_RRESP(1 downto 0);
  S_AXI_rvalid <= s00_couplers_to_auto_pc_RVALID;
  S_AXI_wready <= s00_couplers_to_auto_pc_WREADY;
  auto_pc_to_s00_couplers_ARREADY <= M_AXI_arready;
  auto_pc_to_s00_couplers_AWREADY <= M_AXI_awready;
  auto_pc_to_s00_couplers_BID(11 downto 0) <= M_AXI_bid(11 downto 0);
  auto_pc_to_s00_couplers_BRESP(1 downto 0) <= M_AXI_bresp(1 downto 0);
  auto_pc_to_s00_couplers_BVALID <= M_AXI_bvalid;
  auto_pc_to_s00_couplers_RDATA(31 downto 0) <= M_AXI_rdata(31 downto 0);
  auto_pc_to_s00_couplers_RID(11 downto 0) <= M_AXI_rid(11 downto 0);
  auto_pc_to_s00_couplers_RLAST <= M_AXI_rlast;
  auto_pc_to_s00_couplers_RRESP(1 downto 0) <= M_AXI_rresp(1 downto 0);
  auto_pc_to_s00_couplers_RVALID <= M_AXI_rvalid;
  auto_pc_to_s00_couplers_WREADY <= M_AXI_wready;
  s00_couplers_to_auto_pc_ARADDR(31 downto 0) <= S_AXI_araddr(31 downto 0);
  s00_couplers_to_auto_pc_ARBURST(1 downto 0) <= S_AXI_arburst(1 downto 0);
  s00_couplers_to_auto_pc_ARCACHE(3 downto 0) <= S_AXI_arcache(3 downto 0);
  s00_couplers_to_auto_pc_ARID(11 downto 0) <= S_AXI_arid(11 downto 0);
  s00_couplers_to_auto_pc_ARLEN(3 downto 0) <= S_AXI_arlen(3 downto 0);
  s00_couplers_to_auto_pc_ARLOCK(1 downto 0) <= S_AXI_arlock(1 downto 0);
  s00_couplers_to_auto_pc_ARPROT(2 downto 0) <= S_AXI_arprot(2 downto 0);
  s00_couplers_to_auto_pc_ARQOS(3 downto 0) <= S_AXI_arqos(3 downto 0);
  s00_couplers_to_auto_pc_ARSIZE(2 downto 0) <= S_AXI_arsize(2 downto 0);
  s00_couplers_to_auto_pc_ARVALID <= S_AXI_arvalid;
  s00_couplers_to_auto_pc_AWADDR(31 downto 0) <= S_AXI_awaddr(31 downto 0);
  s00_couplers_to_auto_pc_AWBURST(1 downto 0) <= S_AXI_awburst(1 downto 0);
  s00_couplers_to_auto_pc_AWCACHE(3 downto 0) <= S_AXI_awcache(3 downto 0);
  s00_couplers_to_auto_pc_AWID(11 downto 0) <= S_AXI_awid(11 downto 0);
  s00_couplers_to_auto_pc_AWLEN(3 downto 0) <= S_AXI_awlen(3 downto 0);
  s00_couplers_to_auto_pc_AWLOCK(1 downto 0) <= S_AXI_awlock(1 downto 0);
  s00_couplers_to_auto_pc_AWPROT(2 downto 0) <= S_AXI_awprot(2 downto 0);
  s00_couplers_to_auto_pc_AWQOS(3 downto 0) <= S_AXI_awqos(3 downto 0);
  s00_couplers_to_auto_pc_AWSIZE(2 downto 0) <= S_AXI_awsize(2 downto 0);
  s00_couplers_to_auto_pc_AWVALID <= S_AXI_awvalid;
  s00_couplers_to_auto_pc_BREADY <= S_AXI_bready;
  s00_couplers_to_auto_pc_RREADY <= S_AXI_rready;
  s00_couplers_to_auto_pc_WDATA(31 downto 0) <= S_AXI_wdata(31 downto 0);
  s00_couplers_to_auto_pc_WID(11 downto 0) <= S_AXI_wid(11 downto 0);
  s00_couplers_to_auto_pc_WLAST <= S_AXI_wlast;
  s00_couplers_to_auto_pc_WSTRB(3 downto 0) <= S_AXI_wstrb(3 downto 0);
  s00_couplers_to_auto_pc_WVALID <= S_AXI_wvalid;
auto_pc: component design_1_auto_pc_6
     port map (
      aclk => S_ACLK_1,
      aresetn => S_ARESETN_1,
      m_axi_araddr(31 downto 0) => auto_pc_to_s00_couplers_ARADDR(31 downto 0),
      m_axi_arburst(1 downto 0) => auto_pc_to_s00_couplers_ARBURST(1 downto 0),
      m_axi_arcache(3 downto 0) => auto_pc_to_s00_couplers_ARCACHE(3 downto 0),
      m_axi_arid(11 downto 0) => auto_pc_to_s00_couplers_ARID(11 downto 0),
      m_axi_arlen(7 downto 0) => auto_pc_to_s00_couplers_ARLEN(7 downto 0),
      m_axi_arlock(0) => auto_pc_to_s00_couplers_ARLOCK(0),
      m_axi_arprot(2 downto 0) => auto_pc_to_s00_couplers_ARPROT(2 downto 0),
      m_axi_arqos(3 downto 0) => auto_pc_to_s00_couplers_ARQOS(3 downto 0),
      m_axi_arready => auto_pc_to_s00_couplers_ARREADY,
      m_axi_arregion(3 downto 0) => NLW_auto_pc_m_axi_arregion_UNCONNECTED(3 downto 0),
      m_axi_arsize(2 downto 0) => auto_pc_to_s00_couplers_ARSIZE(2 downto 0),
      m_axi_arvalid => auto_pc_to_s00_couplers_ARVALID,
      m_axi_awaddr(31 downto 0) => auto_pc_to_s00_couplers_AWADDR(31 downto 0),
      m_axi_awburst(1 downto 0) => auto_pc_to_s00_couplers_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => auto_pc_to_s00_couplers_AWCACHE(3 downto 0),
      m_axi_awid(11 downto 0) => auto_pc_to_s00_couplers_AWID(11 downto 0),
      m_axi_awlen(7 downto 0) => auto_pc_to_s00_couplers_AWLEN(7 downto 0),
      m_axi_awlock(0) => auto_pc_to_s00_couplers_AWLOCK(0),
      m_axi_awprot(2 downto 0) => auto_pc_to_s00_couplers_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => auto_pc_to_s00_couplers_AWQOS(3 downto 0),
      m_axi_awready => auto_pc_to_s00_couplers_AWREADY,
      m_axi_awregion(3 downto 0) => NLW_auto_pc_m_axi_awregion_UNCONNECTED(3 downto 0),
      m_axi_awsize(2 downto 0) => auto_pc_to_s00_couplers_AWSIZE(2 downto 0),
      m_axi_awvalid => auto_pc_to_s00_couplers_AWVALID,
      m_axi_bid(11 downto 0) => auto_pc_to_s00_couplers_BID(11 downto 0),
      m_axi_bready => auto_pc_to_s00_couplers_BREADY,
      m_axi_bresp(1 downto 0) => auto_pc_to_s00_couplers_BRESP(1 downto 0),
      m_axi_bvalid => auto_pc_to_s00_couplers_BVALID,
      m_axi_rdata(31 downto 0) => auto_pc_to_s00_couplers_RDATA(31 downto 0),
      m_axi_rid(11 downto 0) => auto_pc_to_s00_couplers_RID(11 downto 0),
      m_axi_rlast => auto_pc_to_s00_couplers_RLAST,
      m_axi_rready => auto_pc_to_s00_couplers_RREADY,
      m_axi_rresp(1 downto 0) => auto_pc_to_s00_couplers_RRESP(1 downto 0),
      m_axi_rvalid => auto_pc_to_s00_couplers_RVALID,
      m_axi_wdata(31 downto 0) => auto_pc_to_s00_couplers_WDATA(31 downto 0),
      m_axi_wlast => auto_pc_to_s00_couplers_WLAST,
      m_axi_wready => auto_pc_to_s00_couplers_WREADY,
      m_axi_wstrb(3 downto 0) => auto_pc_to_s00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid => auto_pc_to_s00_couplers_WVALID,
      s_axi_araddr(31 downto 0) => s00_couplers_to_auto_pc_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => s00_couplers_to_auto_pc_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => s00_couplers_to_auto_pc_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => s00_couplers_to_auto_pc_ARID(11 downto 0),
      s_axi_arlen(3 downto 0) => s00_couplers_to_auto_pc_ARLEN(3 downto 0),
      s_axi_arlock(1 downto 0) => s00_couplers_to_auto_pc_ARLOCK(1 downto 0),
      s_axi_arprot(2 downto 0) => s00_couplers_to_auto_pc_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => s00_couplers_to_auto_pc_ARQOS(3 downto 0),
      s_axi_arready => s00_couplers_to_auto_pc_ARREADY,
      s_axi_arsize(2 downto 0) => s00_couplers_to_auto_pc_ARSIZE(2 downto 0),
      s_axi_arvalid => s00_couplers_to_auto_pc_ARVALID,
      s_axi_awaddr(31 downto 0) => s00_couplers_to_auto_pc_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => s00_couplers_to_auto_pc_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => s00_couplers_to_auto_pc_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => s00_couplers_to_auto_pc_AWID(11 downto 0),
      s_axi_awlen(3 downto 0) => s00_couplers_to_auto_pc_AWLEN(3 downto 0),
      s_axi_awlock(1 downto 0) => s00_couplers_to_auto_pc_AWLOCK(1 downto 0),
      s_axi_awprot(2 downto 0) => s00_couplers_to_auto_pc_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => s00_couplers_to_auto_pc_AWQOS(3 downto 0),
      s_axi_awready => s00_couplers_to_auto_pc_AWREADY,
      s_axi_awsize(2 downto 0) => s00_couplers_to_auto_pc_AWSIZE(2 downto 0),
      s_axi_awvalid => s00_couplers_to_auto_pc_AWVALID,
      s_axi_bid(11 downto 0) => s00_couplers_to_auto_pc_BID(11 downto 0),
      s_axi_bready => s00_couplers_to_auto_pc_BREADY,
      s_axi_bresp(1 downto 0) => s00_couplers_to_auto_pc_BRESP(1 downto 0),
      s_axi_bvalid => s00_couplers_to_auto_pc_BVALID,
      s_axi_rdata(31 downto 0) => s00_couplers_to_auto_pc_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => s00_couplers_to_auto_pc_RID(11 downto 0),
      s_axi_rlast => s00_couplers_to_auto_pc_RLAST,
      s_axi_rready => s00_couplers_to_auto_pc_RREADY,
      s_axi_rresp(1 downto 0) => s00_couplers_to_auto_pc_RRESP(1 downto 0),
      s_axi_rvalid => s00_couplers_to_auto_pc_RVALID,
      s_axi_wdata(31 downto 0) => s00_couplers_to_auto_pc_WDATA(31 downto 0),
      s_axi_wid(11 downto 0) => s00_couplers_to_auto_pc_WID(11 downto 0),
      s_axi_wlast => s00_couplers_to_auto_pc_WLAST,
      s_axi_wready => s00_couplers_to_auto_pc_WREADY,
      s_axi_wstrb(3 downto 0) => s00_couplers_to_auto_pc_WSTRB(3 downto 0),
      s_axi_wvalid => s00_couplers_to_auto_pc_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_ps_axi_periph_0 is
  port (
    ACLK : in STD_LOGIC;
    ARESETN : in STD_LOGIC;
    M00_ACLK : in STD_LOGIC;
    M00_ARESETN : in STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    M00_AXI_bready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    M00_AXI_rlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M01_ACLK : in STD_LOGIC;
    M01_ARESETN : in STD_LOGIC;
    M01_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_arready : in STD_LOGIC;
    M01_AXI_arvalid : out STD_LOGIC;
    M01_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_awready : in STD_LOGIC;
    M01_AXI_awvalid : out STD_LOGIC;
    M01_AXI_bready : out STD_LOGIC;
    M01_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_bvalid : in STD_LOGIC;
    M01_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_rready : out STD_LOGIC;
    M01_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M01_AXI_rvalid : in STD_LOGIC;
    M01_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M01_AXI_wready : in STD_LOGIC;
    M01_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M01_AXI_wvalid : out STD_LOGIC;
    M02_ACLK : in STD_LOGIC;
    M02_ARESETN : in STD_LOGIC;
    M02_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_arready : in STD_LOGIC;
    M02_AXI_arvalid : out STD_LOGIC;
    M02_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_awready : in STD_LOGIC;
    M02_AXI_awvalid : out STD_LOGIC;
    M02_AXI_bready : out STD_LOGIC;
    M02_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_bvalid : in STD_LOGIC;
    M02_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_rready : out STD_LOGIC;
    M02_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M02_AXI_rvalid : in STD_LOGIC;
    M02_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M02_AXI_wready : in STD_LOGIC;
    M02_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M02_AXI_wvalid : out STD_LOGIC;
    M03_ACLK : in STD_LOGIC;
    M03_ARESETN : in STD_LOGIC;
    M03_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_arready : in STD_LOGIC;
    M03_AXI_arvalid : out STD_LOGIC;
    M03_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_awready : in STD_LOGIC;
    M03_AXI_awvalid : out STD_LOGIC;
    M03_AXI_bready : out STD_LOGIC;
    M03_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_bvalid : in STD_LOGIC;
    M03_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_rready : out STD_LOGIC;
    M03_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M03_AXI_rvalid : in STD_LOGIC;
    M03_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M03_AXI_wready : in STD_LOGIC;
    M03_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M03_AXI_wvalid : out STD_LOGIC;
    M04_ACLK : in STD_LOGIC;
    M04_ARESETN : in STD_LOGIC;
    M04_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_arready : in STD_LOGIC;
    M04_AXI_arvalid : out STD_LOGIC;
    M04_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_awready : in STD_LOGIC;
    M04_AXI_awvalid : out STD_LOGIC;
    M04_AXI_bready : out STD_LOGIC;
    M04_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_bvalid : in STD_LOGIC;
    M04_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_rready : out STD_LOGIC;
    M04_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M04_AXI_rvalid : in STD_LOGIC;
    M04_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M04_AXI_wready : in STD_LOGIC;
    M04_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M04_AXI_wvalid : out STD_LOGIC;
    M05_ACLK : in STD_LOGIC;
    M05_ARESETN : in STD_LOGIC;
    M05_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_arready : in STD_LOGIC;
    M05_AXI_arvalid : out STD_LOGIC;
    M05_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_awready : in STD_LOGIC;
    M05_AXI_awvalid : out STD_LOGIC;
    M05_AXI_bready : out STD_LOGIC;
    M05_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M05_AXI_bvalid : in STD_LOGIC;
    M05_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_rready : out STD_LOGIC;
    M05_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M05_AXI_rvalid : in STD_LOGIC;
    M05_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M05_AXI_wready : in STD_LOGIC;
    M05_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M05_AXI_wvalid : out STD_LOGIC;
    M06_ACLK : in STD_LOGIC;
    M06_ARESETN : in STD_LOGIC;
    M06_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_arready : in STD_LOGIC;
    M06_AXI_arvalid : out STD_LOGIC;
    M06_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_awready : in STD_LOGIC;
    M06_AXI_awvalid : out STD_LOGIC;
    M06_AXI_bready : out STD_LOGIC;
    M06_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M06_AXI_bvalid : in STD_LOGIC;
    M06_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_rready : out STD_LOGIC;
    M06_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M06_AXI_rvalid : in STD_LOGIC;
    M06_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M06_AXI_wready : in STD_LOGIC;
    M06_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M06_AXI_wvalid : out STD_LOGIC;
    S00_ACLK : in STD_LOGIC;
    S00_ARESETN : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC
  );
end design_1_ps_axi_periph_0;

architecture STRUCTURE of design_1_ps_axi_periph_0 is
  component design_1_xbar_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arid : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rid : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awid : out STD_LOGIC_VECTOR ( 83 downto 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 223 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 55 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 20 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 13 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 20 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_awvalid : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_awready : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_wdata : out STD_LOGIC_VECTOR ( 223 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_wlast : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_wvalid : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_wready : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_bid : in STD_LOGIC_VECTOR ( 83 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 13 downto 0 );
    m_axi_bvalid : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_bready : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_arid : out STD_LOGIC_VECTOR ( 83 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 223 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 55 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 20 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 13 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 20 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 27 downto 0 );
    m_axi_arvalid : out STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_arready : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_rid : in STD_LOGIC_VECTOR ( 83 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 223 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 13 downto 0 );
    m_axi_rlast : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_rvalid : in STD_LOGIC_VECTOR ( 6 downto 0 );
    m_axi_rready : out STD_LOGIC_VECTOR ( 6 downto 0 )
  );
  end component design_1_xbar_0;
  signal m00_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal m00_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal m00_couplers_to_ps_axi_periph_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_ps_axi_periph_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_ps_axi_periph_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal m00_couplers_to_ps_axi_periph_RLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m00_couplers_to_ps_axi_periph_RVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m00_couplers_to_ps_axi_periph_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m00_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m00_couplers_to_ps_axi_periph_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal m01_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m01_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m01_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m01_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m01_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m02_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m02_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m02_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m02_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m03_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m03_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m03_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m03_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m04_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m04_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m04_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m04_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m05_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m05_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m05_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m05_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_ps_axi_periph_ARREADY : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_ARVALID : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_ps_axi_periph_AWREADY : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_AWVALID : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_BREADY : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_ps_axi_periph_BVALID : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_ps_axi_periph_RREADY : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal m06_couplers_to_ps_axi_periph_RVALID : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal m06_couplers_to_ps_axi_periph_WREADY : STD_LOGIC;
  signal m06_couplers_to_ps_axi_periph_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal m06_couplers_to_ps_axi_periph_WVALID : STD_LOGIC;
  signal ps_axi_periph_ACLK_net : STD_LOGIC;
  signal ps_axi_periph_ARESETN_net : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARREADY : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_to_s00_couplers_ARVALID : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWREADY : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_to_s00_couplers_AWVALID : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_to_s00_couplers_BREADY : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_BVALID : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_to_s00_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_to_s00_couplers_RLAST : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_RREADY : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_to_s00_couplers_RVALID : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_to_s00_couplers_WID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_to_s00_couplers_WLAST : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_WREADY : STD_LOGIC;
  signal ps_axi_periph_to_s00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_to_s00_couplers_WVALID : STD_LOGIC;
  signal s00_couplers_to_xbar_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_xbar_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_xbar_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_xbar_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_xbar_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_couplers_to_xbar_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_xbar_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_xbar_ARREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_xbar_ARVALID : STD_LOGIC;
  signal s00_couplers_to_xbar_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_xbar_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_xbar_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_xbar_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_xbar_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal s00_couplers_to_xbar_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_xbar_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_xbar_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal s00_couplers_to_xbar_AWVALID : STD_LOGIC;
  signal s00_couplers_to_xbar_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_xbar_BREADY : STD_LOGIC;
  signal s00_couplers_to_xbar_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_xbar_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_xbar_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s00_couplers_to_xbar_RLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_RREADY : STD_LOGIC;
  signal s00_couplers_to_xbar_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal s00_couplers_to_xbar_RVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal s00_couplers_to_xbar_WLAST : STD_LOGIC;
  signal s00_couplers_to_xbar_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal s00_couplers_to_xbar_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal s00_couplers_to_xbar_WVALID : STD_LOGIC;
  signal xbar_to_m00_couplers_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m00_couplers_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal xbar_to_m00_couplers_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_ARREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m00_couplers_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal xbar_to_m00_couplers_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal xbar_to_m00_couplers_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal xbar_to_m00_couplers_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal xbar_to_m00_couplers_RLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m00_couplers_RVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m00_couplers_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m00_couplers_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal xbar_to_m00_couplers_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal xbar_to_m01_couplers_ARADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_ARBURST : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal xbar_to_m01_couplers_ARCACHE : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_ARID : STD_LOGIC_VECTOR ( 23 downto 12 );
  signal xbar_to_m01_couplers_ARLEN : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal xbar_to_m01_couplers_ARLOCK : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_ARPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_ARQOS : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_ARREGION : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_ARSIZE : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_ARVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_AWADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_AWBURST : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal xbar_to_m01_couplers_AWCACHE : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_AWID : STD_LOGIC_VECTOR ( 23 downto 12 );
  signal xbar_to_m01_couplers_AWLEN : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal xbar_to_m01_couplers_AWLOCK : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_AWPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_AWQOS : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_AWREGION : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_AWSIZE : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal xbar_to_m01_couplers_AWVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m01_couplers_BREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m01_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m01_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m01_couplers_RREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m01_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m01_couplers_WDATA : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal xbar_to_m01_couplers_WLAST : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m01_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m01_couplers_WSTRB : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal xbar_to_m01_couplers_WVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal xbar_to_m02_couplers_ARADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_ARBURST : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal xbar_to_m02_couplers_ARCACHE : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_ARID : STD_LOGIC_VECTOR ( 35 downto 24 );
  signal xbar_to_m02_couplers_ARLEN : STD_LOGIC_VECTOR ( 23 downto 16 );
  signal xbar_to_m02_couplers_ARLOCK : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_ARPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_ARQOS : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_ARREGION : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_ARSIZE : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_ARVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_AWADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_AWBURST : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal xbar_to_m02_couplers_AWCACHE : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_AWID : STD_LOGIC_VECTOR ( 35 downto 24 );
  signal xbar_to_m02_couplers_AWLEN : STD_LOGIC_VECTOR ( 23 downto 16 );
  signal xbar_to_m02_couplers_AWLOCK : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_AWPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_AWQOS : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_AWREGION : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_AWSIZE : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal xbar_to_m02_couplers_AWVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m02_couplers_BREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m02_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m02_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m02_couplers_RREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m02_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m02_couplers_WDATA : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal xbar_to_m02_couplers_WLAST : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m02_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m02_couplers_WSTRB : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal xbar_to_m02_couplers_WVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal xbar_to_m03_couplers_ARADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_ARBURST : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal xbar_to_m03_couplers_ARCACHE : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_ARID : STD_LOGIC_VECTOR ( 47 downto 36 );
  signal xbar_to_m03_couplers_ARLEN : STD_LOGIC_VECTOR ( 31 downto 24 );
  signal xbar_to_m03_couplers_ARLOCK : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_ARPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_ARQOS : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_ARREGION : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_ARSIZE : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_ARVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_AWADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_AWBURST : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal xbar_to_m03_couplers_AWCACHE : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_AWID : STD_LOGIC_VECTOR ( 47 downto 36 );
  signal xbar_to_m03_couplers_AWLEN : STD_LOGIC_VECTOR ( 31 downto 24 );
  signal xbar_to_m03_couplers_AWLOCK : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_AWPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_AWQOS : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_AWREGION : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_AWSIZE : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal xbar_to_m03_couplers_AWVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m03_couplers_BREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m03_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m03_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m03_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m03_couplers_RREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m03_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m03_couplers_WDATA : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal xbar_to_m03_couplers_WLAST : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m03_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m03_couplers_WSTRB : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal xbar_to_m03_couplers_WVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal xbar_to_m04_couplers_ARADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_ARBURST : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal xbar_to_m04_couplers_ARCACHE : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_ARID : STD_LOGIC_VECTOR ( 59 downto 48 );
  signal xbar_to_m04_couplers_ARLEN : STD_LOGIC_VECTOR ( 39 downto 32 );
  signal xbar_to_m04_couplers_ARLOCK : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_ARPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_ARQOS : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_ARREGION : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_ARSIZE : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_ARVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_AWADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_AWBURST : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal xbar_to_m04_couplers_AWCACHE : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_AWID : STD_LOGIC_VECTOR ( 59 downto 48 );
  signal xbar_to_m04_couplers_AWLEN : STD_LOGIC_VECTOR ( 39 downto 32 );
  signal xbar_to_m04_couplers_AWLOCK : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_AWPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_AWQOS : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_AWREGION : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_AWSIZE : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal xbar_to_m04_couplers_AWVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m04_couplers_BREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m04_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m04_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m04_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m04_couplers_RREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m04_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m04_couplers_WDATA : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal xbar_to_m04_couplers_WLAST : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m04_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m04_couplers_WSTRB : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal xbar_to_m04_couplers_WVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal xbar_to_m05_couplers_ARADDR : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal xbar_to_m05_couplers_ARBURST : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal xbar_to_m05_couplers_ARCACHE : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_ARID : STD_LOGIC_VECTOR ( 71 downto 60 );
  signal xbar_to_m05_couplers_ARLEN : STD_LOGIC_VECTOR ( 47 downto 40 );
  signal xbar_to_m05_couplers_ARLOCK : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_ARPROT : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal xbar_to_m05_couplers_ARQOS : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m05_couplers_ARREGION : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_ARSIZE : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal xbar_to_m05_couplers_ARVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_AWADDR : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal xbar_to_m05_couplers_AWBURST : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal xbar_to_m05_couplers_AWCACHE : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_AWID : STD_LOGIC_VECTOR ( 71 downto 60 );
  signal xbar_to_m05_couplers_AWLEN : STD_LOGIC_VECTOR ( 47 downto 40 );
  signal xbar_to_m05_couplers_AWLOCK : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_AWPROT : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal xbar_to_m05_couplers_AWQOS : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m05_couplers_AWREGION : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_AWSIZE : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal xbar_to_m05_couplers_AWVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m05_couplers_BREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m05_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m05_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m05_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m05_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m05_couplers_RREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m05_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m05_couplers_WDATA : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal xbar_to_m05_couplers_WLAST : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m05_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m05_couplers_WSTRB : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal xbar_to_m05_couplers_WVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal xbar_to_m06_couplers_ARADDR : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal xbar_to_m06_couplers_ARBURST : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal xbar_to_m06_couplers_ARCACHE : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_ARID : STD_LOGIC_VECTOR ( 83 downto 72 );
  signal xbar_to_m06_couplers_ARLEN : STD_LOGIC_VECTOR ( 55 downto 48 );
  signal xbar_to_m06_couplers_ARLOCK : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_ARPROT : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal xbar_to_m06_couplers_ARQOS : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_ARREADY : STD_LOGIC;
  signal xbar_to_m06_couplers_ARREGION : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_ARSIZE : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal xbar_to_m06_couplers_ARVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_AWADDR : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal xbar_to_m06_couplers_AWBURST : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal xbar_to_m06_couplers_AWCACHE : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_AWID : STD_LOGIC_VECTOR ( 83 downto 72 );
  signal xbar_to_m06_couplers_AWLEN : STD_LOGIC_VECTOR ( 55 downto 48 );
  signal xbar_to_m06_couplers_AWLOCK : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_AWPROT : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal xbar_to_m06_couplers_AWQOS : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_AWREADY : STD_LOGIC;
  signal xbar_to_m06_couplers_AWREGION : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_AWSIZE : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal xbar_to_m06_couplers_AWVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m06_couplers_BREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m06_couplers_BVALID : STD_LOGIC;
  signal xbar_to_m06_couplers_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal xbar_to_m06_couplers_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal xbar_to_m06_couplers_RLAST : STD_LOGIC;
  signal xbar_to_m06_couplers_RREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal xbar_to_m06_couplers_RVALID : STD_LOGIC;
  signal xbar_to_m06_couplers_WDATA : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal xbar_to_m06_couplers_WLAST : STD_LOGIC_VECTOR ( 6 to 6 );
  signal xbar_to_m06_couplers_WREADY : STD_LOGIC;
  signal xbar_to_m06_couplers_WSTRB : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal xbar_to_m06_couplers_WVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal NLW_xbar_m_axi_arregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_xbar_m_axi_awregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  M00_AXI_araddr(31 downto 0) <= m00_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M00_AXI_arburst(1 downto 0) <= m00_couplers_to_ps_axi_periph_ARBURST(1 downto 0);
  M00_AXI_arcache(3 downto 0) <= m00_couplers_to_ps_axi_periph_ARCACHE(3 downto 0);
  M00_AXI_arid(11 downto 0) <= m00_couplers_to_ps_axi_periph_ARID(11 downto 0);
  M00_AXI_arlen(7 downto 0) <= m00_couplers_to_ps_axi_periph_ARLEN(7 downto 0);
  M00_AXI_arlock(0) <= m00_couplers_to_ps_axi_periph_ARLOCK(0);
  M00_AXI_arprot(2 downto 0) <= m00_couplers_to_ps_axi_periph_ARPROT(2 downto 0);
  M00_AXI_arqos(3 downto 0) <= m00_couplers_to_ps_axi_periph_ARQOS(3 downto 0);
  M00_AXI_arsize(2 downto 0) <= m00_couplers_to_ps_axi_periph_ARSIZE(2 downto 0);
  M00_AXI_arvalid(0) <= m00_couplers_to_ps_axi_periph_ARVALID(0);
  M00_AXI_awaddr(31 downto 0) <= m00_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M00_AXI_awburst(1 downto 0) <= m00_couplers_to_ps_axi_periph_AWBURST(1 downto 0);
  M00_AXI_awcache(3 downto 0) <= m00_couplers_to_ps_axi_periph_AWCACHE(3 downto 0);
  M00_AXI_awid(11 downto 0) <= m00_couplers_to_ps_axi_periph_AWID(11 downto 0);
  M00_AXI_awlen(7 downto 0) <= m00_couplers_to_ps_axi_periph_AWLEN(7 downto 0);
  M00_AXI_awlock(0) <= m00_couplers_to_ps_axi_periph_AWLOCK(0);
  M00_AXI_awprot(2 downto 0) <= m00_couplers_to_ps_axi_periph_AWPROT(2 downto 0);
  M00_AXI_awqos(3 downto 0) <= m00_couplers_to_ps_axi_periph_AWQOS(3 downto 0);
  M00_AXI_awsize(2 downto 0) <= m00_couplers_to_ps_axi_periph_AWSIZE(2 downto 0);
  M00_AXI_awvalid(0) <= m00_couplers_to_ps_axi_periph_AWVALID(0);
  M00_AXI_bready(0) <= m00_couplers_to_ps_axi_periph_BREADY(0);
  M00_AXI_rready(0) <= m00_couplers_to_ps_axi_periph_RREADY(0);
  M00_AXI_wdata(31 downto 0) <= m00_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M00_AXI_wlast(0) <= m00_couplers_to_ps_axi_periph_WLAST(0);
  M00_AXI_wstrb(3 downto 0) <= m00_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M00_AXI_wvalid(0) <= m00_couplers_to_ps_axi_periph_WVALID(0);
  M01_AXI_araddr(31 downto 0) <= m01_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M01_AXI_arvalid <= m01_couplers_to_ps_axi_periph_ARVALID;
  M01_AXI_awaddr(31 downto 0) <= m01_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M01_AXI_awvalid <= m01_couplers_to_ps_axi_periph_AWVALID;
  M01_AXI_bready <= m01_couplers_to_ps_axi_periph_BREADY;
  M01_AXI_rready <= m01_couplers_to_ps_axi_periph_RREADY;
  M01_AXI_wdata(31 downto 0) <= m01_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M01_AXI_wstrb(3 downto 0) <= m01_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M01_AXI_wvalid <= m01_couplers_to_ps_axi_periph_WVALID;
  M02_AXI_araddr(31 downto 0) <= m02_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M02_AXI_arvalid <= m02_couplers_to_ps_axi_periph_ARVALID;
  M02_AXI_awaddr(31 downto 0) <= m02_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M02_AXI_awvalid <= m02_couplers_to_ps_axi_periph_AWVALID;
  M02_AXI_bready <= m02_couplers_to_ps_axi_periph_BREADY;
  M02_AXI_rready <= m02_couplers_to_ps_axi_periph_RREADY;
  M02_AXI_wdata(31 downto 0) <= m02_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M02_AXI_wstrb(3 downto 0) <= m02_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M02_AXI_wvalid <= m02_couplers_to_ps_axi_periph_WVALID;
  M03_AXI_araddr(31 downto 0) <= m03_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M03_AXI_arvalid <= m03_couplers_to_ps_axi_periph_ARVALID;
  M03_AXI_awaddr(31 downto 0) <= m03_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M03_AXI_awvalid <= m03_couplers_to_ps_axi_periph_AWVALID;
  M03_AXI_bready <= m03_couplers_to_ps_axi_periph_BREADY;
  M03_AXI_rready <= m03_couplers_to_ps_axi_periph_RREADY;
  M03_AXI_wdata(31 downto 0) <= m03_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M03_AXI_wstrb(3 downto 0) <= m03_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M03_AXI_wvalid <= m03_couplers_to_ps_axi_periph_WVALID;
  M04_AXI_araddr(31 downto 0) <= m04_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M04_AXI_arvalid <= m04_couplers_to_ps_axi_periph_ARVALID;
  M04_AXI_awaddr(31 downto 0) <= m04_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M04_AXI_awvalid <= m04_couplers_to_ps_axi_periph_AWVALID;
  M04_AXI_bready <= m04_couplers_to_ps_axi_periph_BREADY;
  M04_AXI_rready <= m04_couplers_to_ps_axi_periph_RREADY;
  M04_AXI_wdata(31 downto 0) <= m04_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M04_AXI_wstrb(3 downto 0) <= m04_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M04_AXI_wvalid <= m04_couplers_to_ps_axi_periph_WVALID;
  M05_AXI_araddr(31 downto 0) <= m05_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M05_AXI_arvalid <= m05_couplers_to_ps_axi_periph_ARVALID;
  M05_AXI_awaddr(31 downto 0) <= m05_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M05_AXI_awvalid <= m05_couplers_to_ps_axi_periph_AWVALID;
  M05_AXI_bready <= m05_couplers_to_ps_axi_periph_BREADY;
  M05_AXI_rready <= m05_couplers_to_ps_axi_periph_RREADY;
  M05_AXI_wdata(31 downto 0) <= m05_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M05_AXI_wstrb(3 downto 0) <= m05_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M05_AXI_wvalid <= m05_couplers_to_ps_axi_periph_WVALID;
  M06_AXI_araddr(31 downto 0) <= m06_couplers_to_ps_axi_periph_ARADDR(31 downto 0);
  M06_AXI_arvalid <= m06_couplers_to_ps_axi_periph_ARVALID;
  M06_AXI_awaddr(31 downto 0) <= m06_couplers_to_ps_axi_periph_AWADDR(31 downto 0);
  M06_AXI_awvalid <= m06_couplers_to_ps_axi_periph_AWVALID;
  M06_AXI_bready <= m06_couplers_to_ps_axi_periph_BREADY;
  M06_AXI_rready <= m06_couplers_to_ps_axi_periph_RREADY;
  M06_AXI_wdata(31 downto 0) <= m06_couplers_to_ps_axi_periph_WDATA(31 downto 0);
  M06_AXI_wstrb(3 downto 0) <= m06_couplers_to_ps_axi_periph_WSTRB(3 downto 0);
  M06_AXI_wvalid <= m06_couplers_to_ps_axi_periph_WVALID;
  S00_AXI_arready <= ps_axi_periph_to_s00_couplers_ARREADY;
  S00_AXI_awready <= ps_axi_periph_to_s00_couplers_AWREADY;
  S00_AXI_bid(11 downto 0) <= ps_axi_periph_to_s00_couplers_BID(11 downto 0);
  S00_AXI_bresp(1 downto 0) <= ps_axi_periph_to_s00_couplers_BRESP(1 downto 0);
  S00_AXI_bvalid <= ps_axi_periph_to_s00_couplers_BVALID;
  S00_AXI_rdata(31 downto 0) <= ps_axi_periph_to_s00_couplers_RDATA(31 downto 0);
  S00_AXI_rid(11 downto 0) <= ps_axi_periph_to_s00_couplers_RID(11 downto 0);
  S00_AXI_rlast <= ps_axi_periph_to_s00_couplers_RLAST;
  S00_AXI_rresp(1 downto 0) <= ps_axi_periph_to_s00_couplers_RRESP(1 downto 0);
  S00_AXI_rvalid <= ps_axi_periph_to_s00_couplers_RVALID;
  S00_AXI_wready <= ps_axi_periph_to_s00_couplers_WREADY;
  m00_couplers_to_ps_axi_periph_ARREADY(0) <= M00_AXI_arready(0);
  m00_couplers_to_ps_axi_periph_AWREADY(0) <= M00_AXI_awready(0);
  m00_couplers_to_ps_axi_periph_BID(14 downto 0) <= M00_AXI_bid(14 downto 0);
  m00_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M00_AXI_bresp(1 downto 0);
  m00_couplers_to_ps_axi_periph_BVALID(0) <= M00_AXI_bvalid(0);
  m00_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M00_AXI_rdata(31 downto 0);
  m00_couplers_to_ps_axi_periph_RID(14 downto 0) <= M00_AXI_rid(14 downto 0);
  m00_couplers_to_ps_axi_periph_RLAST(0) <= M00_AXI_rlast(0);
  m00_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M00_AXI_rresp(1 downto 0);
  m00_couplers_to_ps_axi_periph_RVALID(0) <= M00_AXI_rvalid(0);
  m00_couplers_to_ps_axi_periph_WREADY(0) <= M00_AXI_wready(0);
  m01_couplers_to_ps_axi_periph_ARREADY <= M01_AXI_arready;
  m01_couplers_to_ps_axi_periph_AWREADY <= M01_AXI_awready;
  m01_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M01_AXI_bresp(1 downto 0);
  m01_couplers_to_ps_axi_periph_BVALID <= M01_AXI_bvalid;
  m01_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M01_AXI_rdata(31 downto 0);
  m01_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M01_AXI_rresp(1 downto 0);
  m01_couplers_to_ps_axi_periph_RVALID <= M01_AXI_rvalid;
  m01_couplers_to_ps_axi_periph_WREADY <= M01_AXI_wready;
  m02_couplers_to_ps_axi_periph_ARREADY <= M02_AXI_arready;
  m02_couplers_to_ps_axi_periph_AWREADY <= M02_AXI_awready;
  m02_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M02_AXI_bresp(1 downto 0);
  m02_couplers_to_ps_axi_periph_BVALID <= M02_AXI_bvalid;
  m02_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M02_AXI_rdata(31 downto 0);
  m02_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M02_AXI_rresp(1 downto 0);
  m02_couplers_to_ps_axi_periph_RVALID <= M02_AXI_rvalid;
  m02_couplers_to_ps_axi_periph_WREADY <= M02_AXI_wready;
  m03_couplers_to_ps_axi_periph_ARREADY <= M03_AXI_arready;
  m03_couplers_to_ps_axi_periph_AWREADY <= M03_AXI_awready;
  m03_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M03_AXI_bresp(1 downto 0);
  m03_couplers_to_ps_axi_periph_BVALID <= M03_AXI_bvalid;
  m03_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M03_AXI_rdata(31 downto 0);
  m03_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M03_AXI_rresp(1 downto 0);
  m03_couplers_to_ps_axi_periph_RVALID <= M03_AXI_rvalid;
  m03_couplers_to_ps_axi_periph_WREADY <= M03_AXI_wready;
  m04_couplers_to_ps_axi_periph_ARREADY <= M04_AXI_arready;
  m04_couplers_to_ps_axi_periph_AWREADY <= M04_AXI_awready;
  m04_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M04_AXI_bresp(1 downto 0);
  m04_couplers_to_ps_axi_periph_BVALID <= M04_AXI_bvalid;
  m04_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M04_AXI_rdata(31 downto 0);
  m04_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M04_AXI_rresp(1 downto 0);
  m04_couplers_to_ps_axi_periph_RVALID <= M04_AXI_rvalid;
  m04_couplers_to_ps_axi_periph_WREADY <= M04_AXI_wready;
  m05_couplers_to_ps_axi_periph_ARREADY <= M05_AXI_arready;
  m05_couplers_to_ps_axi_periph_AWREADY <= M05_AXI_awready;
  m05_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M05_AXI_bresp(1 downto 0);
  m05_couplers_to_ps_axi_periph_BVALID <= M05_AXI_bvalid;
  m05_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M05_AXI_rdata(31 downto 0);
  m05_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M05_AXI_rresp(1 downto 0);
  m05_couplers_to_ps_axi_periph_RVALID <= M05_AXI_rvalid;
  m05_couplers_to_ps_axi_periph_WREADY <= M05_AXI_wready;
  m06_couplers_to_ps_axi_periph_ARREADY <= M06_AXI_arready;
  m06_couplers_to_ps_axi_periph_AWREADY <= M06_AXI_awready;
  m06_couplers_to_ps_axi_periph_BRESP(1 downto 0) <= M06_AXI_bresp(1 downto 0);
  m06_couplers_to_ps_axi_periph_BVALID <= M06_AXI_bvalid;
  m06_couplers_to_ps_axi_periph_RDATA(31 downto 0) <= M06_AXI_rdata(31 downto 0);
  m06_couplers_to_ps_axi_periph_RRESP(1 downto 0) <= M06_AXI_rresp(1 downto 0);
  m06_couplers_to_ps_axi_periph_RVALID <= M06_AXI_rvalid;
  m06_couplers_to_ps_axi_periph_WREADY <= M06_AXI_wready;
  ps_axi_periph_ACLK_net <= ACLK;
  ps_axi_periph_ARESETN_net <= ARESETN;
  ps_axi_periph_to_s00_couplers_ARADDR(31 downto 0) <= S00_AXI_araddr(31 downto 0);
  ps_axi_periph_to_s00_couplers_ARBURST(1 downto 0) <= S00_AXI_arburst(1 downto 0);
  ps_axi_periph_to_s00_couplers_ARCACHE(3 downto 0) <= S00_AXI_arcache(3 downto 0);
  ps_axi_periph_to_s00_couplers_ARID(11 downto 0) <= S00_AXI_arid(11 downto 0);
  ps_axi_periph_to_s00_couplers_ARLEN(3 downto 0) <= S00_AXI_arlen(3 downto 0);
  ps_axi_periph_to_s00_couplers_ARLOCK(1 downto 0) <= S00_AXI_arlock(1 downto 0);
  ps_axi_periph_to_s00_couplers_ARPROT(2 downto 0) <= S00_AXI_arprot(2 downto 0);
  ps_axi_periph_to_s00_couplers_ARQOS(3 downto 0) <= S00_AXI_arqos(3 downto 0);
  ps_axi_periph_to_s00_couplers_ARSIZE(2 downto 0) <= S00_AXI_arsize(2 downto 0);
  ps_axi_periph_to_s00_couplers_ARVALID <= S00_AXI_arvalid;
  ps_axi_periph_to_s00_couplers_AWADDR(31 downto 0) <= S00_AXI_awaddr(31 downto 0);
  ps_axi_periph_to_s00_couplers_AWBURST(1 downto 0) <= S00_AXI_awburst(1 downto 0);
  ps_axi_periph_to_s00_couplers_AWCACHE(3 downto 0) <= S00_AXI_awcache(3 downto 0);
  ps_axi_periph_to_s00_couplers_AWID(11 downto 0) <= S00_AXI_awid(11 downto 0);
  ps_axi_periph_to_s00_couplers_AWLEN(3 downto 0) <= S00_AXI_awlen(3 downto 0);
  ps_axi_periph_to_s00_couplers_AWLOCK(1 downto 0) <= S00_AXI_awlock(1 downto 0);
  ps_axi_periph_to_s00_couplers_AWPROT(2 downto 0) <= S00_AXI_awprot(2 downto 0);
  ps_axi_periph_to_s00_couplers_AWQOS(3 downto 0) <= S00_AXI_awqos(3 downto 0);
  ps_axi_periph_to_s00_couplers_AWSIZE(2 downto 0) <= S00_AXI_awsize(2 downto 0);
  ps_axi_periph_to_s00_couplers_AWVALID <= S00_AXI_awvalid;
  ps_axi_periph_to_s00_couplers_BREADY <= S00_AXI_bready;
  ps_axi_periph_to_s00_couplers_RREADY <= S00_AXI_rready;
  ps_axi_periph_to_s00_couplers_WDATA(31 downto 0) <= S00_AXI_wdata(31 downto 0);
  ps_axi_periph_to_s00_couplers_WID(11 downto 0) <= S00_AXI_wid(11 downto 0);
  ps_axi_periph_to_s00_couplers_WLAST <= S00_AXI_wlast;
  ps_axi_periph_to_s00_couplers_WSTRB(3 downto 0) <= S00_AXI_wstrb(3 downto 0);
  ps_axi_periph_to_s00_couplers_WVALID <= S00_AXI_wvalid;
m00_couplers: entity work.m00_couplers_imp_2957UQ
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m00_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arburst(1 downto 0) => m00_couplers_to_ps_axi_periph_ARBURST(1 downto 0),
      M_AXI_arcache(3 downto 0) => m00_couplers_to_ps_axi_periph_ARCACHE(3 downto 0),
      M_AXI_arid(11 downto 0) => m00_couplers_to_ps_axi_periph_ARID(11 downto 0),
      M_AXI_arlen(7 downto 0) => m00_couplers_to_ps_axi_periph_ARLEN(7 downto 0),
      M_AXI_arlock(0) => m00_couplers_to_ps_axi_periph_ARLOCK(0),
      M_AXI_arprot(2 downto 0) => m00_couplers_to_ps_axi_periph_ARPROT(2 downto 0),
      M_AXI_arqos(3 downto 0) => m00_couplers_to_ps_axi_periph_ARQOS(3 downto 0),
      M_AXI_arready(0) => m00_couplers_to_ps_axi_periph_ARREADY(0),
      M_AXI_arsize(2 downto 0) => m00_couplers_to_ps_axi_periph_ARSIZE(2 downto 0),
      M_AXI_arvalid(0) => m00_couplers_to_ps_axi_periph_ARVALID(0),
      M_AXI_awaddr(31 downto 0) => m00_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awburst(1 downto 0) => m00_couplers_to_ps_axi_periph_AWBURST(1 downto 0),
      M_AXI_awcache(3 downto 0) => m00_couplers_to_ps_axi_periph_AWCACHE(3 downto 0),
      M_AXI_awid(11 downto 0) => m00_couplers_to_ps_axi_periph_AWID(11 downto 0),
      M_AXI_awlen(7 downto 0) => m00_couplers_to_ps_axi_periph_AWLEN(7 downto 0),
      M_AXI_awlock(0) => m00_couplers_to_ps_axi_periph_AWLOCK(0),
      M_AXI_awprot(2 downto 0) => m00_couplers_to_ps_axi_periph_AWPROT(2 downto 0),
      M_AXI_awqos(3 downto 0) => m00_couplers_to_ps_axi_periph_AWQOS(3 downto 0),
      M_AXI_awready(0) => m00_couplers_to_ps_axi_periph_AWREADY(0),
      M_AXI_awsize(2 downto 0) => m00_couplers_to_ps_axi_periph_AWSIZE(2 downto 0),
      M_AXI_awvalid(0) => m00_couplers_to_ps_axi_periph_AWVALID(0),
      M_AXI_bid(14 downto 0) => m00_couplers_to_ps_axi_periph_BID(14 downto 0),
      M_AXI_bready(0) => m00_couplers_to_ps_axi_periph_BREADY(0),
      M_AXI_bresp(1 downto 0) => m00_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid(0) => m00_couplers_to_ps_axi_periph_BVALID(0),
      M_AXI_rdata(31 downto 0) => m00_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rid(14 downto 0) => m00_couplers_to_ps_axi_periph_RID(14 downto 0),
      M_AXI_rlast(0) => m00_couplers_to_ps_axi_periph_RLAST(0),
      M_AXI_rready(0) => m00_couplers_to_ps_axi_periph_RREADY(0),
      M_AXI_rresp(1 downto 0) => m00_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid(0) => m00_couplers_to_ps_axi_periph_RVALID(0),
      M_AXI_wdata(31 downto 0) => m00_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wlast(0) => m00_couplers_to_ps_axi_periph_WLAST(0),
      M_AXI_wready(0) => m00_couplers_to_ps_axi_periph_WREADY(0),
      M_AXI_wstrb(3 downto 0) => m00_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid(0) => m00_couplers_to_ps_axi_periph_WVALID(0),
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m00_couplers_ARADDR(31 downto 0),
      S_AXI_arburst(1 downto 0) => xbar_to_m00_couplers_ARBURST(1 downto 0),
      S_AXI_arcache(3 downto 0) => xbar_to_m00_couplers_ARCACHE(3 downto 0),
      S_AXI_arid(11 downto 0) => xbar_to_m00_couplers_ARID(11 downto 0),
      S_AXI_arlen(7 downto 0) => xbar_to_m00_couplers_ARLEN(7 downto 0),
      S_AXI_arlock(0) => xbar_to_m00_couplers_ARLOCK(0),
      S_AXI_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      S_AXI_arqos(3 downto 0) => xbar_to_m00_couplers_ARQOS(3 downto 0),
      S_AXI_arready(0) => xbar_to_m00_couplers_ARREADY(0),
      S_AXI_arsize(2 downto 0) => xbar_to_m00_couplers_ARSIZE(2 downto 0),
      S_AXI_arvalid(0) => xbar_to_m00_couplers_ARVALID(0),
      S_AXI_awaddr(31 downto 0) => xbar_to_m00_couplers_AWADDR(31 downto 0),
      S_AXI_awburst(1 downto 0) => xbar_to_m00_couplers_AWBURST(1 downto 0),
      S_AXI_awcache(3 downto 0) => xbar_to_m00_couplers_AWCACHE(3 downto 0),
      S_AXI_awid(11 downto 0) => xbar_to_m00_couplers_AWID(11 downto 0),
      S_AXI_awlen(7 downto 0) => xbar_to_m00_couplers_AWLEN(7 downto 0),
      S_AXI_awlock(0) => xbar_to_m00_couplers_AWLOCK(0),
      S_AXI_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      S_AXI_awqos(3 downto 0) => xbar_to_m00_couplers_AWQOS(3 downto 0),
      S_AXI_awready(0) => xbar_to_m00_couplers_AWREADY(0),
      S_AXI_awsize(2 downto 0) => xbar_to_m00_couplers_AWSIZE(2 downto 0),
      S_AXI_awvalid(0) => xbar_to_m00_couplers_AWVALID(0),
      S_AXI_bid(14 downto 0) => xbar_to_m00_couplers_BID(14 downto 0),
      S_AXI_bready(0) => xbar_to_m00_couplers_BREADY(0),
      S_AXI_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      S_AXI_bvalid(0) => xbar_to_m00_couplers_BVALID(0),
      S_AXI_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      S_AXI_rid(14 downto 0) => xbar_to_m00_couplers_RID(14 downto 0),
      S_AXI_rlast(0) => xbar_to_m00_couplers_RLAST(0),
      S_AXI_rready(0) => xbar_to_m00_couplers_RREADY(0),
      S_AXI_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      S_AXI_rvalid(0) => xbar_to_m00_couplers_RVALID(0),
      S_AXI_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      S_AXI_wlast(0) => xbar_to_m00_couplers_WLAST(0),
      S_AXI_wready(0) => xbar_to_m00_couplers_WREADY(0),
      S_AXI_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      S_AXI_wvalid(0) => xbar_to_m00_couplers_WVALID(0)
    );
m01_couplers: entity work.m01_couplers_imp_1S6EJ8J
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m01_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m01_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m01_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m01_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m01_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m01_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m01_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m01_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m01_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m01_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m01_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m01_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m01_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m01_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m01_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m01_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m01_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m01_couplers_ARADDR(63 downto 32),
      S_AXI_arburst(1 downto 0) => xbar_to_m01_couplers_ARBURST(3 downto 2),
      S_AXI_arcache(3 downto 0) => xbar_to_m01_couplers_ARCACHE(7 downto 4),
      S_AXI_arid(11 downto 0) => xbar_to_m01_couplers_ARID(23 downto 12),
      S_AXI_arlen(7 downto 0) => xbar_to_m01_couplers_ARLEN(15 downto 8),
      S_AXI_arlock(0) => xbar_to_m01_couplers_ARLOCK(1),
      S_AXI_arprot(2 downto 0) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      S_AXI_arqos(3 downto 0) => xbar_to_m01_couplers_ARQOS(7 downto 4),
      S_AXI_arready => xbar_to_m01_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m01_couplers_ARREGION(7 downto 4),
      S_AXI_arsize(2 downto 0) => xbar_to_m01_couplers_ARSIZE(5 downto 3),
      S_AXI_arvalid => xbar_to_m01_couplers_ARVALID(1),
      S_AXI_awaddr(31 downto 0) => xbar_to_m01_couplers_AWADDR(63 downto 32),
      S_AXI_awburst(1 downto 0) => xbar_to_m01_couplers_AWBURST(3 downto 2),
      S_AXI_awcache(3 downto 0) => xbar_to_m01_couplers_AWCACHE(7 downto 4),
      S_AXI_awid(11 downto 0) => xbar_to_m01_couplers_AWID(23 downto 12),
      S_AXI_awlen(7 downto 0) => xbar_to_m01_couplers_AWLEN(15 downto 8),
      S_AXI_awlock(0) => xbar_to_m01_couplers_AWLOCK(1),
      S_AXI_awprot(2 downto 0) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      S_AXI_awqos(3 downto 0) => xbar_to_m01_couplers_AWQOS(7 downto 4),
      S_AXI_awready => xbar_to_m01_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m01_couplers_AWREGION(7 downto 4),
      S_AXI_awsize(2 downto 0) => xbar_to_m01_couplers_AWSIZE(5 downto 3),
      S_AXI_awvalid => xbar_to_m01_couplers_AWVALID(1),
      S_AXI_bid(11 downto 0) => xbar_to_m01_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m01_couplers_BREADY(1),
      S_AXI_bresp(1 downto 0) => xbar_to_m01_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m01_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m01_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m01_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m01_couplers_RLAST,
      S_AXI_rready => xbar_to_m01_couplers_RREADY(1),
      S_AXI_rresp(1 downto 0) => xbar_to_m01_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m01_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m01_couplers_WDATA(63 downto 32),
      S_AXI_wlast => xbar_to_m01_couplers_WLAST(1),
      S_AXI_wready => xbar_to_m01_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      S_AXI_wvalid => xbar_to_m01_couplers_WVALID(1)
    );
m02_couplers: entity work.m02_couplers_imp_3TSXVL
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m02_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m02_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m02_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m02_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m02_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m02_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m02_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m02_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m02_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m02_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m02_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m02_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m02_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m02_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m02_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m02_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m02_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m02_couplers_ARADDR(95 downto 64),
      S_AXI_arburst(1 downto 0) => xbar_to_m02_couplers_ARBURST(5 downto 4),
      S_AXI_arcache(3 downto 0) => xbar_to_m02_couplers_ARCACHE(11 downto 8),
      S_AXI_arid(11 downto 0) => xbar_to_m02_couplers_ARID(35 downto 24),
      S_AXI_arlen(7 downto 0) => xbar_to_m02_couplers_ARLEN(23 downto 16),
      S_AXI_arlock(0) => xbar_to_m02_couplers_ARLOCK(2),
      S_AXI_arprot(2 downto 0) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      S_AXI_arqos(3 downto 0) => xbar_to_m02_couplers_ARQOS(11 downto 8),
      S_AXI_arready => xbar_to_m02_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m02_couplers_ARREGION(11 downto 8),
      S_AXI_arsize(2 downto 0) => xbar_to_m02_couplers_ARSIZE(8 downto 6),
      S_AXI_arvalid => xbar_to_m02_couplers_ARVALID(2),
      S_AXI_awaddr(31 downto 0) => xbar_to_m02_couplers_AWADDR(95 downto 64),
      S_AXI_awburst(1 downto 0) => xbar_to_m02_couplers_AWBURST(5 downto 4),
      S_AXI_awcache(3 downto 0) => xbar_to_m02_couplers_AWCACHE(11 downto 8),
      S_AXI_awid(11 downto 0) => xbar_to_m02_couplers_AWID(35 downto 24),
      S_AXI_awlen(7 downto 0) => xbar_to_m02_couplers_AWLEN(23 downto 16),
      S_AXI_awlock(0) => xbar_to_m02_couplers_AWLOCK(2),
      S_AXI_awprot(2 downto 0) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      S_AXI_awqos(3 downto 0) => xbar_to_m02_couplers_AWQOS(11 downto 8),
      S_AXI_awready => xbar_to_m02_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m02_couplers_AWREGION(11 downto 8),
      S_AXI_awsize(2 downto 0) => xbar_to_m02_couplers_AWSIZE(8 downto 6),
      S_AXI_awvalid => xbar_to_m02_couplers_AWVALID(2),
      S_AXI_bid(11 downto 0) => xbar_to_m02_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m02_couplers_BREADY(2),
      S_AXI_bresp(1 downto 0) => xbar_to_m02_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m02_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m02_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m02_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m02_couplers_RLAST,
      S_AXI_rready => xbar_to_m02_couplers_RREADY(2),
      S_AXI_rresp(1 downto 0) => xbar_to_m02_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m02_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m02_couplers_WDATA(95 downto 64),
      S_AXI_wlast => xbar_to_m02_couplers_WLAST(2),
      S_AXI_wready => xbar_to_m02_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      S_AXI_wvalid => xbar_to_m02_couplers_WVALID(2)
    );
m03_couplers: entity work.m03_couplers_imp_1QVFSKG
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m03_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m03_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m03_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m03_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m03_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m03_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m03_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m03_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m03_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m03_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m03_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m03_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m03_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m03_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m03_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m03_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m03_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m03_couplers_ARADDR(127 downto 96),
      S_AXI_arburst(1 downto 0) => xbar_to_m03_couplers_ARBURST(7 downto 6),
      S_AXI_arcache(3 downto 0) => xbar_to_m03_couplers_ARCACHE(15 downto 12),
      S_AXI_arid(11 downto 0) => xbar_to_m03_couplers_ARID(47 downto 36),
      S_AXI_arlen(7 downto 0) => xbar_to_m03_couplers_ARLEN(31 downto 24),
      S_AXI_arlock(0) => xbar_to_m03_couplers_ARLOCK(3),
      S_AXI_arprot(2 downto 0) => xbar_to_m03_couplers_ARPROT(11 downto 9),
      S_AXI_arqos(3 downto 0) => xbar_to_m03_couplers_ARQOS(15 downto 12),
      S_AXI_arready => xbar_to_m03_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m03_couplers_ARREGION(15 downto 12),
      S_AXI_arsize(2 downto 0) => xbar_to_m03_couplers_ARSIZE(11 downto 9),
      S_AXI_arvalid => xbar_to_m03_couplers_ARVALID(3),
      S_AXI_awaddr(31 downto 0) => xbar_to_m03_couplers_AWADDR(127 downto 96),
      S_AXI_awburst(1 downto 0) => xbar_to_m03_couplers_AWBURST(7 downto 6),
      S_AXI_awcache(3 downto 0) => xbar_to_m03_couplers_AWCACHE(15 downto 12),
      S_AXI_awid(11 downto 0) => xbar_to_m03_couplers_AWID(47 downto 36),
      S_AXI_awlen(7 downto 0) => xbar_to_m03_couplers_AWLEN(31 downto 24),
      S_AXI_awlock(0) => xbar_to_m03_couplers_AWLOCK(3),
      S_AXI_awprot(2 downto 0) => xbar_to_m03_couplers_AWPROT(11 downto 9),
      S_AXI_awqos(3 downto 0) => xbar_to_m03_couplers_AWQOS(15 downto 12),
      S_AXI_awready => xbar_to_m03_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m03_couplers_AWREGION(15 downto 12),
      S_AXI_awsize(2 downto 0) => xbar_to_m03_couplers_AWSIZE(11 downto 9),
      S_AXI_awvalid => xbar_to_m03_couplers_AWVALID(3),
      S_AXI_bid(11 downto 0) => xbar_to_m03_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m03_couplers_BREADY(3),
      S_AXI_bresp(1 downto 0) => xbar_to_m03_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m03_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m03_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m03_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m03_couplers_RLAST,
      S_AXI_rready => xbar_to_m03_couplers_RREADY(3),
      S_AXI_rresp(1 downto 0) => xbar_to_m03_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m03_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m03_couplers_WDATA(127 downto 96),
      S_AXI_wlast => xbar_to_m03_couplers_WLAST(3),
      S_AXI_wready => xbar_to_m03_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m03_couplers_WSTRB(15 downto 12),
      S_AXI_wvalid => xbar_to_m03_couplers_WVALID(3)
    );
m04_couplers: entity work.m04_couplers_imp_114J5W
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m04_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m04_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m04_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m04_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m04_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m04_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m04_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m04_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m04_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m04_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m04_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m04_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m04_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m04_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m04_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m04_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m04_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m04_couplers_ARADDR(159 downto 128),
      S_AXI_arburst(1 downto 0) => xbar_to_m04_couplers_ARBURST(9 downto 8),
      S_AXI_arcache(3 downto 0) => xbar_to_m04_couplers_ARCACHE(19 downto 16),
      S_AXI_arid(11 downto 0) => xbar_to_m04_couplers_ARID(59 downto 48),
      S_AXI_arlen(7 downto 0) => xbar_to_m04_couplers_ARLEN(39 downto 32),
      S_AXI_arlock(0) => xbar_to_m04_couplers_ARLOCK(4),
      S_AXI_arprot(2 downto 0) => xbar_to_m04_couplers_ARPROT(14 downto 12),
      S_AXI_arqos(3 downto 0) => xbar_to_m04_couplers_ARQOS(19 downto 16),
      S_AXI_arready => xbar_to_m04_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m04_couplers_ARREGION(19 downto 16),
      S_AXI_arsize(2 downto 0) => xbar_to_m04_couplers_ARSIZE(14 downto 12),
      S_AXI_arvalid => xbar_to_m04_couplers_ARVALID(4),
      S_AXI_awaddr(31 downto 0) => xbar_to_m04_couplers_AWADDR(159 downto 128),
      S_AXI_awburst(1 downto 0) => xbar_to_m04_couplers_AWBURST(9 downto 8),
      S_AXI_awcache(3 downto 0) => xbar_to_m04_couplers_AWCACHE(19 downto 16),
      S_AXI_awid(11 downto 0) => xbar_to_m04_couplers_AWID(59 downto 48),
      S_AXI_awlen(7 downto 0) => xbar_to_m04_couplers_AWLEN(39 downto 32),
      S_AXI_awlock(0) => xbar_to_m04_couplers_AWLOCK(4),
      S_AXI_awprot(2 downto 0) => xbar_to_m04_couplers_AWPROT(14 downto 12),
      S_AXI_awqos(3 downto 0) => xbar_to_m04_couplers_AWQOS(19 downto 16),
      S_AXI_awready => xbar_to_m04_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m04_couplers_AWREGION(19 downto 16),
      S_AXI_awsize(2 downto 0) => xbar_to_m04_couplers_AWSIZE(14 downto 12),
      S_AXI_awvalid => xbar_to_m04_couplers_AWVALID(4),
      S_AXI_bid(11 downto 0) => xbar_to_m04_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m04_couplers_BREADY(4),
      S_AXI_bresp(1 downto 0) => xbar_to_m04_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m04_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m04_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m04_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m04_couplers_RLAST,
      S_AXI_rready => xbar_to_m04_couplers_RREADY(4),
      S_AXI_rresp(1 downto 0) => xbar_to_m04_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m04_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m04_couplers_WDATA(159 downto 128),
      S_AXI_wlast => xbar_to_m04_couplers_WLAST(4),
      S_AXI_wready => xbar_to_m04_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m04_couplers_WSTRB(19 downto 16),
      S_AXI_wvalid => xbar_to_m04_couplers_WVALID(4)
    );
m05_couplers: entity work.m05_couplers_imp_1TQAY91
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m05_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m05_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m05_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m05_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m05_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m05_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m05_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m05_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m05_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m05_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m05_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m05_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m05_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m05_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m05_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m05_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m05_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m05_couplers_ARADDR(191 downto 160),
      S_AXI_arburst(1 downto 0) => xbar_to_m05_couplers_ARBURST(11 downto 10),
      S_AXI_arcache(3 downto 0) => xbar_to_m05_couplers_ARCACHE(23 downto 20),
      S_AXI_arid(11 downto 0) => xbar_to_m05_couplers_ARID(71 downto 60),
      S_AXI_arlen(7 downto 0) => xbar_to_m05_couplers_ARLEN(47 downto 40),
      S_AXI_arlock(0) => xbar_to_m05_couplers_ARLOCK(5),
      S_AXI_arprot(2 downto 0) => xbar_to_m05_couplers_ARPROT(17 downto 15),
      S_AXI_arqos(3 downto 0) => xbar_to_m05_couplers_ARQOS(23 downto 20),
      S_AXI_arready => xbar_to_m05_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m05_couplers_ARREGION(23 downto 20),
      S_AXI_arsize(2 downto 0) => xbar_to_m05_couplers_ARSIZE(17 downto 15),
      S_AXI_arvalid => xbar_to_m05_couplers_ARVALID(5),
      S_AXI_awaddr(31 downto 0) => xbar_to_m05_couplers_AWADDR(191 downto 160),
      S_AXI_awburst(1 downto 0) => xbar_to_m05_couplers_AWBURST(11 downto 10),
      S_AXI_awcache(3 downto 0) => xbar_to_m05_couplers_AWCACHE(23 downto 20),
      S_AXI_awid(11 downto 0) => xbar_to_m05_couplers_AWID(71 downto 60),
      S_AXI_awlen(7 downto 0) => xbar_to_m05_couplers_AWLEN(47 downto 40),
      S_AXI_awlock(0) => xbar_to_m05_couplers_AWLOCK(5),
      S_AXI_awprot(2 downto 0) => xbar_to_m05_couplers_AWPROT(17 downto 15),
      S_AXI_awqos(3 downto 0) => xbar_to_m05_couplers_AWQOS(23 downto 20),
      S_AXI_awready => xbar_to_m05_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m05_couplers_AWREGION(23 downto 20),
      S_AXI_awsize(2 downto 0) => xbar_to_m05_couplers_AWSIZE(17 downto 15),
      S_AXI_awvalid => xbar_to_m05_couplers_AWVALID(5),
      S_AXI_bid(11 downto 0) => xbar_to_m05_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m05_couplers_BREADY(5),
      S_AXI_bresp(1 downto 0) => xbar_to_m05_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m05_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m05_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m05_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m05_couplers_RLAST,
      S_AXI_rready => xbar_to_m05_couplers_RREADY(5),
      S_AXI_rresp(1 downto 0) => xbar_to_m05_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m05_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m05_couplers_WDATA(191 downto 160),
      S_AXI_wlast => xbar_to_m05_couplers_WLAST(5),
      S_AXI_wready => xbar_to_m05_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m05_couplers_WSTRB(23 downto 20),
      S_AXI_wvalid => xbar_to_m05_couplers_WVALID(5)
    );
m06_couplers: entity work.m06_couplers_imp_1RSQKN
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => m06_couplers_to_ps_axi_periph_ARADDR(31 downto 0),
      M_AXI_arready => m06_couplers_to_ps_axi_periph_ARREADY,
      M_AXI_arvalid => m06_couplers_to_ps_axi_periph_ARVALID,
      M_AXI_awaddr(31 downto 0) => m06_couplers_to_ps_axi_periph_AWADDR(31 downto 0),
      M_AXI_awready => m06_couplers_to_ps_axi_periph_AWREADY,
      M_AXI_awvalid => m06_couplers_to_ps_axi_periph_AWVALID,
      M_AXI_bready => m06_couplers_to_ps_axi_periph_BREADY,
      M_AXI_bresp(1 downto 0) => m06_couplers_to_ps_axi_periph_BRESP(1 downto 0),
      M_AXI_bvalid => m06_couplers_to_ps_axi_periph_BVALID,
      M_AXI_rdata(31 downto 0) => m06_couplers_to_ps_axi_periph_RDATA(31 downto 0),
      M_AXI_rready => m06_couplers_to_ps_axi_periph_RREADY,
      M_AXI_rresp(1 downto 0) => m06_couplers_to_ps_axi_periph_RRESP(1 downto 0),
      M_AXI_rvalid => m06_couplers_to_ps_axi_periph_RVALID,
      M_AXI_wdata(31 downto 0) => m06_couplers_to_ps_axi_periph_WDATA(31 downto 0),
      M_AXI_wready => m06_couplers_to_ps_axi_periph_WREADY,
      M_AXI_wstrb(3 downto 0) => m06_couplers_to_ps_axi_periph_WSTRB(3 downto 0),
      M_AXI_wvalid => m06_couplers_to_ps_axi_periph_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => xbar_to_m06_couplers_ARADDR(223 downto 192),
      S_AXI_arburst(1 downto 0) => xbar_to_m06_couplers_ARBURST(13 downto 12),
      S_AXI_arcache(3 downto 0) => xbar_to_m06_couplers_ARCACHE(27 downto 24),
      S_AXI_arid(11 downto 0) => xbar_to_m06_couplers_ARID(83 downto 72),
      S_AXI_arlen(7 downto 0) => xbar_to_m06_couplers_ARLEN(55 downto 48),
      S_AXI_arlock(0) => xbar_to_m06_couplers_ARLOCK(6),
      S_AXI_arprot(2 downto 0) => xbar_to_m06_couplers_ARPROT(20 downto 18),
      S_AXI_arqos(3 downto 0) => xbar_to_m06_couplers_ARQOS(27 downto 24),
      S_AXI_arready => xbar_to_m06_couplers_ARREADY,
      S_AXI_arregion(3 downto 0) => xbar_to_m06_couplers_ARREGION(27 downto 24),
      S_AXI_arsize(2 downto 0) => xbar_to_m06_couplers_ARSIZE(20 downto 18),
      S_AXI_arvalid => xbar_to_m06_couplers_ARVALID(6),
      S_AXI_awaddr(31 downto 0) => xbar_to_m06_couplers_AWADDR(223 downto 192),
      S_AXI_awburst(1 downto 0) => xbar_to_m06_couplers_AWBURST(13 downto 12),
      S_AXI_awcache(3 downto 0) => xbar_to_m06_couplers_AWCACHE(27 downto 24),
      S_AXI_awid(11 downto 0) => xbar_to_m06_couplers_AWID(83 downto 72),
      S_AXI_awlen(7 downto 0) => xbar_to_m06_couplers_AWLEN(55 downto 48),
      S_AXI_awlock(0) => xbar_to_m06_couplers_AWLOCK(6),
      S_AXI_awprot(2 downto 0) => xbar_to_m06_couplers_AWPROT(20 downto 18),
      S_AXI_awqos(3 downto 0) => xbar_to_m06_couplers_AWQOS(27 downto 24),
      S_AXI_awready => xbar_to_m06_couplers_AWREADY,
      S_AXI_awregion(3 downto 0) => xbar_to_m06_couplers_AWREGION(27 downto 24),
      S_AXI_awsize(2 downto 0) => xbar_to_m06_couplers_AWSIZE(20 downto 18),
      S_AXI_awvalid => xbar_to_m06_couplers_AWVALID(6),
      S_AXI_bid(11 downto 0) => xbar_to_m06_couplers_BID(11 downto 0),
      S_AXI_bready => xbar_to_m06_couplers_BREADY(6),
      S_AXI_bresp(1 downto 0) => xbar_to_m06_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => xbar_to_m06_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => xbar_to_m06_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => xbar_to_m06_couplers_RID(11 downto 0),
      S_AXI_rlast => xbar_to_m06_couplers_RLAST,
      S_AXI_rready => xbar_to_m06_couplers_RREADY(6),
      S_AXI_rresp(1 downto 0) => xbar_to_m06_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => xbar_to_m06_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => xbar_to_m06_couplers_WDATA(223 downto 192),
      S_AXI_wlast => xbar_to_m06_couplers_WLAST(6),
      S_AXI_wready => xbar_to_m06_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => xbar_to_m06_couplers_WSTRB(27 downto 24),
      S_AXI_wvalid => xbar_to_m06_couplers_WVALID(6)
    );
s00_couplers: entity work.s00_couplers_imp_1UWKW8W
     port map (
      M_ACLK => ps_axi_periph_ACLK_net,
      M_ARESETN => ps_axi_periph_ARESETN_net,
      M_AXI_araddr(31 downto 0) => s00_couplers_to_xbar_ARADDR(31 downto 0),
      M_AXI_arburst(1 downto 0) => s00_couplers_to_xbar_ARBURST(1 downto 0),
      M_AXI_arcache(3 downto 0) => s00_couplers_to_xbar_ARCACHE(3 downto 0),
      M_AXI_arid(11 downto 0) => s00_couplers_to_xbar_ARID(11 downto 0),
      M_AXI_arlen(7 downto 0) => s00_couplers_to_xbar_ARLEN(7 downto 0),
      M_AXI_arlock(0) => s00_couplers_to_xbar_ARLOCK(0),
      M_AXI_arprot(2 downto 0) => s00_couplers_to_xbar_ARPROT(2 downto 0),
      M_AXI_arqos(3 downto 0) => s00_couplers_to_xbar_ARQOS(3 downto 0),
      M_AXI_arready => s00_couplers_to_xbar_ARREADY(0),
      M_AXI_arsize(2 downto 0) => s00_couplers_to_xbar_ARSIZE(2 downto 0),
      M_AXI_arvalid => s00_couplers_to_xbar_ARVALID,
      M_AXI_awaddr(31 downto 0) => s00_couplers_to_xbar_AWADDR(31 downto 0),
      M_AXI_awburst(1 downto 0) => s00_couplers_to_xbar_AWBURST(1 downto 0),
      M_AXI_awcache(3 downto 0) => s00_couplers_to_xbar_AWCACHE(3 downto 0),
      M_AXI_awid(11 downto 0) => s00_couplers_to_xbar_AWID(11 downto 0),
      M_AXI_awlen(7 downto 0) => s00_couplers_to_xbar_AWLEN(7 downto 0),
      M_AXI_awlock(0) => s00_couplers_to_xbar_AWLOCK(0),
      M_AXI_awprot(2 downto 0) => s00_couplers_to_xbar_AWPROT(2 downto 0),
      M_AXI_awqos(3 downto 0) => s00_couplers_to_xbar_AWQOS(3 downto 0),
      M_AXI_awready => s00_couplers_to_xbar_AWREADY(0),
      M_AXI_awsize(2 downto 0) => s00_couplers_to_xbar_AWSIZE(2 downto 0),
      M_AXI_awvalid => s00_couplers_to_xbar_AWVALID,
      M_AXI_bid(11 downto 0) => s00_couplers_to_xbar_BID(11 downto 0),
      M_AXI_bready => s00_couplers_to_xbar_BREADY,
      M_AXI_bresp(1 downto 0) => s00_couplers_to_xbar_BRESP(1 downto 0),
      M_AXI_bvalid => s00_couplers_to_xbar_BVALID(0),
      M_AXI_rdata(31 downto 0) => s00_couplers_to_xbar_RDATA(31 downto 0),
      M_AXI_rid(11 downto 0) => s00_couplers_to_xbar_RID(11 downto 0),
      M_AXI_rlast => s00_couplers_to_xbar_RLAST(0),
      M_AXI_rready => s00_couplers_to_xbar_RREADY,
      M_AXI_rresp(1 downto 0) => s00_couplers_to_xbar_RRESP(1 downto 0),
      M_AXI_rvalid => s00_couplers_to_xbar_RVALID(0),
      M_AXI_wdata(31 downto 0) => s00_couplers_to_xbar_WDATA(31 downto 0),
      M_AXI_wlast => s00_couplers_to_xbar_WLAST,
      M_AXI_wready => s00_couplers_to_xbar_WREADY(0),
      M_AXI_wstrb(3 downto 0) => s00_couplers_to_xbar_WSTRB(3 downto 0),
      M_AXI_wvalid => s00_couplers_to_xbar_WVALID,
      S_ACLK => ps_axi_periph_ACLK_net,
      S_ARESETN => ps_axi_periph_ARESETN_net,
      S_AXI_araddr(31 downto 0) => ps_axi_periph_to_s00_couplers_ARADDR(31 downto 0),
      S_AXI_arburst(1 downto 0) => ps_axi_periph_to_s00_couplers_ARBURST(1 downto 0),
      S_AXI_arcache(3 downto 0) => ps_axi_periph_to_s00_couplers_ARCACHE(3 downto 0),
      S_AXI_arid(11 downto 0) => ps_axi_periph_to_s00_couplers_ARID(11 downto 0),
      S_AXI_arlen(3 downto 0) => ps_axi_periph_to_s00_couplers_ARLEN(3 downto 0),
      S_AXI_arlock(1 downto 0) => ps_axi_periph_to_s00_couplers_ARLOCK(1 downto 0),
      S_AXI_arprot(2 downto 0) => ps_axi_periph_to_s00_couplers_ARPROT(2 downto 0),
      S_AXI_arqos(3 downto 0) => ps_axi_periph_to_s00_couplers_ARQOS(3 downto 0),
      S_AXI_arready => ps_axi_periph_to_s00_couplers_ARREADY,
      S_AXI_arsize(2 downto 0) => ps_axi_periph_to_s00_couplers_ARSIZE(2 downto 0),
      S_AXI_arvalid => ps_axi_periph_to_s00_couplers_ARVALID,
      S_AXI_awaddr(31 downto 0) => ps_axi_periph_to_s00_couplers_AWADDR(31 downto 0),
      S_AXI_awburst(1 downto 0) => ps_axi_periph_to_s00_couplers_AWBURST(1 downto 0),
      S_AXI_awcache(3 downto 0) => ps_axi_periph_to_s00_couplers_AWCACHE(3 downto 0),
      S_AXI_awid(11 downto 0) => ps_axi_periph_to_s00_couplers_AWID(11 downto 0),
      S_AXI_awlen(3 downto 0) => ps_axi_periph_to_s00_couplers_AWLEN(3 downto 0),
      S_AXI_awlock(1 downto 0) => ps_axi_periph_to_s00_couplers_AWLOCK(1 downto 0),
      S_AXI_awprot(2 downto 0) => ps_axi_periph_to_s00_couplers_AWPROT(2 downto 0),
      S_AXI_awqos(3 downto 0) => ps_axi_periph_to_s00_couplers_AWQOS(3 downto 0),
      S_AXI_awready => ps_axi_periph_to_s00_couplers_AWREADY,
      S_AXI_awsize(2 downto 0) => ps_axi_periph_to_s00_couplers_AWSIZE(2 downto 0),
      S_AXI_awvalid => ps_axi_periph_to_s00_couplers_AWVALID,
      S_AXI_bid(11 downto 0) => ps_axi_periph_to_s00_couplers_BID(11 downto 0),
      S_AXI_bready => ps_axi_periph_to_s00_couplers_BREADY,
      S_AXI_bresp(1 downto 0) => ps_axi_periph_to_s00_couplers_BRESP(1 downto 0),
      S_AXI_bvalid => ps_axi_periph_to_s00_couplers_BVALID,
      S_AXI_rdata(31 downto 0) => ps_axi_periph_to_s00_couplers_RDATA(31 downto 0),
      S_AXI_rid(11 downto 0) => ps_axi_periph_to_s00_couplers_RID(11 downto 0),
      S_AXI_rlast => ps_axi_periph_to_s00_couplers_RLAST,
      S_AXI_rready => ps_axi_periph_to_s00_couplers_RREADY,
      S_AXI_rresp(1 downto 0) => ps_axi_periph_to_s00_couplers_RRESP(1 downto 0),
      S_AXI_rvalid => ps_axi_periph_to_s00_couplers_RVALID,
      S_AXI_wdata(31 downto 0) => ps_axi_periph_to_s00_couplers_WDATA(31 downto 0),
      S_AXI_wid(11 downto 0) => ps_axi_periph_to_s00_couplers_WID(11 downto 0),
      S_AXI_wlast => ps_axi_periph_to_s00_couplers_WLAST,
      S_AXI_wready => ps_axi_periph_to_s00_couplers_WREADY,
      S_AXI_wstrb(3 downto 0) => ps_axi_periph_to_s00_couplers_WSTRB(3 downto 0),
      S_AXI_wvalid => ps_axi_periph_to_s00_couplers_WVALID
    );
xbar: component design_1_xbar_0
     port map (
      aclk => ps_axi_periph_ACLK_net,
      aresetn => ps_axi_periph_ARESETN_net,
      m_axi_araddr(223 downto 192) => xbar_to_m06_couplers_ARADDR(223 downto 192),
      m_axi_araddr(191 downto 160) => xbar_to_m05_couplers_ARADDR(191 downto 160),
      m_axi_araddr(159 downto 128) => xbar_to_m04_couplers_ARADDR(159 downto 128),
      m_axi_araddr(127 downto 96) => xbar_to_m03_couplers_ARADDR(127 downto 96),
      m_axi_araddr(95 downto 64) => xbar_to_m02_couplers_ARADDR(95 downto 64),
      m_axi_araddr(63 downto 32) => xbar_to_m01_couplers_ARADDR(63 downto 32),
      m_axi_araddr(31 downto 0) => xbar_to_m00_couplers_ARADDR(31 downto 0),
      m_axi_arburst(13 downto 12) => xbar_to_m06_couplers_ARBURST(13 downto 12),
      m_axi_arburst(11 downto 10) => xbar_to_m05_couplers_ARBURST(11 downto 10),
      m_axi_arburst(9 downto 8) => xbar_to_m04_couplers_ARBURST(9 downto 8),
      m_axi_arburst(7 downto 6) => xbar_to_m03_couplers_ARBURST(7 downto 6),
      m_axi_arburst(5 downto 4) => xbar_to_m02_couplers_ARBURST(5 downto 4),
      m_axi_arburst(3 downto 2) => xbar_to_m01_couplers_ARBURST(3 downto 2),
      m_axi_arburst(1 downto 0) => xbar_to_m00_couplers_ARBURST(1 downto 0),
      m_axi_arcache(27 downto 24) => xbar_to_m06_couplers_ARCACHE(27 downto 24),
      m_axi_arcache(23 downto 20) => xbar_to_m05_couplers_ARCACHE(23 downto 20),
      m_axi_arcache(19 downto 16) => xbar_to_m04_couplers_ARCACHE(19 downto 16),
      m_axi_arcache(15 downto 12) => xbar_to_m03_couplers_ARCACHE(15 downto 12),
      m_axi_arcache(11 downto 8) => xbar_to_m02_couplers_ARCACHE(11 downto 8),
      m_axi_arcache(7 downto 4) => xbar_to_m01_couplers_ARCACHE(7 downto 4),
      m_axi_arcache(3 downto 0) => xbar_to_m00_couplers_ARCACHE(3 downto 0),
      m_axi_arid(83 downto 72) => xbar_to_m06_couplers_ARID(83 downto 72),
      m_axi_arid(71 downto 60) => xbar_to_m05_couplers_ARID(71 downto 60),
      m_axi_arid(59 downto 48) => xbar_to_m04_couplers_ARID(59 downto 48),
      m_axi_arid(47 downto 36) => xbar_to_m03_couplers_ARID(47 downto 36),
      m_axi_arid(35 downto 24) => xbar_to_m02_couplers_ARID(35 downto 24),
      m_axi_arid(23 downto 12) => xbar_to_m01_couplers_ARID(23 downto 12),
      m_axi_arid(11 downto 0) => xbar_to_m00_couplers_ARID(11 downto 0),
      m_axi_arlen(55 downto 48) => xbar_to_m06_couplers_ARLEN(55 downto 48),
      m_axi_arlen(47 downto 40) => xbar_to_m05_couplers_ARLEN(47 downto 40),
      m_axi_arlen(39 downto 32) => xbar_to_m04_couplers_ARLEN(39 downto 32),
      m_axi_arlen(31 downto 24) => xbar_to_m03_couplers_ARLEN(31 downto 24),
      m_axi_arlen(23 downto 16) => xbar_to_m02_couplers_ARLEN(23 downto 16),
      m_axi_arlen(15 downto 8) => xbar_to_m01_couplers_ARLEN(15 downto 8),
      m_axi_arlen(7 downto 0) => xbar_to_m00_couplers_ARLEN(7 downto 0),
      m_axi_arlock(6) => xbar_to_m06_couplers_ARLOCK(6),
      m_axi_arlock(5) => xbar_to_m05_couplers_ARLOCK(5),
      m_axi_arlock(4) => xbar_to_m04_couplers_ARLOCK(4),
      m_axi_arlock(3) => xbar_to_m03_couplers_ARLOCK(3),
      m_axi_arlock(2) => xbar_to_m02_couplers_ARLOCK(2),
      m_axi_arlock(1) => xbar_to_m01_couplers_ARLOCK(1),
      m_axi_arlock(0) => xbar_to_m00_couplers_ARLOCK(0),
      m_axi_arprot(20 downto 18) => xbar_to_m06_couplers_ARPROT(20 downto 18),
      m_axi_arprot(17 downto 15) => xbar_to_m05_couplers_ARPROT(17 downto 15),
      m_axi_arprot(14 downto 12) => xbar_to_m04_couplers_ARPROT(14 downto 12),
      m_axi_arprot(11 downto 9) => xbar_to_m03_couplers_ARPROT(11 downto 9),
      m_axi_arprot(8 downto 6) => xbar_to_m02_couplers_ARPROT(8 downto 6),
      m_axi_arprot(5 downto 3) => xbar_to_m01_couplers_ARPROT(5 downto 3),
      m_axi_arprot(2 downto 0) => xbar_to_m00_couplers_ARPROT(2 downto 0),
      m_axi_arqos(27 downto 24) => xbar_to_m06_couplers_ARQOS(27 downto 24),
      m_axi_arqos(23 downto 20) => xbar_to_m05_couplers_ARQOS(23 downto 20),
      m_axi_arqos(19 downto 16) => xbar_to_m04_couplers_ARQOS(19 downto 16),
      m_axi_arqos(15 downto 12) => xbar_to_m03_couplers_ARQOS(15 downto 12),
      m_axi_arqos(11 downto 8) => xbar_to_m02_couplers_ARQOS(11 downto 8),
      m_axi_arqos(7 downto 4) => xbar_to_m01_couplers_ARQOS(7 downto 4),
      m_axi_arqos(3 downto 0) => xbar_to_m00_couplers_ARQOS(3 downto 0),
      m_axi_arready(6) => xbar_to_m06_couplers_ARREADY,
      m_axi_arready(5) => xbar_to_m05_couplers_ARREADY,
      m_axi_arready(4) => xbar_to_m04_couplers_ARREADY,
      m_axi_arready(3) => xbar_to_m03_couplers_ARREADY,
      m_axi_arready(2) => xbar_to_m02_couplers_ARREADY,
      m_axi_arready(1) => xbar_to_m01_couplers_ARREADY,
      m_axi_arready(0) => xbar_to_m00_couplers_ARREADY(0),
      m_axi_arregion(27 downto 24) => xbar_to_m06_couplers_ARREGION(27 downto 24),
      m_axi_arregion(23 downto 20) => xbar_to_m05_couplers_ARREGION(23 downto 20),
      m_axi_arregion(19 downto 16) => xbar_to_m04_couplers_ARREGION(19 downto 16),
      m_axi_arregion(15 downto 12) => xbar_to_m03_couplers_ARREGION(15 downto 12),
      m_axi_arregion(11 downto 8) => xbar_to_m02_couplers_ARREGION(11 downto 8),
      m_axi_arregion(7 downto 4) => xbar_to_m01_couplers_ARREGION(7 downto 4),
      m_axi_arregion(3 downto 0) => NLW_xbar_m_axi_arregion_UNCONNECTED(3 downto 0),
      m_axi_arsize(20 downto 18) => xbar_to_m06_couplers_ARSIZE(20 downto 18),
      m_axi_arsize(17 downto 15) => xbar_to_m05_couplers_ARSIZE(17 downto 15),
      m_axi_arsize(14 downto 12) => xbar_to_m04_couplers_ARSIZE(14 downto 12),
      m_axi_arsize(11 downto 9) => xbar_to_m03_couplers_ARSIZE(11 downto 9),
      m_axi_arsize(8 downto 6) => xbar_to_m02_couplers_ARSIZE(8 downto 6),
      m_axi_arsize(5 downto 3) => xbar_to_m01_couplers_ARSIZE(5 downto 3),
      m_axi_arsize(2 downto 0) => xbar_to_m00_couplers_ARSIZE(2 downto 0),
      m_axi_arvalid(6) => xbar_to_m06_couplers_ARVALID(6),
      m_axi_arvalid(5) => xbar_to_m05_couplers_ARVALID(5),
      m_axi_arvalid(4) => xbar_to_m04_couplers_ARVALID(4),
      m_axi_arvalid(3) => xbar_to_m03_couplers_ARVALID(3),
      m_axi_arvalid(2) => xbar_to_m02_couplers_ARVALID(2),
      m_axi_arvalid(1) => xbar_to_m01_couplers_ARVALID(1),
      m_axi_arvalid(0) => xbar_to_m00_couplers_ARVALID(0),
      m_axi_awaddr(223 downto 192) => xbar_to_m06_couplers_AWADDR(223 downto 192),
      m_axi_awaddr(191 downto 160) => xbar_to_m05_couplers_AWADDR(191 downto 160),
      m_axi_awaddr(159 downto 128) => xbar_to_m04_couplers_AWADDR(159 downto 128),
      m_axi_awaddr(127 downto 96) => xbar_to_m03_couplers_AWADDR(127 downto 96),
      m_axi_awaddr(95 downto 64) => xbar_to_m02_couplers_AWADDR(95 downto 64),
      m_axi_awaddr(63 downto 32) => xbar_to_m01_couplers_AWADDR(63 downto 32),
      m_axi_awaddr(31 downto 0) => xbar_to_m00_couplers_AWADDR(31 downto 0),
      m_axi_awburst(13 downto 12) => xbar_to_m06_couplers_AWBURST(13 downto 12),
      m_axi_awburst(11 downto 10) => xbar_to_m05_couplers_AWBURST(11 downto 10),
      m_axi_awburst(9 downto 8) => xbar_to_m04_couplers_AWBURST(9 downto 8),
      m_axi_awburst(7 downto 6) => xbar_to_m03_couplers_AWBURST(7 downto 6),
      m_axi_awburst(5 downto 4) => xbar_to_m02_couplers_AWBURST(5 downto 4),
      m_axi_awburst(3 downto 2) => xbar_to_m01_couplers_AWBURST(3 downto 2),
      m_axi_awburst(1 downto 0) => xbar_to_m00_couplers_AWBURST(1 downto 0),
      m_axi_awcache(27 downto 24) => xbar_to_m06_couplers_AWCACHE(27 downto 24),
      m_axi_awcache(23 downto 20) => xbar_to_m05_couplers_AWCACHE(23 downto 20),
      m_axi_awcache(19 downto 16) => xbar_to_m04_couplers_AWCACHE(19 downto 16),
      m_axi_awcache(15 downto 12) => xbar_to_m03_couplers_AWCACHE(15 downto 12),
      m_axi_awcache(11 downto 8) => xbar_to_m02_couplers_AWCACHE(11 downto 8),
      m_axi_awcache(7 downto 4) => xbar_to_m01_couplers_AWCACHE(7 downto 4),
      m_axi_awcache(3 downto 0) => xbar_to_m00_couplers_AWCACHE(3 downto 0),
      m_axi_awid(83 downto 72) => xbar_to_m06_couplers_AWID(83 downto 72),
      m_axi_awid(71 downto 60) => xbar_to_m05_couplers_AWID(71 downto 60),
      m_axi_awid(59 downto 48) => xbar_to_m04_couplers_AWID(59 downto 48),
      m_axi_awid(47 downto 36) => xbar_to_m03_couplers_AWID(47 downto 36),
      m_axi_awid(35 downto 24) => xbar_to_m02_couplers_AWID(35 downto 24),
      m_axi_awid(23 downto 12) => xbar_to_m01_couplers_AWID(23 downto 12),
      m_axi_awid(11 downto 0) => xbar_to_m00_couplers_AWID(11 downto 0),
      m_axi_awlen(55 downto 48) => xbar_to_m06_couplers_AWLEN(55 downto 48),
      m_axi_awlen(47 downto 40) => xbar_to_m05_couplers_AWLEN(47 downto 40),
      m_axi_awlen(39 downto 32) => xbar_to_m04_couplers_AWLEN(39 downto 32),
      m_axi_awlen(31 downto 24) => xbar_to_m03_couplers_AWLEN(31 downto 24),
      m_axi_awlen(23 downto 16) => xbar_to_m02_couplers_AWLEN(23 downto 16),
      m_axi_awlen(15 downto 8) => xbar_to_m01_couplers_AWLEN(15 downto 8),
      m_axi_awlen(7 downto 0) => xbar_to_m00_couplers_AWLEN(7 downto 0),
      m_axi_awlock(6) => xbar_to_m06_couplers_AWLOCK(6),
      m_axi_awlock(5) => xbar_to_m05_couplers_AWLOCK(5),
      m_axi_awlock(4) => xbar_to_m04_couplers_AWLOCK(4),
      m_axi_awlock(3) => xbar_to_m03_couplers_AWLOCK(3),
      m_axi_awlock(2) => xbar_to_m02_couplers_AWLOCK(2),
      m_axi_awlock(1) => xbar_to_m01_couplers_AWLOCK(1),
      m_axi_awlock(0) => xbar_to_m00_couplers_AWLOCK(0),
      m_axi_awprot(20 downto 18) => xbar_to_m06_couplers_AWPROT(20 downto 18),
      m_axi_awprot(17 downto 15) => xbar_to_m05_couplers_AWPROT(17 downto 15),
      m_axi_awprot(14 downto 12) => xbar_to_m04_couplers_AWPROT(14 downto 12),
      m_axi_awprot(11 downto 9) => xbar_to_m03_couplers_AWPROT(11 downto 9),
      m_axi_awprot(8 downto 6) => xbar_to_m02_couplers_AWPROT(8 downto 6),
      m_axi_awprot(5 downto 3) => xbar_to_m01_couplers_AWPROT(5 downto 3),
      m_axi_awprot(2 downto 0) => xbar_to_m00_couplers_AWPROT(2 downto 0),
      m_axi_awqos(27 downto 24) => xbar_to_m06_couplers_AWQOS(27 downto 24),
      m_axi_awqos(23 downto 20) => xbar_to_m05_couplers_AWQOS(23 downto 20),
      m_axi_awqos(19 downto 16) => xbar_to_m04_couplers_AWQOS(19 downto 16),
      m_axi_awqos(15 downto 12) => xbar_to_m03_couplers_AWQOS(15 downto 12),
      m_axi_awqos(11 downto 8) => xbar_to_m02_couplers_AWQOS(11 downto 8),
      m_axi_awqos(7 downto 4) => xbar_to_m01_couplers_AWQOS(7 downto 4),
      m_axi_awqos(3 downto 0) => xbar_to_m00_couplers_AWQOS(3 downto 0),
      m_axi_awready(6) => xbar_to_m06_couplers_AWREADY,
      m_axi_awready(5) => xbar_to_m05_couplers_AWREADY,
      m_axi_awready(4) => xbar_to_m04_couplers_AWREADY,
      m_axi_awready(3) => xbar_to_m03_couplers_AWREADY,
      m_axi_awready(2) => xbar_to_m02_couplers_AWREADY,
      m_axi_awready(1) => xbar_to_m01_couplers_AWREADY,
      m_axi_awready(0) => xbar_to_m00_couplers_AWREADY(0),
      m_axi_awregion(27 downto 24) => xbar_to_m06_couplers_AWREGION(27 downto 24),
      m_axi_awregion(23 downto 20) => xbar_to_m05_couplers_AWREGION(23 downto 20),
      m_axi_awregion(19 downto 16) => xbar_to_m04_couplers_AWREGION(19 downto 16),
      m_axi_awregion(15 downto 12) => xbar_to_m03_couplers_AWREGION(15 downto 12),
      m_axi_awregion(11 downto 8) => xbar_to_m02_couplers_AWREGION(11 downto 8),
      m_axi_awregion(7 downto 4) => xbar_to_m01_couplers_AWREGION(7 downto 4),
      m_axi_awregion(3 downto 0) => NLW_xbar_m_axi_awregion_UNCONNECTED(3 downto 0),
      m_axi_awsize(20 downto 18) => xbar_to_m06_couplers_AWSIZE(20 downto 18),
      m_axi_awsize(17 downto 15) => xbar_to_m05_couplers_AWSIZE(17 downto 15),
      m_axi_awsize(14 downto 12) => xbar_to_m04_couplers_AWSIZE(14 downto 12),
      m_axi_awsize(11 downto 9) => xbar_to_m03_couplers_AWSIZE(11 downto 9),
      m_axi_awsize(8 downto 6) => xbar_to_m02_couplers_AWSIZE(8 downto 6),
      m_axi_awsize(5 downto 3) => xbar_to_m01_couplers_AWSIZE(5 downto 3),
      m_axi_awsize(2 downto 0) => xbar_to_m00_couplers_AWSIZE(2 downto 0),
      m_axi_awvalid(6) => xbar_to_m06_couplers_AWVALID(6),
      m_axi_awvalid(5) => xbar_to_m05_couplers_AWVALID(5),
      m_axi_awvalid(4) => xbar_to_m04_couplers_AWVALID(4),
      m_axi_awvalid(3) => xbar_to_m03_couplers_AWVALID(3),
      m_axi_awvalid(2) => xbar_to_m02_couplers_AWVALID(2),
      m_axi_awvalid(1) => xbar_to_m01_couplers_AWVALID(1),
      m_axi_awvalid(0) => xbar_to_m00_couplers_AWVALID(0),
      m_axi_bid(83 downto 72) => xbar_to_m06_couplers_BID(11 downto 0),
      m_axi_bid(71 downto 60) => xbar_to_m05_couplers_BID(11 downto 0),
      m_axi_bid(59 downto 48) => xbar_to_m04_couplers_BID(11 downto 0),
      m_axi_bid(47 downto 36) => xbar_to_m03_couplers_BID(11 downto 0),
      m_axi_bid(35 downto 24) => xbar_to_m02_couplers_BID(11 downto 0),
      m_axi_bid(23 downto 12) => xbar_to_m01_couplers_BID(11 downto 0),
      m_axi_bid(11 downto 0) => xbar_to_m00_couplers_BID(11 downto 0),
      m_axi_bready(6) => xbar_to_m06_couplers_BREADY(6),
      m_axi_bready(5) => xbar_to_m05_couplers_BREADY(5),
      m_axi_bready(4) => xbar_to_m04_couplers_BREADY(4),
      m_axi_bready(3) => xbar_to_m03_couplers_BREADY(3),
      m_axi_bready(2) => xbar_to_m02_couplers_BREADY(2),
      m_axi_bready(1) => xbar_to_m01_couplers_BREADY(1),
      m_axi_bready(0) => xbar_to_m00_couplers_BREADY(0),
      m_axi_bresp(13 downto 12) => xbar_to_m06_couplers_BRESP(1 downto 0),
      m_axi_bresp(11 downto 10) => xbar_to_m05_couplers_BRESP(1 downto 0),
      m_axi_bresp(9 downto 8) => xbar_to_m04_couplers_BRESP(1 downto 0),
      m_axi_bresp(7 downto 6) => xbar_to_m03_couplers_BRESP(1 downto 0),
      m_axi_bresp(5 downto 4) => xbar_to_m02_couplers_BRESP(1 downto 0),
      m_axi_bresp(3 downto 2) => xbar_to_m01_couplers_BRESP(1 downto 0),
      m_axi_bresp(1 downto 0) => xbar_to_m00_couplers_BRESP(1 downto 0),
      m_axi_bvalid(6) => xbar_to_m06_couplers_BVALID,
      m_axi_bvalid(5) => xbar_to_m05_couplers_BVALID,
      m_axi_bvalid(4) => xbar_to_m04_couplers_BVALID,
      m_axi_bvalid(3) => xbar_to_m03_couplers_BVALID,
      m_axi_bvalid(2) => xbar_to_m02_couplers_BVALID,
      m_axi_bvalid(1) => xbar_to_m01_couplers_BVALID,
      m_axi_bvalid(0) => xbar_to_m00_couplers_BVALID(0),
      m_axi_rdata(223 downto 192) => xbar_to_m06_couplers_RDATA(31 downto 0),
      m_axi_rdata(191 downto 160) => xbar_to_m05_couplers_RDATA(31 downto 0),
      m_axi_rdata(159 downto 128) => xbar_to_m04_couplers_RDATA(31 downto 0),
      m_axi_rdata(127 downto 96) => xbar_to_m03_couplers_RDATA(31 downto 0),
      m_axi_rdata(95 downto 64) => xbar_to_m02_couplers_RDATA(31 downto 0),
      m_axi_rdata(63 downto 32) => xbar_to_m01_couplers_RDATA(31 downto 0),
      m_axi_rdata(31 downto 0) => xbar_to_m00_couplers_RDATA(31 downto 0),
      m_axi_rid(83 downto 72) => xbar_to_m06_couplers_RID(11 downto 0),
      m_axi_rid(71 downto 60) => xbar_to_m05_couplers_RID(11 downto 0),
      m_axi_rid(59 downto 48) => xbar_to_m04_couplers_RID(11 downto 0),
      m_axi_rid(47 downto 36) => xbar_to_m03_couplers_RID(11 downto 0),
      m_axi_rid(35 downto 24) => xbar_to_m02_couplers_RID(11 downto 0),
      m_axi_rid(23 downto 12) => xbar_to_m01_couplers_RID(11 downto 0),
      m_axi_rid(11 downto 0) => xbar_to_m00_couplers_RID(11 downto 0),
      m_axi_rlast(6) => xbar_to_m06_couplers_RLAST,
      m_axi_rlast(5) => xbar_to_m05_couplers_RLAST,
      m_axi_rlast(4) => xbar_to_m04_couplers_RLAST,
      m_axi_rlast(3) => xbar_to_m03_couplers_RLAST,
      m_axi_rlast(2) => xbar_to_m02_couplers_RLAST,
      m_axi_rlast(1) => xbar_to_m01_couplers_RLAST,
      m_axi_rlast(0) => xbar_to_m00_couplers_RLAST(0),
      m_axi_rready(6) => xbar_to_m06_couplers_RREADY(6),
      m_axi_rready(5) => xbar_to_m05_couplers_RREADY(5),
      m_axi_rready(4) => xbar_to_m04_couplers_RREADY(4),
      m_axi_rready(3) => xbar_to_m03_couplers_RREADY(3),
      m_axi_rready(2) => xbar_to_m02_couplers_RREADY(2),
      m_axi_rready(1) => xbar_to_m01_couplers_RREADY(1),
      m_axi_rready(0) => xbar_to_m00_couplers_RREADY(0),
      m_axi_rresp(13 downto 12) => xbar_to_m06_couplers_RRESP(1 downto 0),
      m_axi_rresp(11 downto 10) => xbar_to_m05_couplers_RRESP(1 downto 0),
      m_axi_rresp(9 downto 8) => xbar_to_m04_couplers_RRESP(1 downto 0),
      m_axi_rresp(7 downto 6) => xbar_to_m03_couplers_RRESP(1 downto 0),
      m_axi_rresp(5 downto 4) => xbar_to_m02_couplers_RRESP(1 downto 0),
      m_axi_rresp(3 downto 2) => xbar_to_m01_couplers_RRESP(1 downto 0),
      m_axi_rresp(1 downto 0) => xbar_to_m00_couplers_RRESP(1 downto 0),
      m_axi_rvalid(6) => xbar_to_m06_couplers_RVALID,
      m_axi_rvalid(5) => xbar_to_m05_couplers_RVALID,
      m_axi_rvalid(4) => xbar_to_m04_couplers_RVALID,
      m_axi_rvalid(3) => xbar_to_m03_couplers_RVALID,
      m_axi_rvalid(2) => xbar_to_m02_couplers_RVALID,
      m_axi_rvalid(1) => xbar_to_m01_couplers_RVALID,
      m_axi_rvalid(0) => xbar_to_m00_couplers_RVALID(0),
      m_axi_wdata(223 downto 192) => xbar_to_m06_couplers_WDATA(223 downto 192),
      m_axi_wdata(191 downto 160) => xbar_to_m05_couplers_WDATA(191 downto 160),
      m_axi_wdata(159 downto 128) => xbar_to_m04_couplers_WDATA(159 downto 128),
      m_axi_wdata(127 downto 96) => xbar_to_m03_couplers_WDATA(127 downto 96),
      m_axi_wdata(95 downto 64) => xbar_to_m02_couplers_WDATA(95 downto 64),
      m_axi_wdata(63 downto 32) => xbar_to_m01_couplers_WDATA(63 downto 32),
      m_axi_wdata(31 downto 0) => xbar_to_m00_couplers_WDATA(31 downto 0),
      m_axi_wlast(6) => xbar_to_m06_couplers_WLAST(6),
      m_axi_wlast(5) => xbar_to_m05_couplers_WLAST(5),
      m_axi_wlast(4) => xbar_to_m04_couplers_WLAST(4),
      m_axi_wlast(3) => xbar_to_m03_couplers_WLAST(3),
      m_axi_wlast(2) => xbar_to_m02_couplers_WLAST(2),
      m_axi_wlast(1) => xbar_to_m01_couplers_WLAST(1),
      m_axi_wlast(0) => xbar_to_m00_couplers_WLAST(0),
      m_axi_wready(6) => xbar_to_m06_couplers_WREADY,
      m_axi_wready(5) => xbar_to_m05_couplers_WREADY,
      m_axi_wready(4) => xbar_to_m04_couplers_WREADY,
      m_axi_wready(3) => xbar_to_m03_couplers_WREADY,
      m_axi_wready(2) => xbar_to_m02_couplers_WREADY,
      m_axi_wready(1) => xbar_to_m01_couplers_WREADY,
      m_axi_wready(0) => xbar_to_m00_couplers_WREADY(0),
      m_axi_wstrb(27 downto 24) => xbar_to_m06_couplers_WSTRB(27 downto 24),
      m_axi_wstrb(23 downto 20) => xbar_to_m05_couplers_WSTRB(23 downto 20),
      m_axi_wstrb(19 downto 16) => xbar_to_m04_couplers_WSTRB(19 downto 16),
      m_axi_wstrb(15 downto 12) => xbar_to_m03_couplers_WSTRB(15 downto 12),
      m_axi_wstrb(11 downto 8) => xbar_to_m02_couplers_WSTRB(11 downto 8),
      m_axi_wstrb(7 downto 4) => xbar_to_m01_couplers_WSTRB(7 downto 4),
      m_axi_wstrb(3 downto 0) => xbar_to_m00_couplers_WSTRB(3 downto 0),
      m_axi_wvalid(6) => xbar_to_m06_couplers_WVALID(6),
      m_axi_wvalid(5) => xbar_to_m05_couplers_WVALID(5),
      m_axi_wvalid(4) => xbar_to_m04_couplers_WVALID(4),
      m_axi_wvalid(3) => xbar_to_m03_couplers_WVALID(3),
      m_axi_wvalid(2) => xbar_to_m02_couplers_WVALID(2),
      m_axi_wvalid(1) => xbar_to_m01_couplers_WVALID(1),
      m_axi_wvalid(0) => xbar_to_m00_couplers_WVALID(0),
      s_axi_araddr(31 downto 0) => s00_couplers_to_xbar_ARADDR(31 downto 0),
      s_axi_arburst(1 downto 0) => s00_couplers_to_xbar_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => s00_couplers_to_xbar_ARCACHE(3 downto 0),
      s_axi_arid(11 downto 0) => s00_couplers_to_xbar_ARID(11 downto 0),
      s_axi_arlen(7 downto 0) => s00_couplers_to_xbar_ARLEN(7 downto 0),
      s_axi_arlock(0) => s00_couplers_to_xbar_ARLOCK(0),
      s_axi_arprot(2 downto 0) => s00_couplers_to_xbar_ARPROT(2 downto 0),
      s_axi_arqos(3 downto 0) => s00_couplers_to_xbar_ARQOS(3 downto 0),
      s_axi_arready(0) => s00_couplers_to_xbar_ARREADY(0),
      s_axi_arsize(2 downto 0) => s00_couplers_to_xbar_ARSIZE(2 downto 0),
      s_axi_arvalid(0) => s00_couplers_to_xbar_ARVALID,
      s_axi_awaddr(31 downto 0) => s00_couplers_to_xbar_AWADDR(31 downto 0),
      s_axi_awburst(1 downto 0) => s00_couplers_to_xbar_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => s00_couplers_to_xbar_AWCACHE(3 downto 0),
      s_axi_awid(11 downto 0) => s00_couplers_to_xbar_AWID(11 downto 0),
      s_axi_awlen(7 downto 0) => s00_couplers_to_xbar_AWLEN(7 downto 0),
      s_axi_awlock(0) => s00_couplers_to_xbar_AWLOCK(0),
      s_axi_awprot(2 downto 0) => s00_couplers_to_xbar_AWPROT(2 downto 0),
      s_axi_awqos(3 downto 0) => s00_couplers_to_xbar_AWQOS(3 downto 0),
      s_axi_awready(0) => s00_couplers_to_xbar_AWREADY(0),
      s_axi_awsize(2 downto 0) => s00_couplers_to_xbar_AWSIZE(2 downto 0),
      s_axi_awvalid(0) => s00_couplers_to_xbar_AWVALID,
      s_axi_bid(11 downto 0) => s00_couplers_to_xbar_BID(11 downto 0),
      s_axi_bready(0) => s00_couplers_to_xbar_BREADY,
      s_axi_bresp(1 downto 0) => s00_couplers_to_xbar_BRESP(1 downto 0),
      s_axi_bvalid(0) => s00_couplers_to_xbar_BVALID(0),
      s_axi_rdata(31 downto 0) => s00_couplers_to_xbar_RDATA(31 downto 0),
      s_axi_rid(11 downto 0) => s00_couplers_to_xbar_RID(11 downto 0),
      s_axi_rlast(0) => s00_couplers_to_xbar_RLAST(0),
      s_axi_rready(0) => s00_couplers_to_xbar_RREADY,
      s_axi_rresp(1 downto 0) => s00_couplers_to_xbar_RRESP(1 downto 0),
      s_axi_rvalid(0) => s00_couplers_to_xbar_RVALID(0),
      s_axi_wdata(31 downto 0) => s00_couplers_to_xbar_WDATA(31 downto 0),
      s_axi_wlast(0) => s00_couplers_to_xbar_WLAST,
      s_axi_wready(0) => s00_couplers_to_xbar_WREADY(0),
      s_axi_wstrb(3 downto 0) => s00_couplers_to_xbar_WSTRB(3 downto 0),
      s_axi_wvalid(0) => s00_couplers_to_xbar_WVALID
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1 is
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=56,numReposBlks=47,numNonXlnxBlks=6,numHierBlks=9,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=6,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_zynq_ps_0 is
  port (
    TTC0_WAVE0_OUT : out STD_LOGIC;
    TTC0_WAVE1_OUT : out STD_LOGIC;
    TTC0_WAVE2_OUT : out STD_LOGIC;
    USB0_PORT_INDCTL : out STD_LOGIC_VECTOR ( 1 downto 0 );
    USB0_VBUS_PWRSELECT : out STD_LOGIC;
    USB0_VBUS_PWRFAULT : in STD_LOGIC;
    M_AXI_GP0_ARVALID : out STD_LOGIC;
    M_AXI_GP0_AWVALID : out STD_LOGIC;
    M_AXI_GP0_BREADY : out STD_LOGIC;
    M_AXI_GP0_RREADY : out STD_LOGIC;
    M_AXI_GP0_WLAST : out STD_LOGIC;
    M_AXI_GP0_WVALID : out STD_LOGIC;
    M_AXI_GP0_ARID : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_GP0_AWID : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_GP0_WID : out STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_GP0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_GP0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_GP0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_GP0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_GP0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_GP0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_GP0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_GP0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_ARLEN : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_AWLEN : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_GP0_ACLK : in STD_LOGIC;
    M_AXI_GP0_ARREADY : in STD_LOGIC;
    M_AXI_GP0_AWREADY : in STD_LOGIC;
    M_AXI_GP0_BVALID : in STD_LOGIC;
    M_AXI_GP0_RLAST : in STD_LOGIC;
    M_AXI_GP0_RVALID : in STD_LOGIC;
    M_AXI_GP0_WREADY : in STD_LOGIC;
    M_AXI_GP0_BID : in STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_GP0_RID : in STD_LOGIC_VECTOR ( 11 downto 0 );
    M_AXI_GP0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_GP0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    IRQ_F2P : in STD_LOGIC_VECTOR ( 5 downto 0 );
    FCLK_CLK0 : out STD_LOGIC;
    FCLK_RESET0_N : out STD_LOGIC;
    MIO : inout STD_LOGIC_VECTOR ( 53 downto 0 );
    DDR_CAS_n : inout STD_LOGIC;
    DDR_CKE : inout STD_LOGIC;
    DDR_Clk_n : inout STD_LOGIC;
    DDR_Clk : inout STD_LOGIC;
    DDR_CS_n : inout STD_LOGIC;
    DDR_DRSTB : inout STD_LOGIC;
    DDR_ODT : inout STD_LOGIC;
    DDR_RAS_n : inout STD_LOGIC;
    DDR_WEB : inout STD_LOGIC;
    DDR_BankAddr : inout STD_LOGIC_VECTOR ( 2 downto 0 );
    DDR_Addr : inout STD_LOGIC_VECTOR ( 14 downto 0 );
    DDR_VRN : inout STD_LOGIC;
    DDR_VRP : inout STD_LOGIC;
    DDR_DM : inout STD_LOGIC_VECTOR ( 3 downto 0 );
    DDR_DQ : inout STD_LOGIC_VECTOR ( 31 downto 0 );
    DDR_DQS_n : inout STD_LOGIC_VECTOR ( 3 downto 0 );
    DDR_DQS : inout STD_LOGIC_VECTOR ( 3 downto 0 );
    PS_SRSTB : inout STD_LOGIC;
    PS_CLK : inout STD_LOGIC;
    PS_PORB : inout STD_LOGIC
  );
  end component design_1_zynq_ps_0;
  component design_1_ps_reset_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_1_ps_reset_0;
  component design_1_axi_crossbar_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 119 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 255 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_awlock : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awcache : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axi_awqos : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awready : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_wdata : in STD_LOGIC_VECTOR ( 255 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wlast : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_wvalid : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_wready : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_bid : out STD_LOGIC_VECTOR ( 119 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_bvalid : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_bready : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arid : in STD_LOGIC_VECTOR ( 119 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 255 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_arlock : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arcache : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 23 downto 0 );
    s_axi_arqos : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_arvalid : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arready : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_rid : out STD_LOGIC_VECTOR ( 119 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 255 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_rlast : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_rvalid : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_rready : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awid : out STD_LOGIC_VECTOR ( 119 downto 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 255 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axi_awregion : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_awvalid : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awready : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_wdata : out STD_LOGIC_VECTOR ( 255 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wlast : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_wvalid : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_wready : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_bid : in STD_LOGIC_VECTOR ( 119 downto 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_bvalid : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_bready : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arid : out STD_LOGIC_VECTOR ( 119 downto 0 );
    m_axi_araddr : out STD_LOGIC_VECTOR ( 255 downto 0 );
    m_axi_arlen : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_arsize : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axi_arburst : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_arlock : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arcache : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arprot : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axi_arregion : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arqos : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_arvalid : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_arready : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_rid : in STD_LOGIC_VECTOR ( 119 downto 0 );
    m_axi_rdata : in STD_LOGIC_VECTOR ( 255 downto 0 );
    m_axi_rresp : in STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axi_rlast : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_rvalid : in STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_rready : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  end component design_1_axi_crossbar_0_0;
  component design_1_axi_bram_ctrl_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_0_0;
  component design_1_blk_mem_gen_0_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_0_0;
  component design_1_axi_bram_ctrl_1_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_1_0;
  component design_1_blk_mem_gen_1_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_1_0;
  component design_1_axi_bram_ctrl_2_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_2_0;
  component design_1_blk_mem_gen_2_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_2_0;
  component design_1_axi_bram_ctrl_3_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_3_0;
  component design_1_blk_mem_gen_3_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_3_0;
  component design_1_axi_bram_ctrl_4_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_4_0;
  component design_1_blk_mem_gen_4_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_4_0;
  component design_1_axi_bram_ctrl_5_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_5_0;
  component design_1_blk_mem_gen_5_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_5_0;
  component design_1_axi_bram_ctrl_6_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_6_0;
  component design_1_blk_mem_gen_6_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_6_0;
  component design_1_axi_bram_ctrl_7_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_awlock : in STD_LOGIC;
    s_axi_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wlast : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_arid : in STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 12 downto 0 );
    s_axi_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axi_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arlock : in STD_LOGIC;
    s_axi_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rid : out STD_LOGIC_VECTOR ( 14 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rlast : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    bram_rst_a : out STD_LOGIC;
    bram_clk_a : out STD_LOGIC;
    bram_en_a : out STD_LOGIC;
    bram_we_a : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_addr_a : out STD_LOGIC_VECTOR ( 12 downto 0 );
    bram_wrdata_a : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_rddata_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_1_axi_bram_ctrl_7_0;
  component design_1_blk_mem_gen_7_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_blk_mem_gen_7_0;
  component design_1_microblaze_0_0 is
  port (
    Clk : in STD_LOGIC;
    Reset : in STD_LOGIC;
    Interrupt : in STD_LOGIC;
    Interrupt_Address : in STD_LOGIC_VECTOR ( 0 to 31 );
    Interrupt_Ack : out STD_LOGIC_VECTOR ( 0 to 1 );
    Instr_Addr : out STD_LOGIC_VECTOR ( 0 to 31 );
    Instr : in STD_LOGIC_VECTOR ( 0 to 31 );
    IFetch : out STD_LOGIC;
    I_AS : out STD_LOGIC;
    IReady : in STD_LOGIC;
    IWAIT : in STD_LOGIC;
    ICE : in STD_LOGIC;
    IUE : in STD_LOGIC;
    Data_Addr : out STD_LOGIC_VECTOR ( 0 to 31 );
    Data_Read : in STD_LOGIC_VECTOR ( 0 to 31 );
    Data_Write : out STD_LOGIC_VECTOR ( 0 to 31 );
    D_AS : out STD_LOGIC;
    Read_Strobe : out STD_LOGIC;
    Write_Strobe : out STD_LOGIC;
    DReady : in STD_LOGIC;
    DWait : in STD_LOGIC;
    DCE : in STD_LOGIC;
    DUE : in STD_LOGIC;
    Byte_Enable : out STD_LOGIC_VECTOR ( 0 to 3 );
    Dbg_Clk : in STD_LOGIC;
    Dbg_TDI : in STD_LOGIC;
    Dbg_TDO : out STD_LOGIC;
    Dbg_Reg_En : in STD_LOGIC_VECTOR ( 0 to 7 );
    Dbg_Shift : in STD_LOGIC;
    Dbg_Capture : in STD_LOGIC;
    Dbg_Update : in STD_LOGIC;
    Debug_Rst : in STD_LOGIC;
    Dbg_Disable : in STD_LOGIC;
    M_AXI_DC_AWID : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_DC_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_DC_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_DC_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_DC_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_DC_AWLOCK : out STD_LOGIC;
    M_AXI_DC_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_DC_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_DC_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_DC_AWVALID : out STD_LOGIC;
    M_AXI_DC_AWREADY : in STD_LOGIC;
    M_AXI_DC_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_DC_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_DC_WLAST : out STD_LOGIC;
    M_AXI_DC_WVALID : out STD_LOGIC;
    M_AXI_DC_WREADY : in STD_LOGIC;
    M_AXI_DC_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_DC_BID : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_DC_BVALID : in STD_LOGIC;
    M_AXI_DC_BREADY : out STD_LOGIC;
    M_AXI_DC_ARID : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_DC_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_DC_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXI_DC_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_DC_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_DC_ARLOCK : out STD_LOGIC;
    M_AXI_DC_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_DC_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M_AXI_DC_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M_AXI_DC_ARVALID : out STD_LOGIC;
    M_AXI_DC_ARREADY : in STD_LOGIC;
    M_AXI_DC_RID : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXI_DC_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M_AXI_DC_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXI_DC_RLAST : in STD_LOGIC;
    M_AXI_DC_RVALID : in STD_LOGIC;
    M_AXI_DC_RREADY : out STD_LOGIC
  );
  end component design_1_microblaze_0_0;
  component design_1_mb0_ilmb_0 is
  port (
    LMB_Clk : in STD_LOGIC;
    SYS_Rst : in STD_LOGIC;
    LMB_Rst : out STD_LOGIC;
    M_ABus : in STD_LOGIC_VECTOR ( 0 to 31 );
    M_ReadStrobe : in STD_LOGIC;
    M_WriteStrobe : in STD_LOGIC;
    M_AddrStrobe : in STD_LOGIC;
    M_DBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    M_BE : in STD_LOGIC_VECTOR ( 0 to 3 );
    Sl_DBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    Sl_Ready : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_Wait : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_UE : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_CE : in STD_LOGIC_VECTOR ( 0 to 0 );
    LMB_ABus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_ReadStrobe : out STD_LOGIC;
    LMB_WriteStrobe : out STD_LOGIC;
    LMB_AddrStrobe : out STD_LOGIC;
    LMB_ReadDBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_WriteDBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_Ready : out STD_LOGIC;
    LMB_Wait : out STD_LOGIC;
    LMB_UE : out STD_LOGIC;
    LMB_CE : out STD_LOGIC;
    LMB_BE : out STD_LOGIC_VECTOR ( 0 to 3 )
  );
  end component design_1_mb0_ilmb_0;
  component design_1_mb0_dlmb_0 is
  port (
    LMB_Clk : in STD_LOGIC;
    SYS_Rst : in STD_LOGIC;
    LMB_Rst : out STD_LOGIC;
    M_ABus : in STD_LOGIC_VECTOR ( 0 to 31 );
    M_ReadStrobe : in STD_LOGIC;
    M_WriteStrobe : in STD_LOGIC;
    M_AddrStrobe : in STD_LOGIC;
    M_DBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    M_BE : in STD_LOGIC_VECTOR ( 0 to 3 );
    Sl_DBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    Sl_Ready : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_Wait : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_UE : in STD_LOGIC_VECTOR ( 0 to 0 );
    Sl_CE : in STD_LOGIC_VECTOR ( 0 to 0 );
    LMB_ABus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_ReadStrobe : out STD_LOGIC;
    LMB_WriteStrobe : out STD_LOGIC;
    LMB_AddrStrobe : out STD_LOGIC;
    LMB_ReadDBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_WriteDBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_Ready : out STD_LOGIC;
    LMB_Wait : out STD_LOGIC;
    LMB_UE : out STD_LOGIC;
    LMB_CE : out STD_LOGIC;
    LMB_BE : out STD_LOGIC_VECTOR ( 0 to 3 )
  );
  end component design_1_mb0_dlmb_0;
  component design_1_mb0_ilmb_ctrl_0 is
  port (
    LMB_Clk : in STD_LOGIC;
    LMB_Rst : in STD_LOGIC;
    LMB_ABus : in STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_WriteDBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_AddrStrobe : in STD_LOGIC;
    LMB_ReadStrobe : in STD_LOGIC;
    LMB_WriteStrobe : in STD_LOGIC;
    LMB_BE : in STD_LOGIC_VECTOR ( 0 to 3 );
    Sl_DBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    Sl_Ready : out STD_LOGIC;
    Sl_Wait : out STD_LOGIC;
    Sl_UE : out STD_LOGIC;
    Sl_CE : out STD_LOGIC;
    BRAM_Rst_A : out STD_LOGIC;
    BRAM_Clk_A : out STD_LOGIC;
    BRAM_Addr_A : out STD_LOGIC_VECTOR ( 0 to 31 );
    BRAM_EN_A : out STD_LOGIC;
    BRAM_WEN_A : out STD_LOGIC_VECTOR ( 0 to 3 );
    BRAM_Dout_A : out STD_LOGIC_VECTOR ( 0 to 31 );
    BRAM_Din_A : in STD_LOGIC_VECTOR ( 0 to 31 )
  );
  end component design_1_mb0_ilmb_ctrl_0;
  component design_1_mb0_dlmb_ctrl_0 is
  port (
    LMB_Clk : in STD_LOGIC;
    LMB_Rst : in STD_LOGIC;
    LMB_ABus : in STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_WriteDBus : in STD_LOGIC_VECTOR ( 0 to 31 );
    LMB_AddrStrobe : in STD_LOGIC;
    LMB_ReadStrobe : in STD_LOGIC;
    LMB_WriteStrobe : in STD_LOGIC;
    LMB_BE : in STD_LOGIC_VECTOR ( 0 to 3 );
    Sl_DBus : out STD_LOGIC_VECTOR ( 0 to 31 );
    Sl_Ready : out STD_LOGIC;
    Sl_Wait : out STD_LOGIC;
    Sl_UE : out STD_LOGIC;
    Sl_CE : out STD_LOGIC;
    BRAM_Rst_A : out STD_LOGIC;
    BRAM_Clk_A : out STD_LOGIC;
    BRAM_Addr_A : out STD_LOGIC_VECTOR ( 0 to 31 );
    BRAM_EN_A : out STD_LOGIC;
    BRAM_WEN_A : out STD_LOGIC_VECTOR ( 0 to 3 );
    BRAM_Dout_A : out STD_LOGIC_VECTOR ( 0 to 31 );
    BRAM_Din_A : in STD_LOGIC_VECTOR ( 0 to 31 )
  );
  end component design_1_mb0_dlmb_ctrl_0;
  component design_1_mb0_local_mem_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_mb0_local_mem_0;
  component design_1_mb_sc_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC
  );
  end component design_1_mb_sc_0_0;
  component design_1_matmul_0_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_0_0;
  component design_1_merge_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_0_0;
  component design_1_matmul_1_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_1_0;
  component design_1_merge_1_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_1_0;
  component design_1_matmul_2_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_2_0;
  component design_1_merge_2_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_2_0;
  component design_1_matmul_3_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_3_0;
  component design_1_merge_3_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_3_0;
  component design_1_matmul_4_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_4_0;
  component design_1_merge_4_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_4_0;
  component design_1_matmul_5_0 is
  port (
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_RREADY : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    m_axi_gmem0_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_AWVALID : out STD_LOGIC;
    m_axi_gmem0_AWREADY : in STD_LOGIC;
    m_axi_gmem0_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_WLAST : out STD_LOGIC;
    m_axi_gmem0_WVALID : out STD_LOGIC;
    m_axi_gmem0_WREADY : in STD_LOGIC;
    m_axi_gmem0_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_BVALID : in STD_LOGIC;
    m_axi_gmem0_BREADY : out STD_LOGIC;
    m_axi_gmem0_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem0_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem0_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem0_ARVALID : out STD_LOGIC;
    m_axi_gmem0_ARREADY : in STD_LOGIC;
    m_axi_gmem0_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem0_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem0_RLAST : in STD_LOGIC;
    m_axi_gmem0_RVALID : in STD_LOGIC;
    m_axi_gmem0_RREADY : out STD_LOGIC;
    m_axi_gmem1_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_AWVALID : out STD_LOGIC;
    m_axi_gmem1_AWREADY : in STD_LOGIC;
    m_axi_gmem1_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_WLAST : out STD_LOGIC;
    m_axi_gmem1_WVALID : out STD_LOGIC;
    m_axi_gmem1_WREADY : in STD_LOGIC;
    m_axi_gmem1_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_BVALID : in STD_LOGIC;
    m_axi_gmem1_BREADY : out STD_LOGIC;
    m_axi_gmem1_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem1_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem1_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem1_ARVALID : out STD_LOGIC;
    m_axi_gmem1_ARREADY : in STD_LOGIC;
    m_axi_gmem1_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem1_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem1_RLAST : in STD_LOGIC;
    m_axi_gmem1_RVALID : in STD_LOGIC;
    m_axi_gmem1_RREADY : out STD_LOGIC;
    m_axi_gmem2_AWADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_AWLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_AWSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_AWREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_AWQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_AWVALID : out STD_LOGIC;
    m_axi_gmem2_AWREADY : in STD_LOGIC;
    m_axi_gmem2_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_WLAST : out STD_LOGIC;
    m_axi_gmem2_WVALID : out STD_LOGIC;
    m_axi_gmem2_WREADY : in STD_LOGIC;
    m_axi_gmem2_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_BVALID : in STD_LOGIC;
    m_axi_gmem2_BREADY : out STD_LOGIC;
    m_axi_gmem2_ARADDR : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_ARLEN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_gmem2_ARSIZE : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARBURST : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARLOCK : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_ARREGION : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARCACHE : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARPROT : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_gmem2_ARQOS : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_gmem2_ARVALID : out STD_LOGIC;
    m_axi_gmem2_ARREADY : in STD_LOGIC;
    m_axi_gmem2_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_gmem2_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_gmem2_RLAST : in STD_LOGIC;
    m_axi_gmem2_RVALID : in STD_LOGIC;
    m_axi_gmem2_RREADY : out STD_LOGIC
  );
  end component design_1_matmul_5_0;
  component design_1_merge_5_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC;
    S01_AXI_awready : out STD_LOGIC;
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_wlast : in STD_LOGIC;
    S01_AXI_wvalid : in STD_LOGIC;
    S01_AXI_wready : out STD_LOGIC;
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC;
    S01_AXI_bready : in STD_LOGIC;
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC;
    S01_AXI_arready : out STD_LOGIC;
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC;
    S01_AXI_rvalid : out STD_LOGIC;
    S01_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC;
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC;
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC;
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC;
    S02_AXI_awready : out STD_LOGIC;
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_wlast : in STD_LOGIC;
    S02_AXI_wvalid : in STD_LOGIC;
    S02_AXI_wready : out STD_LOGIC;
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC;
    S02_AXI_bready : in STD_LOGIC;
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC;
    S02_AXI_arready : out STD_LOGIC;
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC;
    S02_AXI_rvalid : out STD_LOGIC;
    S02_AXI_rready : in STD_LOGIC
  );
  end component design_1_merge_5_0;
  component design_1_irq_concat_0 is
  port (
    In0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In1 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In2 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In3 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In4 : in STD_LOGIC_VECTOR ( 0 to 0 );
    In5 : in STD_LOGIC_VECTOR ( 0 to 0 );
    dout : out STD_LOGIC_VECTOR ( 5 downto 0 )
  );
  end component design_1_irq_concat_0;
  signal Conn1_ABUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn1_ADDRSTROBE : STD_LOGIC;
  signal Conn1_BE : STD_LOGIC_VECTOR ( 0 to 3 );
  signal Conn1_CE : STD_LOGIC;
  signal Conn1_READDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn1_READSTROBE : STD_LOGIC;
  signal Conn1_READY : STD_LOGIC;
  signal Conn1_UE : STD_LOGIC;
  signal Conn1_WAIT : STD_LOGIC;
  signal Conn1_WRITEDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn1_WRITESTROBE : STD_LOGIC;
  signal Conn_ABUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn_ADDRSTROBE : STD_LOGIC;
  signal Conn_BE : STD_LOGIC_VECTOR ( 0 to 3 );
  signal Conn_CE : STD_LOGIC;
  signal Conn_READDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn_READSTROBE : STD_LOGIC;
  signal Conn_READY : STD_LOGIC;
  signal Conn_UE : STD_LOGIC;
  signal Conn_WAIT : STD_LOGIC;
  signal Conn_WRITEDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal Conn_WRITESTROBE : STD_LOGIC;
  signal axi_bram_ctrl_0_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_0_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_0_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_0_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_0_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_0_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_0_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_1_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_1_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_1_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_1_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_1_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_1_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_1_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_2_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_2_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_2_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_2_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_2_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_2_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_2_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_3_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_3_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_3_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_3_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_3_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_3_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_3_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_4_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_4_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_4_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_4_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_4_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_4_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_4_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_5_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_5_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_5_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_5_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_5_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_5_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_5_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_6_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_6_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_6_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_6_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_6_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_6_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_6_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_bram_ctrl_7_BRAM_PORTA_ADDR : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal axi_bram_ctrl_7_BRAM_PORTA_CLK : STD_LOGIC;
  signal axi_bram_ctrl_7_BRAM_PORTA_DIN : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_7_BRAM_PORTA_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_bram_ctrl_7_BRAM_PORTA_EN : STD_LOGIC;
  signal axi_bram_ctrl_7_BRAM_PORTA_RST : STD_LOGIC;
  signal axi_bram_ctrl_7_BRAM_PORTA_WE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_crossbar_0_M00_AXI_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_crossbar_0_M00_AXI_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M00_AXI_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M00_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M00_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M00_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M00_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M00_AXI_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M00_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_crossbar_0_M00_AXI_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_crossbar_0_M01_AXI_ARADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal axi_crossbar_0_M01_AXI_ARBURST : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal axi_crossbar_0_M01_AXI_ARCACHE : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal axi_crossbar_0_M01_AXI_ARID : STD_LOGIC_VECTOR ( 29 downto 15 );
  signal axi_crossbar_0_M01_AXI_ARLEN : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal axi_crossbar_0_M01_AXI_ARLOCK : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_ARPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal axi_crossbar_0_M01_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_ARSIZE : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal axi_crossbar_0_M01_AXI_ARVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_AWADDR : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal axi_crossbar_0_M01_AXI_AWBURST : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal axi_crossbar_0_M01_AXI_AWCACHE : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal axi_crossbar_0_M01_AXI_AWID : STD_LOGIC_VECTOR ( 29 downto 15 );
  signal axi_crossbar_0_M01_AXI_AWLEN : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal axi_crossbar_0_M01_AXI_AWLOCK : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_AWPROT : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal axi_crossbar_0_M01_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_AWSIZE : STD_LOGIC_VECTOR ( 5 downto 3 );
  signal axi_crossbar_0_M01_AXI_AWVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M01_AXI_BREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M01_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M01_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M01_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_RREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M01_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_WDATA : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal axi_crossbar_0_M01_AXI_WLAST : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M01_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M01_AXI_WSTRB : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal axi_crossbar_0_M01_AXI_WVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal axi_crossbar_0_M02_AXI_ARADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal axi_crossbar_0_M02_AXI_ARBURST : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal axi_crossbar_0_M02_AXI_ARCACHE : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal axi_crossbar_0_M02_AXI_ARID : STD_LOGIC_VECTOR ( 44 downto 30 );
  signal axi_crossbar_0_M02_AXI_ARLEN : STD_LOGIC_VECTOR ( 23 downto 16 );
  signal axi_crossbar_0_M02_AXI_ARLOCK : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_ARPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal axi_crossbar_0_M02_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_ARSIZE : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal axi_crossbar_0_M02_AXI_ARVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_AWADDR : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal axi_crossbar_0_M02_AXI_AWBURST : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal axi_crossbar_0_M02_AXI_AWCACHE : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal axi_crossbar_0_M02_AXI_AWID : STD_LOGIC_VECTOR ( 44 downto 30 );
  signal axi_crossbar_0_M02_AXI_AWLEN : STD_LOGIC_VECTOR ( 23 downto 16 );
  signal axi_crossbar_0_M02_AXI_AWLOCK : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_AWPROT : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal axi_crossbar_0_M02_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_AWSIZE : STD_LOGIC_VECTOR ( 8 downto 6 );
  signal axi_crossbar_0_M02_AXI_AWVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M02_AXI_BREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M02_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M02_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M02_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_RREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M02_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_WDATA : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal axi_crossbar_0_M02_AXI_WLAST : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M02_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M02_AXI_WSTRB : STD_LOGIC_VECTOR ( 11 downto 8 );
  signal axi_crossbar_0_M02_AXI_WVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal axi_crossbar_0_M03_AXI_ARADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal axi_crossbar_0_M03_AXI_ARBURST : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal axi_crossbar_0_M03_AXI_ARCACHE : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal axi_crossbar_0_M03_AXI_ARID : STD_LOGIC_VECTOR ( 59 downto 45 );
  signal axi_crossbar_0_M03_AXI_ARLEN : STD_LOGIC_VECTOR ( 31 downto 24 );
  signal axi_crossbar_0_M03_AXI_ARLOCK : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_ARPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal axi_crossbar_0_M03_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_ARSIZE : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal axi_crossbar_0_M03_AXI_ARVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_AWADDR : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal axi_crossbar_0_M03_AXI_AWBURST : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal axi_crossbar_0_M03_AXI_AWCACHE : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal axi_crossbar_0_M03_AXI_AWID : STD_LOGIC_VECTOR ( 59 downto 45 );
  signal axi_crossbar_0_M03_AXI_AWLEN : STD_LOGIC_VECTOR ( 31 downto 24 );
  signal axi_crossbar_0_M03_AXI_AWLOCK : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_AWPROT : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal axi_crossbar_0_M03_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_AWSIZE : STD_LOGIC_VECTOR ( 11 downto 9 );
  signal axi_crossbar_0_M03_AXI_AWVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M03_AXI_BREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M03_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M03_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M03_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_RREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M03_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_WDATA : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal axi_crossbar_0_M03_AXI_WLAST : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M03_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M03_AXI_WSTRB : STD_LOGIC_VECTOR ( 15 downto 12 );
  signal axi_crossbar_0_M03_AXI_WVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal axi_crossbar_0_M04_AXI_ARADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal axi_crossbar_0_M04_AXI_ARBURST : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal axi_crossbar_0_M04_AXI_ARCACHE : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal axi_crossbar_0_M04_AXI_ARID : STD_LOGIC_VECTOR ( 74 downto 60 );
  signal axi_crossbar_0_M04_AXI_ARLEN : STD_LOGIC_VECTOR ( 39 downto 32 );
  signal axi_crossbar_0_M04_AXI_ARLOCK : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_ARPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal axi_crossbar_0_M04_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_ARSIZE : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal axi_crossbar_0_M04_AXI_ARVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_AWADDR : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal axi_crossbar_0_M04_AXI_AWBURST : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal axi_crossbar_0_M04_AXI_AWCACHE : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal axi_crossbar_0_M04_AXI_AWID : STD_LOGIC_VECTOR ( 74 downto 60 );
  signal axi_crossbar_0_M04_AXI_AWLEN : STD_LOGIC_VECTOR ( 39 downto 32 );
  signal axi_crossbar_0_M04_AXI_AWLOCK : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_AWPROT : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal axi_crossbar_0_M04_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_AWSIZE : STD_LOGIC_VECTOR ( 14 downto 12 );
  signal axi_crossbar_0_M04_AXI_AWVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M04_AXI_BREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M04_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M04_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M04_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_RREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M04_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_WDATA : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal axi_crossbar_0_M04_AXI_WLAST : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M04_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M04_AXI_WSTRB : STD_LOGIC_VECTOR ( 19 downto 16 );
  signal axi_crossbar_0_M04_AXI_WVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal axi_crossbar_0_M05_AXI_ARADDR : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal axi_crossbar_0_M05_AXI_ARBURST : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal axi_crossbar_0_M05_AXI_ARCACHE : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal axi_crossbar_0_M05_AXI_ARID : STD_LOGIC_VECTOR ( 89 downto 75 );
  signal axi_crossbar_0_M05_AXI_ARLEN : STD_LOGIC_VECTOR ( 47 downto 40 );
  signal axi_crossbar_0_M05_AXI_ARLOCK : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_ARPROT : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal axi_crossbar_0_M05_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_ARSIZE : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal axi_crossbar_0_M05_AXI_ARVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_AWADDR : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal axi_crossbar_0_M05_AXI_AWBURST : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal axi_crossbar_0_M05_AXI_AWCACHE : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal axi_crossbar_0_M05_AXI_AWID : STD_LOGIC_VECTOR ( 89 downto 75 );
  signal axi_crossbar_0_M05_AXI_AWLEN : STD_LOGIC_VECTOR ( 47 downto 40 );
  signal axi_crossbar_0_M05_AXI_AWLOCK : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_AWPROT : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal axi_crossbar_0_M05_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_AWSIZE : STD_LOGIC_VECTOR ( 17 downto 15 );
  signal axi_crossbar_0_M05_AXI_AWVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M05_AXI_BREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M05_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M05_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M05_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_RREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M05_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_WDATA : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal axi_crossbar_0_M05_AXI_WLAST : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M05_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M05_AXI_WSTRB : STD_LOGIC_VECTOR ( 23 downto 20 );
  signal axi_crossbar_0_M05_AXI_WVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal axi_crossbar_0_M06_AXI_ARADDR : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal axi_crossbar_0_M06_AXI_ARBURST : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal axi_crossbar_0_M06_AXI_ARCACHE : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal axi_crossbar_0_M06_AXI_ARID : STD_LOGIC_VECTOR ( 104 downto 90 );
  signal axi_crossbar_0_M06_AXI_ARLEN : STD_LOGIC_VECTOR ( 55 downto 48 );
  signal axi_crossbar_0_M06_AXI_ARLOCK : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_ARPROT : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal axi_crossbar_0_M06_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_ARSIZE : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal axi_crossbar_0_M06_AXI_ARVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_AWADDR : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal axi_crossbar_0_M06_AXI_AWBURST : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal axi_crossbar_0_M06_AXI_AWCACHE : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal axi_crossbar_0_M06_AXI_AWID : STD_LOGIC_VECTOR ( 104 downto 90 );
  signal axi_crossbar_0_M06_AXI_AWLEN : STD_LOGIC_VECTOR ( 55 downto 48 );
  signal axi_crossbar_0_M06_AXI_AWLOCK : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_AWPROT : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal axi_crossbar_0_M06_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_AWSIZE : STD_LOGIC_VECTOR ( 20 downto 18 );
  signal axi_crossbar_0_M06_AXI_AWVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M06_AXI_BREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M06_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M06_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M06_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_RREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M06_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_WDATA : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal axi_crossbar_0_M06_AXI_WLAST : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M06_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M06_AXI_WSTRB : STD_LOGIC_VECTOR ( 27 downto 24 );
  signal axi_crossbar_0_M06_AXI_WVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal axi_crossbar_0_M07_AXI_ARADDR : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal axi_crossbar_0_M07_AXI_ARBURST : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal axi_crossbar_0_M07_AXI_ARCACHE : STD_LOGIC_VECTOR ( 31 downto 28 );
  signal axi_crossbar_0_M07_AXI_ARID : STD_LOGIC_VECTOR ( 119 downto 105 );
  signal axi_crossbar_0_M07_AXI_ARLEN : STD_LOGIC_VECTOR ( 63 downto 56 );
  signal axi_crossbar_0_M07_AXI_ARLOCK : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_ARPROT : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal axi_crossbar_0_M07_AXI_ARREADY : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_ARSIZE : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal axi_crossbar_0_M07_AXI_ARVALID : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_AWADDR : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal axi_crossbar_0_M07_AXI_AWBURST : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal axi_crossbar_0_M07_AXI_AWCACHE : STD_LOGIC_VECTOR ( 31 downto 28 );
  signal axi_crossbar_0_M07_AXI_AWID : STD_LOGIC_VECTOR ( 119 downto 105 );
  signal axi_crossbar_0_M07_AXI_AWLEN : STD_LOGIC_VECTOR ( 63 downto 56 );
  signal axi_crossbar_0_M07_AXI_AWLOCK : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_AWPROT : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal axi_crossbar_0_M07_AXI_AWREADY : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_AWSIZE : STD_LOGIC_VECTOR ( 23 downto 21 );
  signal axi_crossbar_0_M07_AXI_AWVALID : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_BID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M07_AXI_BREADY : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M07_AXI_BVALID : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_crossbar_0_M07_AXI_RID : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal axi_crossbar_0_M07_AXI_RLAST : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_RREADY : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_crossbar_0_M07_AXI_RVALID : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_WDATA : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal axi_crossbar_0_M07_AXI_WLAST : STD_LOGIC_VECTOR ( 7 to 7 );
  signal axi_crossbar_0_M07_AXI_WREADY : STD_LOGIC;
  signal axi_crossbar_0_M07_AXI_WSTRB : STD_LOGIC_VECTOR ( 31 downto 28 );
  signal axi_crossbar_0_M07_AXI_WVALID : STD_LOGIC_VECTOR ( 7 to 7 );
  signal irq_concat_dout : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal matmul_0_interrupt : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_0_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_0_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_0_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_0_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_0_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_0_m_axi_gmem2_WVALID : STD_LOGIC;
  signal matmul_1_interrupt : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_1_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_1_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_1_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_1_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_1_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_1_m_axi_gmem2_WVALID : STD_LOGIC;
  signal matmul_2_interrupt : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_2_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_2_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_2_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_2_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_2_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_2_m_axi_gmem2_WVALID : STD_LOGIC;
  signal matmul_3_interrupt : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_3_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_3_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_3_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_3_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_3_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_3_m_axi_gmem2_WVALID : STD_LOGIC;
  signal matmul_4_interrupt : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_4_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_4_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_4_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_4_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_4_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_4_m_axi_gmem2_WVALID : STD_LOGIC;
  signal matmul_5_interrupt : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem0_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem0_ARREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem0_ARVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem0_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem0_AWREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem0_AWVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_BREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_BVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem0_RLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_RREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem0_RVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem0_WLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_WREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem0_WVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem1_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem1_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem1_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem1_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem1_ARREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem1_ARVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem1_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem1_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem1_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem1_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem1_AWREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem1_AWVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_BREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_BVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem1_RLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_RREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem1_RVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem1_WLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_WREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem1_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem1_WVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem2_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem2_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem2_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem2_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem2_ARREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem2_ARVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem2_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem2_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal matmul_5_m_axi_gmem2_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem2_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem2_AWREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal matmul_5_m_axi_gmem2_AWVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_BREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_BVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem2_RLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_RREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal matmul_5_m_axi_gmem2_RVALID : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal matmul_5_m_axi_gmem2_WLAST : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_WREADY : STD_LOGIC;
  signal matmul_5_m_axi_gmem2_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal matmul_5_m_axi_gmem2_WVALID : STD_LOGIC;
  signal mb0_dlmb_ctrl_BRAM_PORT_ADDR : STD_LOGIC_VECTOR ( 0 to 31 );
  signal mb0_dlmb_ctrl_BRAM_PORT_CLK : STD_LOGIC;
  signal mb0_dlmb_ctrl_BRAM_PORT_DIN : STD_LOGIC_VECTOR ( 0 to 31 );
  signal mb0_dlmb_ctrl_BRAM_PORT_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb0_dlmb_ctrl_BRAM_PORT_EN : STD_LOGIC;
  signal mb0_dlmb_ctrl_BRAM_PORT_RST : STD_LOGIC;
  signal mb0_dlmb_ctrl_BRAM_PORT_WE : STD_LOGIC_VECTOR ( 0 to 3 );
  signal mb0_ilmb_ctrl_BRAM_PORT_ADDR : STD_LOGIC_VECTOR ( 0 to 31 );
  signal mb0_ilmb_ctrl_BRAM_PORT_CLK : STD_LOGIC;
  signal mb0_ilmb_ctrl_BRAM_PORT_DIN : STD_LOGIC_VECTOR ( 0 to 31 );
  signal mb0_ilmb_ctrl_BRAM_PORT_DOUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb0_ilmb_ctrl_BRAM_PORT_EN : STD_LOGIC;
  signal mb0_ilmb_ctrl_BRAM_PORT_RST : STD_LOGIC;
  signal mb0_ilmb_ctrl_BRAM_PORT_WE : STD_LOGIC_VECTOR ( 0 to 3 );
  signal mb_sc_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb_sc_0_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal mb_sc_0_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mb_sc_0_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal mb_sc_0_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal mb_sc_0_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mb_sc_0_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal mb_sc_0_M00_AXI_ARVALID : STD_LOGIC;
  signal mb_sc_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb_sc_0_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal mb_sc_0_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mb_sc_0_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal mb_sc_0_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal mb_sc_0_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mb_sc_0_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal mb_sc_0_M00_AXI_AWVALID : STD_LOGIC;
  signal mb_sc_0_M00_AXI_BREADY : STD_LOGIC;
  signal mb_sc_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal mb_sc_0_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb_sc_0_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_RREADY : STD_LOGIC;
  signal mb_sc_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal mb_sc_0_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal mb_sc_0_M00_AXI_WLAST : STD_LOGIC;
  signal mb_sc_0_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mb_sc_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal mb_sc_0_M00_AXI_WVALID : STD_LOGIC;
  signal merge_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_0_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_0_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_0_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_0_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_0_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_0_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_0_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_0_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_0_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_0_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_0_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_0_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_0_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_0_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_0_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_0_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_0_M00_AXI_BREADY : STD_LOGIC;
  signal merge_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal merge_0_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 63 downto 32 );
  signal merge_0_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_RREADY : STD_LOGIC;
  signal merge_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal merge_0_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_0_M00_AXI_WLAST : STD_LOGIC;
  signal merge_0_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 1 to 1 );
  signal merge_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_0_M00_AXI_WVALID : STD_LOGIC;
  signal merge_1_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_1_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_1_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_1_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_1_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_1_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_1_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_1_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_1_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_1_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_1_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_1_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_1_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_1_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_1_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_1_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_1_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_1_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_1_M00_AXI_BREADY : STD_LOGIC;
  signal merge_1_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal merge_1_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 95 downto 64 );
  signal merge_1_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_RREADY : STD_LOGIC;
  signal merge_1_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal merge_1_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_1_M00_AXI_WLAST : STD_LOGIC;
  signal merge_1_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 2 to 2 );
  signal merge_1_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_1_M00_AXI_WVALID : STD_LOGIC;
  signal merge_2_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_2_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_2_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_2_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_2_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_2_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_2_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_2_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_2_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_2_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_2_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_2_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_2_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_2_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_2_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_2_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_2_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_2_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_2_M00_AXI_BREADY : STD_LOGIC;
  signal merge_2_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal merge_2_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 127 downto 96 );
  signal merge_2_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_RREADY : STD_LOGIC;
  signal merge_2_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal merge_2_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_2_M00_AXI_WLAST : STD_LOGIC;
  signal merge_2_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 3 to 3 );
  signal merge_2_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_2_M00_AXI_WVALID : STD_LOGIC;
  signal merge_3_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_3_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_3_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_3_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_3_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_3_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_3_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_3_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_3_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_3_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_3_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_3_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_3_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_3_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_3_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_3_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_3_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_3_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_3_M00_AXI_BREADY : STD_LOGIC;
  signal merge_3_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal merge_3_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 159 downto 128 );
  signal merge_3_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_RREADY : STD_LOGIC;
  signal merge_3_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 9 downto 8 );
  signal merge_3_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_3_M00_AXI_WLAST : STD_LOGIC;
  signal merge_3_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 4 to 4 );
  signal merge_3_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_3_M00_AXI_WVALID : STD_LOGIC;
  signal merge_4_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_4_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_4_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_4_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_4_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_4_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_4_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_4_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_4_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_4_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_4_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_4_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_4_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_4_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_4_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_4_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_4_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_4_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_4_M00_AXI_BREADY : STD_LOGIC;
  signal merge_4_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal merge_4_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 191 downto 160 );
  signal merge_4_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_RREADY : STD_LOGIC;
  signal merge_4_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal merge_4_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_4_M00_AXI_WLAST : STD_LOGIC;
  signal merge_4_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 5 to 5 );
  signal merge_4_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_4_M00_AXI_WVALID : STD_LOGIC;
  signal merge_5_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_5_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_5_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_5_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_5_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_5_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_5_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_5_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_5_M00_AXI_ARVALID : STD_LOGIC;
  signal merge_5_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_5_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal merge_5_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_5_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal merge_5_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal merge_5_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_5_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_5_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal merge_5_M00_AXI_AWVALID : STD_LOGIC;
  signal merge_5_M00_AXI_BREADY : STD_LOGIC;
  signal merge_5_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal merge_5_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 223 downto 192 );
  signal merge_5_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_RREADY : STD_LOGIC;
  signal merge_5_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 13 downto 12 );
  signal merge_5_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal merge_5_M00_AXI_WLAST : STD_LOGIC;
  signal merge_5_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 6 to 6 );
  signal merge_5_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal merge_5_M00_AXI_WVALID : STD_LOGIC;
  signal microblaze_0_DLMB_ABUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal microblaze_0_DLMB_ADDRSTROBE : STD_LOGIC;
  signal microblaze_0_DLMB_BE : STD_LOGIC_VECTOR ( 0 to 3 );
  signal microblaze_0_DLMB_CE : STD_LOGIC;
  signal microblaze_0_DLMB_READDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal microblaze_0_DLMB_READSTROBE : STD_LOGIC;
  signal microblaze_0_DLMB_READY : STD_LOGIC;
  signal microblaze_0_DLMB_UE : STD_LOGIC;
  signal microblaze_0_DLMB_WAIT : STD_LOGIC;
  signal microblaze_0_DLMB_WRITEDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal microblaze_0_DLMB_WRITESTROBE : STD_LOGIC;
  signal microblaze_0_ILMB_ABUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal microblaze_0_ILMB_ADDRSTROBE : STD_LOGIC;
  signal microblaze_0_ILMB_CE : STD_LOGIC;
  signal microblaze_0_ILMB_READDBUS : STD_LOGIC_VECTOR ( 0 to 31 );
  signal microblaze_0_ILMB_READSTROBE : STD_LOGIC;
  signal microblaze_0_ILMB_READY : STD_LOGIC;
  signal microblaze_0_ILMB_UE : STD_LOGIC;
  signal microblaze_0_ILMB_WAIT : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal microblaze_0_M_AXI_DC_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal microblaze_0_M_AXI_DC_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal microblaze_0_M_AXI_DC_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal microblaze_0_M_AXI_DC_ARLOCK : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal microblaze_0_M_AXI_DC_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal microblaze_0_M_AXI_DC_ARREADY : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal microblaze_0_M_AXI_DC_ARVALID : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal microblaze_0_M_AXI_DC_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal microblaze_0_M_AXI_DC_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal microblaze_0_M_AXI_DC_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal microblaze_0_M_AXI_DC_AWLOCK : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal microblaze_0_M_AXI_DC_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal microblaze_0_M_AXI_DC_AWREADY : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal microblaze_0_M_AXI_DC_AWVALID : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_BREADY : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal microblaze_0_M_AXI_DC_BVALID : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal microblaze_0_M_AXI_DC_RLAST : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_RREADY : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal microblaze_0_M_AXI_DC_RVALID : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal microblaze_0_M_AXI_DC_WLAST : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_WREADY : STD_LOGIC;
  signal microblaze_0_M_AXI_DC_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal microblaze_0_M_AXI_DC_WVALID : STD_LOGIC;
  signal ps_axi_periph_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M00_AXI_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal ps_axi_periph_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M00_AXI_ARREADY : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_M00_AXI_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M00_AXI_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal ps_axi_periph_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal ps_axi_periph_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M00_AXI_AWREADY : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal ps_axi_periph_M00_AXI_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_BID : STD_LOGIC_VECTOR ( 119 downto 105 );
  signal ps_axi_periph_M00_AXI_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal ps_axi_periph_M00_AXI_BVALID : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 255 downto 224 );
  signal ps_axi_periph_M00_AXI_RID : STD_LOGIC_VECTOR ( 119 downto 105 );
  signal ps_axi_periph_M00_AXI_RLAST : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal ps_axi_periph_M00_AXI_RVALID : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M00_AXI_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M00_AXI_WREADY : STD_LOGIC_VECTOR ( 7 to 7 );
  signal ps_axi_periph_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M00_AXI_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_axi_periph_M01_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M01_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M01_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M01_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M01_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M01_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M01_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M01_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M01_AXI_WVALID : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M02_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M02_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M02_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M02_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M02_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M02_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M02_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M02_AXI_WVALID : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M03_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M03_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M03_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M03_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M03_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M03_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M03_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M03_AXI_WVALID : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M04_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M04_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M04_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M04_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M04_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M04_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M04_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M04_AXI_WVALID : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M05_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M05_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M05_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M05_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M05_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M05_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M05_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M05_AXI_WVALID : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M06_AXI_ARREADY : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_ARVALID : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M06_AXI_AWREADY : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_AWVALID : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_BREADY : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M06_AXI_BVALID : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M06_AXI_RREADY : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal ps_axi_periph_M06_AXI_RVALID : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal ps_axi_periph_M06_AXI_WREADY : STD_LOGIC;
  signal ps_axi_periph_M06_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal ps_axi_periph_M06_AXI_WVALID : STD_LOGIC;
  signal ps_reset_bus_struct_reset : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ps_reset_mb_reset : STD_LOGIC;
  signal ps_reset_peripheral_aresetn : STD_LOGIC_VECTOR ( 0 to 0 );
  signal zynq_ps_FCLK_CLK0 : STD_LOGIC;
  signal zynq_ps_FCLK_RESET0_N : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_ARADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARREADY : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal zynq_ps_M_AXI_GP0_ARVALID : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_AWADDR : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWLEN : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWLOCK : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWREADY : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal zynq_ps_M_AXI_GP0_AWVALID : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_BID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal zynq_ps_M_AXI_GP0_BREADY : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_BVALID : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal zynq_ps_M_AXI_GP0_RID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal zynq_ps_M_AXI_GP0_RLAST : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_RREADY : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal zynq_ps_M_AXI_GP0_RVALID : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal zynq_ps_M_AXI_GP0_WID : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal zynq_ps_M_AXI_GP0_WLAST : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_WREADY : STD_LOGIC;
  signal zynq_ps_M_AXI_GP0_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal zynq_ps_M_AXI_GP0_WVALID : STD_LOGIC;
  signal NLW_axi_crossbar_0_m_axi_arqos_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_axi_crossbar_0_m_axi_arregion_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_axi_crossbar_0_m_axi_awqos_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_axi_crossbar_0_m_axi_awregion_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_axi_crossbar_0_s_axi_bid_UNCONNECTED : STD_LOGIC_VECTOR ( 104 downto 0 );
  signal NLW_axi_crossbar_0_s_axi_rid_UNCONNECTED : STD_LOGIC_VECTOR ( 104 downto 0 );
  signal NLW_blk_mem_gen_0_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_0_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_0_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_1_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_1_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_1_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_2_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_2_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_2_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_3_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_3_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_3_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_4_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_4_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_4_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_5_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_5_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_5_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_6_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_6_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_6_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_blk_mem_gen_7_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_7_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_blk_mem_gen_7_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_matmul_0_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_0_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_0_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_0_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_0_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_0_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_1_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_2_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_3_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_4_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem0_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem0_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem1_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem1_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem2_ARREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_matmul_5_m_axi_gmem2_AWREGION_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_mb0_dlmb_LMB_Rst_UNCONNECTED : STD_LOGIC;
  signal NLW_mb0_ilmb_LMB_Rst_UNCONNECTED : STD_LOGIC;
  signal NLW_mb0_local_mem_rsta_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_mb0_local_mem_rstb_busy_UNCONNECTED : STD_LOGIC;
  signal NLW_microblaze_0_Dbg_TDO_UNCONNECTED : STD_LOGIC;
  signal NLW_microblaze_0_Interrupt_Ack_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 1 );
  signal NLW_microblaze_0_M_AXI_DC_ARID_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_microblaze_0_M_AXI_DC_AWID_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_ps_reset_interconnect_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_ps_reset_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_zynq_ps_DDR_CAS_n_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_CKE_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_CS_n_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_Clk_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_Clk_n_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_DRSTB_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_ODT_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_RAS_n_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_VRN_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_VRP_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_WEB_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_PS_CLK_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_PS_PORB_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_PS_SRSTB_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_TTC0_WAVE0_OUT_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_TTC0_WAVE1_OUT_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_TTC0_WAVE2_OUT_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_USB0_VBUS_PWRSELECT_UNCONNECTED : STD_LOGIC;
  signal NLW_zynq_ps_DDR_Addr_UNCONNECTED : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal NLW_zynq_ps_DDR_BankAddr_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_zynq_ps_DDR_DM_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_zynq_ps_DDR_DQ_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_zynq_ps_DDR_DQS_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_zynq_ps_DDR_DQS_n_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_zynq_ps_MIO_UNCONNECTED : STD_LOGIC_VECTOR ( 53 downto 0 );
  signal NLW_zynq_ps_USB0_PORT_INDCTL_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute BMM_INFO_ADDRESS_SPACE : string;
  attribute BMM_INFO_ADDRESS_SPACE of mb0_dlmb_ctrl : label is "byte  0x00000000 32 > design_1 mb0_local_mem";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of mb0_dlmb_ctrl : label is "yes";
  attribute BMM_INFO_PROCESSOR : string;
  attribute BMM_INFO_PROCESSOR of microblaze_0 : label is "microblaze-le > design_1 mb0_dlmb_ctrl";
  attribute KEEP_HIERARCHY of microblaze_0 : label is "yes";
begin
axi_bram_ctrl_0: component design_1_axi_bram_ctrl_0_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_0_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_0_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_0_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M00_AXI_ARADDR(12 downto 0),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M00_AXI_ARBURST(1 downto 0),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M00_AXI_ARCACHE(3 downto 0),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M00_AXI_ARID(14 downto 0),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlock => axi_crossbar_0_M00_AXI_ARLOCK(0),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M00_AXI_ARPROT(2 downto 0),
      s_axi_arready => axi_crossbar_0_M00_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arvalid => axi_crossbar_0_M00_AXI_ARVALID(0),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M00_AXI_AWADDR(12 downto 0),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M00_AXI_AWBURST(1 downto 0),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M00_AXI_AWID(14 downto 0),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlock => axi_crossbar_0_M00_AXI_AWLOCK(0),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M00_AXI_AWPROT(2 downto 0),
      s_axi_awready => axi_crossbar_0_M00_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awvalid => axi_crossbar_0_M00_AXI_AWVALID(0),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M00_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M00_AXI_BREADY(0),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M00_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M00_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M00_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M00_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M00_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M00_AXI_RREADY(0),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M00_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M00_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M00_AXI_WDATA(31 downto 0),
      s_axi_wlast => axi_crossbar_0_M00_AXI_WLAST(0),
      s_axi_wready => axi_crossbar_0_M00_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M00_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => axi_crossbar_0_M00_AXI_WVALID(0)
    );
axi_bram_ctrl_1: component design_1_axi_bram_ctrl_1_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_1_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_1_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_1_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M01_AXI_ARADDR(44 downto 32),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M01_AXI_ARBURST(3 downto 2),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M01_AXI_ARCACHE(7 downto 4),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M01_AXI_ARID(29 downto 15),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M01_AXI_ARLEN(15 downto 8),
      s_axi_arlock => axi_crossbar_0_M01_AXI_ARLOCK(1),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M01_AXI_ARPROT(5 downto 3),
      s_axi_arready => axi_crossbar_0_M01_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M01_AXI_ARSIZE(5 downto 3),
      s_axi_arvalid => axi_crossbar_0_M01_AXI_ARVALID(1),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M01_AXI_AWADDR(44 downto 32),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M01_AXI_AWBURST(3 downto 2),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M01_AXI_AWCACHE(7 downto 4),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M01_AXI_AWID(29 downto 15),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M01_AXI_AWLEN(15 downto 8),
      s_axi_awlock => axi_crossbar_0_M01_AXI_AWLOCK(1),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M01_AXI_AWPROT(5 downto 3),
      s_axi_awready => axi_crossbar_0_M01_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M01_AXI_AWSIZE(5 downto 3),
      s_axi_awvalid => axi_crossbar_0_M01_AXI_AWVALID(1),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M01_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M01_AXI_BREADY(1),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M01_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M01_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M01_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M01_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M01_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M01_AXI_RREADY(1),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M01_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M01_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M01_AXI_WDATA(63 downto 32),
      s_axi_wlast => axi_crossbar_0_M01_AXI_WLAST(1),
      s_axi_wready => axi_crossbar_0_M01_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M01_AXI_WSTRB(7 downto 4),
      s_axi_wvalid => axi_crossbar_0_M01_AXI_WVALID(1)
    );
axi_bram_ctrl_2: component design_1_axi_bram_ctrl_2_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_2_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_2_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_2_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M02_AXI_ARADDR(76 downto 64),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M02_AXI_ARBURST(5 downto 4),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M02_AXI_ARCACHE(11 downto 8),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M02_AXI_ARID(44 downto 30),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M02_AXI_ARLEN(23 downto 16),
      s_axi_arlock => axi_crossbar_0_M02_AXI_ARLOCK(2),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M02_AXI_ARPROT(8 downto 6),
      s_axi_arready => axi_crossbar_0_M02_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M02_AXI_ARSIZE(8 downto 6),
      s_axi_arvalid => axi_crossbar_0_M02_AXI_ARVALID(2),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M02_AXI_AWADDR(76 downto 64),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M02_AXI_AWBURST(5 downto 4),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M02_AXI_AWCACHE(11 downto 8),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M02_AXI_AWID(44 downto 30),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M02_AXI_AWLEN(23 downto 16),
      s_axi_awlock => axi_crossbar_0_M02_AXI_AWLOCK(2),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M02_AXI_AWPROT(8 downto 6),
      s_axi_awready => axi_crossbar_0_M02_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M02_AXI_AWSIZE(8 downto 6),
      s_axi_awvalid => axi_crossbar_0_M02_AXI_AWVALID(2),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M02_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M02_AXI_BREADY(2),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M02_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M02_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M02_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M02_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M02_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M02_AXI_RREADY(2),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M02_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M02_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M02_AXI_WDATA(95 downto 64),
      s_axi_wlast => axi_crossbar_0_M02_AXI_WLAST(2),
      s_axi_wready => axi_crossbar_0_M02_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M02_AXI_WSTRB(11 downto 8),
      s_axi_wvalid => axi_crossbar_0_M02_AXI_WVALID(2)
    );
axi_bram_ctrl_3: component design_1_axi_bram_ctrl_3_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_3_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_3_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_3_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M03_AXI_ARADDR(108 downto 96),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M03_AXI_ARBURST(7 downto 6),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M03_AXI_ARCACHE(15 downto 12),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M03_AXI_ARID(59 downto 45),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M03_AXI_ARLEN(31 downto 24),
      s_axi_arlock => axi_crossbar_0_M03_AXI_ARLOCK(3),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M03_AXI_ARPROT(11 downto 9),
      s_axi_arready => axi_crossbar_0_M03_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M03_AXI_ARSIZE(11 downto 9),
      s_axi_arvalid => axi_crossbar_0_M03_AXI_ARVALID(3),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M03_AXI_AWADDR(108 downto 96),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M03_AXI_AWBURST(7 downto 6),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M03_AXI_AWCACHE(15 downto 12),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M03_AXI_AWID(59 downto 45),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M03_AXI_AWLEN(31 downto 24),
      s_axi_awlock => axi_crossbar_0_M03_AXI_AWLOCK(3),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M03_AXI_AWPROT(11 downto 9),
      s_axi_awready => axi_crossbar_0_M03_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M03_AXI_AWSIZE(11 downto 9),
      s_axi_awvalid => axi_crossbar_0_M03_AXI_AWVALID(3),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M03_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M03_AXI_BREADY(3),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M03_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M03_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M03_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M03_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M03_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M03_AXI_RREADY(3),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M03_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M03_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M03_AXI_WDATA(127 downto 96),
      s_axi_wlast => axi_crossbar_0_M03_AXI_WLAST(3),
      s_axi_wready => axi_crossbar_0_M03_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M03_AXI_WSTRB(15 downto 12),
      s_axi_wvalid => axi_crossbar_0_M03_AXI_WVALID(3)
    );
axi_bram_ctrl_4: component design_1_axi_bram_ctrl_4_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_4_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_4_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_4_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M04_AXI_ARADDR(140 downto 128),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M04_AXI_ARBURST(9 downto 8),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M04_AXI_ARCACHE(19 downto 16),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M04_AXI_ARID(74 downto 60),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M04_AXI_ARLEN(39 downto 32),
      s_axi_arlock => axi_crossbar_0_M04_AXI_ARLOCK(4),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M04_AXI_ARPROT(14 downto 12),
      s_axi_arready => axi_crossbar_0_M04_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M04_AXI_ARSIZE(14 downto 12),
      s_axi_arvalid => axi_crossbar_0_M04_AXI_ARVALID(4),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M04_AXI_AWADDR(140 downto 128),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M04_AXI_AWBURST(9 downto 8),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M04_AXI_AWCACHE(19 downto 16),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M04_AXI_AWID(74 downto 60),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M04_AXI_AWLEN(39 downto 32),
      s_axi_awlock => axi_crossbar_0_M04_AXI_AWLOCK(4),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M04_AXI_AWPROT(14 downto 12),
      s_axi_awready => axi_crossbar_0_M04_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M04_AXI_AWSIZE(14 downto 12),
      s_axi_awvalid => axi_crossbar_0_M04_AXI_AWVALID(4),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M04_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M04_AXI_BREADY(4),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M04_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M04_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M04_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M04_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M04_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M04_AXI_RREADY(4),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M04_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M04_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M04_AXI_WDATA(159 downto 128),
      s_axi_wlast => axi_crossbar_0_M04_AXI_WLAST(4),
      s_axi_wready => axi_crossbar_0_M04_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M04_AXI_WSTRB(19 downto 16),
      s_axi_wvalid => axi_crossbar_0_M04_AXI_WVALID(4)
    );
axi_bram_ctrl_5: component design_1_axi_bram_ctrl_5_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_5_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_5_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_5_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M05_AXI_ARADDR(172 downto 160),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M05_AXI_ARBURST(11 downto 10),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M05_AXI_ARCACHE(23 downto 20),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M05_AXI_ARID(89 downto 75),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M05_AXI_ARLEN(47 downto 40),
      s_axi_arlock => axi_crossbar_0_M05_AXI_ARLOCK(5),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M05_AXI_ARPROT(17 downto 15),
      s_axi_arready => axi_crossbar_0_M05_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M05_AXI_ARSIZE(17 downto 15),
      s_axi_arvalid => axi_crossbar_0_M05_AXI_ARVALID(5),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M05_AXI_AWADDR(172 downto 160),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M05_AXI_AWBURST(11 downto 10),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M05_AXI_AWCACHE(23 downto 20),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M05_AXI_AWID(89 downto 75),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M05_AXI_AWLEN(47 downto 40),
      s_axi_awlock => axi_crossbar_0_M05_AXI_AWLOCK(5),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M05_AXI_AWPROT(17 downto 15),
      s_axi_awready => axi_crossbar_0_M05_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M05_AXI_AWSIZE(17 downto 15),
      s_axi_awvalid => axi_crossbar_0_M05_AXI_AWVALID(5),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M05_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M05_AXI_BREADY(5),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M05_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M05_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M05_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M05_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M05_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M05_AXI_RREADY(5),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M05_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M05_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M05_AXI_WDATA(191 downto 160),
      s_axi_wlast => axi_crossbar_0_M05_AXI_WLAST(5),
      s_axi_wready => axi_crossbar_0_M05_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M05_AXI_WSTRB(23 downto 20),
      s_axi_wvalid => axi_crossbar_0_M05_AXI_WVALID(5)
    );
axi_bram_ctrl_6: component design_1_axi_bram_ctrl_6_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_6_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_6_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_6_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M06_AXI_ARADDR(204 downto 192),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M06_AXI_ARBURST(13 downto 12),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M06_AXI_ARCACHE(27 downto 24),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M06_AXI_ARID(104 downto 90),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M06_AXI_ARLEN(55 downto 48),
      s_axi_arlock => axi_crossbar_0_M06_AXI_ARLOCK(6),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M06_AXI_ARPROT(20 downto 18),
      s_axi_arready => axi_crossbar_0_M06_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M06_AXI_ARSIZE(20 downto 18),
      s_axi_arvalid => axi_crossbar_0_M06_AXI_ARVALID(6),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M06_AXI_AWADDR(204 downto 192),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M06_AXI_AWBURST(13 downto 12),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M06_AXI_AWCACHE(27 downto 24),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M06_AXI_AWID(104 downto 90),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M06_AXI_AWLEN(55 downto 48),
      s_axi_awlock => axi_crossbar_0_M06_AXI_AWLOCK(6),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M06_AXI_AWPROT(20 downto 18),
      s_axi_awready => axi_crossbar_0_M06_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M06_AXI_AWSIZE(20 downto 18),
      s_axi_awvalid => axi_crossbar_0_M06_AXI_AWVALID(6),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M06_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M06_AXI_BREADY(6),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M06_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M06_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M06_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M06_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M06_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M06_AXI_RREADY(6),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M06_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M06_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M06_AXI_WDATA(223 downto 192),
      s_axi_wlast => axi_crossbar_0_M06_AXI_WLAST(6),
      s_axi_wready => axi_crossbar_0_M06_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M06_AXI_WSTRB(27 downto 24),
      s_axi_wvalid => axi_crossbar_0_M06_AXI_WVALID(6)
    );
axi_bram_ctrl_7: component design_1_axi_bram_ctrl_7_0
     port map (
      bram_addr_a(12 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_ADDR(12 downto 0),
      bram_clk_a => axi_bram_ctrl_7_BRAM_PORTA_CLK,
      bram_en_a => axi_bram_ctrl_7_BRAM_PORTA_EN,
      bram_rddata_a(31 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_DOUT(31 downto 0),
      bram_rst_a => axi_bram_ctrl_7_BRAM_PORTA_RST,
      bram_we_a(3 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_WE(3 downto 0),
      bram_wrdata_a(31 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_DIN(31 downto 0),
      s_axi_aclk => zynq_ps_FCLK_CLK0,
      s_axi_araddr(12 downto 0) => axi_crossbar_0_M07_AXI_ARADDR(236 downto 224),
      s_axi_arburst(1 downto 0) => axi_crossbar_0_M07_AXI_ARBURST(15 downto 14),
      s_axi_arcache(3 downto 0) => axi_crossbar_0_M07_AXI_ARCACHE(31 downto 28),
      s_axi_aresetn => ps_reset_peripheral_aresetn(0),
      s_axi_arid(14 downto 0) => axi_crossbar_0_M07_AXI_ARID(119 downto 105),
      s_axi_arlen(7 downto 0) => axi_crossbar_0_M07_AXI_ARLEN(63 downto 56),
      s_axi_arlock => axi_crossbar_0_M07_AXI_ARLOCK(7),
      s_axi_arprot(2 downto 0) => axi_crossbar_0_M07_AXI_ARPROT(23 downto 21),
      s_axi_arready => axi_crossbar_0_M07_AXI_ARREADY,
      s_axi_arsize(2 downto 0) => axi_crossbar_0_M07_AXI_ARSIZE(23 downto 21),
      s_axi_arvalid => axi_crossbar_0_M07_AXI_ARVALID(7),
      s_axi_awaddr(12 downto 0) => axi_crossbar_0_M07_AXI_AWADDR(236 downto 224),
      s_axi_awburst(1 downto 0) => axi_crossbar_0_M07_AXI_AWBURST(15 downto 14),
      s_axi_awcache(3 downto 0) => axi_crossbar_0_M07_AXI_AWCACHE(31 downto 28),
      s_axi_awid(14 downto 0) => axi_crossbar_0_M07_AXI_AWID(119 downto 105),
      s_axi_awlen(7 downto 0) => axi_crossbar_0_M07_AXI_AWLEN(63 downto 56),
      s_axi_awlock => axi_crossbar_0_M07_AXI_AWLOCK(7),
      s_axi_awprot(2 downto 0) => axi_crossbar_0_M07_AXI_AWPROT(23 downto 21),
      s_axi_awready => axi_crossbar_0_M07_AXI_AWREADY,
      s_axi_awsize(2 downto 0) => axi_crossbar_0_M07_AXI_AWSIZE(23 downto 21),
      s_axi_awvalid => axi_crossbar_0_M07_AXI_AWVALID(7),
      s_axi_bid(14 downto 0) => axi_crossbar_0_M07_AXI_BID(14 downto 0),
      s_axi_bready => axi_crossbar_0_M07_AXI_BREADY(7),
      s_axi_bresp(1 downto 0) => axi_crossbar_0_M07_AXI_BRESP(1 downto 0),
      s_axi_bvalid => axi_crossbar_0_M07_AXI_BVALID,
      s_axi_rdata(31 downto 0) => axi_crossbar_0_M07_AXI_RDATA(31 downto 0),
      s_axi_rid(14 downto 0) => axi_crossbar_0_M07_AXI_RID(14 downto 0),
      s_axi_rlast => axi_crossbar_0_M07_AXI_RLAST,
      s_axi_rready => axi_crossbar_0_M07_AXI_RREADY(7),
      s_axi_rresp(1 downto 0) => axi_crossbar_0_M07_AXI_RRESP(1 downto 0),
      s_axi_rvalid => axi_crossbar_0_M07_AXI_RVALID,
      s_axi_wdata(31 downto 0) => axi_crossbar_0_M07_AXI_WDATA(255 downto 224),
      s_axi_wlast => axi_crossbar_0_M07_AXI_WLAST(7),
      s_axi_wready => axi_crossbar_0_M07_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => axi_crossbar_0_M07_AXI_WSTRB(31 downto 28),
      s_axi_wvalid => axi_crossbar_0_M07_AXI_WVALID(7)
    );
axi_crossbar_0: component design_1_axi_crossbar_0_0
     port map (
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0),
      m_axi_araddr(255 downto 224) => axi_crossbar_0_M07_AXI_ARADDR(255 downto 224),
      m_axi_araddr(223 downto 192) => axi_crossbar_0_M06_AXI_ARADDR(223 downto 192),
      m_axi_araddr(191 downto 160) => axi_crossbar_0_M05_AXI_ARADDR(191 downto 160),
      m_axi_araddr(159 downto 128) => axi_crossbar_0_M04_AXI_ARADDR(159 downto 128),
      m_axi_araddr(127 downto 96) => axi_crossbar_0_M03_AXI_ARADDR(127 downto 96),
      m_axi_araddr(95 downto 64) => axi_crossbar_0_M02_AXI_ARADDR(95 downto 64),
      m_axi_araddr(63 downto 32) => axi_crossbar_0_M01_AXI_ARADDR(63 downto 32),
      m_axi_araddr(31 downto 0) => axi_crossbar_0_M00_AXI_ARADDR(31 downto 0),
      m_axi_arburst(15 downto 14) => axi_crossbar_0_M07_AXI_ARBURST(15 downto 14),
      m_axi_arburst(13 downto 12) => axi_crossbar_0_M06_AXI_ARBURST(13 downto 12),
      m_axi_arburst(11 downto 10) => axi_crossbar_0_M05_AXI_ARBURST(11 downto 10),
      m_axi_arburst(9 downto 8) => axi_crossbar_0_M04_AXI_ARBURST(9 downto 8),
      m_axi_arburst(7 downto 6) => axi_crossbar_0_M03_AXI_ARBURST(7 downto 6),
      m_axi_arburst(5 downto 4) => axi_crossbar_0_M02_AXI_ARBURST(5 downto 4),
      m_axi_arburst(3 downto 2) => axi_crossbar_0_M01_AXI_ARBURST(3 downto 2),
      m_axi_arburst(1 downto 0) => axi_crossbar_0_M00_AXI_ARBURST(1 downto 0),
      m_axi_arcache(31 downto 28) => axi_crossbar_0_M07_AXI_ARCACHE(31 downto 28),
      m_axi_arcache(27 downto 24) => axi_crossbar_0_M06_AXI_ARCACHE(27 downto 24),
      m_axi_arcache(23 downto 20) => axi_crossbar_0_M05_AXI_ARCACHE(23 downto 20),
      m_axi_arcache(19 downto 16) => axi_crossbar_0_M04_AXI_ARCACHE(19 downto 16),
      m_axi_arcache(15 downto 12) => axi_crossbar_0_M03_AXI_ARCACHE(15 downto 12),
      m_axi_arcache(11 downto 8) => axi_crossbar_0_M02_AXI_ARCACHE(11 downto 8),
      m_axi_arcache(7 downto 4) => axi_crossbar_0_M01_AXI_ARCACHE(7 downto 4),
      m_axi_arcache(3 downto 0) => axi_crossbar_0_M00_AXI_ARCACHE(3 downto 0),
      m_axi_arid(119 downto 105) => axi_crossbar_0_M07_AXI_ARID(119 downto 105),
      m_axi_arid(104 downto 90) => axi_crossbar_0_M06_AXI_ARID(104 downto 90),
      m_axi_arid(89 downto 75) => axi_crossbar_0_M05_AXI_ARID(89 downto 75),
      m_axi_arid(74 downto 60) => axi_crossbar_0_M04_AXI_ARID(74 downto 60),
      m_axi_arid(59 downto 45) => axi_crossbar_0_M03_AXI_ARID(59 downto 45),
      m_axi_arid(44 downto 30) => axi_crossbar_0_M02_AXI_ARID(44 downto 30),
      m_axi_arid(29 downto 15) => axi_crossbar_0_M01_AXI_ARID(29 downto 15),
      m_axi_arid(14 downto 0) => axi_crossbar_0_M00_AXI_ARID(14 downto 0),
      m_axi_arlen(63 downto 56) => axi_crossbar_0_M07_AXI_ARLEN(63 downto 56),
      m_axi_arlen(55 downto 48) => axi_crossbar_0_M06_AXI_ARLEN(55 downto 48),
      m_axi_arlen(47 downto 40) => axi_crossbar_0_M05_AXI_ARLEN(47 downto 40),
      m_axi_arlen(39 downto 32) => axi_crossbar_0_M04_AXI_ARLEN(39 downto 32),
      m_axi_arlen(31 downto 24) => axi_crossbar_0_M03_AXI_ARLEN(31 downto 24),
      m_axi_arlen(23 downto 16) => axi_crossbar_0_M02_AXI_ARLEN(23 downto 16),
      m_axi_arlen(15 downto 8) => axi_crossbar_0_M01_AXI_ARLEN(15 downto 8),
      m_axi_arlen(7 downto 0) => axi_crossbar_0_M00_AXI_ARLEN(7 downto 0),
      m_axi_arlock(7) => axi_crossbar_0_M07_AXI_ARLOCK(7),
      m_axi_arlock(6) => axi_crossbar_0_M06_AXI_ARLOCK(6),
      m_axi_arlock(5) => axi_crossbar_0_M05_AXI_ARLOCK(5),
      m_axi_arlock(4) => axi_crossbar_0_M04_AXI_ARLOCK(4),
      m_axi_arlock(3) => axi_crossbar_0_M03_AXI_ARLOCK(3),
      m_axi_arlock(2) => axi_crossbar_0_M02_AXI_ARLOCK(2),
      m_axi_arlock(1) => axi_crossbar_0_M01_AXI_ARLOCK(1),
      m_axi_arlock(0) => axi_crossbar_0_M00_AXI_ARLOCK(0),
      m_axi_arprot(23 downto 21) => axi_crossbar_0_M07_AXI_ARPROT(23 downto 21),
      m_axi_arprot(20 downto 18) => axi_crossbar_0_M06_AXI_ARPROT(20 downto 18),
      m_axi_arprot(17 downto 15) => axi_crossbar_0_M05_AXI_ARPROT(17 downto 15),
      m_axi_arprot(14 downto 12) => axi_crossbar_0_M04_AXI_ARPROT(14 downto 12),
      m_axi_arprot(11 downto 9) => axi_crossbar_0_M03_AXI_ARPROT(11 downto 9),
      m_axi_arprot(8 downto 6) => axi_crossbar_0_M02_AXI_ARPROT(8 downto 6),
      m_axi_arprot(5 downto 3) => axi_crossbar_0_M01_AXI_ARPROT(5 downto 3),
      m_axi_arprot(2 downto 0) => axi_crossbar_0_M00_AXI_ARPROT(2 downto 0),
      m_axi_arqos(31 downto 0) => NLW_axi_crossbar_0_m_axi_arqos_UNCONNECTED(31 downto 0),
      m_axi_arready(7) => axi_crossbar_0_M07_AXI_ARREADY,
      m_axi_arready(6) => axi_crossbar_0_M06_AXI_ARREADY,
      m_axi_arready(5) => axi_crossbar_0_M05_AXI_ARREADY,
      m_axi_arready(4) => axi_crossbar_0_M04_AXI_ARREADY,
      m_axi_arready(3) => axi_crossbar_0_M03_AXI_ARREADY,
      m_axi_arready(2) => axi_crossbar_0_M02_AXI_ARREADY,
      m_axi_arready(1) => axi_crossbar_0_M01_AXI_ARREADY,
      m_axi_arready(0) => axi_crossbar_0_M00_AXI_ARREADY,
      m_axi_arregion(31 downto 0) => NLW_axi_crossbar_0_m_axi_arregion_UNCONNECTED(31 downto 0),
      m_axi_arsize(23 downto 21) => axi_crossbar_0_M07_AXI_ARSIZE(23 downto 21),
      m_axi_arsize(20 downto 18) => axi_crossbar_0_M06_AXI_ARSIZE(20 downto 18),
      m_axi_arsize(17 downto 15) => axi_crossbar_0_M05_AXI_ARSIZE(17 downto 15),
      m_axi_arsize(14 downto 12) => axi_crossbar_0_M04_AXI_ARSIZE(14 downto 12),
      m_axi_arsize(11 downto 9) => axi_crossbar_0_M03_AXI_ARSIZE(11 downto 9),
      m_axi_arsize(8 downto 6) => axi_crossbar_0_M02_AXI_ARSIZE(8 downto 6),
      m_axi_arsize(5 downto 3) => axi_crossbar_0_M01_AXI_ARSIZE(5 downto 3),
      m_axi_arsize(2 downto 0) => axi_crossbar_0_M00_AXI_ARSIZE(2 downto 0),
      m_axi_arvalid(7) => axi_crossbar_0_M07_AXI_ARVALID(7),
      m_axi_arvalid(6) => axi_crossbar_0_M06_AXI_ARVALID(6),
      m_axi_arvalid(5) => axi_crossbar_0_M05_AXI_ARVALID(5),
      m_axi_arvalid(4) => axi_crossbar_0_M04_AXI_ARVALID(4),
      m_axi_arvalid(3) => axi_crossbar_0_M03_AXI_ARVALID(3),
      m_axi_arvalid(2) => axi_crossbar_0_M02_AXI_ARVALID(2),
      m_axi_arvalid(1) => axi_crossbar_0_M01_AXI_ARVALID(1),
      m_axi_arvalid(0) => axi_crossbar_0_M00_AXI_ARVALID(0),
      m_axi_awaddr(255 downto 224) => axi_crossbar_0_M07_AXI_AWADDR(255 downto 224),
      m_axi_awaddr(223 downto 192) => axi_crossbar_0_M06_AXI_AWADDR(223 downto 192),
      m_axi_awaddr(191 downto 160) => axi_crossbar_0_M05_AXI_AWADDR(191 downto 160),
      m_axi_awaddr(159 downto 128) => axi_crossbar_0_M04_AXI_AWADDR(159 downto 128),
      m_axi_awaddr(127 downto 96) => axi_crossbar_0_M03_AXI_AWADDR(127 downto 96),
      m_axi_awaddr(95 downto 64) => axi_crossbar_0_M02_AXI_AWADDR(95 downto 64),
      m_axi_awaddr(63 downto 32) => axi_crossbar_0_M01_AXI_AWADDR(63 downto 32),
      m_axi_awaddr(31 downto 0) => axi_crossbar_0_M00_AXI_AWADDR(31 downto 0),
      m_axi_awburst(15 downto 14) => axi_crossbar_0_M07_AXI_AWBURST(15 downto 14),
      m_axi_awburst(13 downto 12) => axi_crossbar_0_M06_AXI_AWBURST(13 downto 12),
      m_axi_awburst(11 downto 10) => axi_crossbar_0_M05_AXI_AWBURST(11 downto 10),
      m_axi_awburst(9 downto 8) => axi_crossbar_0_M04_AXI_AWBURST(9 downto 8),
      m_axi_awburst(7 downto 6) => axi_crossbar_0_M03_AXI_AWBURST(7 downto 6),
      m_axi_awburst(5 downto 4) => axi_crossbar_0_M02_AXI_AWBURST(5 downto 4),
      m_axi_awburst(3 downto 2) => axi_crossbar_0_M01_AXI_AWBURST(3 downto 2),
      m_axi_awburst(1 downto 0) => axi_crossbar_0_M00_AXI_AWBURST(1 downto 0),
      m_axi_awcache(31 downto 28) => axi_crossbar_0_M07_AXI_AWCACHE(31 downto 28),
      m_axi_awcache(27 downto 24) => axi_crossbar_0_M06_AXI_AWCACHE(27 downto 24),
      m_axi_awcache(23 downto 20) => axi_crossbar_0_M05_AXI_AWCACHE(23 downto 20),
      m_axi_awcache(19 downto 16) => axi_crossbar_0_M04_AXI_AWCACHE(19 downto 16),
      m_axi_awcache(15 downto 12) => axi_crossbar_0_M03_AXI_AWCACHE(15 downto 12),
      m_axi_awcache(11 downto 8) => axi_crossbar_0_M02_AXI_AWCACHE(11 downto 8),
      m_axi_awcache(7 downto 4) => axi_crossbar_0_M01_AXI_AWCACHE(7 downto 4),
      m_axi_awcache(3 downto 0) => axi_crossbar_0_M00_AXI_AWCACHE(3 downto 0),
      m_axi_awid(119 downto 105) => axi_crossbar_0_M07_AXI_AWID(119 downto 105),
      m_axi_awid(104 downto 90) => axi_crossbar_0_M06_AXI_AWID(104 downto 90),
      m_axi_awid(89 downto 75) => axi_crossbar_0_M05_AXI_AWID(89 downto 75),
      m_axi_awid(74 downto 60) => axi_crossbar_0_M04_AXI_AWID(74 downto 60),
      m_axi_awid(59 downto 45) => axi_crossbar_0_M03_AXI_AWID(59 downto 45),
      m_axi_awid(44 downto 30) => axi_crossbar_0_M02_AXI_AWID(44 downto 30),
      m_axi_awid(29 downto 15) => axi_crossbar_0_M01_AXI_AWID(29 downto 15),
      m_axi_awid(14 downto 0) => axi_crossbar_0_M00_AXI_AWID(14 downto 0),
      m_axi_awlen(63 downto 56) => axi_crossbar_0_M07_AXI_AWLEN(63 downto 56),
      m_axi_awlen(55 downto 48) => axi_crossbar_0_M06_AXI_AWLEN(55 downto 48),
      m_axi_awlen(47 downto 40) => axi_crossbar_0_M05_AXI_AWLEN(47 downto 40),
      m_axi_awlen(39 downto 32) => axi_crossbar_0_M04_AXI_AWLEN(39 downto 32),
      m_axi_awlen(31 downto 24) => axi_crossbar_0_M03_AXI_AWLEN(31 downto 24),
      m_axi_awlen(23 downto 16) => axi_crossbar_0_M02_AXI_AWLEN(23 downto 16),
      m_axi_awlen(15 downto 8) => axi_crossbar_0_M01_AXI_AWLEN(15 downto 8),
      m_axi_awlen(7 downto 0) => axi_crossbar_0_M00_AXI_AWLEN(7 downto 0),
      m_axi_awlock(7) => axi_crossbar_0_M07_AXI_AWLOCK(7),
      m_axi_awlock(6) => axi_crossbar_0_M06_AXI_AWLOCK(6),
      m_axi_awlock(5) => axi_crossbar_0_M05_AXI_AWLOCK(5),
      m_axi_awlock(4) => axi_crossbar_0_M04_AXI_AWLOCK(4),
      m_axi_awlock(3) => axi_crossbar_0_M03_AXI_AWLOCK(3),
      m_axi_awlock(2) => axi_crossbar_0_M02_AXI_AWLOCK(2),
      m_axi_awlock(1) => axi_crossbar_0_M01_AXI_AWLOCK(1),
      m_axi_awlock(0) => axi_crossbar_0_M00_AXI_AWLOCK(0),
      m_axi_awprot(23 downto 21) => axi_crossbar_0_M07_AXI_AWPROT(23 downto 21),
      m_axi_awprot(20 downto 18) => axi_crossbar_0_M06_AXI_AWPROT(20 downto 18),
      m_axi_awprot(17 downto 15) => axi_crossbar_0_M05_AXI_AWPROT(17 downto 15),
      m_axi_awprot(14 downto 12) => axi_crossbar_0_M04_AXI_AWPROT(14 downto 12),
      m_axi_awprot(11 downto 9) => axi_crossbar_0_M03_AXI_AWPROT(11 downto 9),
      m_axi_awprot(8 downto 6) => axi_crossbar_0_M02_AXI_AWPROT(8 downto 6),
      m_axi_awprot(5 downto 3) => axi_crossbar_0_M01_AXI_AWPROT(5 downto 3),
      m_axi_awprot(2 downto 0) => axi_crossbar_0_M00_AXI_AWPROT(2 downto 0),
      m_axi_awqos(31 downto 0) => NLW_axi_crossbar_0_m_axi_awqos_UNCONNECTED(31 downto 0),
      m_axi_awready(7) => axi_crossbar_0_M07_AXI_AWREADY,
      m_axi_awready(6) => axi_crossbar_0_M06_AXI_AWREADY,
      m_axi_awready(5) => axi_crossbar_0_M05_AXI_AWREADY,
      m_axi_awready(4) => axi_crossbar_0_M04_AXI_AWREADY,
      m_axi_awready(3) => axi_crossbar_0_M03_AXI_AWREADY,
      m_axi_awready(2) => axi_crossbar_0_M02_AXI_AWREADY,
      m_axi_awready(1) => axi_crossbar_0_M01_AXI_AWREADY,
      m_axi_awready(0) => axi_crossbar_0_M00_AXI_AWREADY,
      m_axi_awregion(31 downto 0) => NLW_axi_crossbar_0_m_axi_awregion_UNCONNECTED(31 downto 0),
      m_axi_awsize(23 downto 21) => axi_crossbar_0_M07_AXI_AWSIZE(23 downto 21),
      m_axi_awsize(20 downto 18) => axi_crossbar_0_M06_AXI_AWSIZE(20 downto 18),
      m_axi_awsize(17 downto 15) => axi_crossbar_0_M05_AXI_AWSIZE(17 downto 15),
      m_axi_awsize(14 downto 12) => axi_crossbar_0_M04_AXI_AWSIZE(14 downto 12),
      m_axi_awsize(11 downto 9) => axi_crossbar_0_M03_AXI_AWSIZE(11 downto 9),
      m_axi_awsize(8 downto 6) => axi_crossbar_0_M02_AXI_AWSIZE(8 downto 6),
      m_axi_awsize(5 downto 3) => axi_crossbar_0_M01_AXI_AWSIZE(5 downto 3),
      m_axi_awsize(2 downto 0) => axi_crossbar_0_M00_AXI_AWSIZE(2 downto 0),
      m_axi_awvalid(7) => axi_crossbar_0_M07_AXI_AWVALID(7),
      m_axi_awvalid(6) => axi_crossbar_0_M06_AXI_AWVALID(6),
      m_axi_awvalid(5) => axi_crossbar_0_M05_AXI_AWVALID(5),
      m_axi_awvalid(4) => axi_crossbar_0_M04_AXI_AWVALID(4),
      m_axi_awvalid(3) => axi_crossbar_0_M03_AXI_AWVALID(3),
      m_axi_awvalid(2) => axi_crossbar_0_M02_AXI_AWVALID(2),
      m_axi_awvalid(1) => axi_crossbar_0_M01_AXI_AWVALID(1),
      m_axi_awvalid(0) => axi_crossbar_0_M00_AXI_AWVALID(0),
      m_axi_bid(119 downto 105) => axi_crossbar_0_M07_AXI_BID(14 downto 0),
      m_axi_bid(104 downto 90) => axi_crossbar_0_M06_AXI_BID(14 downto 0),
      m_axi_bid(89 downto 75) => axi_crossbar_0_M05_AXI_BID(14 downto 0),
      m_axi_bid(74 downto 60) => axi_crossbar_0_M04_AXI_BID(14 downto 0),
      m_axi_bid(59 downto 45) => axi_crossbar_0_M03_AXI_BID(14 downto 0),
      m_axi_bid(44 downto 30) => axi_crossbar_0_M02_AXI_BID(14 downto 0),
      m_axi_bid(29 downto 15) => axi_crossbar_0_M01_AXI_BID(14 downto 0),
      m_axi_bid(14 downto 0) => axi_crossbar_0_M00_AXI_BID(14 downto 0),
      m_axi_bready(7) => axi_crossbar_0_M07_AXI_BREADY(7),
      m_axi_bready(6) => axi_crossbar_0_M06_AXI_BREADY(6),
      m_axi_bready(5) => axi_crossbar_0_M05_AXI_BREADY(5),
      m_axi_bready(4) => axi_crossbar_0_M04_AXI_BREADY(4),
      m_axi_bready(3) => axi_crossbar_0_M03_AXI_BREADY(3),
      m_axi_bready(2) => axi_crossbar_0_M02_AXI_BREADY(2),
      m_axi_bready(1) => axi_crossbar_0_M01_AXI_BREADY(1),
      m_axi_bready(0) => axi_crossbar_0_M00_AXI_BREADY(0),
      m_axi_bresp(15 downto 14) => axi_crossbar_0_M07_AXI_BRESP(1 downto 0),
      m_axi_bresp(13 downto 12) => axi_crossbar_0_M06_AXI_BRESP(1 downto 0),
      m_axi_bresp(11 downto 10) => axi_crossbar_0_M05_AXI_BRESP(1 downto 0),
      m_axi_bresp(9 downto 8) => axi_crossbar_0_M04_AXI_BRESP(1 downto 0),
      m_axi_bresp(7 downto 6) => axi_crossbar_0_M03_AXI_BRESP(1 downto 0),
      m_axi_bresp(5 downto 4) => axi_crossbar_0_M02_AXI_BRESP(1 downto 0),
      m_axi_bresp(3 downto 2) => axi_crossbar_0_M01_AXI_BRESP(1 downto 0),
      m_axi_bresp(1 downto 0) => axi_crossbar_0_M00_AXI_BRESP(1 downto 0),
      m_axi_bvalid(7) => axi_crossbar_0_M07_AXI_BVALID,
      m_axi_bvalid(6) => axi_crossbar_0_M06_AXI_BVALID,
      m_axi_bvalid(5) => axi_crossbar_0_M05_AXI_BVALID,
      m_axi_bvalid(4) => axi_crossbar_0_M04_AXI_BVALID,
      m_axi_bvalid(3) => axi_crossbar_0_M03_AXI_BVALID,
      m_axi_bvalid(2) => axi_crossbar_0_M02_AXI_BVALID,
      m_axi_bvalid(1) => axi_crossbar_0_M01_AXI_BVALID,
      m_axi_bvalid(0) => axi_crossbar_0_M00_AXI_BVALID,
      m_axi_rdata(255 downto 224) => axi_crossbar_0_M07_AXI_RDATA(31 downto 0),
      m_axi_rdata(223 downto 192) => axi_crossbar_0_M06_AXI_RDATA(31 downto 0),
      m_axi_rdata(191 downto 160) => axi_crossbar_0_M05_AXI_RDATA(31 downto 0),
      m_axi_rdata(159 downto 128) => axi_crossbar_0_M04_AXI_RDATA(31 downto 0),
      m_axi_rdata(127 downto 96) => axi_crossbar_0_M03_AXI_RDATA(31 downto 0),
      m_axi_rdata(95 downto 64) => axi_crossbar_0_M02_AXI_RDATA(31 downto 0),
      m_axi_rdata(63 downto 32) => axi_crossbar_0_M01_AXI_RDATA(31 downto 0),
      m_axi_rdata(31 downto 0) => axi_crossbar_0_M00_AXI_RDATA(31 downto 0),
      m_axi_rid(119 downto 105) => axi_crossbar_0_M07_AXI_RID(14 downto 0),
      m_axi_rid(104 downto 90) => axi_crossbar_0_M06_AXI_RID(14 downto 0),
      m_axi_rid(89 downto 75) => axi_crossbar_0_M05_AXI_RID(14 downto 0),
      m_axi_rid(74 downto 60) => axi_crossbar_0_M04_AXI_RID(14 downto 0),
      m_axi_rid(59 downto 45) => axi_crossbar_0_M03_AXI_RID(14 downto 0),
      m_axi_rid(44 downto 30) => axi_crossbar_0_M02_AXI_RID(14 downto 0),
      m_axi_rid(29 downto 15) => axi_crossbar_0_M01_AXI_RID(14 downto 0),
      m_axi_rid(14 downto 0) => axi_crossbar_0_M00_AXI_RID(14 downto 0),
      m_axi_rlast(7) => axi_crossbar_0_M07_AXI_RLAST,
      m_axi_rlast(6) => axi_crossbar_0_M06_AXI_RLAST,
      m_axi_rlast(5) => axi_crossbar_0_M05_AXI_RLAST,
      m_axi_rlast(4) => axi_crossbar_0_M04_AXI_RLAST,
      m_axi_rlast(3) => axi_crossbar_0_M03_AXI_RLAST,
      m_axi_rlast(2) => axi_crossbar_0_M02_AXI_RLAST,
      m_axi_rlast(1) => axi_crossbar_0_M01_AXI_RLAST,
      m_axi_rlast(0) => axi_crossbar_0_M00_AXI_RLAST,
      m_axi_rready(7) => axi_crossbar_0_M07_AXI_RREADY(7),
      m_axi_rready(6) => axi_crossbar_0_M06_AXI_RREADY(6),
      m_axi_rready(5) => axi_crossbar_0_M05_AXI_RREADY(5),
      m_axi_rready(4) => axi_crossbar_0_M04_AXI_RREADY(4),
      m_axi_rready(3) => axi_crossbar_0_M03_AXI_RREADY(3),
      m_axi_rready(2) => axi_crossbar_0_M02_AXI_RREADY(2),
      m_axi_rready(1) => axi_crossbar_0_M01_AXI_RREADY(1),
      m_axi_rready(0) => axi_crossbar_0_M00_AXI_RREADY(0),
      m_axi_rresp(15 downto 14) => axi_crossbar_0_M07_AXI_RRESP(1 downto 0),
      m_axi_rresp(13 downto 12) => axi_crossbar_0_M06_AXI_RRESP(1 downto 0),
      m_axi_rresp(11 downto 10) => axi_crossbar_0_M05_AXI_RRESP(1 downto 0),
      m_axi_rresp(9 downto 8) => axi_crossbar_0_M04_AXI_RRESP(1 downto 0),
      m_axi_rresp(7 downto 6) => axi_crossbar_0_M03_AXI_RRESP(1 downto 0),
      m_axi_rresp(5 downto 4) => axi_crossbar_0_M02_AXI_RRESP(1 downto 0),
      m_axi_rresp(3 downto 2) => axi_crossbar_0_M01_AXI_RRESP(1 downto 0),
      m_axi_rresp(1 downto 0) => axi_crossbar_0_M00_AXI_RRESP(1 downto 0),
      m_axi_rvalid(7) => axi_crossbar_0_M07_AXI_RVALID,
      m_axi_rvalid(6) => axi_crossbar_0_M06_AXI_RVALID,
      m_axi_rvalid(5) => axi_crossbar_0_M05_AXI_RVALID,
      m_axi_rvalid(4) => axi_crossbar_0_M04_AXI_RVALID,
      m_axi_rvalid(3) => axi_crossbar_0_M03_AXI_RVALID,
      m_axi_rvalid(2) => axi_crossbar_0_M02_AXI_RVALID,
      m_axi_rvalid(1) => axi_crossbar_0_M01_AXI_RVALID,
      m_axi_rvalid(0) => axi_crossbar_0_M00_AXI_RVALID,
      m_axi_wdata(255 downto 224) => axi_crossbar_0_M07_AXI_WDATA(255 downto 224),
      m_axi_wdata(223 downto 192) => axi_crossbar_0_M06_AXI_WDATA(223 downto 192),
      m_axi_wdata(191 downto 160) => axi_crossbar_0_M05_AXI_WDATA(191 downto 160),
      m_axi_wdata(159 downto 128) => axi_crossbar_0_M04_AXI_WDATA(159 downto 128),
      m_axi_wdata(127 downto 96) => axi_crossbar_0_M03_AXI_WDATA(127 downto 96),
      m_axi_wdata(95 downto 64) => axi_crossbar_0_M02_AXI_WDATA(95 downto 64),
      m_axi_wdata(63 downto 32) => axi_crossbar_0_M01_AXI_WDATA(63 downto 32),
      m_axi_wdata(31 downto 0) => axi_crossbar_0_M00_AXI_WDATA(31 downto 0),
      m_axi_wlast(7) => axi_crossbar_0_M07_AXI_WLAST(7),
      m_axi_wlast(6) => axi_crossbar_0_M06_AXI_WLAST(6),
      m_axi_wlast(5) => axi_crossbar_0_M05_AXI_WLAST(5),
      m_axi_wlast(4) => axi_crossbar_0_M04_AXI_WLAST(4),
      m_axi_wlast(3) => axi_crossbar_0_M03_AXI_WLAST(3),
      m_axi_wlast(2) => axi_crossbar_0_M02_AXI_WLAST(2),
      m_axi_wlast(1) => axi_crossbar_0_M01_AXI_WLAST(1),
      m_axi_wlast(0) => axi_crossbar_0_M00_AXI_WLAST(0),
      m_axi_wready(7) => axi_crossbar_0_M07_AXI_WREADY,
      m_axi_wready(6) => axi_crossbar_0_M06_AXI_WREADY,
      m_axi_wready(5) => axi_crossbar_0_M05_AXI_WREADY,
      m_axi_wready(4) => axi_crossbar_0_M04_AXI_WREADY,
      m_axi_wready(3) => axi_crossbar_0_M03_AXI_WREADY,
      m_axi_wready(2) => axi_crossbar_0_M02_AXI_WREADY,
      m_axi_wready(1) => axi_crossbar_0_M01_AXI_WREADY,
      m_axi_wready(0) => axi_crossbar_0_M00_AXI_WREADY,
      m_axi_wstrb(31 downto 28) => axi_crossbar_0_M07_AXI_WSTRB(31 downto 28),
      m_axi_wstrb(27 downto 24) => axi_crossbar_0_M06_AXI_WSTRB(27 downto 24),
      m_axi_wstrb(23 downto 20) => axi_crossbar_0_M05_AXI_WSTRB(23 downto 20),
      m_axi_wstrb(19 downto 16) => axi_crossbar_0_M04_AXI_WSTRB(19 downto 16),
      m_axi_wstrb(15 downto 12) => axi_crossbar_0_M03_AXI_WSTRB(15 downto 12),
      m_axi_wstrb(11 downto 8) => axi_crossbar_0_M02_AXI_WSTRB(11 downto 8),
      m_axi_wstrb(7 downto 4) => axi_crossbar_0_M01_AXI_WSTRB(7 downto 4),
      m_axi_wstrb(3 downto 0) => axi_crossbar_0_M00_AXI_WSTRB(3 downto 0),
      m_axi_wvalid(7) => axi_crossbar_0_M07_AXI_WVALID(7),
      m_axi_wvalid(6) => axi_crossbar_0_M06_AXI_WVALID(6),
      m_axi_wvalid(5) => axi_crossbar_0_M05_AXI_WVALID(5),
      m_axi_wvalid(4) => axi_crossbar_0_M04_AXI_WVALID(4),
      m_axi_wvalid(3) => axi_crossbar_0_M03_AXI_WVALID(3),
      m_axi_wvalid(2) => axi_crossbar_0_M02_AXI_WVALID(2),
      m_axi_wvalid(1) => axi_crossbar_0_M01_AXI_WVALID(1),
      m_axi_wvalid(0) => axi_crossbar_0_M00_AXI_WVALID(0),
      s_axi_araddr(255 downto 224) => ps_axi_periph_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(223 downto 192) => merge_5_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(191 downto 160) => merge_4_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(159 downto 128) => merge_3_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(127 downto 96) => merge_2_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(95 downto 64) => merge_1_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(63 downto 32) => merge_0_M00_AXI_ARADDR(31 downto 0),
      s_axi_araddr(31 downto 0) => mb_sc_0_M00_AXI_ARADDR(31 downto 0),
      s_axi_arburst(15 downto 14) => ps_axi_periph_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(13 downto 12) => merge_5_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(11 downto 10) => merge_4_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(9 downto 8) => merge_3_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(7 downto 6) => merge_2_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(5 downto 4) => merge_1_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(3 downto 2) => merge_0_M00_AXI_ARBURST(1 downto 0),
      s_axi_arburst(1 downto 0) => mb_sc_0_M00_AXI_ARBURST(1 downto 0),
      s_axi_arcache(31 downto 28) => ps_axi_periph_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(27 downto 24) => merge_5_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(23 downto 20) => merge_4_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(19 downto 16) => merge_3_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(15 downto 12) => merge_2_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(11 downto 8) => merge_1_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(7 downto 4) => merge_0_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arcache(3 downto 0) => mb_sc_0_M00_AXI_ARCACHE(3 downto 0),
      s_axi_arid(119 downto 117) => B"000",
      s_axi_arid(116 downto 105) => ps_axi_periph_M00_AXI_ARID(11 downto 0),
      s_axi_arid(104 downto 0) => B"000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      s_axi_arlen(63 downto 56) => ps_axi_periph_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(55 downto 48) => merge_5_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(47 downto 40) => merge_4_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(39 downto 32) => merge_3_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(31 downto 24) => merge_2_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(23 downto 16) => merge_1_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(15 downto 8) => merge_0_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlen(7 downto 0) => mb_sc_0_M00_AXI_ARLEN(7 downto 0),
      s_axi_arlock(7) => ps_axi_periph_M00_AXI_ARLOCK(0),
      s_axi_arlock(6) => merge_5_M00_AXI_ARLOCK(0),
      s_axi_arlock(5) => merge_4_M00_AXI_ARLOCK(0),
      s_axi_arlock(4) => merge_3_M00_AXI_ARLOCK(0),
      s_axi_arlock(3) => merge_2_M00_AXI_ARLOCK(0),
      s_axi_arlock(2) => merge_1_M00_AXI_ARLOCK(0),
      s_axi_arlock(1) => merge_0_M00_AXI_ARLOCK(0),
      s_axi_arlock(0) => mb_sc_0_M00_AXI_ARLOCK(0),
      s_axi_arprot(23 downto 21) => ps_axi_periph_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(20 downto 18) => merge_5_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(17 downto 15) => merge_4_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(14 downto 12) => merge_3_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(11 downto 9) => merge_2_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(8 downto 6) => merge_1_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(5 downto 3) => merge_0_M00_AXI_ARPROT(2 downto 0),
      s_axi_arprot(2 downto 0) => mb_sc_0_M00_AXI_ARPROT(2 downto 0),
      s_axi_arqos(31 downto 28) => ps_axi_periph_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(27 downto 24) => merge_5_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(23 downto 20) => merge_4_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(19 downto 16) => merge_3_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(15 downto 12) => merge_2_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(11 downto 8) => merge_1_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(7 downto 4) => merge_0_M00_AXI_ARQOS(3 downto 0),
      s_axi_arqos(3 downto 0) => mb_sc_0_M00_AXI_ARQOS(3 downto 0),
      s_axi_arready(7) => ps_axi_periph_M00_AXI_ARREADY(7),
      s_axi_arready(6) => merge_5_M00_AXI_ARREADY(6),
      s_axi_arready(5) => merge_4_M00_AXI_ARREADY(5),
      s_axi_arready(4) => merge_3_M00_AXI_ARREADY(4),
      s_axi_arready(3) => merge_2_M00_AXI_ARREADY(3),
      s_axi_arready(2) => merge_1_M00_AXI_ARREADY(2),
      s_axi_arready(1) => merge_0_M00_AXI_ARREADY(1),
      s_axi_arready(0) => mb_sc_0_M00_AXI_ARREADY(0),
      s_axi_arsize(23 downto 21) => ps_axi_periph_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(20 downto 18) => merge_5_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(17 downto 15) => merge_4_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(14 downto 12) => merge_3_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(11 downto 9) => merge_2_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(8 downto 6) => merge_1_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(5 downto 3) => merge_0_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arsize(2 downto 0) => mb_sc_0_M00_AXI_ARSIZE(2 downto 0),
      s_axi_arvalid(7) => ps_axi_periph_M00_AXI_ARVALID(0),
      s_axi_arvalid(6) => merge_5_M00_AXI_ARVALID,
      s_axi_arvalid(5) => merge_4_M00_AXI_ARVALID,
      s_axi_arvalid(4) => merge_3_M00_AXI_ARVALID,
      s_axi_arvalid(3) => merge_2_M00_AXI_ARVALID,
      s_axi_arvalid(2) => merge_1_M00_AXI_ARVALID,
      s_axi_arvalid(1) => merge_0_M00_AXI_ARVALID,
      s_axi_arvalid(0) => mb_sc_0_M00_AXI_ARVALID,
      s_axi_awaddr(255 downto 224) => ps_axi_periph_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(223 downto 192) => merge_5_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(191 downto 160) => merge_4_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(159 downto 128) => merge_3_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(127 downto 96) => merge_2_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(95 downto 64) => merge_1_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(63 downto 32) => merge_0_M00_AXI_AWADDR(31 downto 0),
      s_axi_awaddr(31 downto 0) => mb_sc_0_M00_AXI_AWADDR(31 downto 0),
      s_axi_awburst(15 downto 14) => ps_axi_periph_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(13 downto 12) => merge_5_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(11 downto 10) => merge_4_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(9 downto 8) => merge_3_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(7 downto 6) => merge_2_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(5 downto 4) => merge_1_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(3 downto 2) => merge_0_M00_AXI_AWBURST(1 downto 0),
      s_axi_awburst(1 downto 0) => mb_sc_0_M00_AXI_AWBURST(1 downto 0),
      s_axi_awcache(31 downto 28) => ps_axi_periph_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(27 downto 24) => merge_5_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(23 downto 20) => merge_4_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(19 downto 16) => merge_3_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(15 downto 12) => merge_2_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(11 downto 8) => merge_1_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(7 downto 4) => merge_0_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awcache(3 downto 0) => mb_sc_0_M00_AXI_AWCACHE(3 downto 0),
      s_axi_awid(119 downto 117) => B"000",
      s_axi_awid(116 downto 105) => ps_axi_periph_M00_AXI_AWID(11 downto 0),
      s_axi_awid(104 downto 0) => B"000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      s_axi_awlen(63 downto 56) => ps_axi_periph_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(55 downto 48) => merge_5_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(47 downto 40) => merge_4_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(39 downto 32) => merge_3_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(31 downto 24) => merge_2_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(23 downto 16) => merge_1_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(15 downto 8) => merge_0_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlen(7 downto 0) => mb_sc_0_M00_AXI_AWLEN(7 downto 0),
      s_axi_awlock(7) => ps_axi_periph_M00_AXI_AWLOCK(0),
      s_axi_awlock(6) => merge_5_M00_AXI_AWLOCK(0),
      s_axi_awlock(5) => merge_4_M00_AXI_AWLOCK(0),
      s_axi_awlock(4) => merge_3_M00_AXI_AWLOCK(0),
      s_axi_awlock(3) => merge_2_M00_AXI_AWLOCK(0),
      s_axi_awlock(2) => merge_1_M00_AXI_AWLOCK(0),
      s_axi_awlock(1) => merge_0_M00_AXI_AWLOCK(0),
      s_axi_awlock(0) => mb_sc_0_M00_AXI_AWLOCK(0),
      s_axi_awprot(23 downto 21) => ps_axi_periph_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(20 downto 18) => merge_5_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(17 downto 15) => merge_4_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(14 downto 12) => merge_3_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(11 downto 9) => merge_2_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(8 downto 6) => merge_1_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(5 downto 3) => merge_0_M00_AXI_AWPROT(2 downto 0),
      s_axi_awprot(2 downto 0) => mb_sc_0_M00_AXI_AWPROT(2 downto 0),
      s_axi_awqos(31 downto 28) => ps_axi_periph_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(27 downto 24) => merge_5_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(23 downto 20) => merge_4_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(19 downto 16) => merge_3_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(15 downto 12) => merge_2_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(11 downto 8) => merge_1_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(7 downto 4) => merge_0_M00_AXI_AWQOS(3 downto 0),
      s_axi_awqos(3 downto 0) => mb_sc_0_M00_AXI_AWQOS(3 downto 0),
      s_axi_awready(7) => ps_axi_periph_M00_AXI_AWREADY(7),
      s_axi_awready(6) => merge_5_M00_AXI_AWREADY(6),
      s_axi_awready(5) => merge_4_M00_AXI_AWREADY(5),
      s_axi_awready(4) => merge_3_M00_AXI_AWREADY(4),
      s_axi_awready(3) => merge_2_M00_AXI_AWREADY(3),
      s_axi_awready(2) => merge_1_M00_AXI_AWREADY(2),
      s_axi_awready(1) => merge_0_M00_AXI_AWREADY(1),
      s_axi_awready(0) => mb_sc_0_M00_AXI_AWREADY(0),
      s_axi_awsize(23 downto 21) => ps_axi_periph_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(20 downto 18) => merge_5_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(17 downto 15) => merge_4_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(14 downto 12) => merge_3_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(11 downto 9) => merge_2_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(8 downto 6) => merge_1_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(5 downto 3) => merge_0_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awsize(2 downto 0) => mb_sc_0_M00_AXI_AWSIZE(2 downto 0),
      s_axi_awvalid(7) => ps_axi_periph_M00_AXI_AWVALID(0),
      s_axi_awvalid(6) => merge_5_M00_AXI_AWVALID,
      s_axi_awvalid(5) => merge_4_M00_AXI_AWVALID,
      s_axi_awvalid(4) => merge_3_M00_AXI_AWVALID,
      s_axi_awvalid(3) => merge_2_M00_AXI_AWVALID,
      s_axi_awvalid(2) => merge_1_M00_AXI_AWVALID,
      s_axi_awvalid(1) => merge_0_M00_AXI_AWVALID,
      s_axi_awvalid(0) => mb_sc_0_M00_AXI_AWVALID,
      s_axi_bid(119 downto 105) => ps_axi_periph_M00_AXI_BID(119 downto 105),
      s_axi_bid(104 downto 0) => NLW_axi_crossbar_0_s_axi_bid_UNCONNECTED(104 downto 0),
      s_axi_bready(7) => ps_axi_periph_M00_AXI_BREADY(0),
      s_axi_bready(6) => merge_5_M00_AXI_BREADY,
      s_axi_bready(5) => merge_4_M00_AXI_BREADY,
      s_axi_bready(4) => merge_3_M00_AXI_BREADY,
      s_axi_bready(3) => merge_2_M00_AXI_BREADY,
      s_axi_bready(2) => merge_1_M00_AXI_BREADY,
      s_axi_bready(1) => merge_0_M00_AXI_BREADY,
      s_axi_bready(0) => mb_sc_0_M00_AXI_BREADY,
      s_axi_bresp(15 downto 14) => ps_axi_periph_M00_AXI_BRESP(15 downto 14),
      s_axi_bresp(13 downto 12) => merge_5_M00_AXI_BRESP(13 downto 12),
      s_axi_bresp(11 downto 10) => merge_4_M00_AXI_BRESP(11 downto 10),
      s_axi_bresp(9 downto 8) => merge_3_M00_AXI_BRESP(9 downto 8),
      s_axi_bresp(7 downto 6) => merge_2_M00_AXI_BRESP(7 downto 6),
      s_axi_bresp(5 downto 4) => merge_1_M00_AXI_BRESP(5 downto 4),
      s_axi_bresp(3 downto 2) => merge_0_M00_AXI_BRESP(3 downto 2),
      s_axi_bresp(1 downto 0) => mb_sc_0_M00_AXI_BRESP(1 downto 0),
      s_axi_bvalid(7) => ps_axi_periph_M00_AXI_BVALID(7),
      s_axi_bvalid(6) => merge_5_M00_AXI_BVALID(6),
      s_axi_bvalid(5) => merge_4_M00_AXI_BVALID(5),
      s_axi_bvalid(4) => merge_3_M00_AXI_BVALID(4),
      s_axi_bvalid(3) => merge_2_M00_AXI_BVALID(3),
      s_axi_bvalid(2) => merge_1_M00_AXI_BVALID(2),
      s_axi_bvalid(1) => merge_0_M00_AXI_BVALID(1),
      s_axi_bvalid(0) => mb_sc_0_M00_AXI_BVALID(0),
      s_axi_rdata(255 downto 224) => ps_axi_periph_M00_AXI_RDATA(255 downto 224),
      s_axi_rdata(223 downto 192) => merge_5_M00_AXI_RDATA(223 downto 192),
      s_axi_rdata(191 downto 160) => merge_4_M00_AXI_RDATA(191 downto 160),
      s_axi_rdata(159 downto 128) => merge_3_M00_AXI_RDATA(159 downto 128),
      s_axi_rdata(127 downto 96) => merge_2_M00_AXI_RDATA(127 downto 96),
      s_axi_rdata(95 downto 64) => merge_1_M00_AXI_RDATA(95 downto 64),
      s_axi_rdata(63 downto 32) => merge_0_M00_AXI_RDATA(63 downto 32),
      s_axi_rdata(31 downto 0) => mb_sc_0_M00_AXI_RDATA(31 downto 0),
      s_axi_rid(119 downto 105) => ps_axi_periph_M00_AXI_RID(119 downto 105),
      s_axi_rid(104 downto 0) => NLW_axi_crossbar_0_s_axi_rid_UNCONNECTED(104 downto 0),
      s_axi_rlast(7) => ps_axi_periph_M00_AXI_RLAST(7),
      s_axi_rlast(6) => merge_5_M00_AXI_RLAST(6),
      s_axi_rlast(5) => merge_4_M00_AXI_RLAST(5),
      s_axi_rlast(4) => merge_3_M00_AXI_RLAST(4),
      s_axi_rlast(3) => merge_2_M00_AXI_RLAST(3),
      s_axi_rlast(2) => merge_1_M00_AXI_RLAST(2),
      s_axi_rlast(1) => merge_0_M00_AXI_RLAST(1),
      s_axi_rlast(0) => mb_sc_0_M00_AXI_RLAST(0),
      s_axi_rready(7) => ps_axi_periph_M00_AXI_RREADY(0),
      s_axi_rready(6) => merge_5_M00_AXI_RREADY,
      s_axi_rready(5) => merge_4_M00_AXI_RREADY,
      s_axi_rready(4) => merge_3_M00_AXI_RREADY,
      s_axi_rready(3) => merge_2_M00_AXI_RREADY,
      s_axi_rready(2) => merge_1_M00_AXI_RREADY,
      s_axi_rready(1) => merge_0_M00_AXI_RREADY,
      s_axi_rready(0) => mb_sc_0_M00_AXI_RREADY,
      s_axi_rresp(15 downto 14) => ps_axi_periph_M00_AXI_RRESP(15 downto 14),
      s_axi_rresp(13 downto 12) => merge_5_M00_AXI_RRESP(13 downto 12),
      s_axi_rresp(11 downto 10) => merge_4_M00_AXI_RRESP(11 downto 10),
      s_axi_rresp(9 downto 8) => merge_3_M00_AXI_RRESP(9 downto 8),
      s_axi_rresp(7 downto 6) => merge_2_M00_AXI_RRESP(7 downto 6),
      s_axi_rresp(5 downto 4) => merge_1_M00_AXI_RRESP(5 downto 4),
      s_axi_rresp(3 downto 2) => merge_0_M00_AXI_RRESP(3 downto 2),
      s_axi_rresp(1 downto 0) => mb_sc_0_M00_AXI_RRESP(1 downto 0),
      s_axi_rvalid(7) => ps_axi_periph_M00_AXI_RVALID(7),
      s_axi_rvalid(6) => merge_5_M00_AXI_RVALID(6),
      s_axi_rvalid(5) => merge_4_M00_AXI_RVALID(5),
      s_axi_rvalid(4) => merge_3_M00_AXI_RVALID(4),
      s_axi_rvalid(3) => merge_2_M00_AXI_RVALID(3),
      s_axi_rvalid(2) => merge_1_M00_AXI_RVALID(2),
      s_axi_rvalid(1) => merge_0_M00_AXI_RVALID(1),
      s_axi_rvalid(0) => mb_sc_0_M00_AXI_RVALID(0),
      s_axi_wdata(255 downto 224) => ps_axi_periph_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(223 downto 192) => merge_5_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(191 downto 160) => merge_4_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(159 downto 128) => merge_3_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(127 downto 96) => merge_2_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(95 downto 64) => merge_1_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(63 downto 32) => merge_0_M00_AXI_WDATA(31 downto 0),
      s_axi_wdata(31 downto 0) => mb_sc_0_M00_AXI_WDATA(31 downto 0),
      s_axi_wlast(7) => ps_axi_periph_M00_AXI_WLAST(0),
      s_axi_wlast(6) => merge_5_M00_AXI_WLAST,
      s_axi_wlast(5) => merge_4_M00_AXI_WLAST,
      s_axi_wlast(4) => merge_3_M00_AXI_WLAST,
      s_axi_wlast(3) => merge_2_M00_AXI_WLAST,
      s_axi_wlast(2) => merge_1_M00_AXI_WLAST,
      s_axi_wlast(1) => merge_0_M00_AXI_WLAST,
      s_axi_wlast(0) => mb_sc_0_M00_AXI_WLAST,
      s_axi_wready(7) => ps_axi_periph_M00_AXI_WREADY(7),
      s_axi_wready(6) => merge_5_M00_AXI_WREADY(6),
      s_axi_wready(5) => merge_4_M00_AXI_WREADY(5),
      s_axi_wready(4) => merge_3_M00_AXI_WREADY(4),
      s_axi_wready(3) => merge_2_M00_AXI_WREADY(3),
      s_axi_wready(2) => merge_1_M00_AXI_WREADY(2),
      s_axi_wready(1) => merge_0_M00_AXI_WREADY(1),
      s_axi_wready(0) => mb_sc_0_M00_AXI_WREADY(0),
      s_axi_wstrb(31 downto 28) => ps_axi_periph_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(27 downto 24) => merge_5_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(23 downto 20) => merge_4_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(19 downto 16) => merge_3_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(15 downto 12) => merge_2_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(11 downto 8) => merge_1_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(7 downto 4) => merge_0_M00_AXI_WSTRB(3 downto 0),
      s_axi_wstrb(3 downto 0) => mb_sc_0_M00_AXI_WSTRB(3 downto 0),
      s_axi_wvalid(7) => ps_axi_periph_M00_AXI_WVALID(0),
      s_axi_wvalid(6) => merge_5_M00_AXI_WVALID,
      s_axi_wvalid(5) => merge_4_M00_AXI_WVALID,
      s_axi_wvalid(4) => merge_3_M00_AXI_WVALID,
      s_axi_wvalid(3) => merge_2_M00_AXI_WVALID,
      s_axi_wvalid(2) => merge_1_M00_AXI_WVALID,
      s_axi_wvalid(1) => merge_0_M00_AXI_WVALID,
      s_axi_wvalid(0) => mb_sc_0_M00_AXI_WVALID
    );
blk_mem_gen_0: component design_1_blk_mem_gen_0_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_0_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_0_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_0_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_0_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_0_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_0_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_0_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_1: component design_1_blk_mem_gen_1_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_1_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_1_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_1_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_1_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_1_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_1_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_1_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_2: component design_1_blk_mem_gen_2_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_2_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_2_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_2_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_2_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_2_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_2_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_2_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_3: component design_1_blk_mem_gen_3_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_3_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_3_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_3_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_3_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_3_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_3_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_3_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_4: component design_1_blk_mem_gen_4_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_4_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_4_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_4_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_4_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_4_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_4_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_4_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_5: component design_1_blk_mem_gen_5_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_5_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_5_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_5_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_5_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_5_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_5_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_5_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_6: component design_1_blk_mem_gen_6_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_6_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_6_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_6_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_6_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_6_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_6_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_6_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
blk_mem_gen_7: component design_1_blk_mem_gen_7_0
     port map (
      addra(31 downto 13) => B"0000000000000000000",
      addra(12 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_ADDR(12 downto 0),
      addrb(31 downto 0) => B"00000000000000000000000000000000",
      clka => axi_bram_ctrl_7_BRAM_PORTA_CLK,
      clkb => '0',
      dina(31 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_DIN(31 downto 0),
      dinb(31 downto 0) => B"00000000000000000000000000001000",
      douta(31 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_DOUT(31 downto 0),
      doutb(31 downto 0) => NLW_blk_mem_gen_7_doutb_UNCONNECTED(31 downto 0),
      ena => axi_bram_ctrl_7_BRAM_PORTA_EN,
      enb => '0',
      rsta => axi_bram_ctrl_7_BRAM_PORTA_RST,
      rsta_busy => NLW_blk_mem_gen_7_rsta_busy_UNCONNECTED,
      rstb => '0',
      rstb_busy => NLW_blk_mem_gen_7_rstb_busy_UNCONNECTED,
      wea(3 downto 0) => axi_bram_ctrl_7_BRAM_PORTA_WE(3 downto 0),
      web(3 downto 0) => B"0000"
    );
irq_concat: component design_1_irq_concat_0
     port map (
      In0(0) => matmul_0_interrupt,
      In1(0) => matmul_1_interrupt,
      In2(0) => matmul_2_interrupt,
      In3(0) => matmul_3_interrupt,
      In4(0) => matmul_4_interrupt,
      In5(0) => matmul_5_interrupt,
      dout(5 downto 0) => irq_concat_dout(5 downto 0)
    );
matmul_0: component design_1_matmul_0_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_0_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_0_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_0_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_0_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_0_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_0_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_0_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_0_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_0_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_0_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_0_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_0_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_0_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_0_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_0_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_0_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_0_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_0_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_0_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_0_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_0_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_0_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_0_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_0_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_0_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_0_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_0_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_0_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_0_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_0_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_0_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_0_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_0_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_0_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_0_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_0_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_0_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_0_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_0_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_0_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_0_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_0_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_0_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_0_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_0_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_0_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_0_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_0_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_0_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_0_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_0_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_0_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_0_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_0_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_0_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_0_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_0_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_0_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_0_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_0_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_0_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_0_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_0_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_0_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_0_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_0_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_0_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_0_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_0_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_0_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_0_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_0_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_0_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_0_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_0_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_0_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_0_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_0_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_0_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_0_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_0_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_0_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_0_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_0_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_0_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_0_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_0_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_0_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_0_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_0_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_0_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_0_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_0_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_0_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_0_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_0_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_0_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_0_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_0_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_0_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_0_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M01_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M01_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M01_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M01_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M01_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M01_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M01_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M01_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M01_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M01_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M01_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M01_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M01_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M01_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M01_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M01_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M01_AXI_WVALID
    );
matmul_1: component design_1_matmul_1_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_1_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_1_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_1_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_1_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_1_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_1_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_1_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_1_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_1_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_1_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_1_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_1_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_1_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_1_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_1_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_1_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_1_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_1_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_1_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_1_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_1_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_1_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_1_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_1_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_1_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_1_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_1_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_1_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_1_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_1_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_1_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_1_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_1_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_1_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_1_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_1_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_1_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_1_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_1_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_1_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_1_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_1_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_1_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_1_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_1_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_1_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_1_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_1_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_1_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_1_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_1_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_1_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_1_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_1_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_1_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_1_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_1_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_1_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_1_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_1_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_1_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_1_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_1_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_1_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_1_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_1_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_1_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_1_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_1_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_1_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_1_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_1_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_1_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_1_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_1_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_1_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_1_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_1_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_1_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_1_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_1_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_1_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_1_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_1_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_1_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_1_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_1_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_1_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_1_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_1_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_1_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_1_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_1_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_1_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_1_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_1_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_1_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_1_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_1_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_1_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_1_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M02_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M02_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M02_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M02_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M02_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M02_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M02_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M02_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M02_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M02_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M02_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M02_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M02_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M02_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M02_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M02_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M02_AXI_WVALID
    );
matmul_2: component design_1_matmul_2_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_2_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_2_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_2_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_2_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_2_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_2_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_2_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_2_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_2_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_2_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_2_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_2_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_2_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_2_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_2_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_2_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_2_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_2_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_2_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_2_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_2_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_2_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_2_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_2_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_2_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_2_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_2_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_2_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_2_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_2_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_2_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_2_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_2_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_2_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_2_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_2_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_2_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_2_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_2_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_2_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_2_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_2_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_2_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_2_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_2_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_2_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_2_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_2_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_2_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_2_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_2_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_2_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_2_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_2_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_2_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_2_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_2_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_2_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_2_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_2_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_2_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_2_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_2_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_2_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_2_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_2_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_2_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_2_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_2_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_2_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_2_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_2_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_2_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_2_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_2_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_2_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_2_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_2_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_2_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_2_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_2_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_2_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_2_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_2_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_2_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_2_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_2_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_2_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_2_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_2_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_2_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_2_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_2_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_2_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_2_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_2_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_2_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_2_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_2_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_2_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_2_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M03_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M03_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M03_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M03_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M03_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M03_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M03_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M03_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M03_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M03_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M03_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M03_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M03_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M03_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M03_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M03_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M03_AXI_WVALID
    );
matmul_3: component design_1_matmul_3_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_3_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_3_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_3_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_3_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_3_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_3_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_3_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_3_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_3_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_3_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_3_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_3_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_3_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_3_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_3_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_3_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_3_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_3_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_3_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_3_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_3_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_3_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_3_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_3_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_3_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_3_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_3_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_3_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_3_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_3_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_3_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_3_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_3_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_3_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_3_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_3_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_3_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_3_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_3_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_3_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_3_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_3_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_3_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_3_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_3_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_3_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_3_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_3_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_3_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_3_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_3_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_3_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_3_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_3_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_3_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_3_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_3_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_3_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_3_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_3_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_3_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_3_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_3_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_3_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_3_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_3_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_3_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_3_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_3_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_3_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_3_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_3_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_3_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_3_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_3_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_3_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_3_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_3_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_3_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_3_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_3_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_3_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_3_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_3_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_3_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_3_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_3_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_3_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_3_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_3_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_3_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_3_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_3_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_3_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_3_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_3_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_3_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_3_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_3_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_3_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_3_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M04_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M04_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M04_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M04_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M04_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M04_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M04_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M04_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M04_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M04_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M04_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M04_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M04_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M04_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M04_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M04_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M04_AXI_WVALID
    );
matmul_4: component design_1_matmul_4_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_4_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_4_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_4_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_4_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_4_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_4_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_4_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_4_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_4_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_4_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_4_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_4_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_4_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_4_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_4_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_4_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_4_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_4_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_4_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_4_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_4_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_4_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_4_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_4_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_4_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_4_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_4_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_4_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_4_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_4_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_4_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_4_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_4_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_4_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_4_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_4_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_4_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_4_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_4_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_4_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_4_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_4_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_4_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_4_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_4_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_4_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_4_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_4_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_4_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_4_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_4_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_4_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_4_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_4_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_4_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_4_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_4_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_4_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_4_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_4_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_4_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_4_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_4_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_4_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_4_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_4_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_4_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_4_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_4_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_4_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_4_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_4_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_4_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_4_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_4_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_4_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_4_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_4_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_4_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_4_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_4_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_4_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_4_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_4_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_4_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_4_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_4_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_4_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_4_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_4_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_4_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_4_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_4_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_4_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_4_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_4_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_4_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_4_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_4_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_4_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_4_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M05_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M05_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M05_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M05_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M05_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M05_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M05_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M05_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M05_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M05_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M05_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M05_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M05_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M05_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M05_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M05_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M05_AXI_WVALID
    );
matmul_5: component design_1_matmul_5_0
     port map (
      ap_clk => zynq_ps_FCLK_CLK0,
      ap_rst_n => ps_reset_peripheral_aresetn(0),
      interrupt => matmul_5_interrupt,
      m_axi_gmem0_ARADDR(31 downto 0) => matmul_5_m_axi_gmem0_ARADDR(31 downto 0),
      m_axi_gmem0_ARBURST(1 downto 0) => matmul_5_m_axi_gmem0_ARBURST(1 downto 0),
      m_axi_gmem0_ARCACHE(3 downto 0) => matmul_5_m_axi_gmem0_ARCACHE(3 downto 0),
      m_axi_gmem0_ARLEN(7 downto 0) => matmul_5_m_axi_gmem0_ARLEN(7 downto 0),
      m_axi_gmem0_ARLOCK(1 downto 0) => matmul_5_m_axi_gmem0_ARLOCK(1 downto 0),
      m_axi_gmem0_ARPROT(2 downto 0) => matmul_5_m_axi_gmem0_ARPROT(2 downto 0),
      m_axi_gmem0_ARQOS(3 downto 0) => matmul_5_m_axi_gmem0_ARQOS(3 downto 0),
      m_axi_gmem0_ARREADY => matmul_5_m_axi_gmem0_ARREADY,
      m_axi_gmem0_ARREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem0_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_ARSIZE(2 downto 0) => matmul_5_m_axi_gmem0_ARSIZE(2 downto 0),
      m_axi_gmem0_ARVALID => matmul_5_m_axi_gmem0_ARVALID,
      m_axi_gmem0_AWADDR(31 downto 0) => matmul_5_m_axi_gmem0_AWADDR(31 downto 0),
      m_axi_gmem0_AWBURST(1 downto 0) => matmul_5_m_axi_gmem0_AWBURST(1 downto 0),
      m_axi_gmem0_AWCACHE(3 downto 0) => matmul_5_m_axi_gmem0_AWCACHE(3 downto 0),
      m_axi_gmem0_AWLEN(7 downto 0) => matmul_5_m_axi_gmem0_AWLEN(7 downto 0),
      m_axi_gmem0_AWLOCK(1 downto 0) => matmul_5_m_axi_gmem0_AWLOCK(1 downto 0),
      m_axi_gmem0_AWPROT(2 downto 0) => matmul_5_m_axi_gmem0_AWPROT(2 downto 0),
      m_axi_gmem0_AWQOS(3 downto 0) => matmul_5_m_axi_gmem0_AWQOS(3 downto 0),
      m_axi_gmem0_AWREADY => matmul_5_m_axi_gmem0_AWREADY,
      m_axi_gmem0_AWREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem0_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem0_AWSIZE(2 downto 0) => matmul_5_m_axi_gmem0_AWSIZE(2 downto 0),
      m_axi_gmem0_AWVALID => matmul_5_m_axi_gmem0_AWVALID,
      m_axi_gmem0_BREADY => matmul_5_m_axi_gmem0_BREADY,
      m_axi_gmem0_BRESP(1 downto 0) => matmul_5_m_axi_gmem0_BRESP(1 downto 0),
      m_axi_gmem0_BVALID => matmul_5_m_axi_gmem0_BVALID,
      m_axi_gmem0_RDATA(31 downto 0) => matmul_5_m_axi_gmem0_RDATA(31 downto 0),
      m_axi_gmem0_RLAST => matmul_5_m_axi_gmem0_RLAST,
      m_axi_gmem0_RREADY => matmul_5_m_axi_gmem0_RREADY,
      m_axi_gmem0_RRESP(1 downto 0) => matmul_5_m_axi_gmem0_RRESP(1 downto 0),
      m_axi_gmem0_RVALID => matmul_5_m_axi_gmem0_RVALID,
      m_axi_gmem0_WDATA(31 downto 0) => matmul_5_m_axi_gmem0_WDATA(31 downto 0),
      m_axi_gmem0_WLAST => matmul_5_m_axi_gmem0_WLAST,
      m_axi_gmem0_WREADY => matmul_5_m_axi_gmem0_WREADY,
      m_axi_gmem0_WSTRB(3 downto 0) => matmul_5_m_axi_gmem0_WSTRB(3 downto 0),
      m_axi_gmem0_WVALID => matmul_5_m_axi_gmem0_WVALID,
      m_axi_gmem1_ARADDR(31 downto 0) => matmul_5_m_axi_gmem1_ARADDR(31 downto 0),
      m_axi_gmem1_ARBURST(1 downto 0) => matmul_5_m_axi_gmem1_ARBURST(1 downto 0),
      m_axi_gmem1_ARCACHE(3 downto 0) => matmul_5_m_axi_gmem1_ARCACHE(3 downto 0),
      m_axi_gmem1_ARLEN(7 downto 0) => matmul_5_m_axi_gmem1_ARLEN(7 downto 0),
      m_axi_gmem1_ARLOCK(1 downto 0) => matmul_5_m_axi_gmem1_ARLOCK(1 downto 0),
      m_axi_gmem1_ARPROT(2 downto 0) => matmul_5_m_axi_gmem1_ARPROT(2 downto 0),
      m_axi_gmem1_ARQOS(3 downto 0) => matmul_5_m_axi_gmem1_ARQOS(3 downto 0),
      m_axi_gmem1_ARREADY => matmul_5_m_axi_gmem1_ARREADY,
      m_axi_gmem1_ARREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem1_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_ARSIZE(2 downto 0) => matmul_5_m_axi_gmem1_ARSIZE(2 downto 0),
      m_axi_gmem1_ARVALID => matmul_5_m_axi_gmem1_ARVALID,
      m_axi_gmem1_AWADDR(31 downto 0) => matmul_5_m_axi_gmem1_AWADDR(31 downto 0),
      m_axi_gmem1_AWBURST(1 downto 0) => matmul_5_m_axi_gmem1_AWBURST(1 downto 0),
      m_axi_gmem1_AWCACHE(3 downto 0) => matmul_5_m_axi_gmem1_AWCACHE(3 downto 0),
      m_axi_gmem1_AWLEN(7 downto 0) => matmul_5_m_axi_gmem1_AWLEN(7 downto 0),
      m_axi_gmem1_AWLOCK(1 downto 0) => matmul_5_m_axi_gmem1_AWLOCK(1 downto 0),
      m_axi_gmem1_AWPROT(2 downto 0) => matmul_5_m_axi_gmem1_AWPROT(2 downto 0),
      m_axi_gmem1_AWQOS(3 downto 0) => matmul_5_m_axi_gmem1_AWQOS(3 downto 0),
      m_axi_gmem1_AWREADY => matmul_5_m_axi_gmem1_AWREADY,
      m_axi_gmem1_AWREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem1_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem1_AWSIZE(2 downto 0) => matmul_5_m_axi_gmem1_AWSIZE(2 downto 0),
      m_axi_gmem1_AWVALID => matmul_5_m_axi_gmem1_AWVALID,
      m_axi_gmem1_BREADY => matmul_5_m_axi_gmem1_BREADY,
      m_axi_gmem1_BRESP(1 downto 0) => matmul_5_m_axi_gmem1_BRESP(1 downto 0),
      m_axi_gmem1_BVALID => matmul_5_m_axi_gmem1_BVALID,
      m_axi_gmem1_RDATA(31 downto 0) => matmul_5_m_axi_gmem1_RDATA(31 downto 0),
      m_axi_gmem1_RLAST => matmul_5_m_axi_gmem1_RLAST,
      m_axi_gmem1_RREADY => matmul_5_m_axi_gmem1_RREADY,
      m_axi_gmem1_RRESP(1 downto 0) => matmul_5_m_axi_gmem1_RRESP(1 downto 0),
      m_axi_gmem1_RVALID => matmul_5_m_axi_gmem1_RVALID,
      m_axi_gmem1_WDATA(31 downto 0) => matmul_5_m_axi_gmem1_WDATA(31 downto 0),
      m_axi_gmem1_WLAST => matmul_5_m_axi_gmem1_WLAST,
      m_axi_gmem1_WREADY => matmul_5_m_axi_gmem1_WREADY,
      m_axi_gmem1_WSTRB(3 downto 0) => matmul_5_m_axi_gmem1_WSTRB(3 downto 0),
      m_axi_gmem1_WVALID => matmul_5_m_axi_gmem1_WVALID,
      m_axi_gmem2_ARADDR(31 downto 0) => matmul_5_m_axi_gmem2_ARADDR(31 downto 0),
      m_axi_gmem2_ARBURST(1 downto 0) => matmul_5_m_axi_gmem2_ARBURST(1 downto 0),
      m_axi_gmem2_ARCACHE(3 downto 0) => matmul_5_m_axi_gmem2_ARCACHE(3 downto 0),
      m_axi_gmem2_ARLEN(7 downto 0) => matmul_5_m_axi_gmem2_ARLEN(7 downto 0),
      m_axi_gmem2_ARLOCK(1 downto 0) => matmul_5_m_axi_gmem2_ARLOCK(1 downto 0),
      m_axi_gmem2_ARPROT(2 downto 0) => matmul_5_m_axi_gmem2_ARPROT(2 downto 0),
      m_axi_gmem2_ARQOS(3 downto 0) => matmul_5_m_axi_gmem2_ARQOS(3 downto 0),
      m_axi_gmem2_ARREADY => matmul_5_m_axi_gmem2_ARREADY,
      m_axi_gmem2_ARREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem2_ARREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_ARSIZE(2 downto 0) => matmul_5_m_axi_gmem2_ARSIZE(2 downto 0),
      m_axi_gmem2_ARVALID => matmul_5_m_axi_gmem2_ARVALID,
      m_axi_gmem2_AWADDR(31 downto 0) => matmul_5_m_axi_gmem2_AWADDR(31 downto 0),
      m_axi_gmem2_AWBURST(1 downto 0) => matmul_5_m_axi_gmem2_AWBURST(1 downto 0),
      m_axi_gmem2_AWCACHE(3 downto 0) => matmul_5_m_axi_gmem2_AWCACHE(3 downto 0),
      m_axi_gmem2_AWLEN(7 downto 0) => matmul_5_m_axi_gmem2_AWLEN(7 downto 0),
      m_axi_gmem2_AWLOCK(1 downto 0) => matmul_5_m_axi_gmem2_AWLOCK(1 downto 0),
      m_axi_gmem2_AWPROT(2 downto 0) => matmul_5_m_axi_gmem2_AWPROT(2 downto 0),
      m_axi_gmem2_AWQOS(3 downto 0) => matmul_5_m_axi_gmem2_AWQOS(3 downto 0),
      m_axi_gmem2_AWREADY => matmul_5_m_axi_gmem2_AWREADY,
      m_axi_gmem2_AWREGION(3 downto 0) => NLW_matmul_5_m_axi_gmem2_AWREGION_UNCONNECTED(3 downto 0),
      m_axi_gmem2_AWSIZE(2 downto 0) => matmul_5_m_axi_gmem2_AWSIZE(2 downto 0),
      m_axi_gmem2_AWVALID => matmul_5_m_axi_gmem2_AWVALID,
      m_axi_gmem2_BREADY => matmul_5_m_axi_gmem2_BREADY,
      m_axi_gmem2_BRESP(1 downto 0) => matmul_5_m_axi_gmem2_BRESP(1 downto 0),
      m_axi_gmem2_BVALID => matmul_5_m_axi_gmem2_BVALID,
      m_axi_gmem2_RDATA(31 downto 0) => matmul_5_m_axi_gmem2_RDATA(31 downto 0),
      m_axi_gmem2_RLAST => matmul_5_m_axi_gmem2_RLAST,
      m_axi_gmem2_RREADY => matmul_5_m_axi_gmem2_RREADY,
      m_axi_gmem2_RRESP(1 downto 0) => matmul_5_m_axi_gmem2_RRESP(1 downto 0),
      m_axi_gmem2_RVALID => matmul_5_m_axi_gmem2_RVALID,
      m_axi_gmem2_WDATA(31 downto 0) => matmul_5_m_axi_gmem2_WDATA(31 downto 0),
      m_axi_gmem2_WLAST => matmul_5_m_axi_gmem2_WLAST,
      m_axi_gmem2_WREADY => matmul_5_m_axi_gmem2_WREADY,
      m_axi_gmem2_WSTRB(3 downto 0) => matmul_5_m_axi_gmem2_WSTRB(3 downto 0),
      m_axi_gmem2_WVALID => matmul_5_m_axi_gmem2_WVALID,
      s_axi_control_ARADDR(5 downto 0) => ps_axi_periph_M06_AXI_ARADDR(5 downto 0),
      s_axi_control_ARREADY => ps_axi_periph_M06_AXI_ARREADY,
      s_axi_control_ARVALID => ps_axi_periph_M06_AXI_ARVALID,
      s_axi_control_AWADDR(5 downto 0) => ps_axi_periph_M06_AXI_AWADDR(5 downto 0),
      s_axi_control_AWREADY => ps_axi_periph_M06_AXI_AWREADY,
      s_axi_control_AWVALID => ps_axi_periph_M06_AXI_AWVALID,
      s_axi_control_BREADY => ps_axi_periph_M06_AXI_BREADY,
      s_axi_control_BRESP(1 downto 0) => ps_axi_periph_M06_AXI_BRESP(1 downto 0),
      s_axi_control_BVALID => ps_axi_periph_M06_AXI_BVALID,
      s_axi_control_RDATA(31 downto 0) => ps_axi_periph_M06_AXI_RDATA(31 downto 0),
      s_axi_control_RREADY => ps_axi_periph_M06_AXI_RREADY,
      s_axi_control_RRESP(1 downto 0) => ps_axi_periph_M06_AXI_RRESP(1 downto 0),
      s_axi_control_RVALID => ps_axi_periph_M06_AXI_RVALID,
      s_axi_control_WDATA(31 downto 0) => ps_axi_periph_M06_AXI_WDATA(31 downto 0),
      s_axi_control_WREADY => ps_axi_periph_M06_AXI_WREADY,
      s_axi_control_WSTRB(3 downto 0) => ps_axi_periph_M06_AXI_WSTRB(3 downto 0),
      s_axi_control_WVALID => ps_axi_periph_M06_AXI_WVALID
    );
mb0_dlmb: component design_1_mb0_dlmb_0
     port map (
      LMB_ABus(0 to 31) => Conn1_ABUS(0 to 31),
      LMB_AddrStrobe => Conn1_ADDRSTROBE,
      LMB_BE(0 to 3) => Conn1_BE(0 to 3),
      LMB_CE => microblaze_0_DLMB_CE,
      LMB_Clk => zynq_ps_FCLK_CLK0,
      LMB_ReadDBus(0 to 31) => microblaze_0_DLMB_READDBUS(0 to 31),
      LMB_ReadStrobe => Conn1_READSTROBE,
      LMB_Ready => microblaze_0_DLMB_READY,
      LMB_Rst => NLW_mb0_dlmb_LMB_Rst_UNCONNECTED,
      LMB_UE => microblaze_0_DLMB_UE,
      LMB_Wait => microblaze_0_DLMB_WAIT,
      LMB_WriteDBus(0 to 31) => Conn1_WRITEDBUS(0 to 31),
      LMB_WriteStrobe => Conn1_WRITESTROBE,
      M_ABus(0 to 31) => microblaze_0_DLMB_ABUS(0 to 31),
      M_AddrStrobe => microblaze_0_DLMB_ADDRSTROBE,
      M_BE(0 to 3) => microblaze_0_DLMB_BE(0 to 3),
      M_DBus(0 to 31) => microblaze_0_DLMB_WRITEDBUS(0 to 31),
      M_ReadStrobe => microblaze_0_DLMB_READSTROBE,
      M_WriteStrobe => microblaze_0_DLMB_WRITESTROBE,
      SYS_Rst => ps_reset_bus_struct_reset(0),
      Sl_CE(0) => Conn1_CE,
      Sl_DBus(0 to 31) => Conn1_READDBUS(0 to 31),
      Sl_Ready(0) => Conn1_READY,
      Sl_UE(0) => Conn1_UE,
      Sl_Wait(0) => Conn1_WAIT
    );
mb0_dlmb_ctrl: component design_1_mb0_dlmb_ctrl_0
     port map (
      BRAM_Addr_A(0 to 31) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(0 to 31),
      BRAM_Clk_A => mb0_dlmb_ctrl_BRAM_PORT_CLK,
      BRAM_Din_A(0) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(31),
      BRAM_Din_A(1) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(30),
      BRAM_Din_A(2) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(29),
      BRAM_Din_A(3) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(28),
      BRAM_Din_A(4) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(27),
      BRAM_Din_A(5) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(26),
      BRAM_Din_A(6) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(25),
      BRAM_Din_A(7) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(24),
      BRAM_Din_A(8) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(23),
      BRAM_Din_A(9) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(22),
      BRAM_Din_A(10) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(21),
      BRAM_Din_A(11) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(20),
      BRAM_Din_A(12) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(19),
      BRAM_Din_A(13) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(18),
      BRAM_Din_A(14) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(17),
      BRAM_Din_A(15) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(16),
      BRAM_Din_A(16) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(15),
      BRAM_Din_A(17) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(14),
      BRAM_Din_A(18) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(13),
      BRAM_Din_A(19) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(12),
      BRAM_Din_A(20) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(11),
      BRAM_Din_A(21) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(10),
      BRAM_Din_A(22) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(9),
      BRAM_Din_A(23) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(8),
      BRAM_Din_A(24) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(7),
      BRAM_Din_A(25) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(6),
      BRAM_Din_A(26) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(5),
      BRAM_Din_A(27) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(4),
      BRAM_Din_A(28) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(3),
      BRAM_Din_A(29) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(2),
      BRAM_Din_A(30) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(1),
      BRAM_Din_A(31) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(0),
      BRAM_Dout_A(0 to 31) => mb0_dlmb_ctrl_BRAM_PORT_DIN(0 to 31),
      BRAM_EN_A => mb0_dlmb_ctrl_BRAM_PORT_EN,
      BRAM_Rst_A => mb0_dlmb_ctrl_BRAM_PORT_RST,
      BRAM_WEN_A(0 to 3) => mb0_dlmb_ctrl_BRAM_PORT_WE(0 to 3),
      LMB_ABus(0 to 31) => Conn1_ABUS(0 to 31),
      LMB_AddrStrobe => Conn1_ADDRSTROBE,
      LMB_BE(0 to 3) => Conn1_BE(0 to 3),
      LMB_Clk => zynq_ps_FCLK_CLK0,
      LMB_ReadStrobe => Conn1_READSTROBE,
      LMB_Rst => ps_reset_bus_struct_reset(0),
      LMB_WriteDBus(0 to 31) => Conn1_WRITEDBUS(0 to 31),
      LMB_WriteStrobe => Conn1_WRITESTROBE,
      Sl_CE => Conn1_CE,
      Sl_DBus(0 to 31) => Conn1_READDBUS(0 to 31),
      Sl_Ready => Conn1_READY,
      Sl_UE => Conn1_UE,
      Sl_Wait => Conn1_WAIT
    );
mb0_ilmb: component design_1_mb0_ilmb_0
     port map (
      LMB_ABus(0 to 31) => Conn_ABUS(0 to 31),
      LMB_AddrStrobe => Conn_ADDRSTROBE,
      LMB_BE(0 to 3) => Conn_BE(0 to 3),
      LMB_CE => microblaze_0_ILMB_CE,
      LMB_Clk => zynq_ps_FCLK_CLK0,
      LMB_ReadDBus(0 to 31) => microblaze_0_ILMB_READDBUS(0 to 31),
      LMB_ReadStrobe => Conn_READSTROBE,
      LMB_Ready => microblaze_0_ILMB_READY,
      LMB_Rst => NLW_mb0_ilmb_LMB_Rst_UNCONNECTED,
      LMB_UE => microblaze_0_ILMB_UE,
      LMB_Wait => microblaze_0_ILMB_WAIT,
      LMB_WriteDBus(0 to 31) => Conn_WRITEDBUS(0 to 31),
      LMB_WriteStrobe => Conn_WRITESTROBE,
      M_ABus(0 to 31) => microblaze_0_ILMB_ABUS(0 to 31),
      M_AddrStrobe => microblaze_0_ILMB_ADDRSTROBE,
      M_BE(0 to 3) => B"0000",
      M_DBus(0 to 31) => B"00000000000000000000000000000000",
      M_ReadStrobe => microblaze_0_ILMB_READSTROBE,
      M_WriteStrobe => '0',
      SYS_Rst => ps_reset_bus_struct_reset(0),
      Sl_CE(0) => Conn_CE,
      Sl_DBus(0 to 31) => Conn_READDBUS(0 to 31),
      Sl_Ready(0) => Conn_READY,
      Sl_UE(0) => Conn_UE,
      Sl_Wait(0) => Conn_WAIT
    );
mb0_ilmb_ctrl: component design_1_mb0_ilmb_ctrl_0
     port map (
      BRAM_Addr_A(0 to 31) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(0 to 31),
      BRAM_Clk_A => mb0_ilmb_ctrl_BRAM_PORT_CLK,
      BRAM_Din_A(0) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(31),
      BRAM_Din_A(1) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(30),
      BRAM_Din_A(2) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(29),
      BRAM_Din_A(3) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(28),
      BRAM_Din_A(4) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(27),
      BRAM_Din_A(5) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(26),
      BRAM_Din_A(6) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(25),
      BRAM_Din_A(7) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(24),
      BRAM_Din_A(8) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(23),
      BRAM_Din_A(9) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(22),
      BRAM_Din_A(10) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(21),
      BRAM_Din_A(11) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(20),
      BRAM_Din_A(12) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(19),
      BRAM_Din_A(13) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(18),
      BRAM_Din_A(14) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(17),
      BRAM_Din_A(15) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(16),
      BRAM_Din_A(16) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(15),
      BRAM_Din_A(17) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(14),
      BRAM_Din_A(18) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(13),
      BRAM_Din_A(19) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(12),
      BRAM_Din_A(20) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(11),
      BRAM_Din_A(21) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(10),
      BRAM_Din_A(22) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(9),
      BRAM_Din_A(23) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(8),
      BRAM_Din_A(24) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(7),
      BRAM_Din_A(25) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(6),
      BRAM_Din_A(26) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(5),
      BRAM_Din_A(27) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(4),
      BRAM_Din_A(28) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(3),
      BRAM_Din_A(29) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(2),
      BRAM_Din_A(30) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(1),
      BRAM_Din_A(31) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(0),
      BRAM_Dout_A(0 to 31) => mb0_ilmb_ctrl_BRAM_PORT_DIN(0 to 31),
      BRAM_EN_A => mb0_ilmb_ctrl_BRAM_PORT_EN,
      BRAM_Rst_A => mb0_ilmb_ctrl_BRAM_PORT_RST,
      BRAM_WEN_A(0 to 3) => mb0_ilmb_ctrl_BRAM_PORT_WE(0 to 3),
      LMB_ABus(0 to 31) => Conn_ABUS(0 to 31),
      LMB_AddrStrobe => Conn_ADDRSTROBE,
      LMB_BE(0 to 3) => Conn_BE(0 to 3),
      LMB_Clk => zynq_ps_FCLK_CLK0,
      LMB_ReadStrobe => Conn_READSTROBE,
      LMB_Rst => ps_reset_bus_struct_reset(0),
      LMB_WriteDBus(0 to 31) => Conn_WRITEDBUS(0 to 31),
      LMB_WriteStrobe => Conn_WRITESTROBE,
      Sl_CE => Conn_CE,
      Sl_DBus(0 to 31) => Conn_READDBUS(0 to 31),
      Sl_Ready => Conn_READY,
      Sl_UE => Conn_UE,
      Sl_Wait => Conn_WAIT
    );
mb0_local_mem: component design_1_mb0_local_mem_0
     port map (
      addra(31) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(0),
      addra(30) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(1),
      addra(29) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(2),
      addra(28) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(3),
      addra(27) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(4),
      addra(26) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(5),
      addra(25) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(6),
      addra(24) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(7),
      addra(23) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(8),
      addra(22) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(9),
      addra(21) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(10),
      addra(20) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(11),
      addra(19) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(12),
      addra(18) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(13),
      addra(17) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(14),
      addra(16) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(15),
      addra(15) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(16),
      addra(14) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(17),
      addra(13) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(18),
      addra(12) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(19),
      addra(11) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(20),
      addra(10) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(21),
      addra(9) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(22),
      addra(8) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(23),
      addra(7) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(24),
      addra(6) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(25),
      addra(5) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(26),
      addra(4) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(27),
      addra(3) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(28),
      addra(2) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(29),
      addra(1) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(30),
      addra(0) => mb0_ilmb_ctrl_BRAM_PORT_ADDR(31),
      addrb(31) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(0),
      addrb(30) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(1),
      addrb(29) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(2),
      addrb(28) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(3),
      addrb(27) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(4),
      addrb(26) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(5),
      addrb(25) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(6),
      addrb(24) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(7),
      addrb(23) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(8),
      addrb(22) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(9),
      addrb(21) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(10),
      addrb(20) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(11),
      addrb(19) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(12),
      addrb(18) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(13),
      addrb(17) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(14),
      addrb(16) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(15),
      addrb(15) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(16),
      addrb(14) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(17),
      addrb(13) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(18),
      addrb(12) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(19),
      addrb(11) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(20),
      addrb(10) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(21),
      addrb(9) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(22),
      addrb(8) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(23),
      addrb(7) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(24),
      addrb(6) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(25),
      addrb(5) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(26),
      addrb(4) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(27),
      addrb(3) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(28),
      addrb(2) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(29),
      addrb(1) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(30),
      addrb(0) => mb0_dlmb_ctrl_BRAM_PORT_ADDR(31),
      clka => mb0_ilmb_ctrl_BRAM_PORT_CLK,
      clkb => mb0_dlmb_ctrl_BRAM_PORT_CLK,
      dina(31) => mb0_ilmb_ctrl_BRAM_PORT_DIN(0),
      dina(30) => mb0_ilmb_ctrl_BRAM_PORT_DIN(1),
      dina(29) => mb0_ilmb_ctrl_BRAM_PORT_DIN(2),
      dina(28) => mb0_ilmb_ctrl_BRAM_PORT_DIN(3),
      dina(27) => mb0_ilmb_ctrl_BRAM_PORT_DIN(4),
      dina(26) => mb0_ilmb_ctrl_BRAM_PORT_DIN(5),
      dina(25) => mb0_ilmb_ctrl_BRAM_PORT_DIN(6),
      dina(24) => mb0_ilmb_ctrl_BRAM_PORT_DIN(7),
      dina(23) => mb0_ilmb_ctrl_BRAM_PORT_DIN(8),
      dina(22) => mb0_ilmb_ctrl_BRAM_PORT_DIN(9),
      dina(21) => mb0_ilmb_ctrl_BRAM_PORT_DIN(10),
      dina(20) => mb0_ilmb_ctrl_BRAM_PORT_DIN(11),
      dina(19) => mb0_ilmb_ctrl_BRAM_PORT_DIN(12),
      dina(18) => mb0_ilmb_ctrl_BRAM_PORT_DIN(13),
      dina(17) => mb0_ilmb_ctrl_BRAM_PORT_DIN(14),
      dina(16) => mb0_ilmb_ctrl_BRAM_PORT_DIN(15),
      dina(15) => mb0_ilmb_ctrl_BRAM_PORT_DIN(16),
      dina(14) => mb0_ilmb_ctrl_BRAM_PORT_DIN(17),
      dina(13) => mb0_ilmb_ctrl_BRAM_PORT_DIN(18),
      dina(12) => mb0_ilmb_ctrl_BRAM_PORT_DIN(19),
      dina(11) => mb0_ilmb_ctrl_BRAM_PORT_DIN(20),
      dina(10) => mb0_ilmb_ctrl_BRAM_PORT_DIN(21),
      dina(9) => mb0_ilmb_ctrl_BRAM_PORT_DIN(22),
      dina(8) => mb0_ilmb_ctrl_BRAM_PORT_DIN(23),
      dina(7) => mb0_ilmb_ctrl_BRAM_PORT_DIN(24),
      dina(6) => mb0_ilmb_ctrl_BRAM_PORT_DIN(25),
      dina(5) => mb0_ilmb_ctrl_BRAM_PORT_DIN(26),
      dina(4) => mb0_ilmb_ctrl_BRAM_PORT_DIN(27),
      dina(3) => mb0_ilmb_ctrl_BRAM_PORT_DIN(28),
      dina(2) => mb0_ilmb_ctrl_BRAM_PORT_DIN(29),
      dina(1) => mb0_ilmb_ctrl_BRAM_PORT_DIN(30),
      dina(0) => mb0_ilmb_ctrl_BRAM_PORT_DIN(31),
      dinb(31) => mb0_dlmb_ctrl_BRAM_PORT_DIN(0),
      dinb(30) => mb0_dlmb_ctrl_BRAM_PORT_DIN(1),
      dinb(29) => mb0_dlmb_ctrl_BRAM_PORT_DIN(2),
      dinb(28) => mb0_dlmb_ctrl_BRAM_PORT_DIN(3),
      dinb(27) => mb0_dlmb_ctrl_BRAM_PORT_DIN(4),
      dinb(26) => mb0_dlmb_ctrl_BRAM_PORT_DIN(5),
      dinb(25) => mb0_dlmb_ctrl_BRAM_PORT_DIN(6),
      dinb(24) => mb0_dlmb_ctrl_BRAM_PORT_DIN(7),
      dinb(23) => mb0_dlmb_ctrl_BRAM_PORT_DIN(8),
      dinb(22) => mb0_dlmb_ctrl_BRAM_PORT_DIN(9),
      dinb(21) => mb0_dlmb_ctrl_BRAM_PORT_DIN(10),
      dinb(20) => mb0_dlmb_ctrl_BRAM_PORT_DIN(11),
      dinb(19) => mb0_dlmb_ctrl_BRAM_PORT_DIN(12),
      dinb(18) => mb0_dlmb_ctrl_BRAM_PORT_DIN(13),
      dinb(17) => mb0_dlmb_ctrl_BRAM_PORT_DIN(14),
      dinb(16) => mb0_dlmb_ctrl_BRAM_PORT_DIN(15),
      dinb(15) => mb0_dlmb_ctrl_BRAM_PORT_DIN(16),
      dinb(14) => mb0_dlmb_ctrl_BRAM_PORT_DIN(17),
      dinb(13) => mb0_dlmb_ctrl_BRAM_PORT_DIN(18),
      dinb(12) => mb0_dlmb_ctrl_BRAM_PORT_DIN(19),
      dinb(11) => mb0_dlmb_ctrl_BRAM_PORT_DIN(20),
      dinb(10) => mb0_dlmb_ctrl_BRAM_PORT_DIN(21),
      dinb(9) => mb0_dlmb_ctrl_BRAM_PORT_DIN(22),
      dinb(8) => mb0_dlmb_ctrl_BRAM_PORT_DIN(23),
      dinb(7) => mb0_dlmb_ctrl_BRAM_PORT_DIN(24),
      dinb(6) => mb0_dlmb_ctrl_BRAM_PORT_DIN(25),
      dinb(5) => mb0_dlmb_ctrl_BRAM_PORT_DIN(26),
      dinb(4) => mb0_dlmb_ctrl_BRAM_PORT_DIN(27),
      dinb(3) => mb0_dlmb_ctrl_BRAM_PORT_DIN(28),
      dinb(2) => mb0_dlmb_ctrl_BRAM_PORT_DIN(29),
      dinb(1) => mb0_dlmb_ctrl_BRAM_PORT_DIN(30),
      dinb(0) => mb0_dlmb_ctrl_BRAM_PORT_DIN(31),
      douta(31 downto 0) => mb0_ilmb_ctrl_BRAM_PORT_DOUT(31 downto 0),
      doutb(31 downto 0) => mb0_dlmb_ctrl_BRAM_PORT_DOUT(31 downto 0),
      ena => mb0_ilmb_ctrl_BRAM_PORT_EN,
      enb => mb0_dlmb_ctrl_BRAM_PORT_EN,
      rsta => mb0_ilmb_ctrl_BRAM_PORT_RST,
      rsta_busy => NLW_mb0_local_mem_rsta_busy_UNCONNECTED,
      rstb => mb0_dlmb_ctrl_BRAM_PORT_RST,
      rstb_busy => NLW_mb0_local_mem_rstb_busy_UNCONNECTED,
      wea(3) => mb0_ilmb_ctrl_BRAM_PORT_WE(0),
      wea(2) => mb0_ilmb_ctrl_BRAM_PORT_WE(1),
      wea(1) => mb0_ilmb_ctrl_BRAM_PORT_WE(2),
      wea(0) => mb0_ilmb_ctrl_BRAM_PORT_WE(3),
      web(3) => mb0_dlmb_ctrl_BRAM_PORT_WE(0),
      web(2) => mb0_dlmb_ctrl_BRAM_PORT_WE(1),
      web(1) => mb0_dlmb_ctrl_BRAM_PORT_WE(2),
      web(0) => mb0_dlmb_ctrl_BRAM_PORT_WE(3)
    );
mb_sc_0: component design_1_mb_sc_0_0
     port map (
      M00_AXI_araddr(31 downto 0) => mb_sc_0_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => mb_sc_0_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => mb_sc_0_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => mb_sc_0_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => mb_sc_0_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => mb_sc_0_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => mb_sc_0_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => mb_sc_0_M00_AXI_ARREADY(0),
      M00_AXI_arsize(2 downto 0) => mb_sc_0_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => mb_sc_0_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => mb_sc_0_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => mb_sc_0_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => mb_sc_0_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => mb_sc_0_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => mb_sc_0_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => mb_sc_0_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => mb_sc_0_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => mb_sc_0_M00_AXI_AWREADY(0),
      M00_AXI_awsize(2 downto 0) => mb_sc_0_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => mb_sc_0_M00_AXI_AWVALID,
      M00_AXI_bready => mb_sc_0_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => mb_sc_0_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid => mb_sc_0_M00_AXI_BVALID(0),
      M00_AXI_rdata(31 downto 0) => mb_sc_0_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rlast => mb_sc_0_M00_AXI_RLAST(0),
      M00_AXI_rready => mb_sc_0_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => mb_sc_0_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid => mb_sc_0_M00_AXI_RVALID(0),
      M00_AXI_wdata(31 downto 0) => mb_sc_0_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => mb_sc_0_M00_AXI_WLAST,
      M00_AXI_wready => mb_sc_0_M00_AXI_WREADY(0),
      M00_AXI_wstrb(3 downto 0) => mb_sc_0_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => mb_sc_0_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => microblaze_0_M_AXI_DC_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => microblaze_0_M_AXI_DC_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => microblaze_0_M_AXI_DC_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => microblaze_0_M_AXI_DC_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => microblaze_0_M_AXI_DC_ARLOCK,
      S00_AXI_arprot(2 downto 0) => microblaze_0_M_AXI_DC_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => microblaze_0_M_AXI_DC_ARQOS(3 downto 0),
      S00_AXI_arready => microblaze_0_M_AXI_DC_ARREADY,
      S00_AXI_arsize(2 downto 0) => microblaze_0_M_AXI_DC_ARSIZE(2 downto 0),
      S00_AXI_arvalid => microblaze_0_M_AXI_DC_ARVALID,
      S00_AXI_awaddr(31 downto 0) => microblaze_0_M_AXI_DC_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => microblaze_0_M_AXI_DC_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => microblaze_0_M_AXI_DC_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => microblaze_0_M_AXI_DC_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => microblaze_0_M_AXI_DC_AWLOCK,
      S00_AXI_awprot(2 downto 0) => microblaze_0_M_AXI_DC_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => microblaze_0_M_AXI_DC_AWQOS(3 downto 0),
      S00_AXI_awready => microblaze_0_M_AXI_DC_AWREADY,
      S00_AXI_awsize(2 downto 0) => microblaze_0_M_AXI_DC_AWSIZE(2 downto 0),
      S00_AXI_awvalid => microblaze_0_M_AXI_DC_AWVALID,
      S00_AXI_bready => microblaze_0_M_AXI_DC_BREADY,
      S00_AXI_bresp(1 downto 0) => microblaze_0_M_AXI_DC_BRESP(1 downto 0),
      S00_AXI_bvalid => microblaze_0_M_AXI_DC_BVALID,
      S00_AXI_rdata(31 downto 0) => microblaze_0_M_AXI_DC_RDATA(31 downto 0),
      S00_AXI_rlast => microblaze_0_M_AXI_DC_RLAST,
      S00_AXI_rready => microblaze_0_M_AXI_DC_RREADY,
      S00_AXI_rresp(1 downto 0) => microblaze_0_M_AXI_DC_RRESP(1 downto 0),
      S00_AXI_rvalid => microblaze_0_M_AXI_DC_RVALID,
      S00_AXI_wdata(31 downto 0) => microblaze_0_M_AXI_DC_WDATA(31 downto 0),
      S00_AXI_wlast => microblaze_0_M_AXI_DC_WLAST,
      S00_AXI_wready => microblaze_0_M_AXI_DC_WREADY,
      S00_AXI_wstrb(3 downto 0) => microblaze_0_M_AXI_DC_WSTRB(3 downto 0),
      S00_AXI_wvalid => microblaze_0_M_AXI_DC_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_0: component design_1_merge_0_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_0_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_0_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_0_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_0_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_0_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_0_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_0_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_0_M00_AXI_ARREADY(1),
      M00_AXI_arsize(2 downto 0) => merge_0_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_0_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_0_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_0_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_0_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_0_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_0_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_0_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_0_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_0_M00_AXI_AWREADY(1),
      M00_AXI_awsize(2 downto 0) => merge_0_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_0_M00_AXI_AWVALID,
      M00_AXI_bready => merge_0_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_0_M00_AXI_BRESP(3 downto 2),
      M00_AXI_bvalid => merge_0_M00_AXI_BVALID(1),
      M00_AXI_rdata(31 downto 0) => merge_0_M00_AXI_RDATA(63 downto 32),
      M00_AXI_rlast => merge_0_M00_AXI_RLAST(1),
      M00_AXI_rready => merge_0_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_0_M00_AXI_RRESP(3 downto 2),
      M00_AXI_rvalid => merge_0_M00_AXI_RVALID(1),
      M00_AXI_wdata(31 downto 0) => merge_0_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_0_M00_AXI_WLAST,
      M00_AXI_wready => merge_0_M00_AXI_WREADY(1),
      M00_AXI_wstrb(3 downto 0) => merge_0_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_0_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_0_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_0_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_0_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_0_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_0_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_0_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_0_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_0_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_0_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_0_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_0_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_0_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_0_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_0_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_0_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_0_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_0_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_0_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_0_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_0_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_0_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_0_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_0_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_0_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_0_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_0_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_0_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_0_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_0_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_0_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_0_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_0_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_0_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_0_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_0_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_0_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_0_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_0_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_0_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_0_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_0_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_0_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_0_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_0_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_0_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_0_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_0_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_0_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_0_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_0_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_0_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_0_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_0_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_0_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_0_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_0_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_0_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_0_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_0_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_0_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_0_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_0_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_0_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_0_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_0_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_0_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_0_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_0_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_0_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_0_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_0_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_0_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_0_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_0_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_0_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_0_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_0_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_0_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_0_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_0_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_0_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_0_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_0_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_0_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_0_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_0_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_0_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_0_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_0_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_0_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_0_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_0_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_0_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_0_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_0_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_0_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_0_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_0_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_0_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_1: component design_1_merge_1_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_1_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_1_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_1_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_1_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_1_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_1_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_1_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_1_M00_AXI_ARREADY(2),
      M00_AXI_arsize(2 downto 0) => merge_1_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_1_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_1_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_1_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_1_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_1_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_1_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_1_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_1_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_1_M00_AXI_AWREADY(2),
      M00_AXI_awsize(2 downto 0) => merge_1_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_1_M00_AXI_AWVALID,
      M00_AXI_bready => merge_1_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_1_M00_AXI_BRESP(5 downto 4),
      M00_AXI_bvalid => merge_1_M00_AXI_BVALID(2),
      M00_AXI_rdata(31 downto 0) => merge_1_M00_AXI_RDATA(95 downto 64),
      M00_AXI_rlast => merge_1_M00_AXI_RLAST(2),
      M00_AXI_rready => merge_1_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_1_M00_AXI_RRESP(5 downto 4),
      M00_AXI_rvalid => merge_1_M00_AXI_RVALID(2),
      M00_AXI_wdata(31 downto 0) => merge_1_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_1_M00_AXI_WLAST,
      M00_AXI_wready => merge_1_M00_AXI_WREADY(2),
      M00_AXI_wstrb(3 downto 0) => merge_1_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_1_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_1_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_1_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_1_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_1_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_1_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_1_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_1_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_1_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_1_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_1_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_1_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_1_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_1_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_1_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_1_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_1_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_1_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_1_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_1_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_1_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_1_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_1_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_1_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_1_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_1_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_1_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_1_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_1_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_1_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_1_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_1_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_1_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_1_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_1_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_1_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_1_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_1_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_1_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_1_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_1_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_1_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_1_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_1_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_1_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_1_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_1_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_1_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_1_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_1_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_1_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_1_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_1_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_1_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_1_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_1_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_1_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_1_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_1_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_1_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_1_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_1_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_1_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_1_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_1_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_1_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_1_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_1_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_1_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_1_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_1_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_1_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_1_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_1_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_1_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_1_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_1_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_1_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_1_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_1_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_1_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_1_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_1_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_1_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_1_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_1_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_1_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_1_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_1_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_1_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_1_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_1_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_1_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_1_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_1_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_1_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_1_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_1_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_1_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_1_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_2: component design_1_merge_2_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_2_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_2_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_2_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_2_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_2_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_2_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_2_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_2_M00_AXI_ARREADY(3),
      M00_AXI_arsize(2 downto 0) => merge_2_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_2_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_2_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_2_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_2_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_2_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_2_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_2_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_2_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_2_M00_AXI_AWREADY(3),
      M00_AXI_awsize(2 downto 0) => merge_2_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_2_M00_AXI_AWVALID,
      M00_AXI_bready => merge_2_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_2_M00_AXI_BRESP(7 downto 6),
      M00_AXI_bvalid => merge_2_M00_AXI_BVALID(3),
      M00_AXI_rdata(31 downto 0) => merge_2_M00_AXI_RDATA(127 downto 96),
      M00_AXI_rlast => merge_2_M00_AXI_RLAST(3),
      M00_AXI_rready => merge_2_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_2_M00_AXI_RRESP(7 downto 6),
      M00_AXI_rvalid => merge_2_M00_AXI_RVALID(3),
      M00_AXI_wdata(31 downto 0) => merge_2_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_2_M00_AXI_WLAST,
      M00_AXI_wready => merge_2_M00_AXI_WREADY(3),
      M00_AXI_wstrb(3 downto 0) => merge_2_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_2_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_2_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_2_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_2_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_2_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_2_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_2_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_2_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_2_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_2_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_2_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_2_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_2_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_2_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_2_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_2_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_2_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_2_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_2_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_2_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_2_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_2_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_2_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_2_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_2_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_2_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_2_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_2_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_2_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_2_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_2_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_2_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_2_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_2_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_2_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_2_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_2_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_2_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_2_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_2_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_2_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_2_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_2_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_2_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_2_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_2_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_2_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_2_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_2_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_2_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_2_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_2_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_2_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_2_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_2_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_2_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_2_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_2_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_2_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_2_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_2_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_2_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_2_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_2_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_2_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_2_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_2_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_2_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_2_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_2_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_2_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_2_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_2_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_2_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_2_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_2_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_2_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_2_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_2_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_2_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_2_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_2_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_2_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_2_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_2_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_2_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_2_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_2_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_2_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_2_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_2_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_2_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_2_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_2_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_2_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_2_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_2_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_2_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_2_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_2_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_3: component design_1_merge_3_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_3_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_3_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_3_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_3_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_3_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_3_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_3_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_3_M00_AXI_ARREADY(4),
      M00_AXI_arsize(2 downto 0) => merge_3_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_3_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_3_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_3_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_3_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_3_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_3_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_3_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_3_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_3_M00_AXI_AWREADY(4),
      M00_AXI_awsize(2 downto 0) => merge_3_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_3_M00_AXI_AWVALID,
      M00_AXI_bready => merge_3_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_3_M00_AXI_BRESP(9 downto 8),
      M00_AXI_bvalid => merge_3_M00_AXI_BVALID(4),
      M00_AXI_rdata(31 downto 0) => merge_3_M00_AXI_RDATA(159 downto 128),
      M00_AXI_rlast => merge_3_M00_AXI_RLAST(4),
      M00_AXI_rready => merge_3_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_3_M00_AXI_RRESP(9 downto 8),
      M00_AXI_rvalid => merge_3_M00_AXI_RVALID(4),
      M00_AXI_wdata(31 downto 0) => merge_3_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_3_M00_AXI_WLAST,
      M00_AXI_wready => merge_3_M00_AXI_WREADY(4),
      M00_AXI_wstrb(3 downto 0) => merge_3_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_3_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_3_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_3_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_3_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_3_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_3_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_3_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_3_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_3_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_3_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_3_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_3_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_3_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_3_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_3_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_3_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_3_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_3_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_3_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_3_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_3_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_3_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_3_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_3_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_3_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_3_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_3_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_3_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_3_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_3_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_3_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_3_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_3_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_3_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_3_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_3_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_3_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_3_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_3_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_3_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_3_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_3_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_3_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_3_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_3_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_3_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_3_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_3_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_3_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_3_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_3_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_3_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_3_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_3_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_3_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_3_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_3_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_3_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_3_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_3_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_3_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_3_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_3_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_3_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_3_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_3_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_3_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_3_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_3_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_3_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_3_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_3_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_3_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_3_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_3_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_3_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_3_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_3_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_3_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_3_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_3_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_3_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_3_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_3_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_3_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_3_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_3_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_3_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_3_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_3_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_3_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_3_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_3_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_3_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_3_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_3_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_3_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_3_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_3_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_3_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_4: component design_1_merge_4_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_4_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_4_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_4_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_4_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_4_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_4_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_4_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_4_M00_AXI_ARREADY(5),
      M00_AXI_arsize(2 downto 0) => merge_4_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_4_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_4_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_4_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_4_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_4_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_4_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_4_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_4_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_4_M00_AXI_AWREADY(5),
      M00_AXI_awsize(2 downto 0) => merge_4_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_4_M00_AXI_AWVALID,
      M00_AXI_bready => merge_4_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_4_M00_AXI_BRESP(11 downto 10),
      M00_AXI_bvalid => merge_4_M00_AXI_BVALID(5),
      M00_AXI_rdata(31 downto 0) => merge_4_M00_AXI_RDATA(191 downto 160),
      M00_AXI_rlast => merge_4_M00_AXI_RLAST(5),
      M00_AXI_rready => merge_4_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_4_M00_AXI_RRESP(11 downto 10),
      M00_AXI_rvalid => merge_4_M00_AXI_RVALID(5),
      M00_AXI_wdata(31 downto 0) => merge_4_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_4_M00_AXI_WLAST,
      M00_AXI_wready => merge_4_M00_AXI_WREADY(5),
      M00_AXI_wstrb(3 downto 0) => merge_4_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_4_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_4_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_4_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_4_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_4_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_4_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_4_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_4_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_4_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_4_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_4_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_4_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_4_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_4_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_4_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_4_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_4_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_4_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_4_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_4_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_4_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_4_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_4_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_4_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_4_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_4_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_4_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_4_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_4_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_4_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_4_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_4_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_4_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_4_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_4_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_4_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_4_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_4_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_4_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_4_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_4_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_4_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_4_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_4_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_4_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_4_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_4_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_4_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_4_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_4_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_4_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_4_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_4_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_4_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_4_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_4_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_4_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_4_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_4_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_4_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_4_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_4_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_4_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_4_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_4_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_4_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_4_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_4_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_4_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_4_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_4_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_4_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_4_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_4_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_4_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_4_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_4_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_4_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_4_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_4_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_4_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_4_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_4_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_4_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_4_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_4_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_4_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_4_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_4_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_4_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_4_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_4_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_4_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_4_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_4_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_4_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_4_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_4_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_4_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_4_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
merge_5: component design_1_merge_5_0
     port map (
      M00_AXI_araddr(31 downto 0) => merge_5_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => merge_5_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => merge_5_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arlen(7 downto 0) => merge_5_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => merge_5_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => merge_5_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => merge_5_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready => merge_5_M00_AXI_ARREADY(6),
      M00_AXI_arsize(2 downto 0) => merge_5_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid => merge_5_M00_AXI_ARVALID,
      M00_AXI_awaddr(31 downto 0) => merge_5_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => merge_5_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => merge_5_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awlen(7 downto 0) => merge_5_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => merge_5_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => merge_5_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => merge_5_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready => merge_5_M00_AXI_AWREADY(6),
      M00_AXI_awsize(2 downto 0) => merge_5_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid => merge_5_M00_AXI_AWVALID,
      M00_AXI_bready => merge_5_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => merge_5_M00_AXI_BRESP(13 downto 12),
      M00_AXI_bvalid => merge_5_M00_AXI_BVALID(6),
      M00_AXI_rdata(31 downto 0) => merge_5_M00_AXI_RDATA(223 downto 192),
      M00_AXI_rlast => merge_5_M00_AXI_RLAST(6),
      M00_AXI_rready => merge_5_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => merge_5_M00_AXI_RRESP(13 downto 12),
      M00_AXI_rvalid => merge_5_M00_AXI_RVALID(6),
      M00_AXI_wdata(31 downto 0) => merge_5_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast => merge_5_M00_AXI_WLAST,
      M00_AXI_wready => merge_5_M00_AXI_WREADY(6),
      M00_AXI_wstrb(3 downto 0) => merge_5_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => merge_5_M00_AXI_WVALID,
      S00_AXI_araddr(31 downto 0) => matmul_5_m_axi_gmem0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => matmul_5_m_axi_gmem0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => matmul_5_m_axi_gmem0_ARCACHE(3 downto 0),
      S00_AXI_arlen(7 downto 0) => matmul_5_m_axi_gmem0_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => matmul_5_m_axi_gmem0_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => matmul_5_m_axi_gmem0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => matmul_5_m_axi_gmem0_ARQOS(3 downto 0),
      S00_AXI_arready => matmul_5_m_axi_gmem0_ARREADY,
      S00_AXI_arsize(2 downto 0) => matmul_5_m_axi_gmem0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => matmul_5_m_axi_gmem0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => matmul_5_m_axi_gmem0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => matmul_5_m_axi_gmem0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => matmul_5_m_axi_gmem0_AWCACHE(3 downto 0),
      S00_AXI_awlen(7 downto 0) => matmul_5_m_axi_gmem0_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => matmul_5_m_axi_gmem0_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => matmul_5_m_axi_gmem0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => matmul_5_m_axi_gmem0_AWQOS(3 downto 0),
      S00_AXI_awready => matmul_5_m_axi_gmem0_AWREADY,
      S00_AXI_awsize(2 downto 0) => matmul_5_m_axi_gmem0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => matmul_5_m_axi_gmem0_AWVALID,
      S00_AXI_bready => matmul_5_m_axi_gmem0_BREADY,
      S00_AXI_bresp(1 downto 0) => matmul_5_m_axi_gmem0_BRESP(1 downto 0),
      S00_AXI_bvalid => matmul_5_m_axi_gmem0_BVALID,
      S00_AXI_rdata(31 downto 0) => matmul_5_m_axi_gmem0_RDATA(31 downto 0),
      S00_AXI_rlast => matmul_5_m_axi_gmem0_RLAST,
      S00_AXI_rready => matmul_5_m_axi_gmem0_RREADY,
      S00_AXI_rresp(1 downto 0) => matmul_5_m_axi_gmem0_RRESP(1 downto 0),
      S00_AXI_rvalid => matmul_5_m_axi_gmem0_RVALID,
      S00_AXI_wdata(31 downto 0) => matmul_5_m_axi_gmem0_WDATA(31 downto 0),
      S00_AXI_wlast => matmul_5_m_axi_gmem0_WLAST,
      S00_AXI_wready => matmul_5_m_axi_gmem0_WREADY,
      S00_AXI_wstrb(3 downto 0) => matmul_5_m_axi_gmem0_WSTRB(3 downto 0),
      S00_AXI_wvalid => matmul_5_m_axi_gmem0_WVALID,
      S01_AXI_araddr(31 downto 0) => matmul_5_m_axi_gmem1_ARADDR(31 downto 0),
      S01_AXI_arburst(1 downto 0) => matmul_5_m_axi_gmem1_ARBURST(1 downto 0),
      S01_AXI_arcache(3 downto 0) => matmul_5_m_axi_gmem1_ARCACHE(3 downto 0),
      S01_AXI_arlen(7 downto 0) => matmul_5_m_axi_gmem1_ARLEN(7 downto 0),
      S01_AXI_arlock(0) => matmul_5_m_axi_gmem1_ARLOCK(0),
      S01_AXI_arprot(2 downto 0) => matmul_5_m_axi_gmem1_ARPROT(2 downto 0),
      S01_AXI_arqos(3 downto 0) => matmul_5_m_axi_gmem1_ARQOS(3 downto 0),
      S01_AXI_arready => matmul_5_m_axi_gmem1_ARREADY,
      S01_AXI_arsize(2 downto 0) => matmul_5_m_axi_gmem1_ARSIZE(2 downto 0),
      S01_AXI_arvalid => matmul_5_m_axi_gmem1_ARVALID,
      S01_AXI_awaddr(31 downto 0) => matmul_5_m_axi_gmem1_AWADDR(31 downto 0),
      S01_AXI_awburst(1 downto 0) => matmul_5_m_axi_gmem1_AWBURST(1 downto 0),
      S01_AXI_awcache(3 downto 0) => matmul_5_m_axi_gmem1_AWCACHE(3 downto 0),
      S01_AXI_awlen(7 downto 0) => matmul_5_m_axi_gmem1_AWLEN(7 downto 0),
      S01_AXI_awlock(0) => matmul_5_m_axi_gmem1_AWLOCK(0),
      S01_AXI_awprot(2 downto 0) => matmul_5_m_axi_gmem1_AWPROT(2 downto 0),
      S01_AXI_awqos(3 downto 0) => matmul_5_m_axi_gmem1_AWQOS(3 downto 0),
      S01_AXI_awready => matmul_5_m_axi_gmem1_AWREADY,
      S01_AXI_awsize(2 downto 0) => matmul_5_m_axi_gmem1_AWSIZE(2 downto 0),
      S01_AXI_awvalid => matmul_5_m_axi_gmem1_AWVALID,
      S01_AXI_bready => matmul_5_m_axi_gmem1_BREADY,
      S01_AXI_bresp(1 downto 0) => matmul_5_m_axi_gmem1_BRESP(1 downto 0),
      S01_AXI_bvalid => matmul_5_m_axi_gmem1_BVALID,
      S01_AXI_rdata(31 downto 0) => matmul_5_m_axi_gmem1_RDATA(31 downto 0),
      S01_AXI_rlast => matmul_5_m_axi_gmem1_RLAST,
      S01_AXI_rready => matmul_5_m_axi_gmem1_RREADY,
      S01_AXI_rresp(1 downto 0) => matmul_5_m_axi_gmem1_RRESP(1 downto 0),
      S01_AXI_rvalid => matmul_5_m_axi_gmem1_RVALID,
      S01_AXI_wdata(31 downto 0) => matmul_5_m_axi_gmem1_WDATA(31 downto 0),
      S01_AXI_wlast => matmul_5_m_axi_gmem1_WLAST,
      S01_AXI_wready => matmul_5_m_axi_gmem1_WREADY,
      S01_AXI_wstrb(3 downto 0) => matmul_5_m_axi_gmem1_WSTRB(3 downto 0),
      S01_AXI_wvalid => matmul_5_m_axi_gmem1_WVALID,
      S02_AXI_araddr(31 downto 0) => matmul_5_m_axi_gmem2_ARADDR(31 downto 0),
      S02_AXI_arburst(1 downto 0) => matmul_5_m_axi_gmem2_ARBURST(1 downto 0),
      S02_AXI_arcache(3 downto 0) => matmul_5_m_axi_gmem2_ARCACHE(3 downto 0),
      S02_AXI_arlen(7 downto 0) => matmul_5_m_axi_gmem2_ARLEN(7 downto 0),
      S02_AXI_arlock(0) => matmul_5_m_axi_gmem2_ARLOCK(0),
      S02_AXI_arprot(2 downto 0) => matmul_5_m_axi_gmem2_ARPROT(2 downto 0),
      S02_AXI_arqos(3 downto 0) => matmul_5_m_axi_gmem2_ARQOS(3 downto 0),
      S02_AXI_arready => matmul_5_m_axi_gmem2_ARREADY,
      S02_AXI_arsize(2 downto 0) => matmul_5_m_axi_gmem2_ARSIZE(2 downto 0),
      S02_AXI_arvalid => matmul_5_m_axi_gmem2_ARVALID,
      S02_AXI_awaddr(31 downto 0) => matmul_5_m_axi_gmem2_AWADDR(31 downto 0),
      S02_AXI_awburst(1 downto 0) => matmul_5_m_axi_gmem2_AWBURST(1 downto 0),
      S02_AXI_awcache(3 downto 0) => matmul_5_m_axi_gmem2_AWCACHE(3 downto 0),
      S02_AXI_awlen(7 downto 0) => matmul_5_m_axi_gmem2_AWLEN(7 downto 0),
      S02_AXI_awlock(0) => matmul_5_m_axi_gmem2_AWLOCK(0),
      S02_AXI_awprot(2 downto 0) => matmul_5_m_axi_gmem2_AWPROT(2 downto 0),
      S02_AXI_awqos(3 downto 0) => matmul_5_m_axi_gmem2_AWQOS(3 downto 0),
      S02_AXI_awready => matmul_5_m_axi_gmem2_AWREADY,
      S02_AXI_awsize(2 downto 0) => matmul_5_m_axi_gmem2_AWSIZE(2 downto 0),
      S02_AXI_awvalid => matmul_5_m_axi_gmem2_AWVALID,
      S02_AXI_bready => matmul_5_m_axi_gmem2_BREADY,
      S02_AXI_bresp(1 downto 0) => matmul_5_m_axi_gmem2_BRESP(1 downto 0),
      S02_AXI_bvalid => matmul_5_m_axi_gmem2_BVALID,
      S02_AXI_rdata(31 downto 0) => matmul_5_m_axi_gmem2_RDATA(31 downto 0),
      S02_AXI_rlast => matmul_5_m_axi_gmem2_RLAST,
      S02_AXI_rready => matmul_5_m_axi_gmem2_RREADY,
      S02_AXI_rresp(1 downto 0) => matmul_5_m_axi_gmem2_RRESP(1 downto 0),
      S02_AXI_rvalid => matmul_5_m_axi_gmem2_RVALID,
      S02_AXI_wdata(31 downto 0) => matmul_5_m_axi_gmem2_WDATA(31 downto 0),
      S02_AXI_wlast => matmul_5_m_axi_gmem2_WLAST,
      S02_AXI_wready => matmul_5_m_axi_gmem2_WREADY,
      S02_AXI_wstrb(3 downto 0) => matmul_5_m_axi_gmem2_WSTRB(3 downto 0),
      S02_AXI_wvalid => matmul_5_m_axi_gmem2_WVALID,
      aclk => zynq_ps_FCLK_CLK0,
      aresetn => ps_reset_peripheral_aresetn(0)
    );
microblaze_0: component design_1_microblaze_0_0
     port map (
      Byte_Enable(0 to 3) => microblaze_0_DLMB_BE(0 to 3),
      Clk => zynq_ps_FCLK_CLK0,
      DCE => microblaze_0_DLMB_CE,
      DReady => microblaze_0_DLMB_READY,
      DUE => microblaze_0_DLMB_UE,
      DWait => microblaze_0_DLMB_WAIT,
      D_AS => microblaze_0_DLMB_ADDRSTROBE,
      Data_Addr(0 to 31) => microblaze_0_DLMB_ABUS(0 to 31),
      Data_Read(0 to 31) => microblaze_0_DLMB_READDBUS(0 to 31),
      Data_Write(0 to 31) => microblaze_0_DLMB_WRITEDBUS(0 to 31),
      Dbg_Capture => '0',
      Dbg_Clk => '0',
      Dbg_Disable => '0',
      Dbg_Reg_En(0 to 7) => B"00000000",
      Dbg_Shift => '0',
      Dbg_TDI => '0',
      Dbg_TDO => NLW_microblaze_0_Dbg_TDO_UNCONNECTED,
      Dbg_Update => '0',
      Debug_Rst => '0',
      ICE => microblaze_0_ILMB_CE,
      IFetch => microblaze_0_ILMB_READSTROBE,
      IReady => microblaze_0_ILMB_READY,
      IUE => microblaze_0_ILMB_UE,
      IWAIT => microblaze_0_ILMB_WAIT,
      I_AS => microblaze_0_ILMB_ADDRSTROBE,
      Instr(0 to 31) => microblaze_0_ILMB_READDBUS(0 to 31),
      Instr_Addr(0 to 31) => microblaze_0_ILMB_ABUS(0 to 31),
      Interrupt => '0',
      Interrupt_Ack(0 to 1) => NLW_microblaze_0_Interrupt_Ack_UNCONNECTED(0 to 1),
      Interrupt_Address(0 to 31) => B"00000000000000000000000000000000",
      M_AXI_DC_ARADDR(31 downto 0) => microblaze_0_M_AXI_DC_ARADDR(31 downto 0),
      M_AXI_DC_ARBURST(1 downto 0) => microblaze_0_M_AXI_DC_ARBURST(1 downto 0),
      M_AXI_DC_ARCACHE(3 downto 0) => microblaze_0_M_AXI_DC_ARCACHE(3 downto 0),
      M_AXI_DC_ARID(0) => NLW_microblaze_0_M_AXI_DC_ARID_UNCONNECTED(0),
      M_AXI_DC_ARLEN(7 downto 0) => microblaze_0_M_AXI_DC_ARLEN(7 downto 0),
      M_AXI_DC_ARLOCK => microblaze_0_M_AXI_DC_ARLOCK,
      M_AXI_DC_ARPROT(2 downto 0) => microblaze_0_M_AXI_DC_ARPROT(2 downto 0),
      M_AXI_DC_ARQOS(3 downto 0) => microblaze_0_M_AXI_DC_ARQOS(3 downto 0),
      M_AXI_DC_ARREADY => microblaze_0_M_AXI_DC_ARREADY,
      M_AXI_DC_ARSIZE(2 downto 0) => microblaze_0_M_AXI_DC_ARSIZE(2 downto 0),
      M_AXI_DC_ARVALID => microblaze_0_M_AXI_DC_ARVALID,
      M_AXI_DC_AWADDR(31 downto 0) => microblaze_0_M_AXI_DC_AWADDR(31 downto 0),
      M_AXI_DC_AWBURST(1 downto 0) => microblaze_0_M_AXI_DC_AWBURST(1 downto 0),
      M_AXI_DC_AWCACHE(3 downto 0) => microblaze_0_M_AXI_DC_AWCACHE(3 downto 0),
      M_AXI_DC_AWID(0) => NLW_microblaze_0_M_AXI_DC_AWID_UNCONNECTED(0),
      M_AXI_DC_AWLEN(7 downto 0) => microblaze_0_M_AXI_DC_AWLEN(7 downto 0),
      M_AXI_DC_AWLOCK => microblaze_0_M_AXI_DC_AWLOCK,
      M_AXI_DC_AWPROT(2 downto 0) => microblaze_0_M_AXI_DC_AWPROT(2 downto 0),
      M_AXI_DC_AWQOS(3 downto 0) => microblaze_0_M_AXI_DC_AWQOS(3 downto 0),
      M_AXI_DC_AWREADY => microblaze_0_M_AXI_DC_AWREADY,
      M_AXI_DC_AWSIZE(2 downto 0) => microblaze_0_M_AXI_DC_AWSIZE(2 downto 0),
      M_AXI_DC_AWVALID => microblaze_0_M_AXI_DC_AWVALID,
      M_AXI_DC_BID(0) => '0',
      M_AXI_DC_BREADY => microblaze_0_M_AXI_DC_BREADY,
      M_AXI_DC_BRESP(1 downto 0) => microblaze_0_M_AXI_DC_BRESP(1 downto 0),
      M_AXI_DC_BVALID => microblaze_0_M_AXI_DC_BVALID,
      M_AXI_DC_RDATA(31 downto 0) => microblaze_0_M_AXI_DC_RDATA(31 downto 0),
      M_AXI_DC_RID(0) => '0',
      M_AXI_DC_RLAST => microblaze_0_M_AXI_DC_RLAST,
      M_AXI_DC_RREADY => microblaze_0_M_AXI_DC_RREADY,
      M_AXI_DC_RRESP(1 downto 0) => microblaze_0_M_AXI_DC_RRESP(1 downto 0),
      M_AXI_DC_RVALID => microblaze_0_M_AXI_DC_RVALID,
      M_AXI_DC_WDATA(31 downto 0) => microblaze_0_M_AXI_DC_WDATA(31 downto 0),
      M_AXI_DC_WLAST => microblaze_0_M_AXI_DC_WLAST,
      M_AXI_DC_WREADY => microblaze_0_M_AXI_DC_WREADY,
      M_AXI_DC_WSTRB(3 downto 0) => microblaze_0_M_AXI_DC_WSTRB(3 downto 0),
      M_AXI_DC_WVALID => microblaze_0_M_AXI_DC_WVALID,
      Read_Strobe => microblaze_0_DLMB_READSTROBE,
      Reset => ps_reset_mb_reset,
      Write_Strobe => microblaze_0_DLMB_WRITESTROBE
    );
ps_axi_periph: entity work.design_1_ps_axi_periph_0
     port map (
      ACLK => zynq_ps_FCLK_CLK0,
      ARESETN => ps_reset_peripheral_aresetn(0),
      M00_ACLK => zynq_ps_FCLK_CLK0,
      M00_ARESETN => ps_reset_peripheral_aresetn(0),
      M00_AXI_araddr(31 downto 0) => ps_axi_periph_M00_AXI_ARADDR(31 downto 0),
      M00_AXI_arburst(1 downto 0) => ps_axi_periph_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => ps_axi_periph_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arid(11 downto 0) => ps_axi_periph_M00_AXI_ARID(11 downto 0),
      M00_AXI_arlen(7 downto 0) => ps_axi_periph_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => ps_axi_periph_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => ps_axi_periph_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => ps_axi_periph_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready(0) => ps_axi_periph_M00_AXI_ARREADY(7),
      M00_AXI_arsize(2 downto 0) => ps_axi_periph_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_arvalid(0) => ps_axi_periph_M00_AXI_ARVALID(0),
      M00_AXI_awaddr(31 downto 0) => ps_axi_periph_M00_AXI_AWADDR(31 downto 0),
      M00_AXI_awburst(1 downto 0) => ps_axi_periph_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => ps_axi_periph_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awid(11 downto 0) => ps_axi_periph_M00_AXI_AWID(11 downto 0),
      M00_AXI_awlen(7 downto 0) => ps_axi_periph_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => ps_axi_periph_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => ps_axi_periph_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => ps_axi_periph_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready(0) => ps_axi_periph_M00_AXI_AWREADY(7),
      M00_AXI_awsize(2 downto 0) => ps_axi_periph_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awvalid(0) => ps_axi_periph_M00_AXI_AWVALID(0),
      M00_AXI_bid(14 downto 0) => ps_axi_periph_M00_AXI_BID(119 downto 105),
      M00_AXI_bready(0) => ps_axi_periph_M00_AXI_BREADY(0),
      M00_AXI_bresp(1 downto 0) => ps_axi_periph_M00_AXI_BRESP(15 downto 14),
      M00_AXI_bvalid(0) => ps_axi_periph_M00_AXI_BVALID(7),
      M00_AXI_rdata(31 downto 0) => ps_axi_periph_M00_AXI_RDATA(255 downto 224),
      M00_AXI_rid(14 downto 0) => ps_axi_periph_M00_AXI_RID(119 downto 105),
      M00_AXI_rlast(0) => ps_axi_periph_M00_AXI_RLAST(7),
      M00_AXI_rready(0) => ps_axi_periph_M00_AXI_RREADY(0),
      M00_AXI_rresp(1 downto 0) => ps_axi_periph_M00_AXI_RRESP(15 downto 14),
      M00_AXI_rvalid(0) => ps_axi_periph_M00_AXI_RVALID(7),
      M00_AXI_wdata(31 downto 0) => ps_axi_periph_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast(0) => ps_axi_periph_M00_AXI_WLAST(0),
      M00_AXI_wready(0) => ps_axi_periph_M00_AXI_WREADY(7),
      M00_AXI_wstrb(3 downto 0) => ps_axi_periph_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid(0) => ps_axi_periph_M00_AXI_WVALID(0),
      M01_ACLK => zynq_ps_FCLK_CLK0,
      M01_ARESETN => ps_reset_peripheral_aresetn(0),
      M01_AXI_araddr(31 downto 0) => ps_axi_periph_M01_AXI_ARADDR(31 downto 0),
      M01_AXI_arready => ps_axi_periph_M01_AXI_ARREADY,
      M01_AXI_arvalid => ps_axi_periph_M01_AXI_ARVALID,
      M01_AXI_awaddr(31 downto 0) => ps_axi_periph_M01_AXI_AWADDR(31 downto 0),
      M01_AXI_awready => ps_axi_periph_M01_AXI_AWREADY,
      M01_AXI_awvalid => ps_axi_periph_M01_AXI_AWVALID,
      M01_AXI_bready => ps_axi_periph_M01_AXI_BREADY,
      M01_AXI_bresp(1 downto 0) => ps_axi_periph_M01_AXI_BRESP(1 downto 0),
      M01_AXI_bvalid => ps_axi_periph_M01_AXI_BVALID,
      M01_AXI_rdata(31 downto 0) => ps_axi_periph_M01_AXI_RDATA(31 downto 0),
      M01_AXI_rready => ps_axi_periph_M01_AXI_RREADY,
      M01_AXI_rresp(1 downto 0) => ps_axi_periph_M01_AXI_RRESP(1 downto 0),
      M01_AXI_rvalid => ps_axi_periph_M01_AXI_RVALID,
      M01_AXI_wdata(31 downto 0) => ps_axi_periph_M01_AXI_WDATA(31 downto 0),
      M01_AXI_wready => ps_axi_periph_M01_AXI_WREADY,
      M01_AXI_wstrb(3 downto 0) => ps_axi_periph_M01_AXI_WSTRB(3 downto 0),
      M01_AXI_wvalid => ps_axi_periph_M01_AXI_WVALID,
      M02_ACLK => zynq_ps_FCLK_CLK0,
      M02_ARESETN => ps_reset_peripheral_aresetn(0),
      M02_AXI_araddr(31 downto 0) => ps_axi_periph_M02_AXI_ARADDR(31 downto 0),
      M02_AXI_arready => ps_axi_periph_M02_AXI_ARREADY,
      M02_AXI_arvalid => ps_axi_periph_M02_AXI_ARVALID,
      M02_AXI_awaddr(31 downto 0) => ps_axi_periph_M02_AXI_AWADDR(31 downto 0),
      M02_AXI_awready => ps_axi_periph_M02_AXI_AWREADY,
      M02_AXI_awvalid => ps_axi_periph_M02_AXI_AWVALID,
      M02_AXI_bready => ps_axi_periph_M02_AXI_BREADY,
      M02_AXI_bresp(1 downto 0) => ps_axi_periph_M02_AXI_BRESP(1 downto 0),
      M02_AXI_bvalid => ps_axi_periph_M02_AXI_BVALID,
      M02_AXI_rdata(31 downto 0) => ps_axi_periph_M02_AXI_RDATA(31 downto 0),
      M02_AXI_rready => ps_axi_periph_M02_AXI_RREADY,
      M02_AXI_rresp(1 downto 0) => ps_axi_periph_M02_AXI_RRESP(1 downto 0),
      M02_AXI_rvalid => ps_axi_periph_M02_AXI_RVALID,
      M02_AXI_wdata(31 downto 0) => ps_axi_periph_M02_AXI_WDATA(31 downto 0),
      M02_AXI_wready => ps_axi_periph_M02_AXI_WREADY,
      M02_AXI_wstrb(3 downto 0) => ps_axi_periph_M02_AXI_WSTRB(3 downto 0),
      M02_AXI_wvalid => ps_axi_periph_M02_AXI_WVALID,
      M03_ACLK => zynq_ps_FCLK_CLK0,
      M03_ARESETN => ps_reset_peripheral_aresetn(0),
      M03_AXI_araddr(31 downto 0) => ps_axi_periph_M03_AXI_ARADDR(31 downto 0),
      M03_AXI_arready => ps_axi_periph_M03_AXI_ARREADY,
      M03_AXI_arvalid => ps_axi_periph_M03_AXI_ARVALID,
      M03_AXI_awaddr(31 downto 0) => ps_axi_periph_M03_AXI_AWADDR(31 downto 0),
      M03_AXI_awready => ps_axi_periph_M03_AXI_AWREADY,
      M03_AXI_awvalid => ps_axi_periph_M03_AXI_AWVALID,
      M03_AXI_bready => ps_axi_periph_M03_AXI_BREADY,
      M03_AXI_bresp(1 downto 0) => ps_axi_periph_M03_AXI_BRESP(1 downto 0),
      M03_AXI_bvalid => ps_axi_periph_M03_AXI_BVALID,
      M03_AXI_rdata(31 downto 0) => ps_axi_periph_M03_AXI_RDATA(31 downto 0),
      M03_AXI_rready => ps_axi_periph_M03_AXI_RREADY,
      M03_AXI_rresp(1 downto 0) => ps_axi_periph_M03_AXI_RRESP(1 downto 0),
      M03_AXI_rvalid => ps_axi_periph_M03_AXI_RVALID,
      M03_AXI_wdata(31 downto 0) => ps_axi_periph_M03_AXI_WDATA(31 downto 0),
      M03_AXI_wready => ps_axi_periph_M03_AXI_WREADY,
      M03_AXI_wstrb(3 downto 0) => ps_axi_periph_M03_AXI_WSTRB(3 downto 0),
      M03_AXI_wvalid => ps_axi_periph_M03_AXI_WVALID,
      M04_ACLK => zynq_ps_FCLK_CLK0,
      M04_ARESETN => ps_reset_peripheral_aresetn(0),
      M04_AXI_araddr(31 downto 0) => ps_axi_periph_M04_AXI_ARADDR(31 downto 0),
      M04_AXI_arready => ps_axi_periph_M04_AXI_ARREADY,
      M04_AXI_arvalid => ps_axi_periph_M04_AXI_ARVALID,
      M04_AXI_awaddr(31 downto 0) => ps_axi_periph_M04_AXI_AWADDR(31 downto 0),
      M04_AXI_awready => ps_axi_periph_M04_AXI_AWREADY,
      M04_AXI_awvalid => ps_axi_periph_M04_AXI_AWVALID,
      M04_AXI_bready => ps_axi_periph_M04_AXI_BREADY,
      M04_AXI_bresp(1 downto 0) => ps_axi_periph_M04_AXI_BRESP(1 downto 0),
      M04_AXI_bvalid => ps_axi_periph_M04_AXI_BVALID,
      M04_AXI_rdata(31 downto 0) => ps_axi_periph_M04_AXI_RDATA(31 downto 0),
      M04_AXI_rready => ps_axi_periph_M04_AXI_RREADY,
      M04_AXI_rresp(1 downto 0) => ps_axi_periph_M04_AXI_RRESP(1 downto 0),
      M04_AXI_rvalid => ps_axi_periph_M04_AXI_RVALID,
      M04_AXI_wdata(31 downto 0) => ps_axi_periph_M04_AXI_WDATA(31 downto 0),
      M04_AXI_wready => ps_axi_periph_M04_AXI_WREADY,
      M04_AXI_wstrb(3 downto 0) => ps_axi_periph_M04_AXI_WSTRB(3 downto 0),
      M04_AXI_wvalid => ps_axi_periph_M04_AXI_WVALID,
      M05_ACLK => zynq_ps_FCLK_CLK0,
      M05_ARESETN => ps_reset_peripheral_aresetn(0),
      M05_AXI_araddr(31 downto 0) => ps_axi_periph_M05_AXI_ARADDR(31 downto 0),
      M05_AXI_arready => ps_axi_periph_M05_AXI_ARREADY,
      M05_AXI_arvalid => ps_axi_periph_M05_AXI_ARVALID,
      M05_AXI_awaddr(31 downto 0) => ps_axi_periph_M05_AXI_AWADDR(31 downto 0),
      M05_AXI_awready => ps_axi_periph_M05_AXI_AWREADY,
      M05_AXI_awvalid => ps_axi_periph_M05_AXI_AWVALID,
      M05_AXI_bready => ps_axi_periph_M05_AXI_BREADY,
      M05_AXI_bresp(1 downto 0) => ps_axi_periph_M05_AXI_BRESP(1 downto 0),
      M05_AXI_bvalid => ps_axi_periph_M05_AXI_BVALID,
      M05_AXI_rdata(31 downto 0) => ps_axi_periph_M05_AXI_RDATA(31 downto 0),
      M05_AXI_rready => ps_axi_periph_M05_AXI_RREADY,
      M05_AXI_rresp(1 downto 0) => ps_axi_periph_M05_AXI_RRESP(1 downto 0),
      M05_AXI_rvalid => ps_axi_periph_M05_AXI_RVALID,
      M05_AXI_wdata(31 downto 0) => ps_axi_periph_M05_AXI_WDATA(31 downto 0),
      M05_AXI_wready => ps_axi_periph_M05_AXI_WREADY,
      M05_AXI_wstrb(3 downto 0) => ps_axi_periph_M05_AXI_WSTRB(3 downto 0),
      M05_AXI_wvalid => ps_axi_periph_M05_AXI_WVALID,
      M06_ACLK => zynq_ps_FCLK_CLK0,
      M06_ARESETN => ps_reset_peripheral_aresetn(0),
      M06_AXI_araddr(31 downto 0) => ps_axi_periph_M06_AXI_ARADDR(31 downto 0),
      M06_AXI_arready => ps_axi_periph_M06_AXI_ARREADY,
      M06_AXI_arvalid => ps_axi_periph_M06_AXI_ARVALID,
      M06_AXI_awaddr(31 downto 0) => ps_axi_periph_M06_AXI_AWADDR(31 downto 0),
      M06_AXI_awready => ps_axi_periph_M06_AXI_AWREADY,
      M06_AXI_awvalid => ps_axi_periph_M06_AXI_AWVALID,
      M06_AXI_bready => ps_axi_periph_M06_AXI_BREADY,
      M06_AXI_bresp(1 downto 0) => ps_axi_periph_M06_AXI_BRESP(1 downto 0),
      M06_AXI_bvalid => ps_axi_periph_M06_AXI_BVALID,
      M06_AXI_rdata(31 downto 0) => ps_axi_periph_M06_AXI_RDATA(31 downto 0),
      M06_AXI_rready => ps_axi_periph_M06_AXI_RREADY,
      M06_AXI_rresp(1 downto 0) => ps_axi_periph_M06_AXI_RRESP(1 downto 0),
      M06_AXI_rvalid => ps_axi_periph_M06_AXI_RVALID,
      M06_AXI_wdata(31 downto 0) => ps_axi_periph_M06_AXI_WDATA(31 downto 0),
      M06_AXI_wready => ps_axi_periph_M06_AXI_WREADY,
      M06_AXI_wstrb(3 downto 0) => ps_axi_periph_M06_AXI_WSTRB(3 downto 0),
      M06_AXI_wvalid => ps_axi_periph_M06_AXI_WVALID,
      S00_ACLK => zynq_ps_FCLK_CLK0,
      S00_ARESETN => ps_reset_peripheral_aresetn(0),
      S00_AXI_araddr(31 downto 0) => zynq_ps_M_AXI_GP0_ARADDR(31 downto 0),
      S00_AXI_arburst(1 downto 0) => zynq_ps_M_AXI_GP0_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => zynq_ps_M_AXI_GP0_ARCACHE(3 downto 0),
      S00_AXI_arid(11 downto 0) => zynq_ps_M_AXI_GP0_ARID(11 downto 0),
      S00_AXI_arlen(3 downto 0) => zynq_ps_M_AXI_GP0_ARLEN(3 downto 0),
      S00_AXI_arlock(1 downto 0) => zynq_ps_M_AXI_GP0_ARLOCK(1 downto 0),
      S00_AXI_arprot(2 downto 0) => zynq_ps_M_AXI_GP0_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => zynq_ps_M_AXI_GP0_ARQOS(3 downto 0),
      S00_AXI_arready => zynq_ps_M_AXI_GP0_ARREADY,
      S00_AXI_arsize(2 downto 0) => zynq_ps_M_AXI_GP0_ARSIZE(2 downto 0),
      S00_AXI_arvalid => zynq_ps_M_AXI_GP0_ARVALID,
      S00_AXI_awaddr(31 downto 0) => zynq_ps_M_AXI_GP0_AWADDR(31 downto 0),
      S00_AXI_awburst(1 downto 0) => zynq_ps_M_AXI_GP0_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => zynq_ps_M_AXI_GP0_AWCACHE(3 downto 0),
      S00_AXI_awid(11 downto 0) => zynq_ps_M_AXI_GP0_AWID(11 downto 0),
      S00_AXI_awlen(3 downto 0) => zynq_ps_M_AXI_GP0_AWLEN(3 downto 0),
      S00_AXI_awlock(1 downto 0) => zynq_ps_M_AXI_GP0_AWLOCK(1 downto 0),
      S00_AXI_awprot(2 downto 0) => zynq_ps_M_AXI_GP0_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => zynq_ps_M_AXI_GP0_AWQOS(3 downto 0),
      S00_AXI_awready => zynq_ps_M_AXI_GP0_AWREADY,
      S00_AXI_awsize(2 downto 0) => zynq_ps_M_AXI_GP0_AWSIZE(2 downto 0),
      S00_AXI_awvalid => zynq_ps_M_AXI_GP0_AWVALID,
      S00_AXI_bid(11 downto 0) => zynq_ps_M_AXI_GP0_BID(11 downto 0),
      S00_AXI_bready => zynq_ps_M_AXI_GP0_BREADY,
      S00_AXI_bresp(1 downto 0) => zynq_ps_M_AXI_GP0_BRESP(1 downto 0),
      S00_AXI_bvalid => zynq_ps_M_AXI_GP0_BVALID,
      S00_AXI_rdata(31 downto 0) => zynq_ps_M_AXI_GP0_RDATA(31 downto 0),
      S00_AXI_rid(11 downto 0) => zynq_ps_M_AXI_GP0_RID(11 downto 0),
      S00_AXI_rlast => zynq_ps_M_AXI_GP0_RLAST,
      S00_AXI_rready => zynq_ps_M_AXI_GP0_RREADY,
      S00_AXI_rresp(1 downto 0) => zynq_ps_M_AXI_GP0_RRESP(1 downto 0),
      S00_AXI_rvalid => zynq_ps_M_AXI_GP0_RVALID,
      S00_AXI_wdata(31 downto 0) => zynq_ps_M_AXI_GP0_WDATA(31 downto 0),
      S00_AXI_wid(11 downto 0) => zynq_ps_M_AXI_GP0_WID(11 downto 0),
      S00_AXI_wlast => zynq_ps_M_AXI_GP0_WLAST,
      S00_AXI_wready => zynq_ps_M_AXI_GP0_WREADY,
      S00_AXI_wstrb(3 downto 0) => zynq_ps_M_AXI_GP0_WSTRB(3 downto 0),
      S00_AXI_wvalid => zynq_ps_M_AXI_GP0_WVALID
    );
ps_reset: component design_1_ps_reset_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => ps_reset_bus_struct_reset(0),
      dcm_locked => '1',
      ext_reset_in => zynq_ps_FCLK_RESET0_N,
      interconnect_aresetn(0) => NLW_ps_reset_interconnect_aresetn_UNCONNECTED(0),
      mb_debug_sys_rst => '0',
      mb_reset => ps_reset_mb_reset,
      peripheral_aresetn(0) => ps_reset_peripheral_aresetn(0),
      peripheral_reset(0) => NLW_ps_reset_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => zynq_ps_FCLK_CLK0
    );
zynq_ps: component design_1_zynq_ps_0
     port map (
      DDR_Addr(14 downto 0) => NLW_zynq_ps_DDR_Addr_UNCONNECTED(14 downto 0),
      DDR_BankAddr(2 downto 0) => NLW_zynq_ps_DDR_BankAddr_UNCONNECTED(2 downto 0),
      DDR_CAS_n => NLW_zynq_ps_DDR_CAS_n_UNCONNECTED,
      DDR_CKE => NLW_zynq_ps_DDR_CKE_UNCONNECTED,
      DDR_CS_n => NLW_zynq_ps_DDR_CS_n_UNCONNECTED,
      DDR_Clk => NLW_zynq_ps_DDR_Clk_UNCONNECTED,
      DDR_Clk_n => NLW_zynq_ps_DDR_Clk_n_UNCONNECTED,
      DDR_DM(3 downto 0) => NLW_zynq_ps_DDR_DM_UNCONNECTED(3 downto 0),
      DDR_DQ(31 downto 0) => NLW_zynq_ps_DDR_DQ_UNCONNECTED(31 downto 0),
      DDR_DQS(3 downto 0) => NLW_zynq_ps_DDR_DQS_UNCONNECTED(3 downto 0),
      DDR_DQS_n(3 downto 0) => NLW_zynq_ps_DDR_DQS_n_UNCONNECTED(3 downto 0),
      DDR_DRSTB => NLW_zynq_ps_DDR_DRSTB_UNCONNECTED,
      DDR_ODT => NLW_zynq_ps_DDR_ODT_UNCONNECTED,
      DDR_RAS_n => NLW_zynq_ps_DDR_RAS_n_UNCONNECTED,
      DDR_VRN => NLW_zynq_ps_DDR_VRN_UNCONNECTED,
      DDR_VRP => NLW_zynq_ps_DDR_VRP_UNCONNECTED,
      DDR_WEB => NLW_zynq_ps_DDR_WEB_UNCONNECTED,
      FCLK_CLK0 => zynq_ps_FCLK_CLK0,
      FCLK_RESET0_N => zynq_ps_FCLK_RESET0_N,
      IRQ_F2P(5 downto 0) => irq_concat_dout(5 downto 0),
      MIO(53 downto 0) => NLW_zynq_ps_MIO_UNCONNECTED(53 downto 0),
      M_AXI_GP0_ACLK => zynq_ps_FCLK_CLK0,
      M_AXI_GP0_ARADDR(31 downto 0) => zynq_ps_M_AXI_GP0_ARADDR(31 downto 0),
      M_AXI_GP0_ARBURST(1 downto 0) => zynq_ps_M_AXI_GP0_ARBURST(1 downto 0),
      M_AXI_GP0_ARCACHE(3 downto 0) => zynq_ps_M_AXI_GP0_ARCACHE(3 downto 0),
      M_AXI_GP0_ARID(11 downto 0) => zynq_ps_M_AXI_GP0_ARID(11 downto 0),
      M_AXI_GP0_ARLEN(3 downto 0) => zynq_ps_M_AXI_GP0_ARLEN(3 downto 0),
      M_AXI_GP0_ARLOCK(1 downto 0) => zynq_ps_M_AXI_GP0_ARLOCK(1 downto 0),
      M_AXI_GP0_ARPROT(2 downto 0) => zynq_ps_M_AXI_GP0_ARPROT(2 downto 0),
      M_AXI_GP0_ARQOS(3 downto 0) => zynq_ps_M_AXI_GP0_ARQOS(3 downto 0),
      M_AXI_GP0_ARREADY => zynq_ps_M_AXI_GP0_ARREADY,
      M_AXI_GP0_ARSIZE(2 downto 0) => zynq_ps_M_AXI_GP0_ARSIZE(2 downto 0),
      M_AXI_GP0_ARVALID => zynq_ps_M_AXI_GP0_ARVALID,
      M_AXI_GP0_AWADDR(31 downto 0) => zynq_ps_M_AXI_GP0_AWADDR(31 downto 0),
      M_AXI_GP0_AWBURST(1 downto 0) => zynq_ps_M_AXI_GP0_AWBURST(1 downto 0),
      M_AXI_GP0_AWCACHE(3 downto 0) => zynq_ps_M_AXI_GP0_AWCACHE(3 downto 0),
      M_AXI_GP0_AWID(11 downto 0) => zynq_ps_M_AXI_GP0_AWID(11 downto 0),
      M_AXI_GP0_AWLEN(3 downto 0) => zynq_ps_M_AXI_GP0_AWLEN(3 downto 0),
      M_AXI_GP0_AWLOCK(1 downto 0) => zynq_ps_M_AXI_GP0_AWLOCK(1 downto 0),
      M_AXI_GP0_AWPROT(2 downto 0) => zynq_ps_M_AXI_GP0_AWPROT(2 downto 0),
      M_AXI_GP0_AWQOS(3 downto 0) => zynq_ps_M_AXI_GP0_AWQOS(3 downto 0),
      M_AXI_GP0_AWREADY => zynq_ps_M_AXI_GP0_AWREADY,
      M_AXI_GP0_AWSIZE(2 downto 0) => zynq_ps_M_AXI_GP0_AWSIZE(2 downto 0),
      M_AXI_GP0_AWVALID => zynq_ps_M_AXI_GP0_AWVALID,
      M_AXI_GP0_BID(11 downto 0) => zynq_ps_M_AXI_GP0_BID(11 downto 0),
      M_AXI_GP0_BREADY => zynq_ps_M_AXI_GP0_BREADY,
      M_AXI_GP0_BRESP(1 downto 0) => zynq_ps_M_AXI_GP0_BRESP(1 downto 0),
      M_AXI_GP0_BVALID => zynq_ps_M_AXI_GP0_BVALID,
      M_AXI_GP0_RDATA(31 downto 0) => zynq_ps_M_AXI_GP0_RDATA(31 downto 0),
      M_AXI_GP0_RID(11 downto 0) => zynq_ps_M_AXI_GP0_RID(11 downto 0),
      M_AXI_GP0_RLAST => zynq_ps_M_AXI_GP0_RLAST,
      M_AXI_GP0_RREADY => zynq_ps_M_AXI_GP0_RREADY,
      M_AXI_GP0_RRESP(1 downto 0) => zynq_ps_M_AXI_GP0_RRESP(1 downto 0),
      M_AXI_GP0_RVALID => zynq_ps_M_AXI_GP0_RVALID,
      M_AXI_GP0_WDATA(31 downto 0) => zynq_ps_M_AXI_GP0_WDATA(31 downto 0),
      M_AXI_GP0_WID(11 downto 0) => zynq_ps_M_AXI_GP0_WID(11 downto 0),
      M_AXI_GP0_WLAST => zynq_ps_M_AXI_GP0_WLAST,
      M_AXI_GP0_WREADY => zynq_ps_M_AXI_GP0_WREADY,
      M_AXI_GP0_WSTRB(3 downto 0) => zynq_ps_M_AXI_GP0_WSTRB(3 downto 0),
      M_AXI_GP0_WVALID => zynq_ps_M_AXI_GP0_WVALID,
      PS_CLK => NLW_zynq_ps_PS_CLK_UNCONNECTED,
      PS_PORB => NLW_zynq_ps_PS_PORB_UNCONNECTED,
      PS_SRSTB => NLW_zynq_ps_PS_SRSTB_UNCONNECTED,
      TTC0_WAVE0_OUT => NLW_zynq_ps_TTC0_WAVE0_OUT_UNCONNECTED,
      TTC0_WAVE1_OUT => NLW_zynq_ps_TTC0_WAVE1_OUT_UNCONNECTED,
      TTC0_WAVE2_OUT => NLW_zynq_ps_TTC0_WAVE2_OUT_UNCONNECTED,
      USB0_PORT_INDCTL(1 downto 0) => NLW_zynq_ps_USB0_PORT_INDCTL_UNCONNECTED(1 downto 0),
      USB0_VBUS_PWRFAULT => '0',
      USB0_VBUS_PWRSELECT => NLW_zynq_ps_USB0_VBUS_PWRSELECT_UNCONNECTED
    );
end STRUCTURE;
