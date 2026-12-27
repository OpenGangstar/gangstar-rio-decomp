/* _ZN13ScriptManagerC2Ev
 * ScriptManager::ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32229
 * Address: 0x0054f7b0  Size: 0x1a30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 32229
 * Status: analysis listing
 */

0054f7b0 <_ZN13ScriptManagerC2Ev>:
  54f7b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  54f7b4:	e59f5ff4 	ldr	r5, [pc, #4084]	; 5507b0 <_ZN13ScriptManagerC2Ev+0x1000>
  54f7b8:	e59f2ff4 	ldr	r2, [pc, #4084]	; 5507b4 <_ZN13ScriptManagerC2Ev+0x1004>
  54f7bc:	e2803e51 	add	r3, r0, #1296	; 0x510
  54f7c0:	e08f5005 	add	r5, pc, r5
  54f7c4:	e1a04000 	mov	r4, r0
  54f7c8:	e2833004 	add	r3, r3, #4	; 0x4
  54f7cc:	e59f1fe4 	ldr	r1, [pc, #4068]	; 5507b8 <_ZN13ScriptManagerC2Ev+0x1008>
  54f7d0:	e7952002 	ldr	r2, [r5, r2]
  54f7d4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  54f7d8:	e3a06000 	mov	r6, #0	; 0x0
  54f7dc:	e3a09008 	mov	r9, #8	; 0x8
  54f7e0:	e5806008 	str	r6, [r0, #8]
  54f7e4:	e3e08000 	mvn	r8, #0	; 0x0
  54f7e8:	e580600c 	str	r6, [r0, #12]
  54f7ec:	e3a0a001 	mov	sl, #1	; 0x1
  54f7f0:	e5808004 	str	r8, [r0, #4]
  54f7f4:	e08f1001 	add	r1, pc, r1
  54f7f8:	e5806010 	str	r6, [r0, #16]
  54f7fc:	e2822008 	add	r2, r2, #8	; 0x8
  54f800:	e5c06020 	strb	r6, [r0, #32]
  54f804:	e2847e5a 	add	r7, r4, #1440	; 0x5a0
  54f808:	e5802000 	str	r2, [r0]
  54f80c:	e28d2004 	add	r2, sp, #4	; 0x4
  54f810:	e5c46021 	strb	r6, [r4, #33]
  54f814:	e2800e57 	add	r0, r0, #1392	; 0x570
  54f818:	e5c4a022 	strb	sl, [r4, #34]
  54f81c:	e5846028 	str	r6, [r4, #40]
  54f820:	e584602c 	str	r6, [r4, #44]
  54f824:	e584647c 	str	r6, [r4, #1148]
  54f828:	e5846480 	str	r6, [r4, #1152]
  54f82c:	e584648c 	str	r6, [r4, #1164]
  54f830:	e5846490 	str	r6, [r4, #1168]
  54f834:	e5846494 	str	r6, [r4, #1172]
  54f838:	e5846498 	str	r6, [r4, #1176]
  54f83c:	e584649c 	str	r6, [r4, #1180]
  54f840:	e5c4a4a0 	strb	sl, [r4, #1184]
  54f844:	e58464a4 	str	r6, [r4, #1188]
  54f848:	e58464a8 	str	r6, [r4, #1192]
  54f84c:	e58464b4 	str	r6, [r4, #1204]
  54f850:	e58464c4 	str	r6, [r4, #1220]
  54f854:	e58464d4 	str	r6, [r4, #1236]
  54f858:	e58464e4 	str	r6, [r4, #1252]
  54f85c:	e58464f4 	str	r6, [r4, #1268]
  54f860:	e5846504 	str	r6, [r4, #1284]
  54f864:	e5846514 	str	r6, [r4, #1300]
  54f868:	e5836010 	str	r6, [r3, #16]
  54f86c:	e5849534 	str	r9, [r4, #1332]
  54f870:	e5846538 	str	r6, [r4, #1336]
  54f874:	e5c4653c 	strb	r6, [r4, #1340]
  54f878:	e5846540 	str	r6, [r4, #1344]
  54f87c:	e5846544 	str	r6, [r4, #1348]
  54f880:	e5846550 	str	r6, [r4, #1360]
  54f884:	e5846554 	str	r6, [r4, #1364]
  54f888:	e5846558 	str	r6, [r4, #1368]
  54f88c:	e584655c 	str	r6, [r4, #1372]
  54f890:	e5846560 	str	r6, [r4, #1376]
  54f894:	e5846564 	str	r6, [r4, #1380]
  54f898:	ebfa95ea 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  54f89c:	e2843e46 	add	r3, r4, #1120	; 0x460
  54f8a0:	e2833004 	add	r3, r3, #4	; 0x4
  54f8a4:	e284ce47 	add	ip, r4, #1136	; 0x470
  54f8a8:	e08cc009 	add	ip, ip, r9
  54f8ac:	e284ee45 	add	lr, r4, #1104	; 0x450
  54f8b0:	e083b009 	add	fp, r3, r9
  54f8b4:	e5848824 	str	r8, [r4, #2084]
  54f8b8:	e5c46574 	strb	r6, [r4, #1396]
  54f8bc:	e1a01006 	mov	r1, r6
  54f8c0:	e5c46575 	strb	r6, [r4, #1397]
  54f8c4:	e3002428 	movw	r2, #1064	; 0x428
  54f8c8:	e5c46576 	strb	r6, [r4, #1398]
  54f8cc:	e2840030 	add	r0, r4, #48	; 0x30
  54f8d0:	e5c46577 	strb	r6, [r4, #1399]
  54f8d4:	e5846578 	str	r6, [r4, #1400]
  54f8d8:	e584657c 	str	r6, [r4, #1404]
  54f8dc:	e5846580 	str	r6, [r4, #1408]
  54f8e0:	e5846584 	str	r6, [r4, #1412]
  54f8e4:	e5846588 	str	r6, [r4, #1416]
  54f8e8:	e584658c 	str	r6, [r4, #1420]
  54f8ec:	e5846590 	str	r6, [r4, #1424]
  54f8f0:	e5846594 	str	r6, [r4, #1428]
  54f8f4:	e5846598 	str	r6, [r4, #1432]
  54f8f8:	e5c4659c 	strb	r6, [r4, #1436]
  54f8fc:	e58475a0 	str	r7, [r4, #1440]
  54f900:	e58475a4 	str	r7, [r4, #1444]
  54f904:	e5c465a8 	strb	r6, [r4, #1448]
  54f908:	e584671c 	str	r6, [r4, #1820]
  54f90c:	e5848720 	str	r8, [r4, #1824]
  54f910:	e5c46828 	strb	r6, [r4, #2088]
  54f914:	e5846458 	str	r6, [r4, #1112]
  54f918:	e584645c 	str	r6, [r4, #1116]
  54f91c:	e58e6010 	str	r6, [lr, #16]
  54f920:	e5846464 	str	r6, [r4, #1124]
  54f924:	e5836004 	str	r6, [r3, #4]
  54f928:	e58b6000 	str	r6, [fp]
  54f92c:	e5846470 	str	r6, [r4, #1136]
  54f930:	e5846474 	str	r6, [r4, #1140]
  54f934:	e58c6000 	str	r6, [ip]
  54f938:	ebf8848c 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  54f93c:	e1a01006 	mov	r1, r6
  54f940:	e287000c 	add	r0, r7, #12	; 0xc
  54f944:	e3a02e17 	mov	r2, #368	; 0x170
  54f948:	ebf88488 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  54f94c:	e59f3e68 	ldr	r3, [pc, #3688]	; 5507bc <_ZN13ScriptManagerC2Ev+0x100c>
  54f950:	e1a0100a 	mov	r1, sl
  54f954:	e1a00004 	mov	r0, r4
  54f958:	e7952003 	ldr	r2, [r5, r3]
  54f95c:	eb000eec 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f960:	e59f3e58 	ldr	r3, [pc, #3672]	; 5507c0 <_ZN13ScriptManagerC2Ev+0x1010>
  54f964:	e1a01009 	mov	r1, r9
  54f968:	e1a00004 	mov	r0, r4
  54f96c:	e7952003 	ldr	r2, [r5, r3]
  54f970:	eb000ee7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f974:	e59f3e48 	ldr	r3, [pc, #3656]	; 5507c4 <_ZN13ScriptManagerC2Ev+0x1014>
  54f978:	e1a01006 	mov	r1, r6
  54f97c:	e1a00004 	mov	r0, r4
  54f980:	e7952003 	ldr	r2, [r5, r3]
  54f984:	eb000ee2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f988:	e59f3e38 	ldr	r3, [pc, #3640]	; 5507c8 <_ZN13ScriptManagerC2Ev+0x1018>
  54f98c:	e3a01009 	mov	r1, #9	; 0x9
  54f990:	e1a00004 	mov	r0, r4
  54f994:	e7952003 	ldr	r2, [r5, r3]
  54f998:	eb000edd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f99c:	e59f3e28 	ldr	r3, [pc, #3624]	; 5507cc <_ZN13ScriptManagerC2Ev+0x101c>
  54f9a0:	e3a01002 	mov	r1, #2	; 0x2
  54f9a4:	e1a00004 	mov	r0, r4
  54f9a8:	e7952003 	ldr	r2, [r5, r3]
  54f9ac:	eb000ed8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f9b0:	e59f3e18 	ldr	r3, [pc, #3608]	; 5507d0 <_ZN13ScriptManagerC2Ev+0x1020>
  54f9b4:	e3a01003 	mov	r1, #3	; 0x3
  54f9b8:	e1a00004 	mov	r0, r4
  54f9bc:	e7952003 	ldr	r2, [r5, r3]
  54f9c0:	eb000ed3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f9c4:	e59f3e08 	ldr	r3, [pc, #3592]	; 5507d4 <_ZN13ScriptManagerC2Ev+0x1024>
  54f9c8:	e3a01004 	mov	r1, #4	; 0x4
  54f9cc:	e1a00004 	mov	r0, r4
  54f9d0:	e7952003 	ldr	r2, [r5, r3]
  54f9d4:	eb000ece 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f9d8:	e59f3df8 	ldr	r3, [pc, #3576]	; 5507d8 <_ZN13ScriptManagerC2Ev+0x1028>
  54f9dc:	e3a01005 	mov	r1, #5	; 0x5
  54f9e0:	e1a00004 	mov	r0, r4
  54f9e4:	e7952003 	ldr	r2, [r5, r3]
  54f9e8:	eb000ec9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54f9ec:	e59f3de8 	ldr	r3, [pc, #3560]	; 5507dc <_ZN13ScriptManagerC2Ev+0x102c>
  54f9f0:	e3a01006 	mov	r1, #6	; 0x6
  54f9f4:	e1a00004 	mov	r0, r4
  54f9f8:	e7952003 	ldr	r2, [r5, r3]
  54f9fc:	eb000ec4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa00:	e59f3dd8 	ldr	r3, [pc, #3544]	; 5507e0 <_ZN13ScriptManagerC2Ev+0x1030>
  54fa04:	e3a01007 	mov	r1, #7	; 0x7
  54fa08:	e1a00004 	mov	r0, r4
  54fa0c:	e7952003 	ldr	r2, [r5, r3]
  54fa10:	eb000ebf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa14:	e59f3dc8 	ldr	r3, [pc, #3528]	; 5507e4 <_ZN13ScriptManagerC2Ev+0x1034>
  54fa18:	e3a01010 	mov	r1, #16	; 0x10
  54fa1c:	e1a00004 	mov	r0, r4
  54fa20:	e7952003 	ldr	r2, [r5, r3]
  54fa24:	eb000eba 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa28:	e59f3db8 	ldr	r3, [pc, #3512]	; 5507e8 <_ZN13ScriptManagerC2Ev+0x1038>
  54fa2c:	e3a01011 	mov	r1, #17	; 0x11
  54fa30:	e1a00004 	mov	r0, r4
  54fa34:	e7952003 	ldr	r2, [r5, r3]
  54fa38:	eb000eb5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa3c:	e59f3da8 	ldr	r3, [pc, #3496]	; 5507ec <_ZN13ScriptManagerC2Ev+0x103c>
  54fa40:	e3a01012 	mov	r1, #18	; 0x12
  54fa44:	e1a00004 	mov	r0, r4
  54fa48:	e7952003 	ldr	r2, [r5, r3]
  54fa4c:	eb000eb0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa50:	e59f3d98 	ldr	r3, [pc, #3480]	; 5507f0 <_ZN13ScriptManagerC2Ev+0x1040>
  54fa54:	e3a01013 	mov	r1, #19	; 0x13
  54fa58:	e1a00004 	mov	r0, r4
  54fa5c:	e7952003 	ldr	r2, [r5, r3]
  54fa60:	eb000eab 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa64:	e59f3d88 	ldr	r3, [pc, #3464]	; 5507f4 <_ZN13ScriptManagerC2Ev+0x1044>
  54fa68:	e3a0100b 	mov	r1, #11	; 0xb
  54fa6c:	e1a00004 	mov	r0, r4
  54fa70:	e7952003 	ldr	r2, [r5, r3]
  54fa74:	eb000ea6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa78:	e59f3d78 	ldr	r3, [pc, #3448]	; 5507f8 <_ZN13ScriptManagerC2Ev+0x1048>
  54fa7c:	e3a0100c 	mov	r1, #12	; 0xc
  54fa80:	e1a00004 	mov	r0, r4
  54fa84:	e7952003 	ldr	r2, [r5, r3]
  54fa88:	eb000ea1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fa8c:	e59f3d68 	ldr	r3, [pc, #3432]	; 5507fc <_ZN13ScriptManagerC2Ev+0x104c>
  54fa90:	e3a0100d 	mov	r1, #13	; 0xd
  54fa94:	e1a00004 	mov	r0, r4
  54fa98:	e7952003 	ldr	r2, [r5, r3]
  54fa9c:	eb000e9c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54faa0:	e59f3d58 	ldr	r3, [pc, #3416]	; 550800 <_ZN13ScriptManagerC2Ev+0x1050>
  54faa4:	e3a0100e 	mov	r1, #14	; 0xe
  54faa8:	e1a00004 	mov	r0, r4
  54faac:	e7952003 	ldr	r2, [r5, r3]
  54fab0:	eb000e97 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fab4:	e59f3d48 	ldr	r3, [pc, #3400]	; 550804 <_ZN13ScriptManagerC2Ev+0x1054>
  54fab8:	e3a0100f 	mov	r1, #15	; 0xf
  54fabc:	e1a00004 	mov	r0, r4
  54fac0:	e7952003 	ldr	r2, [r5, r3]
  54fac4:	eb000e92 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fac8:	e59f3d38 	ldr	r3, [pc, #3384]	; 550808 <_ZN13ScriptManagerC2Ev+0x1058>
  54facc:	e3a01014 	mov	r1, #20	; 0x14
  54fad0:	e1a00004 	mov	r0, r4
  54fad4:	e7952003 	ldr	r2, [r5, r3]
  54fad8:	eb000e8d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fadc:	e59f3d28 	ldr	r3, [pc, #3368]	; 55080c <_ZN13ScriptManagerC2Ev+0x105c>
  54fae0:	e3a01015 	mov	r1, #21	; 0x15
  54fae4:	e1a00004 	mov	r0, r4
  54fae8:	e7952003 	ldr	r2, [r5, r3]
  54faec:	eb000e88 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54faf0:	e59f3d18 	ldr	r3, [pc, #3352]	; 550810 <_ZN13ScriptManagerC2Ev+0x1060>
  54faf4:	e3a01016 	mov	r1, #22	; 0x16
  54faf8:	e1a00004 	mov	r0, r4
  54fafc:	e7952003 	ldr	r2, [r5, r3]
  54fb00:	eb000e83 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb04:	e59f3d08 	ldr	r3, [pc, #3336]	; 550814 <_ZN13ScriptManagerC2Ev+0x1064>
  54fb08:	e3a01017 	mov	r1, #23	; 0x17
  54fb0c:	e1a00004 	mov	r0, r4
  54fb10:	e7952003 	ldr	r2, [r5, r3]
  54fb14:	eb000e7e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb18:	e59f3cf8 	ldr	r3, [pc, #3320]	; 550818 <_ZN13ScriptManagerC2Ev+0x1068>
  54fb1c:	e3a01018 	mov	r1, #24	; 0x18
  54fb20:	e1a00004 	mov	r0, r4
  54fb24:	e7952003 	ldr	r2, [r5, r3]
  54fb28:	eb000e79 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb2c:	e59f3ce8 	ldr	r3, [pc, #3304]	; 55081c <_ZN13ScriptManagerC2Ev+0x106c>
  54fb30:	e3a01019 	mov	r1, #25	; 0x19
  54fb34:	e1a00004 	mov	r0, r4
  54fb38:	e7952003 	ldr	r2, [r5, r3]
  54fb3c:	eb000e74 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb40:	e59f3cd8 	ldr	r3, [pc, #3288]	; 550820 <_ZN13ScriptManagerC2Ev+0x1070>
  54fb44:	e3a0101a 	mov	r1, #26	; 0x1a
  54fb48:	e1a00004 	mov	r0, r4
  54fb4c:	e7952003 	ldr	r2, [r5, r3]
  54fb50:	eb000e6f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb54:	e59f3cc8 	ldr	r3, [pc, #3272]	; 550824 <_ZN13ScriptManagerC2Ev+0x1074>
  54fb58:	e3a0101b 	mov	r1, #27	; 0x1b
  54fb5c:	e1a00004 	mov	r0, r4
  54fb60:	e7952003 	ldr	r2, [r5, r3]
  54fb64:	eb000e6a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb68:	e59f3cb8 	ldr	r3, [pc, #3256]	; 550828 <_ZN13ScriptManagerC2Ev+0x1078>
  54fb6c:	e3a0101c 	mov	r1, #28	; 0x1c
  54fb70:	e1a00004 	mov	r0, r4
  54fb74:	e7952003 	ldr	r2, [r5, r3]
  54fb78:	eb000e65 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb7c:	e59f3ca8 	ldr	r3, [pc, #3240]	; 55082c <_ZN13ScriptManagerC2Ev+0x107c>
  54fb80:	e3a0101d 	mov	r1, #29	; 0x1d
  54fb84:	e1a00004 	mov	r0, r4
  54fb88:	e7952003 	ldr	r2, [r5, r3]
  54fb8c:	eb000e60 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fb90:	e59f3c98 	ldr	r3, [pc, #3224]	; 550830 <_ZN13ScriptManagerC2Ev+0x1080>
  54fb94:	e3a0101e 	mov	r1, #30	; 0x1e
  54fb98:	e1a00004 	mov	r0, r4
  54fb9c:	e7952003 	ldr	r2, [r5, r3]
  54fba0:	eb000e5b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fba4:	e59f3c88 	ldr	r3, [pc, #3208]	; 550834 <_ZN13ScriptManagerC2Ev+0x1084>
  54fba8:	e3a0101f 	mov	r1, #31	; 0x1f
  54fbac:	e1a00004 	mov	r0, r4
  54fbb0:	e7952003 	ldr	r2, [r5, r3]
  54fbb4:	eb000e56 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fbb8:	e59f3c78 	ldr	r3, [pc, #3192]	; 550838 <_ZN13ScriptManagerC2Ev+0x1088>
  54fbbc:	e3a01020 	mov	r1, #32	; 0x20
  54fbc0:	e1a00004 	mov	r0, r4
  54fbc4:	e7952003 	ldr	r2, [r5, r3]
  54fbc8:	eb000e51 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fbcc:	e59f3c68 	ldr	r3, [pc, #3176]	; 55083c <_ZN13ScriptManagerC2Ev+0x108c>
  54fbd0:	e3a01021 	mov	r1, #33	; 0x21
  54fbd4:	e1a00004 	mov	r0, r4
  54fbd8:	e7952003 	ldr	r2, [r5, r3]
  54fbdc:	eb000e4c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fbe0:	e59f3c58 	ldr	r3, [pc, #3160]	; 550840 <_ZN13ScriptManagerC2Ev+0x1090>
  54fbe4:	e3a01022 	mov	r1, #34	; 0x22
  54fbe8:	e1a00004 	mov	r0, r4
  54fbec:	e7952003 	ldr	r2, [r5, r3]
  54fbf0:	eb000e47 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fbf4:	e59f3c48 	ldr	r3, [pc, #3144]	; 550844 <_ZN13ScriptManagerC2Ev+0x1094>
  54fbf8:	e3a01023 	mov	r1, #35	; 0x23
  54fbfc:	e1a00004 	mov	r0, r4
  54fc00:	e7952003 	ldr	r2, [r5, r3]
  54fc04:	eb000e42 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc08:	e59f3c38 	ldr	r3, [pc, #3128]	; 550848 <_ZN13ScriptManagerC2Ev+0x1098>
  54fc0c:	e3a01024 	mov	r1, #36	; 0x24
  54fc10:	e1a00004 	mov	r0, r4
  54fc14:	e7952003 	ldr	r2, [r5, r3]
  54fc18:	eb000e3d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc1c:	e59f3c28 	ldr	r3, [pc, #3112]	; 55084c <_ZN13ScriptManagerC2Ev+0x109c>
  54fc20:	e3a01025 	mov	r1, #37	; 0x25
  54fc24:	e1a00004 	mov	r0, r4
  54fc28:	e7952003 	ldr	r2, [r5, r3]
  54fc2c:	eb000e38 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc30:	e59f3c18 	ldr	r3, [pc, #3096]	; 550850 <_ZN13ScriptManagerC2Ev+0x10a0>
  54fc34:	e3a01026 	mov	r1, #38	; 0x26
  54fc38:	e1a00004 	mov	r0, r4
  54fc3c:	e7952003 	ldr	r2, [r5, r3]
  54fc40:	eb000e33 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc44:	e59f3c08 	ldr	r3, [pc, #3080]	; 550854 <_ZN13ScriptManagerC2Ev+0x10a4>
  54fc48:	e3a01027 	mov	r1, #39	; 0x27
  54fc4c:	e1a00004 	mov	r0, r4
  54fc50:	e7952003 	ldr	r2, [r5, r3]
  54fc54:	eb000e2e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc58:	e59f3bf8 	ldr	r3, [pc, #3064]	; 550858 <_ZN13ScriptManagerC2Ev+0x10a8>
  54fc5c:	e3a01028 	mov	r1, #40	; 0x28
  54fc60:	e1a00004 	mov	r0, r4
  54fc64:	e7952003 	ldr	r2, [r5, r3]
  54fc68:	eb000e29 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc6c:	e59f3be8 	ldr	r3, [pc, #3048]	; 55085c <_ZN13ScriptManagerC2Ev+0x10ac>
  54fc70:	e3a0100a 	mov	r1, #10	; 0xa
  54fc74:	e1a00004 	mov	r0, r4
  54fc78:	e7952003 	ldr	r2, [r5, r3]
  54fc7c:	eb000e24 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc80:	e59f3bd8 	ldr	r3, [pc, #3032]	; 550860 <_ZN13ScriptManagerC2Ev+0x10b0>
  54fc84:	e3a0102e 	mov	r1, #46	; 0x2e
  54fc88:	e1a00004 	mov	r0, r4
  54fc8c:	e7952003 	ldr	r2, [r5, r3]
  54fc90:	eb000e1f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fc94:	e59f3bc8 	ldr	r3, [pc, #3016]	; 550864 <_ZN13ScriptManagerC2Ev+0x10b4>
  54fc98:	e3a0102f 	mov	r1, #47	; 0x2f
  54fc9c:	e1a00004 	mov	r0, r4
  54fca0:	e7952003 	ldr	r2, [r5, r3]
  54fca4:	eb000e1a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fca8:	e59f3bb8 	ldr	r3, [pc, #3000]	; 550868 <_ZN13ScriptManagerC2Ev+0x10b8>
  54fcac:	e3a0102a 	mov	r1, #42	; 0x2a
  54fcb0:	e1a00004 	mov	r0, r4
  54fcb4:	e7952003 	ldr	r2, [r5, r3]
  54fcb8:	eb000e15 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fcbc:	e59f3ba8 	ldr	r3, [pc, #2984]	; 55086c <_ZN13ScriptManagerC2Ev+0x10bc>
  54fcc0:	e3a0102b 	mov	r1, #43	; 0x2b
  54fcc4:	e1a00004 	mov	r0, r4
  54fcc8:	e7952003 	ldr	r2, [r5, r3]
  54fccc:	eb000e10 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fcd0:	e59f3b98 	ldr	r3, [pc, #2968]	; 550870 <_ZN13ScriptManagerC2Ev+0x10c0>
  54fcd4:	e3a0102c 	mov	r1, #44	; 0x2c
  54fcd8:	e1a00004 	mov	r0, r4
  54fcdc:	e7952003 	ldr	r2, [r5, r3]
  54fce0:	eb000e0b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fce4:	e59f3b88 	ldr	r3, [pc, #2952]	; 550874 <_ZN13ScriptManagerC2Ev+0x10c4>
  54fce8:	e3a0102d 	mov	r1, #45	; 0x2d
  54fcec:	e1a00004 	mov	r0, r4
  54fcf0:	e7952003 	ldr	r2, [r5, r3]
  54fcf4:	eb000e06 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fcf8:	e59f3b78 	ldr	r3, [pc, #2936]	; 550878 <_ZN13ScriptManagerC2Ev+0x10c8>
  54fcfc:	e3a01030 	mov	r1, #48	; 0x30
  54fd00:	e1a00004 	mov	r0, r4
  54fd04:	e7952003 	ldr	r2, [r5, r3]
  54fd08:	eb000e01 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd0c:	e59f3b68 	ldr	r3, [pc, #2920]	; 55087c <_ZN13ScriptManagerC2Ev+0x10cc>
  54fd10:	e3a01031 	mov	r1, #49	; 0x31
  54fd14:	e1a00004 	mov	r0, r4
  54fd18:	e7952003 	ldr	r2, [r5, r3]
  54fd1c:	eb000dfc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd20:	e59f3b58 	ldr	r3, [pc, #2904]	; 550880 <_ZN13ScriptManagerC2Ev+0x10d0>
  54fd24:	e3a01032 	mov	r1, #50	; 0x32
  54fd28:	e1a00004 	mov	r0, r4
  54fd2c:	e7952003 	ldr	r2, [r5, r3]
  54fd30:	eb000df7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd34:	e59f3b48 	ldr	r3, [pc, #2888]	; 550884 <_ZN13ScriptManagerC2Ev+0x10d4>
  54fd38:	e3a01033 	mov	r1, #51	; 0x33
  54fd3c:	e1a00004 	mov	r0, r4
  54fd40:	e7952003 	ldr	r2, [r5, r3]
  54fd44:	eb000df2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd48:	e59f3b38 	ldr	r3, [pc, #2872]	; 550888 <_ZN13ScriptManagerC2Ev+0x10d8>
  54fd4c:	e3a01042 	mov	r1, #66	; 0x42
  54fd50:	e1a00004 	mov	r0, r4
  54fd54:	e7952003 	ldr	r2, [r5, r3]
  54fd58:	eb000ded 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd5c:	e59f3b28 	ldr	r3, [pc, #2856]	; 55088c <_ZN13ScriptManagerC2Ev+0x10dc>
  54fd60:	e3a01043 	mov	r1, #67	; 0x43
  54fd64:	e1a00004 	mov	r0, r4
  54fd68:	e7952003 	ldr	r2, [r5, r3]
  54fd6c:	eb000de8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd70:	e59f3b18 	ldr	r3, [pc, #2840]	; 550890 <_ZN13ScriptManagerC2Ev+0x10e0>
  54fd74:	e3a01044 	mov	r1, #68	; 0x44
  54fd78:	e1a00004 	mov	r0, r4
  54fd7c:	e7952003 	ldr	r2, [r5, r3]
  54fd80:	eb000de3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd84:	e59f3b08 	ldr	r3, [pc, #2824]	; 550894 <_ZN13ScriptManagerC2Ev+0x10e4>
  54fd88:	e3a01045 	mov	r1, #69	; 0x45
  54fd8c:	e1a00004 	mov	r0, r4
  54fd90:	e7952003 	ldr	r2, [r5, r3]
  54fd94:	eb000dde 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fd98:	e59f3af8 	ldr	r3, [pc, #2808]	; 550898 <_ZN13ScriptManagerC2Ev+0x10e8>
  54fd9c:	e3a01034 	mov	r1, #52	; 0x34
  54fda0:	e1a00004 	mov	r0, r4
  54fda4:	e7952003 	ldr	r2, [r5, r3]
  54fda8:	eb000dd9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fdac:	e59f3ae8 	ldr	r3, [pc, #2792]	; 55089c <_ZN13ScriptManagerC2Ev+0x10ec>
  54fdb0:	e3a01035 	mov	r1, #53	; 0x35
  54fdb4:	e1a00004 	mov	r0, r4
  54fdb8:	e7952003 	ldr	r2, [r5, r3]
  54fdbc:	eb000dd4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fdc0:	e59f3ad8 	ldr	r3, [pc, #2776]	; 5508a0 <_ZN13ScriptManagerC2Ev+0x10f0>
  54fdc4:	e3a01036 	mov	r1, #54	; 0x36
  54fdc8:	e1a00004 	mov	r0, r4
  54fdcc:	e7952003 	ldr	r2, [r5, r3]
  54fdd0:	eb000dcf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fdd4:	e59f3ac8 	ldr	r3, [pc, #2760]	; 5508a4 <_ZN13ScriptManagerC2Ev+0x10f4>
  54fdd8:	e3a01037 	mov	r1, #55	; 0x37
  54fddc:	e1a00004 	mov	r0, r4
  54fde0:	e7952003 	ldr	r2, [r5, r3]
  54fde4:	eb000dca 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fde8:	e59f3ab8 	ldr	r3, [pc, #2744]	; 5508a8 <_ZN13ScriptManagerC2Ev+0x10f8>
  54fdec:	e3a01038 	mov	r1, #56	; 0x38
  54fdf0:	e1a00004 	mov	r0, r4
  54fdf4:	e7952003 	ldr	r2, [r5, r3]
  54fdf8:	eb000dc5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fdfc:	e59f3aa8 	ldr	r3, [pc, #2728]	; 5508ac <_ZN13ScriptManagerC2Ev+0x10fc>
  54fe00:	e3a01039 	mov	r1, #57	; 0x39
  54fe04:	e1a00004 	mov	r0, r4
  54fe08:	e7952003 	ldr	r2, [r5, r3]
  54fe0c:	eb000dc0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe10:	e59f3a98 	ldr	r3, [pc, #2712]	; 5508b0 <_ZN13ScriptManagerC2Ev+0x1100>
  54fe14:	e3a0103a 	mov	r1, #58	; 0x3a
  54fe18:	e1a00004 	mov	r0, r4
  54fe1c:	e7952003 	ldr	r2, [r5, r3]
  54fe20:	eb000dbb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe24:	e59f3a88 	ldr	r3, [pc, #2696]	; 5508b4 <_ZN13ScriptManagerC2Ev+0x1104>
  54fe28:	e3a0103b 	mov	r1, #59	; 0x3b
  54fe2c:	e1a00004 	mov	r0, r4
  54fe30:	e7952003 	ldr	r2, [r5, r3]
  54fe34:	eb000db6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe38:	e59f3a78 	ldr	r3, [pc, #2680]	; 5508b8 <_ZN13ScriptManagerC2Ev+0x1108>
  54fe3c:	e3a0103c 	mov	r1, #60	; 0x3c
  54fe40:	e1a00004 	mov	r0, r4
  54fe44:	e7952003 	ldr	r2, [r5, r3]
  54fe48:	eb000db1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe4c:	e59f3a68 	ldr	r3, [pc, #2664]	; 5508bc <_ZN13ScriptManagerC2Ev+0x110c>
  54fe50:	e3a0103d 	mov	r1, #61	; 0x3d
  54fe54:	e1a00004 	mov	r0, r4
  54fe58:	e7952003 	ldr	r2, [r5, r3]
  54fe5c:	eb000dac 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe60:	e59f3a58 	ldr	r3, [pc, #2648]	; 5508c0 <_ZN13ScriptManagerC2Ev+0x1110>
  54fe64:	e3a0103e 	mov	r1, #62	; 0x3e
  54fe68:	e1a00004 	mov	r0, r4
  54fe6c:	e7952003 	ldr	r2, [r5, r3]
  54fe70:	eb000da7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe74:	e59f3a48 	ldr	r3, [pc, #2632]	; 5508c4 <_ZN13ScriptManagerC2Ev+0x1114>
  54fe78:	e3a0103f 	mov	r1, #63	; 0x3f
  54fe7c:	e1a00004 	mov	r0, r4
  54fe80:	e7952003 	ldr	r2, [r5, r3]
  54fe84:	eb000da2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe88:	e59f3a38 	ldr	r3, [pc, #2616]	; 5508c8 <_ZN13ScriptManagerC2Ev+0x1118>
  54fe8c:	e3a01040 	mov	r1, #64	; 0x40
  54fe90:	e1a00004 	mov	r0, r4
  54fe94:	e7952003 	ldr	r2, [r5, r3]
  54fe98:	eb000d9d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fe9c:	e59f3a28 	ldr	r3, [pc, #2600]	; 5508cc <_ZN13ScriptManagerC2Ev+0x111c>
  54fea0:	e3a01041 	mov	r1, #65	; 0x41
  54fea4:	e1a00004 	mov	r0, r4
  54fea8:	e7952003 	ldr	r2, [r5, r3]
  54feac:	eb000d98 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54feb0:	e59f3a18 	ldr	r3, [pc, #2584]	; 5508d0 <_ZN13ScriptManagerC2Ev+0x1120>
  54feb4:	e3a01046 	mov	r1, #70	; 0x46
  54feb8:	e1a00004 	mov	r0, r4
  54febc:	e7952003 	ldr	r2, [r5, r3]
  54fec0:	eb000d93 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fec4:	e59f3a08 	ldr	r3, [pc, #2568]	; 5508d4 <_ZN13ScriptManagerC2Ev+0x1124>
  54fec8:	e3a01047 	mov	r1, #71	; 0x47
  54fecc:	e1a00004 	mov	r0, r4
  54fed0:	e7952003 	ldr	r2, [r5, r3]
  54fed4:	eb000d8e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fed8:	e59f39f8 	ldr	r3, [pc, #2552]	; 5508d8 <_ZN13ScriptManagerC2Ev+0x1128>
  54fedc:	e3a01048 	mov	r1, #72	; 0x48
  54fee0:	e1a00004 	mov	r0, r4
  54fee4:	e7952003 	ldr	r2, [r5, r3]
  54fee8:	eb000d89 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54feec:	e59f39e8 	ldr	r3, [pc, #2536]	; 5508dc <_ZN13ScriptManagerC2Ev+0x112c>
  54fef0:	e3a01049 	mov	r1, #73	; 0x49
  54fef4:	e1a00004 	mov	r0, r4
  54fef8:	e7952003 	ldr	r2, [r5, r3]
  54fefc:	eb000d84 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff00:	e59f39d8 	ldr	r3, [pc, #2520]	; 5508e0 <_ZN13ScriptManagerC2Ev+0x1130>
  54ff04:	e3a0104a 	mov	r1, #74	; 0x4a
  54ff08:	e1a00004 	mov	r0, r4
  54ff0c:	e7952003 	ldr	r2, [r5, r3]
  54ff10:	eb000d7f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff14:	e59f39c8 	ldr	r3, [pc, #2504]	; 5508e4 <_ZN13ScriptManagerC2Ev+0x1134>
  54ff18:	e3a0104b 	mov	r1, #75	; 0x4b
  54ff1c:	e1a00004 	mov	r0, r4
  54ff20:	e7952003 	ldr	r2, [r5, r3]
  54ff24:	eb000d7a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff28:	e59f39b8 	ldr	r3, [pc, #2488]	; 5508e8 <_ZN13ScriptManagerC2Ev+0x1138>
  54ff2c:	e3a0104c 	mov	r1, #76	; 0x4c
  54ff30:	e1a00004 	mov	r0, r4
  54ff34:	e7952003 	ldr	r2, [r5, r3]
  54ff38:	eb000d75 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff3c:	e59f39a8 	ldr	r3, [pc, #2472]	; 5508ec <_ZN13ScriptManagerC2Ev+0x113c>
  54ff40:	e3a0104d 	mov	r1, #77	; 0x4d
  54ff44:	e1a00004 	mov	r0, r4
  54ff48:	e7952003 	ldr	r2, [r5, r3]
  54ff4c:	eb000d70 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff50:	e59f3998 	ldr	r3, [pc, #2456]	; 5508f0 <_ZN13ScriptManagerC2Ev+0x1140>
  54ff54:	e3a0104e 	mov	r1, #78	; 0x4e
  54ff58:	e1a00004 	mov	r0, r4
  54ff5c:	e7952003 	ldr	r2, [r5, r3]
  54ff60:	eb000d6b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff64:	e59f3988 	ldr	r3, [pc, #2440]	; 5508f4 <_ZN13ScriptManagerC2Ev+0x1144>
  54ff68:	e3a0104f 	mov	r1, #79	; 0x4f
  54ff6c:	e1a00004 	mov	r0, r4
  54ff70:	e7952003 	ldr	r2, [r5, r3]
  54ff74:	eb000d66 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff78:	e59f3978 	ldr	r3, [pc, #2424]	; 5508f8 <_ZN13ScriptManagerC2Ev+0x1148>
  54ff7c:	e3a01050 	mov	r1, #80	; 0x50
  54ff80:	e1a00004 	mov	r0, r4
  54ff84:	e7952003 	ldr	r2, [r5, r3]
  54ff88:	eb000d61 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ff8c:	e59f3968 	ldr	r3, [pc, #2408]	; 5508fc <_ZN13ScriptManagerC2Ev+0x114c>
  54ff90:	e3a01051 	mov	r1, #81	; 0x51
  54ff94:	e1a00004 	mov	r0, r4
  54ff98:	e7952003 	ldr	r2, [r5, r3]
  54ff9c:	eb000d5c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ffa0:	e59f3958 	ldr	r3, [pc, #2392]	; 550900 <_ZN13ScriptManagerC2Ev+0x1150>
  54ffa4:	e3a01052 	mov	r1, #82	; 0x52
  54ffa8:	e1a00004 	mov	r0, r4
  54ffac:	e7952003 	ldr	r2, [r5, r3]
  54ffb0:	eb000d57 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ffb4:	e59f3948 	ldr	r3, [pc, #2376]	; 550904 <_ZN13ScriptManagerC2Ev+0x1154>
  54ffb8:	e3a01053 	mov	r1, #83	; 0x53
  54ffbc:	e1a00004 	mov	r0, r4
  54ffc0:	e7952003 	ldr	r2, [r5, r3]
  54ffc4:	eb000d52 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ffc8:	e59f3938 	ldr	r3, [pc, #2360]	; 550908 <_ZN13ScriptManagerC2Ev+0x1158>
  54ffcc:	e3a01054 	mov	r1, #84	; 0x54
  54ffd0:	e1a00004 	mov	r0, r4
  54ffd4:	e7952003 	ldr	r2, [r5, r3]
  54ffd8:	eb000d4d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54ffdc:	e59f3928 	ldr	r3, [pc, #2344]	; 55090c <_ZN13ScriptManagerC2Ev+0x115c>
  54ffe0:	e3a01055 	mov	r1, #85	; 0x55
  54ffe4:	e1a00004 	mov	r0, r4
  54ffe8:	e7952003 	ldr	r2, [r5, r3]
  54ffec:	eb000d48 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  54fff0:	e59f3918 	ldr	r3, [pc, #2328]	; 550910 <_ZN13ScriptManagerC2Ev+0x1160>
  54fff4:	e3a01056 	mov	r1, #86	; 0x56
  54fff8:	e1a00004 	mov	r0, r4
  54fffc:	e7952003 	ldr	r2, [r5, r3]
  550000:	eb000d43 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550004:	e59f3908 	ldr	r3, [pc, #2312]	; 550914 <_ZN13ScriptManagerC2Ev+0x1164>
  550008:	e3a01057 	mov	r1, #87	; 0x57
  55000c:	e1a00004 	mov	r0, r4
  550010:	e7952003 	ldr	r2, [r5, r3]
  550014:	eb000d3e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550018:	e59f38f8 	ldr	r3, [pc, #2296]	; 550918 <_ZN13ScriptManagerC2Ev+0x1168>
  55001c:	e3a01058 	mov	r1, #88	; 0x58
  550020:	e1a00004 	mov	r0, r4
  550024:	e7952003 	ldr	r2, [r5, r3]
  550028:	eb000d39 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55002c:	e59f38e8 	ldr	r3, [pc, #2280]	; 55091c <_ZN13ScriptManagerC2Ev+0x116c>
  550030:	e3a01059 	mov	r1, #89	; 0x59
  550034:	e1a00004 	mov	r0, r4
  550038:	e7952003 	ldr	r2, [r5, r3]
  55003c:	eb000d34 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550040:	e59f38d8 	ldr	r3, [pc, #2264]	; 550920 <_ZN13ScriptManagerC2Ev+0x1170>
  550044:	e3a0105a 	mov	r1, #90	; 0x5a
  550048:	e1a00004 	mov	r0, r4
  55004c:	e7952003 	ldr	r2, [r5, r3]
  550050:	eb000d2f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550054:	e59f38c8 	ldr	r3, [pc, #2248]	; 550924 <_ZN13ScriptManagerC2Ev+0x1174>
  550058:	e3a0105b 	mov	r1, #91	; 0x5b
  55005c:	e1a00004 	mov	r0, r4
  550060:	e7952003 	ldr	r2, [r5, r3]
  550064:	eb000d2a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550068:	e59f38b8 	ldr	r3, [pc, #2232]	; 550928 <_ZN13ScriptManagerC2Ev+0x1178>
  55006c:	e3a0105c 	mov	r1, #92	; 0x5c
  550070:	e1a00004 	mov	r0, r4
  550074:	e7952003 	ldr	r2, [r5, r3]
  550078:	eb000d25 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55007c:	e59f38a8 	ldr	r3, [pc, #2216]	; 55092c <_ZN13ScriptManagerC2Ev+0x117c>
  550080:	e3a0105d 	mov	r1, #93	; 0x5d
  550084:	e1a00004 	mov	r0, r4
  550088:	e7952003 	ldr	r2, [r5, r3]
  55008c:	eb000d20 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550090:	e59f3898 	ldr	r3, [pc, #2200]	; 550930 <_ZN13ScriptManagerC2Ev+0x1180>
  550094:	e3a0105e 	mov	r1, #94	; 0x5e
  550098:	e1a00004 	mov	r0, r4
  55009c:	e7952003 	ldr	r2, [r5, r3]
  5500a0:	eb000d1b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5500a4:	e59f3888 	ldr	r3, [pc, #2184]	; 550934 <_ZN13ScriptManagerC2Ev+0x1184>
  5500a8:	e3a0105f 	mov	r1, #95	; 0x5f
  5500ac:	e1a00004 	mov	r0, r4
  5500b0:	e7952003 	ldr	r2, [r5, r3]
  5500b4:	eb000d16 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5500b8:	e59f3878 	ldr	r3, [pc, #2168]	; 550938 <_ZN13ScriptManagerC2Ev+0x1188>
  5500bc:	e3a01060 	mov	r1, #96	; 0x60
  5500c0:	e1a00004 	mov	r0, r4
  5500c4:	e7952003 	ldr	r2, [r5, r3]
  5500c8:	eb000d11 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5500cc:	e59f3868 	ldr	r3, [pc, #2152]	; 55093c <_ZN13ScriptManagerC2Ev+0x118c>
  5500d0:	e3a01062 	mov	r1, #98	; 0x62
  5500d4:	e1a00004 	mov	r0, r4
  5500d8:	e7952003 	ldr	r2, [r5, r3]
  5500dc:	eb000d0c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5500e0:	e59f3858 	ldr	r3, [pc, #2136]	; 550940 <_ZN13ScriptManagerC2Ev+0x1190>
  5500e4:	e3a01061 	mov	r1, #97	; 0x61
  5500e8:	e1a00004 	mov	r0, r4
  5500ec:	e7952003 	ldr	r2, [r5, r3]
  5500f0:	eb000d07 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5500f4:	e59f3848 	ldr	r3, [pc, #2120]	; 550944 <_ZN13ScriptManagerC2Ev+0x1194>
  5500f8:	e3a01063 	mov	r1, #99	; 0x63
  5500fc:	e1a00004 	mov	r0, r4
  550100:	e7952003 	ldr	r2, [r5, r3]
  550104:	eb000d02 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550108:	e59f3838 	ldr	r3, [pc, #2104]	; 550948 <_ZN13ScriptManagerC2Ev+0x1198>
  55010c:	e3a01064 	mov	r1, #100	; 0x64
  550110:	e1a00004 	mov	r0, r4
  550114:	e7952003 	ldr	r2, [r5, r3]
  550118:	eb000cfd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55011c:	e59f3828 	ldr	r3, [pc, #2088]	; 55094c <_ZN13ScriptManagerC2Ev+0x119c>
  550120:	e3a01065 	mov	r1, #101	; 0x65
  550124:	e1a00004 	mov	r0, r4
  550128:	e7952003 	ldr	r2, [r5, r3]
  55012c:	eb000cf8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550130:	e59f3818 	ldr	r3, [pc, #2072]	; 550950 <_ZN13ScriptManagerC2Ev+0x11a0>
  550134:	e3a01066 	mov	r1, #102	; 0x66
  550138:	e1a00004 	mov	r0, r4
  55013c:	e7952003 	ldr	r2, [r5, r3]
  550140:	eb000cf3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550144:	e59f3808 	ldr	r3, [pc, #2056]	; 550954 <_ZN13ScriptManagerC2Ev+0x11a4>
  550148:	e3a01067 	mov	r1, #103	; 0x67
  55014c:	e1a00004 	mov	r0, r4
  550150:	e7952003 	ldr	r2, [r5, r3]
  550154:	eb000cee 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550158:	e59f37f8 	ldr	r3, [pc, #2040]	; 550958 <_ZN13ScriptManagerC2Ev+0x11a8>
  55015c:	e3a01068 	mov	r1, #104	; 0x68
  550160:	e1a00004 	mov	r0, r4
  550164:	e7952003 	ldr	r2, [r5, r3]
  550168:	eb000ce9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55016c:	e59f37e8 	ldr	r3, [pc, #2024]	; 55095c <_ZN13ScriptManagerC2Ev+0x11ac>
  550170:	e3a01069 	mov	r1, #105	; 0x69
  550174:	e1a00004 	mov	r0, r4
  550178:	e7952003 	ldr	r2, [r5, r3]
  55017c:	eb000ce4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550180:	e59f37d8 	ldr	r3, [pc, #2008]	; 550960 <_ZN13ScriptManagerC2Ev+0x11b0>
  550184:	e3a0106a 	mov	r1, #106	; 0x6a
  550188:	e1a00004 	mov	r0, r4
  55018c:	e7952003 	ldr	r2, [r5, r3]
  550190:	eb000cdf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550194:	e59f37c8 	ldr	r3, [pc, #1992]	; 550964 <_ZN13ScriptManagerC2Ev+0x11b4>
  550198:	e3a0106b 	mov	r1, #107	; 0x6b
  55019c:	e1a00004 	mov	r0, r4
  5501a0:	e7952003 	ldr	r2, [r5, r3]
  5501a4:	eb000cda 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5501a8:	e59f37b8 	ldr	r3, [pc, #1976]	; 550968 <_ZN13ScriptManagerC2Ev+0x11b8>
  5501ac:	e3a0106c 	mov	r1, #108	; 0x6c
  5501b0:	e1a00004 	mov	r0, r4
  5501b4:	e7952003 	ldr	r2, [r5, r3]
  5501b8:	eb000cd5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5501bc:	e59f37a8 	ldr	r3, [pc, #1960]	; 55096c <_ZN13ScriptManagerC2Ev+0x11bc>
  5501c0:	e3a0106d 	mov	r1, #109	; 0x6d
  5501c4:	e1a00004 	mov	r0, r4
  5501c8:	e7952003 	ldr	r2, [r5, r3]
  5501cc:	eb000cd0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5501d0:	e59f3798 	ldr	r3, [pc, #1944]	; 550970 <_ZN13ScriptManagerC2Ev+0x11c0>
  5501d4:	e3a0106e 	mov	r1, #110	; 0x6e
  5501d8:	e1a00004 	mov	r0, r4
  5501dc:	e7952003 	ldr	r2, [r5, r3]
  5501e0:	eb000ccb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5501e4:	e59f3788 	ldr	r3, [pc, #1928]	; 550974 <_ZN13ScriptManagerC2Ev+0x11c4>
  5501e8:	e3a0106f 	mov	r1, #111	; 0x6f
  5501ec:	e1a00004 	mov	r0, r4
  5501f0:	e7952003 	ldr	r2, [r5, r3]
  5501f4:	eb000cc6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5501f8:	e59f3778 	ldr	r3, [pc, #1912]	; 550978 <_ZN13ScriptManagerC2Ev+0x11c8>
  5501fc:	e3a01070 	mov	r1, #112	; 0x70
  550200:	e1a00004 	mov	r0, r4
  550204:	e7952003 	ldr	r2, [r5, r3]
  550208:	eb000cc1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55020c:	e59f3768 	ldr	r3, [pc, #1896]	; 55097c <_ZN13ScriptManagerC2Ev+0x11cc>
  550210:	e3a01071 	mov	r1, #113	; 0x71
  550214:	e1a00004 	mov	r0, r4
  550218:	e7952003 	ldr	r2, [r5, r3]
  55021c:	eb000cbc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550220:	e59f3758 	ldr	r3, [pc, #1880]	; 550980 <_ZN13ScriptManagerC2Ev+0x11d0>
  550224:	e3a01072 	mov	r1, #114	; 0x72
  550228:	e1a00004 	mov	r0, r4
  55022c:	e7952003 	ldr	r2, [r5, r3]
  550230:	eb000cb7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550234:	e59f3748 	ldr	r3, [pc, #1864]	; 550984 <_ZN13ScriptManagerC2Ev+0x11d4>
  550238:	e3a01073 	mov	r1, #115	; 0x73
  55023c:	e1a00004 	mov	r0, r4
  550240:	e7952003 	ldr	r2, [r5, r3]
  550244:	eb000cb2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550248:	e59f3738 	ldr	r3, [pc, #1848]	; 550988 <_ZN13ScriptManagerC2Ev+0x11d8>
  55024c:	e3a01074 	mov	r1, #116	; 0x74
  550250:	e1a00004 	mov	r0, r4
  550254:	e7952003 	ldr	r2, [r5, r3]
  550258:	eb000cad 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55025c:	e59f3728 	ldr	r3, [pc, #1832]	; 55098c <_ZN13ScriptManagerC2Ev+0x11dc>
  550260:	e3a01075 	mov	r1, #117	; 0x75
  550264:	e1a00004 	mov	r0, r4
  550268:	e7952003 	ldr	r2, [r5, r3]
  55026c:	eb000ca8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550270:	e59f3718 	ldr	r3, [pc, #1816]	; 550990 <_ZN13ScriptManagerC2Ev+0x11e0>
  550274:	e3a010fa 	mov	r1, #250	; 0xfa
  550278:	e1a00004 	mov	r0, r4
  55027c:	e7952003 	ldr	r2, [r5, r3]
  550280:	eb000ca3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550284:	e59f3708 	ldr	r3, [pc, #1800]	; 550994 <_ZN13ScriptManagerC2Ev+0x11e4>
  550288:	e3a010fb 	mov	r1, #251	; 0xfb
  55028c:	e1a00004 	mov	r0, r4
  550290:	e7952003 	ldr	r2, [r5, r3]
  550294:	eb000c9e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550298:	e59f36f8 	ldr	r3, [pc, #1784]	; 550998 <_ZN13ScriptManagerC2Ev+0x11e8>
  55029c:	e3a01076 	mov	r1, #118	; 0x76
  5502a0:	e1a00004 	mov	r0, r4
  5502a4:	e7952003 	ldr	r2, [r5, r3]
  5502a8:	eb000c99 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5502ac:	e59f36e8 	ldr	r3, [pc, #1768]	; 55099c <_ZN13ScriptManagerC2Ev+0x11ec>
  5502b0:	e3a01077 	mov	r1, #119	; 0x77
  5502b4:	e1a00004 	mov	r0, r4
  5502b8:	e7952003 	ldr	r2, [r5, r3]
  5502bc:	eb000c94 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5502c0:	e59f36d8 	ldr	r3, [pc, #1752]	; 5509a0 <_ZN13ScriptManagerC2Ev+0x11f0>
  5502c4:	e3a01078 	mov	r1, #120	; 0x78
  5502c8:	e1a00004 	mov	r0, r4
  5502cc:	e7952003 	ldr	r2, [r5, r3]
  5502d0:	eb000c8f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5502d4:	e59f36c8 	ldr	r3, [pc, #1736]	; 5509a4 <_ZN13ScriptManagerC2Ev+0x11f4>
  5502d8:	e3a01079 	mov	r1, #121	; 0x79
  5502dc:	e1a00004 	mov	r0, r4
  5502e0:	e7952003 	ldr	r2, [r5, r3]
  5502e4:	eb000c8a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5502e8:	e59f36b8 	ldr	r3, [pc, #1720]	; 5509a8 <_ZN13ScriptManagerC2Ev+0x11f8>
  5502ec:	e3a0107a 	mov	r1, #122	; 0x7a
  5502f0:	e1a00004 	mov	r0, r4
  5502f4:	e7952003 	ldr	r2, [r5, r3]
  5502f8:	eb000c85 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5502fc:	e59f36a8 	ldr	r3, [pc, #1704]	; 5509ac <_ZN13ScriptManagerC2Ev+0x11fc>
  550300:	e3a0107b 	mov	r1, #123	; 0x7b
  550304:	e1a00004 	mov	r0, r4
  550308:	e7952003 	ldr	r2, [r5, r3]
  55030c:	eb000c80 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550310:	e59f3698 	ldr	r3, [pc, #1688]	; 5509b0 <_ZN13ScriptManagerC2Ev+0x1200>
  550314:	e3a0107c 	mov	r1, #124	; 0x7c
  550318:	e1a00004 	mov	r0, r4
  55031c:	e7952003 	ldr	r2, [r5, r3]
  550320:	eb000c7b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550324:	e59f3688 	ldr	r3, [pc, #1672]	; 5509b4 <_ZN13ScriptManagerC2Ev+0x1204>
  550328:	e3a0107d 	mov	r1, #125	; 0x7d
  55032c:	e1a00004 	mov	r0, r4
  550330:	e7952003 	ldr	r2, [r5, r3]
  550334:	eb000c76 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550338:	e59f3678 	ldr	r3, [pc, #1656]	; 5509b8 <_ZN13ScriptManagerC2Ev+0x1208>
  55033c:	e3a0107e 	mov	r1, #126	; 0x7e
  550340:	e1a00004 	mov	r0, r4
  550344:	e7952003 	ldr	r2, [r5, r3]
  550348:	eb000c71 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55034c:	e59f3668 	ldr	r3, [pc, #1640]	; 5509bc <_ZN13ScriptManagerC2Ev+0x120c>
  550350:	e3a0107f 	mov	r1, #127	; 0x7f
  550354:	e1a00004 	mov	r0, r4
  550358:	e7952003 	ldr	r2, [r5, r3]
  55035c:	eb000c6c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550360:	e59f3658 	ldr	r3, [pc, #1624]	; 5509c0 <_ZN13ScriptManagerC2Ev+0x1210>
  550364:	e3a01080 	mov	r1, #128	; 0x80
  550368:	e1a00004 	mov	r0, r4
  55036c:	e7952003 	ldr	r2, [r5, r3]
  550370:	eb000c67 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550374:	e59f3648 	ldr	r3, [pc, #1608]	; 5509c4 <_ZN13ScriptManagerC2Ev+0x1214>
  550378:	e3a01081 	mov	r1, #129	; 0x81
  55037c:	e1a00004 	mov	r0, r4
  550380:	e7952003 	ldr	r2, [r5, r3]
  550384:	eb000c62 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550388:	e59f3638 	ldr	r3, [pc, #1592]	; 5509c8 <_ZN13ScriptManagerC2Ev+0x1218>
  55038c:	e3a01082 	mov	r1, #130	; 0x82
  550390:	e1a00004 	mov	r0, r4
  550394:	e7952003 	ldr	r2, [r5, r3]
  550398:	eb000c5d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55039c:	e59f3628 	ldr	r3, [pc, #1576]	; 5509cc <_ZN13ScriptManagerC2Ev+0x121c>
  5503a0:	e3a01083 	mov	r1, #131	; 0x83
  5503a4:	e1a00004 	mov	r0, r4
  5503a8:	e7952003 	ldr	r2, [r5, r3]
  5503ac:	eb000c58 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5503b0:	e59f3618 	ldr	r3, [pc, #1560]	; 5509d0 <_ZN13ScriptManagerC2Ev+0x1220>
  5503b4:	e3a01084 	mov	r1, #132	; 0x84
  5503b8:	e1a00004 	mov	r0, r4
  5503bc:	e7952003 	ldr	r2, [r5, r3]
  5503c0:	eb000c53 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5503c4:	e59f3608 	ldr	r3, [pc, #1544]	; 5509d4 <_ZN13ScriptManagerC2Ev+0x1224>
  5503c8:	e3a01085 	mov	r1, #133	; 0x85
  5503cc:	e1a00004 	mov	r0, r4
  5503d0:	e7952003 	ldr	r2, [r5, r3]
  5503d4:	eb000c4e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5503d8:	e59f35f8 	ldr	r3, [pc, #1528]	; 5509d8 <_ZN13ScriptManagerC2Ev+0x1228>
  5503dc:	e3a01086 	mov	r1, #134	; 0x86
  5503e0:	e1a00004 	mov	r0, r4
  5503e4:	e7952003 	ldr	r2, [r5, r3]
  5503e8:	eb000c49 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5503ec:	e59f35e8 	ldr	r3, [pc, #1512]	; 5509dc <_ZN13ScriptManagerC2Ev+0x122c>
  5503f0:	e3a01087 	mov	r1, #135	; 0x87
  5503f4:	e1a00004 	mov	r0, r4
  5503f8:	e7952003 	ldr	r2, [r5, r3]
  5503fc:	eb000c44 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550400:	e59f35d8 	ldr	r3, [pc, #1496]	; 5509e0 <_ZN13ScriptManagerC2Ev+0x1230>
  550404:	e3a01088 	mov	r1, #136	; 0x88
  550408:	e1a00004 	mov	r0, r4
  55040c:	e7952003 	ldr	r2, [r5, r3]
  550410:	eb000c3f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550414:	e59f35c8 	ldr	r3, [pc, #1480]	; 5509e4 <_ZN13ScriptManagerC2Ev+0x1234>
  550418:	e3a01089 	mov	r1, #137	; 0x89
  55041c:	e1a00004 	mov	r0, r4
  550420:	e7952003 	ldr	r2, [r5, r3]
  550424:	eb000c3a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550428:	e59f35b8 	ldr	r3, [pc, #1464]	; 5509e8 <_ZN13ScriptManagerC2Ev+0x1238>
  55042c:	e3a0108a 	mov	r1, #138	; 0x8a
  550430:	e1a00004 	mov	r0, r4
  550434:	e7952003 	ldr	r2, [r5, r3]
  550438:	eb000c35 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55043c:	e59f35a8 	ldr	r3, [pc, #1448]	; 5509ec <_ZN13ScriptManagerC2Ev+0x123c>
  550440:	e3a0108b 	mov	r1, #139	; 0x8b
  550444:	e1a00004 	mov	r0, r4
  550448:	e7952003 	ldr	r2, [r5, r3]
  55044c:	eb000c30 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550450:	e59f3598 	ldr	r3, [pc, #1432]	; 5509f0 <_ZN13ScriptManagerC2Ev+0x1240>
  550454:	e3a0108c 	mov	r1, #140	; 0x8c
  550458:	e1a00004 	mov	r0, r4
  55045c:	e7952003 	ldr	r2, [r5, r3]
  550460:	eb000c2b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550464:	e59f3588 	ldr	r3, [pc, #1416]	; 5509f4 <_ZN13ScriptManagerC2Ev+0x1244>
  550468:	e3a0108d 	mov	r1, #141	; 0x8d
  55046c:	e1a00004 	mov	r0, r4
  550470:	e7952003 	ldr	r2, [r5, r3]
  550474:	eb000c26 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550478:	e59f3578 	ldr	r3, [pc, #1400]	; 5509f8 <_ZN13ScriptManagerC2Ev+0x1248>
  55047c:	e3a0108e 	mov	r1, #142	; 0x8e
  550480:	e1a00004 	mov	r0, r4
  550484:	e7952003 	ldr	r2, [r5, r3]
  550488:	eb000c21 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55048c:	e59f3568 	ldr	r3, [pc, #1384]	; 5509fc <_ZN13ScriptManagerC2Ev+0x124c>
  550490:	e3a0108f 	mov	r1, #143	; 0x8f
  550494:	e1a00004 	mov	r0, r4
  550498:	e7952003 	ldr	r2, [r5, r3]
  55049c:	eb000c1c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5504a0:	e59f3558 	ldr	r3, [pc, #1368]	; 550a00 <_ZN13ScriptManagerC2Ev+0x1250>
  5504a4:	e3a01090 	mov	r1, #144	; 0x90
  5504a8:	e1a00004 	mov	r0, r4
  5504ac:	e7952003 	ldr	r2, [r5, r3]
  5504b0:	eb000c17 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5504b4:	e59f3548 	ldr	r3, [pc, #1352]	; 550a04 <_ZN13ScriptManagerC2Ev+0x1254>
  5504b8:	e3a01091 	mov	r1, #145	; 0x91
  5504bc:	e1a00004 	mov	r0, r4
  5504c0:	e7952003 	ldr	r2, [r5, r3]
  5504c4:	eb000c12 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5504c8:	e59f3538 	ldr	r3, [pc, #1336]	; 550a08 <_ZN13ScriptManagerC2Ev+0x1258>
  5504cc:	e3a01094 	mov	r1, #148	; 0x94
  5504d0:	e1a00004 	mov	r0, r4
  5504d4:	e7952003 	ldr	r2, [r5, r3]
  5504d8:	eb000c0d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5504dc:	e59f3528 	ldr	r3, [pc, #1320]	; 550a0c <_ZN13ScriptManagerC2Ev+0x125c>
  5504e0:	e3a01095 	mov	r1, #149	; 0x95
  5504e4:	e1a00004 	mov	r0, r4
  5504e8:	e7952003 	ldr	r2, [r5, r3]
  5504ec:	eb000c08 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5504f0:	e59f3518 	ldr	r3, [pc, #1304]	; 550a10 <_ZN13ScriptManagerC2Ev+0x1260>
  5504f4:	e3a01092 	mov	r1, #146	; 0x92
  5504f8:	e1a00004 	mov	r0, r4
  5504fc:	e7952003 	ldr	r2, [r5, r3]
  550500:	eb000c03 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550504:	e59f3508 	ldr	r3, [pc, #1288]	; 550a14 <_ZN13ScriptManagerC2Ev+0x1264>
  550508:	e3a01093 	mov	r1, #147	; 0x93
  55050c:	e1a00004 	mov	r0, r4
  550510:	e7952003 	ldr	r2, [r5, r3]
  550514:	eb000bfe 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550518:	e59f34f8 	ldr	r3, [pc, #1272]	; 550a18 <_ZN13ScriptManagerC2Ev+0x1268>
  55051c:	e3a01096 	mov	r1, #150	; 0x96
  550520:	e1a00004 	mov	r0, r4
  550524:	e7952003 	ldr	r2, [r5, r3]
  550528:	eb000bf9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55052c:	e59f34e8 	ldr	r3, [pc, #1256]	; 550a1c <_ZN13ScriptManagerC2Ev+0x126c>
  550530:	e3a01098 	mov	r1, #152	; 0x98
  550534:	e1a00004 	mov	r0, r4
  550538:	e7952003 	ldr	r2, [r5, r3]
  55053c:	eb000bf4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550540:	e59f34d8 	ldr	r3, [pc, #1240]	; 550a20 <_ZN13ScriptManagerC2Ev+0x1270>
  550544:	e3a01099 	mov	r1, #153	; 0x99
  550548:	e1a00004 	mov	r0, r4
  55054c:	e7952003 	ldr	r2, [r5, r3]
  550550:	eb000bef 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550554:	e59f34c8 	ldr	r3, [pc, #1224]	; 550a24 <_ZN13ScriptManagerC2Ev+0x1274>
  550558:	e3a0109a 	mov	r1, #154	; 0x9a
  55055c:	e1a00004 	mov	r0, r4
  550560:	e7952003 	ldr	r2, [r5, r3]
  550564:	eb000bea 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550568:	e59f34b8 	ldr	r3, [pc, #1208]	; 550a28 <_ZN13ScriptManagerC2Ev+0x1278>
  55056c:	e3a0109b 	mov	r1, #155	; 0x9b
  550570:	e1a00004 	mov	r0, r4
  550574:	e7952003 	ldr	r2, [r5, r3]
  550578:	eb000be5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55057c:	e59f34a8 	ldr	r3, [pc, #1192]	; 550a2c <_ZN13ScriptManagerC2Ev+0x127c>
  550580:	e3a0109c 	mov	r1, #156	; 0x9c
  550584:	e1a00004 	mov	r0, r4
  550588:	e7952003 	ldr	r2, [r5, r3]
  55058c:	eb000be0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550590:	e59f3498 	ldr	r3, [pc, #1176]	; 550a30 <_ZN13ScriptManagerC2Ev+0x1280>
  550594:	e3a0109d 	mov	r1, #157	; 0x9d
  550598:	e1a00004 	mov	r0, r4
  55059c:	e7952003 	ldr	r2, [r5, r3]
  5505a0:	eb000bdb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5505a4:	e59f3488 	ldr	r3, [pc, #1160]	; 550a34 <_ZN13ScriptManagerC2Ev+0x1284>
  5505a8:	e3a0109e 	mov	r1, #158	; 0x9e
  5505ac:	e1a00004 	mov	r0, r4
  5505b0:	e7952003 	ldr	r2, [r5, r3]
  5505b4:	eb000bd6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5505b8:	e59f3478 	ldr	r3, [pc, #1144]	; 550a38 <_ZN13ScriptManagerC2Ev+0x1288>
  5505bc:	e3a0109f 	mov	r1, #159	; 0x9f
  5505c0:	e1a00004 	mov	r0, r4
  5505c4:	e7952003 	ldr	r2, [r5, r3]
  5505c8:	eb000bd1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5505cc:	e59f3468 	ldr	r3, [pc, #1128]	; 550a3c <_ZN13ScriptManagerC2Ev+0x128c>
  5505d0:	e3a010a0 	mov	r1, #160	; 0xa0
  5505d4:	e1a00004 	mov	r0, r4
  5505d8:	e7952003 	ldr	r2, [r5, r3]
  5505dc:	eb000bcc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5505e0:	e59f3458 	ldr	r3, [pc, #1112]	; 550a40 <_ZN13ScriptManagerC2Ev+0x1290>
  5505e4:	e3a010a1 	mov	r1, #161	; 0xa1
  5505e8:	e1a00004 	mov	r0, r4
  5505ec:	e7952003 	ldr	r2, [r5, r3]
  5505f0:	eb000bc7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5505f4:	e59f3448 	ldr	r3, [pc, #1096]	; 550a44 <_ZN13ScriptManagerC2Ev+0x1294>
  5505f8:	e3a010a2 	mov	r1, #162	; 0xa2
  5505fc:	e1a00004 	mov	r0, r4
  550600:	e7952003 	ldr	r2, [r5, r3]
  550604:	eb000bc2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550608:	e59f3438 	ldr	r3, [pc, #1080]	; 550a48 <_ZN13ScriptManagerC2Ev+0x1298>
  55060c:	e3a010a3 	mov	r1, #163	; 0xa3
  550610:	e1a00004 	mov	r0, r4
  550614:	e7952003 	ldr	r2, [r5, r3]
  550618:	eb000bbd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55061c:	e59f3428 	ldr	r3, [pc, #1064]	; 550a4c <_ZN13ScriptManagerC2Ev+0x129c>
  550620:	e3a010a4 	mov	r1, #164	; 0xa4
  550624:	e1a00004 	mov	r0, r4
  550628:	e7952003 	ldr	r2, [r5, r3]
  55062c:	eb000bb8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550630:	e59f3418 	ldr	r3, [pc, #1048]	; 550a50 <_ZN13ScriptManagerC2Ev+0x12a0>
  550634:	e3a010a5 	mov	r1, #165	; 0xa5
  550638:	e1a00004 	mov	r0, r4
  55063c:	e7952003 	ldr	r2, [r5, r3]
  550640:	eb000bb3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550644:	e59f3408 	ldr	r3, [pc, #1032]	; 550a54 <_ZN13ScriptManagerC2Ev+0x12a4>
  550648:	e3a010a6 	mov	r1, #166	; 0xa6
  55064c:	e1a00004 	mov	r0, r4
  550650:	e7952003 	ldr	r2, [r5, r3]
  550654:	eb000bae 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550658:	e59f33f8 	ldr	r3, [pc, #1016]	; 550a58 <_ZN13ScriptManagerC2Ev+0x12a8>
  55065c:	e3a010a7 	mov	r1, #167	; 0xa7
  550660:	e1a00004 	mov	r0, r4
  550664:	e7952003 	ldr	r2, [r5, r3]
  550668:	eb000ba9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55066c:	e59f33e8 	ldr	r3, [pc, #1000]	; 550a5c <_ZN13ScriptManagerC2Ev+0x12ac>
  550670:	e3a010a8 	mov	r1, #168	; 0xa8
  550674:	e1a00004 	mov	r0, r4
  550678:	e7952003 	ldr	r2, [r5, r3]
  55067c:	eb000ba4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550680:	e59f33d8 	ldr	r3, [pc, #984]	; 550a60 <_ZN13ScriptManagerC2Ev+0x12b0>
  550684:	e3a010a9 	mov	r1, #169	; 0xa9
  550688:	e1a00004 	mov	r0, r4
  55068c:	e7952003 	ldr	r2, [r5, r3]
  550690:	eb000b9f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550694:	e59f33c8 	ldr	r3, [pc, #968]	; 550a64 <_ZN13ScriptManagerC2Ev+0x12b4>
  550698:	e3a010aa 	mov	r1, #170	; 0xaa
  55069c:	e1a00004 	mov	r0, r4
  5506a0:	e7952003 	ldr	r2, [r5, r3]
  5506a4:	eb000b9a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5506a8:	e59f33b8 	ldr	r3, [pc, #952]	; 550a68 <_ZN13ScriptManagerC2Ev+0x12b8>
  5506ac:	e3a010ab 	mov	r1, #171	; 0xab
  5506b0:	e1a00004 	mov	r0, r4
  5506b4:	e7952003 	ldr	r2, [r5, r3]
  5506b8:	eb000b95 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5506bc:	e59f33a8 	ldr	r3, [pc, #936]	; 550a6c <_ZN13ScriptManagerC2Ev+0x12bc>
  5506c0:	e3a010ac 	mov	r1, #172	; 0xac
  5506c4:	e1a00004 	mov	r0, r4
  5506c8:	e7952003 	ldr	r2, [r5, r3]
  5506cc:	eb000b90 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5506d0:	e59f3398 	ldr	r3, [pc, #920]	; 550a70 <_ZN13ScriptManagerC2Ev+0x12c0>
  5506d4:	e3a010ad 	mov	r1, #173	; 0xad
  5506d8:	e1a00004 	mov	r0, r4
  5506dc:	e7952003 	ldr	r2, [r5, r3]
  5506e0:	eb000b8b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5506e4:	e59f3388 	ldr	r3, [pc, #904]	; 550a74 <_ZN13ScriptManagerC2Ev+0x12c4>
  5506e8:	e3a010ae 	mov	r1, #174	; 0xae
  5506ec:	e1a00004 	mov	r0, r4
  5506f0:	e7952003 	ldr	r2, [r5, r3]
  5506f4:	eb000b86 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5506f8:	e59f3378 	ldr	r3, [pc, #888]	; 550a78 <_ZN13ScriptManagerC2Ev+0x12c8>
  5506fc:	e3a010af 	mov	r1, #175	; 0xaf
  550700:	e1a00004 	mov	r0, r4
  550704:	e7952003 	ldr	r2, [r5, r3]
  550708:	eb000b81 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55070c:	e59f3368 	ldr	r3, [pc, #872]	; 550a7c <_ZN13ScriptManagerC2Ev+0x12cc>
  550710:	e3a010b0 	mov	r1, #176	; 0xb0
  550714:	e1a00004 	mov	r0, r4
  550718:	e7952003 	ldr	r2, [r5, r3]
  55071c:	eb000b7c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550720:	e59f3358 	ldr	r3, [pc, #856]	; 550a80 <_ZN13ScriptManagerC2Ev+0x12d0>
  550724:	e3a010b3 	mov	r1, #179	; 0xb3
  550728:	e1a00004 	mov	r0, r4
  55072c:	e7952003 	ldr	r2, [r5, r3]
  550730:	eb000b77 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550734:	e59f3348 	ldr	r3, [pc, #840]	; 550a84 <_ZN13ScriptManagerC2Ev+0x12d4>
  550738:	e3a010b4 	mov	r1, #180	; 0xb4
  55073c:	e1a00004 	mov	r0, r4
  550740:	e7952003 	ldr	r2, [r5, r3]
  550744:	eb000b72 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550748:	e59f3338 	ldr	r3, [pc, #824]	; 550a88 <_ZN13ScriptManagerC2Ev+0x12d8>
  55074c:	e3a010b1 	mov	r1, #177	; 0xb1
  550750:	e1a00004 	mov	r0, r4
  550754:	e7952003 	ldr	r2, [r5, r3]
  550758:	eb000b6d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55075c:	e59f3328 	ldr	r3, [pc, #808]	; 550a8c <_ZN13ScriptManagerC2Ev+0x12dc>
  550760:	e3a010b2 	mov	r1, #178	; 0xb2
  550764:	e1a00004 	mov	r0, r4
  550768:	e7952003 	ldr	r2, [r5, r3]
  55076c:	eb000b68 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550770:	e59f3318 	ldr	r3, [pc, #792]	; 550a90 <_ZN13ScriptManagerC2Ev+0x12e0>
  550774:	e3a010b6 	mov	r1, #182	; 0xb6
  550778:	e1a00004 	mov	r0, r4
  55077c:	e7952003 	ldr	r2, [r5, r3]
  550780:	eb000b63 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550784:	e59f3308 	ldr	r3, [pc, #776]	; 550a94 <_ZN13ScriptManagerC2Ev+0x12e4>
  550788:	e3a010b7 	mov	r1, #183	; 0xb7
  55078c:	e1a00004 	mov	r0, r4
  550790:	e7952003 	ldr	r2, [r5, r3]
  550794:	eb000b5e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550798:	e59f32f8 	ldr	r3, [pc, #760]	; 550a98 <_ZN13ScriptManagerC2Ev+0x12e8>
  55079c:	e3a010b8 	mov	r1, #184	; 0xb8
  5507a0:	e1a00004 	mov	r0, r4
  5507a4:	e7952003 	ldr	r2, [r5, r3]
  5507a8:	eb000b59 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5507ac:	ea000107 	b	550bd0 <_ZN13ScriptManagerC2Ev+0x1420>
  5507b0:	00935ce4 	.word	0x00935ce4
  5507b4:	00001c90 	.word	0x00001c90
  5507b8:	00824cf0 	.word	0x00824cf0
  5507bc:	00002bbc 	.word	0x00002bbc
  5507c0:	00002f18 	.word	0x00002f18
  5507c4:	00003a54 	.word	0x00003a54
  5507c8:	00004968 	.word	0x00004968
  5507cc:	00000a88 	.word	0x00000a88
  5507d0:	00001f18 	.word	0x00001f18
  5507d4:	00004114 	.word	0x00004114
  5507d8:	00000b34 	.word	0x00000b34
  5507dc:	0000128c 	.word	0x0000128c
  5507e0:	000030b4 	.word	0x000030b4
  5507e4:	000019c8 	.word	0x000019c8
  5507e8:	00003494 	.word	0x00003494
  5507ec:	00003728 	.word	0x00003728
  5507f0:	00001e04 	.word	0x00001e04
  5507f4:	000036b8 	.word	0x000036b8
  5507f8:	00002f94 	.word	0x00002f94
  5507fc:	000005e8 	.word	0x000005e8
  550800:	00001058 	.word	0x00001058
  550804:	00004028 	.word	0x00004028
  550808:	00003ed8 	.word	0x00003ed8
  55080c:	000046b4 	.word	0x000046b4
  550810:	00002598 	.word	0x00002598
  550814:	00002750 	.word	0x00002750
  550818:	00004b1c 	.word	0x00004b1c
  55081c:	00002b68 	.word	0x00002b68
  550820:	0000392c 	.word	0x0000392c
  550824:	0000090c 	.word	0x0000090c
  550828:	00001a8c 	.word	0x00001a8c
  55082c:	00001dd0 	.word	0x00001dd0
  550830:	00000bd8 	.word	0x00000bd8
  550834:	00003520 	.word	0x00003520
  550838:	0000386c 	.word	0x0000386c
  55083c:	00001c28 	.word	0x00001c28
  550840:	00004988 	.word	0x00004988
  550844:	00001e30 	.word	0x00001e30
  550848:	000036f4 	.word	0x000036f4
  55084c:	00003264 	.word	0x00003264
  550850:	000032c4 	.word	0x000032c4
  550854:	00001608 	.word	0x00001608
  550858:	0000447c 	.word	0x0000447c
  55085c:	00003f08 	.word	0x00003f08
  550860:	00003cec 	.word	0x00003cec
  550864:	0000228c 	.word	0x0000228c
  550868:	000016b8 	.word	0x000016b8
  55086c:	0000239c 	.word	0x0000239c
  550870:	00000c10 	.word	0x00000c10
  550874:	00002508 	.word	0x00002508
  550878:	0000178c 	.word	0x0000178c
  55087c:	00003afc 	.word	0x00003afc
  550880:	00004560 	.word	0x00004560
  550884:	00002f54 	.word	0x00002f54
  550888:	00004010 	.word	0x00004010
  55088c:	000032e0 	.word	0x000032e0
  550890:	00002618 	.word	0x00002618
  550894:	000014a4 	.word	0x000014a4
  550898:	00002d74 	.word	0x00002d74
  55089c:	00000fb8 	.word	0x00000fb8
  5508a0:	000032b4 	.word	0x000032b4
  5508a4:	000006c0 	.word	0x000006c0
  5508a8:	00003ab0 	.word	0x00003ab0
  5508ac:	00000bb4 	.word	0x00000bb4
  5508b0:	000029e8 	.word	0x000029e8
  5508b4:	00003290 	.word	0x00003290
  5508b8:	00002470 	.word	0x00002470
  5508bc:	000031b4 	.word	0x000031b4
  5508c0:	000020d0 	.word	0x000020d0
  5508c4:	00004a40 	.word	0x00004a40
  5508c8:	00002ed4 	.word	0x00002ed4
  5508cc:	00000818 	.word	0x00000818
  5508d0:	000043e8 	.word	0x000043e8
  5508d4:	00000b3c 	.word	0x00000b3c
  5508d8:	00001d24 	.word	0x00001d24
  5508dc:	00001794 	.word	0x00001794
  5508e0:	00000e14 	.word	0x00000e14
  5508e4:	0000340c 	.word	0x0000340c
  5508e8:	00004910 	.word	0x00004910
  5508ec:	0000076c 	.word	0x0000076c
  5508f0:	00001344 	.word	0x00001344
  5508f4:	00000a90 	.word	0x00000a90
  5508f8:	000026ac 	.word	0x000026ac
  5508fc:	000038b4 	.word	0x000038b4
  550900:	00004864 	.word	0x00004864
  550904:	00002484 	.word	0x00002484
  550908:	00002db0 	.word	0x00002db0
  55090c:	00003070 	.word	0x00003070
  550910:	00003010 	.word	0x00003010
  550914:	00003c60 	.word	0x00003c60
  550918:	00004a54 	.word	0x00004a54
  55091c:	00003d64 	.word	0x00003d64
  550920:	000036d8 	.word	0x000036d8
  550924:	000018e0 	.word	0x000018e0
  550928:	00003604 	.word	0x00003604
  55092c:	00000820 	.word	0x00000820
  550930:	00001a6c 	.word	0x00001a6c
  550934:	00003d58 	.word	0x00003d58
  550938:	0000323c 	.word	0x0000323c
  55093c:	00003848 	.word	0x00003848
  550940:	00002824 	.word	0x00002824
  550944:	00004170 	.word	0x00004170
  550948:	00000878 	.word	0x00000878
  55094c:	00000b58 	.word	0x00000b58
  550950:	0000187c 	.word	0x0000187c
  550954:	00003508 	.word	0x00003508
  550958:	0000321c 	.word	0x0000321c
  55095c:	000017a4 	.word	0x000017a4
  550960:	00001fbc 	.word	0x00001fbc
  550964:	00002bcc 	.word	0x00002bcc
  550968:	00001b9c 	.word	0x00001b9c
  55096c:	00004b20 	.word	0x00004b20
  550970:	00002bac 	.word	0x00002bac
  550974:	00004894 	.word	0x00004894
  550978:	00002a1c 	.word	0x00002a1c
  55097c:	00000ad4 	.word	0x00000ad4
  550980:	000012f8 	.word	0x000012f8
  550984:	00002c34 	.word	0x00002c34
  550988:	00001a70 	.word	0x00001a70
  55098c:	00004828 	.word	0x00004828
  550990:	00000a44 	.word	0x00000a44
  550994:	00001eb0 	.word	0x00001eb0
  550998:	00001470 	.word	0x00001470
  55099c:	00002a5c 	.word	0x00002a5c
  5509a0:	000025d8 	.word	0x000025d8
  5509a4:	00002ad0 	.word	0x00002ad0
  5509a8:	00002dc0 	.word	0x00002dc0
  5509ac:	00001ff0 	.word	0x00001ff0
  5509b0:	00003b2c 	.word	0x00003b2c
  5509b4:	00000d84 	.word	0x00000d84
  5509b8:	000049b0 	.word	0x000049b0
  5509bc:	000007dc 	.word	0x000007dc
  5509c0:	00001f88 	.word	0x00001f88
  5509c4:	000043ec 	.word	0x000043ec
  5509c8:	000040b0 	.word	0x000040b0
  5509cc:	00000fbc 	.word	0x00000fbc
  5509d0:	00001b44 	.word	0x00001b44
  5509d4:	00001140 	.word	0x00001140
  5509d8:	00001028 	.word	0x00001028
  5509dc:	00004adc 	.word	0x00004adc
  5509e0:	00003a8c 	.word	0x00003a8c
  5509e4:	00004090 	.word	0x00004090
  5509e8:	00004174 	.word	0x00004174
  5509ec:	000006a0 	.word	0x000006a0
  5509f0:	000017ec 	.word	0x000017ec
  5509f4:	00000eb8 	.word	0x00000eb8
  5509f8:	00002148 	.word	0x00002148
  5509fc:	00004b40 	.word	0x00004b40
  550a00:	00001494 	.word	0x00001494
  550a04:	00002534 	.word	0x00002534
  550a08:	00001218 	.word	0x00001218
  550a0c:	000047c4 	.word	0x000047c4
  550a10:	0000219c 	.word	0x0000219c
  550a14:	000008c0 	.word	0x000008c0
  550a18:	00002028 	.word	0x00002028
  550a1c:	0000437c 	.word	0x0000437c
  550a20:	00002160 	.word	0x00002160
  550a24:	00002e50 	.word	0x00002e50
  550a28:	00004508 	.word	0x00004508
  550a2c:	000035dc 	.word	0x000035dc
  550a30:	00001e9c 	.word	0x00001e9c
  550a34:	0000309c 	.word	0x0000309c
  550a38:	00003370 	.word	0x00003370
  550a3c:	00003988 	.word	0x00003988
  550a40:	00003088 	.word	0x00003088
  550a44:	00002e8c 	.word	0x00002e8c
  550a48:	00002a28 	.word	0x00002a28
  550a4c:	00000db0 	.word	0x00000db0
  550a50:	00001d10 	.word	0x00001d10
  550a54:	00002668 	.word	0x00002668
  550a58:	0000367c 	.word	0x0000367c
  550a5c:	00003118 	.word	0x00003118
  550a60:	00003a94 	.word	0x00003a94
  550a64:	00003614 	.word	0x00003614
  550a68:	00003b48 	.word	0x00003b48
  550a6c:	0000166c 	.word	0x0000166c
  550a70:	00000cbc 	.word	0x00000cbc
  550a74:	00002354 	.word	0x00002354
  550a78:	00000b78 	.word	0x00000b78
  550a7c:	000043b0 	.word	0x000043b0
  550a80:	00001ca4 	.word	0x00001ca4
  550a84:	00000884 	.word	0x00000884
  550a88:	000023dc 	.word	0x000023dc
  550a8c:	00003bc0 	.word	0x00003bc0
  550a90:	000029a0 	.word	0x000029a0
  550a94:	00001734 	.word	0x00001734
  550a98:	00002860 	.word	0x00002860
  550a9c:	00002108 	.word	0x00002108
  550aa0:	000012d0 	.word	0x000012d0
  550aa4:	0000310c 	.word	0x0000310c
  550aa8:	00000d44 	.word	0x00000d44
  550aac:	00000ed4 	.word	0x00000ed4
  550ab0:	00003008 	.word	0x00003008
  550ab4:	00001f8c 	.word	0x00001f8c
  550ab8:	0000472c 	.word	0x0000472c
  550abc:	00001310 	.word	0x00001310
  550ac0:	00004720 	.word	0x00004720
  550ac4:	00000624 	.word	0x00000624
  550ac8:	00000960 	.word	0x00000960
  550acc:	000046ec 	.word	0x000046ec
  550ad0:	00000750 	.word	0x00000750
  550ad4:	0000225c 	.word	0x0000225c
  550ad8:	000033a8 	.word	0x000033a8
  550adc:	000022f8 	.word	0x000022f8
  550ae0:	00001cdc 	.word	0x00001cdc
  550ae4:	00002094 	.word	0x00002094
  550ae8:	0000095c 	.word	0x0000095c
  550aec:	00003178 	.word	0x00003178
  550af0:	000039e4 	.word	0x000039e4
  550af4:	0000158c 	.word	0x0000158c
  550af8:	00001034 	.word	0x00001034
  550afc:	00003664 	.word	0x00003664
  550b00:	00001108 	.word	0x00001108
  550b04:	00001198 	.word	0x00001198
  550b08:	00001e24 	.word	0x00001e24
  550b0c:	0000081c 	.word	0x0000081c
  550b10:	0000269c 	.word	0x0000269c
  550b14:	000037f0 	.word	0x000037f0
  550b18:	00000ef4 	.word	0x00000ef4
  550b1c:	00001af4 	.word	0x00001af4
  550b20:	000010c4 	.word	0x000010c4
  550b24:	00002a50 	.word	0x00002a50
  550b28:	00004184 	.word	0x00004184
  550b2c:	00002254 	.word	0x00002254
  550b30:	00000a14 	.word	0x00000a14
  550b34:	0000317c 	.word	0x0000317c
  550b38:	00003ec4 	.word	0x00003ec4
  550b3c:	00004558 	.word	0x00004558
  550b40:	000013b0 	.word	0x000013b0
  550b44:	00000ad0 	.word	0x00000ad0
  550b48:	0000445c 	.word	0x0000445c
  550b4c:	0000466c 	.word	0x0000466c
  550b50:	0000492c 	.word	0x0000492c
  550b54:	00004168 	.word	0x00004168
  550b58:	000010d4 	.word	0x000010d4
  550b5c:	0000293c 	.word	0x0000293c
  550b60:	00003894 	.word	0x00003894
  550b64:	00001ae8 	.word	0x00001ae8
  550b68:	00002bf0 	.word	0x00002bf0
  550b6c:	00003c68 	.word	0x00003c68
  550b70:	000033dc 	.word	0x000033dc
  550b74:	00000f3c 	.word	0x00000f3c
  550b78:	00004094 	.word	0x00004094
  550b7c:	00000888 	.word	0x00000888
  550b80:	000024ac 	.word	0x000024ac
  550b84:	000008e4 	.word	0x000008e4
  550b88:	00000e04 	.word	0x00000e04
  550b8c:	000032d8 	.word	0x000032d8
  550b90:	00000bbc 	.word	0x00000bbc
  550b94:	00003de0 	.word	0x00003de0
  550b98:	000026f8 	.word	0x000026f8
  550b9c:	000040fc 	.word	0x000040fc
  550ba0:	000009ac 	.word	0x000009ac
  550ba4:	0000170c 	.word	0x0000170c
  550ba8:	000016e4 	.word	0x000016e4
  550bac:	00001954 	.word	0x00001954
  550bb0:	000037dc 	.word	0x000037dc
  550bb4:	000038f4 	.word	0x000038f4
  550bb8:	00001b54 	.word	0x00001b54
  550bbc:	00004660 	.word	0x00004660
  550bc0:	00001d70 	.word	0x00001d70
  550bc4:	000007f8 	.word	0x000007f8
  550bc8:	00001f6c 	.word	0x00001f6c
  550bcc:	00002238 	.word	0x00002238
  550bd0:	e51f313c 	ldr	r3, [pc, #-316]	; 550a9c <_ZN13ScriptManagerC2Ev+0x12ec>
  550bd4:	e3a010ba 	mov	r1, #186	; 0xba
  550bd8:	e1a00004 	mov	r0, r4
  550bdc:	e7952003 	ldr	r2, [r5, r3]
  550be0:	eb000a4b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550be4:	e51f314c 	ldr	r3, [pc, #-332]	; 550aa0 <_ZN13ScriptManagerC2Ev+0x12f0>
  550be8:	e3a010bb 	mov	r1, #187	; 0xbb
  550bec:	e1a00004 	mov	r0, r4
  550bf0:	e7952003 	ldr	r2, [r5, r3]
  550bf4:	eb000a46 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550bf8:	e51f315c 	ldr	r3, [pc, #-348]	; 550aa4 <_ZN13ScriptManagerC2Ev+0x12f4>
  550bfc:	e3a010bc 	mov	r1, #188	; 0xbc
  550c00:	e1a00004 	mov	r0, r4
  550c04:	e7952003 	ldr	r2, [r5, r3]
  550c08:	eb000a41 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c0c:	e51f316c 	ldr	r3, [pc, #-364]	; 550aa8 <_ZN13ScriptManagerC2Ev+0x12f8>
  550c10:	e3a010b9 	mov	r1, #185	; 0xb9
  550c14:	e1a00004 	mov	r0, r4
  550c18:	e7952003 	ldr	r2, [r5, r3]
  550c1c:	eb000a3c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c20:	e51f317c 	ldr	r3, [pc, #-380]	; 550aac <_ZN13ScriptManagerC2Ev+0x12fc>
  550c24:	e3a010f4 	mov	r1, #244	; 0xf4
  550c28:	e1a00004 	mov	r0, r4
  550c2c:	e7952003 	ldr	r2, [r5, r3]
  550c30:	eb000a37 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c34:	e51f318c 	ldr	r3, [pc, #-396]	; 550ab0 <_ZN13ScriptManagerC2Ev+0x1300>
  550c38:	e3a010f3 	mov	r1, #243	; 0xf3
  550c3c:	e1a00004 	mov	r0, r4
  550c40:	e7952003 	ldr	r2, [r5, r3]
  550c44:	eb000a32 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c48:	e51f319c 	ldr	r3, [pc, #-412]	; 550ab4 <_ZN13ScriptManagerC2Ev+0x1304>
  550c4c:	e3a010f5 	mov	r1, #245	; 0xf5
  550c50:	e1a00004 	mov	r0, r4
  550c54:	e7952003 	ldr	r2, [r5, r3]
  550c58:	eb000a2d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c5c:	e51f31ac 	ldr	r3, [pc, #-428]	; 550ab8 <_ZN13ScriptManagerC2Ev+0x1308>
  550c60:	e3a010bd 	mov	r1, #189	; 0xbd
  550c64:	e1a00004 	mov	r0, r4
  550c68:	e7952003 	ldr	r2, [r5, r3]
  550c6c:	eb000a28 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c70:	e51f31bc 	ldr	r3, [pc, #-444]	; 550abc <_ZN13ScriptManagerC2Ev+0x130c>
  550c74:	e3a010be 	mov	r1, #190	; 0xbe
  550c78:	e1a00004 	mov	r0, r4
  550c7c:	e7952003 	ldr	r2, [r5, r3]
  550c80:	eb000a23 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c84:	e51f31cc 	ldr	r3, [pc, #-460]	; 550ac0 <_ZN13ScriptManagerC2Ev+0x1310>
  550c88:	e3a010bf 	mov	r1, #191	; 0xbf
  550c8c:	e1a00004 	mov	r0, r4
  550c90:	e7952003 	ldr	r2, [r5, r3]
  550c94:	eb000a1e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550c98:	e51f31dc 	ldr	r3, [pc, #-476]	; 550ac4 <_ZN13ScriptManagerC2Ev+0x1314>
  550c9c:	e3a010c0 	mov	r1, #192	; 0xc0
  550ca0:	e1a00004 	mov	r0, r4
  550ca4:	e7952003 	ldr	r2, [r5, r3]
  550ca8:	eb000a19 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550cac:	e51f31ec 	ldr	r3, [pc, #-492]	; 550ac8 <_ZN13ScriptManagerC2Ev+0x1318>
  550cb0:	e3a010c1 	mov	r1, #193	; 0xc1
  550cb4:	e1a00004 	mov	r0, r4
  550cb8:	e7952003 	ldr	r2, [r5, r3]
  550cbc:	eb000a14 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550cc0:	e51f31fc 	ldr	r3, [pc, #-508]	; 550acc <_ZN13ScriptManagerC2Ev+0x131c>
  550cc4:	e3a010c2 	mov	r1, #194	; 0xc2
  550cc8:	e1a00004 	mov	r0, r4
  550ccc:	e7952003 	ldr	r2, [r5, r3]
  550cd0:	eb000a0f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550cd4:	e51f320c 	ldr	r3, [pc, #-524]	; 550ad0 <_ZN13ScriptManagerC2Ev+0x1320>
  550cd8:	e3a010c3 	mov	r1, #195	; 0xc3
  550cdc:	e1a00004 	mov	r0, r4
  550ce0:	e7952003 	ldr	r2, [r5, r3]
  550ce4:	eb000a0a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550ce8:	e51f321c 	ldr	r3, [pc, #-540]	; 550ad4 <_ZN13ScriptManagerC2Ev+0x1324>
  550cec:	e3a010c6 	mov	r1, #198	; 0xc6
  550cf0:	e1a00004 	mov	r0, r4
  550cf4:	e7952003 	ldr	r2, [r5, r3]
  550cf8:	eb000a05 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550cfc:	e51f322c 	ldr	r3, [pc, #-556]	; 550ad8 <_ZN13ScriptManagerC2Ev+0x1328>
  550d00:	e3a010c7 	mov	r1, #199	; 0xc7
  550d04:	e1a00004 	mov	r0, r4
  550d08:	e7952003 	ldr	r2, [r5, r3]
  550d0c:	eb000a00 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d10:	e51f323c 	ldr	r3, [pc, #-572]	; 550adc <_ZN13ScriptManagerC2Ev+0x132c>
  550d14:	e3a010c8 	mov	r1, #200	; 0xc8
  550d18:	e1a00004 	mov	r0, r4
  550d1c:	e7952003 	ldr	r2, [r5, r3]
  550d20:	eb0009fb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d24:	e51f324c 	ldr	r3, [pc, #-588]	; 550ae0 <_ZN13ScriptManagerC2Ev+0x1330>
  550d28:	e3a010c9 	mov	r1, #201	; 0xc9
  550d2c:	e1a00004 	mov	r0, r4
  550d30:	e7952003 	ldr	r2, [r5, r3]
  550d34:	eb0009f6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d38:	e51f325c 	ldr	r3, [pc, #-604]	; 550ae4 <_ZN13ScriptManagerC2Ev+0x1334>
  550d3c:	e3a010da 	mov	r1, #218	; 0xda
  550d40:	e1a00004 	mov	r0, r4
  550d44:	e7952003 	ldr	r2, [r5, r3]
  550d48:	eb0009f1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d4c:	e51f326c 	ldr	r3, [pc, #-620]	; 550ae8 <_ZN13ScriptManagerC2Ev+0x1338>
  550d50:	e3a010db 	mov	r1, #219	; 0xdb
  550d54:	e1a00004 	mov	r0, r4
  550d58:	e7952003 	ldr	r2, [r5, r3]
  550d5c:	eb0009ec 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d60:	e51f327c 	ldr	r3, [pc, #-636]	; 550aec <_ZN13ScriptManagerC2Ev+0x133c>
  550d64:	e3a010dc 	mov	r1, #220	; 0xdc
  550d68:	e1a00004 	mov	r0, r4
  550d6c:	e7952003 	ldr	r2, [r5, r3]
  550d70:	eb0009e7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d74:	e51f328c 	ldr	r3, [pc, #-652]	; 550af0 <_ZN13ScriptManagerC2Ev+0x1340>
  550d78:	e3a010ca 	mov	r1, #202	; 0xca
  550d7c:	e1a00004 	mov	r0, r4
  550d80:	e7952003 	ldr	r2, [r5, r3]
  550d84:	eb0009e2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d88:	e51f329c 	ldr	r3, [pc, #-668]	; 550af4 <_ZN13ScriptManagerC2Ev+0x1344>
  550d8c:	e3a010cb 	mov	r1, #203	; 0xcb
  550d90:	e1a00004 	mov	r0, r4
  550d94:	e7952003 	ldr	r2, [r5, r3]
  550d98:	eb0009dd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550d9c:	e51f32ac 	ldr	r3, [pc, #-684]	; 550af8 <_ZN13ScriptManagerC2Ev+0x1348>
  550da0:	e3a010cc 	mov	r1, #204	; 0xcc
  550da4:	e1a00004 	mov	r0, r4
  550da8:	e7952003 	ldr	r2, [r5, r3]
  550dac:	eb0009d8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550db0:	e51f32bc 	ldr	r3, [pc, #-700]	; 550afc <_ZN13ScriptManagerC2Ev+0x134c>
  550db4:	e3a010cd 	mov	r1, #205	; 0xcd
  550db8:	e1a00004 	mov	r0, r4
  550dbc:	e7952003 	ldr	r2, [r5, r3]
  550dc0:	eb0009d3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550dc4:	e51f32cc 	ldr	r3, [pc, #-716]	; 550b00 <_ZN13ScriptManagerC2Ev+0x1350>
  550dc8:	e3a010ce 	mov	r1, #206	; 0xce
  550dcc:	e1a00004 	mov	r0, r4
  550dd0:	e7952003 	ldr	r2, [r5, r3]
  550dd4:	eb0009ce 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550dd8:	e51f32dc 	ldr	r3, [pc, #-732]	; 550b04 <_ZN13ScriptManagerC2Ev+0x1354>
  550ddc:	e3a010cf 	mov	r1, #207	; 0xcf
  550de0:	e1a00004 	mov	r0, r4
  550de4:	e7952003 	ldr	r2, [r5, r3]
  550de8:	eb0009c9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550dec:	e51f32ec 	ldr	r3, [pc, #-748]	; 550b08 <_ZN13ScriptManagerC2Ev+0x1358>
  550df0:	e3a010d0 	mov	r1, #208	; 0xd0
  550df4:	e1a00004 	mov	r0, r4
  550df8:	e7952003 	ldr	r2, [r5, r3]
  550dfc:	eb0009c4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e00:	e51f32fc 	ldr	r3, [pc, #-764]	; 550b0c <_ZN13ScriptManagerC2Ev+0x135c>
  550e04:	e3a010d1 	mov	r1, #209	; 0xd1
  550e08:	e1a00004 	mov	r0, r4
  550e0c:	e7952003 	ldr	r2, [r5, r3]
  550e10:	eb0009bf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e14:	e51f330c 	ldr	r3, [pc, #-780]	; 550b10 <_ZN13ScriptManagerC2Ev+0x1360>
  550e18:	e3a010d2 	mov	r1, #210	; 0xd2
  550e1c:	e1a00004 	mov	r0, r4
  550e20:	e7952003 	ldr	r2, [r5, r3]
  550e24:	eb0009ba 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e28:	e51f331c 	ldr	r3, [pc, #-796]	; 550b14 <_ZN13ScriptManagerC2Ev+0x1364>
  550e2c:	e3a010d3 	mov	r1, #211	; 0xd3
  550e30:	e1a00004 	mov	r0, r4
  550e34:	e7952003 	ldr	r2, [r5, r3]
  550e38:	eb0009b5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e3c:	e51f332c 	ldr	r3, [pc, #-812]	; 550b18 <_ZN13ScriptManagerC2Ev+0x1368>
  550e40:	e3a010d4 	mov	r1, #212	; 0xd4
  550e44:	e1a00004 	mov	r0, r4
  550e48:	e7952003 	ldr	r2, [r5, r3]
  550e4c:	eb0009b0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e50:	e51f333c 	ldr	r3, [pc, #-828]	; 550b1c <_ZN13ScriptManagerC2Ev+0x136c>
  550e54:	e3a010d5 	mov	r1, #213	; 0xd5
  550e58:	e1a00004 	mov	r0, r4
  550e5c:	e7952003 	ldr	r2, [r5, r3]
  550e60:	eb0009ab 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e64:	e51f334c 	ldr	r3, [pc, #-844]	; 550b20 <_ZN13ScriptManagerC2Ev+0x1370>
  550e68:	e3a010d6 	mov	r1, #214	; 0xd6
  550e6c:	e1a00004 	mov	r0, r4
  550e70:	e7952003 	ldr	r2, [r5, r3]
  550e74:	eb0009a6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e78:	e51f335c 	ldr	r3, [pc, #-860]	; 550b24 <_ZN13ScriptManagerC2Ev+0x1374>
  550e7c:	e3a010d7 	mov	r1, #215	; 0xd7
  550e80:	e1a00004 	mov	r0, r4
  550e84:	e7952003 	ldr	r2, [r5, r3]
  550e88:	eb0009a1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550e8c:	e51f336c 	ldr	r3, [pc, #-876]	; 550b28 <_ZN13ScriptManagerC2Ev+0x1378>
  550e90:	e3a010d8 	mov	r1, #216	; 0xd8
  550e94:	e1a00004 	mov	r0, r4
  550e98:	e7952003 	ldr	r2, [r5, r3]
  550e9c:	eb00099c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550ea0:	e51f337c 	ldr	r3, [pc, #-892]	; 550b2c <_ZN13ScriptManagerC2Ev+0x137c>
  550ea4:	e3a010d9 	mov	r1, #217	; 0xd9
  550ea8:	e1a00004 	mov	r0, r4
  550eac:	e7952003 	ldr	r2, [r5, r3]
  550eb0:	eb000997 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550eb4:	e51f338c 	ldr	r3, [pc, #-908]	; 550b30 <_ZN13ScriptManagerC2Ev+0x1380>
  550eb8:	e3a010dd 	mov	r1, #221	; 0xdd
  550ebc:	e1a00004 	mov	r0, r4
  550ec0:	e7952003 	ldr	r2, [r5, r3]
  550ec4:	eb000992 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550ec8:	e51f339c 	ldr	r3, [pc, #-924]	; 550b34 <_ZN13ScriptManagerC2Ev+0x1384>
  550ecc:	e3a010de 	mov	r1, #222	; 0xde
  550ed0:	e1a00004 	mov	r0, r4
  550ed4:	e7952003 	ldr	r2, [r5, r3]
  550ed8:	eb00098d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550edc:	e51f33ac 	ldr	r3, [pc, #-940]	; 550b38 <_ZN13ScriptManagerC2Ev+0x1388>
  550ee0:	e3a010e9 	mov	r1, #233	; 0xe9
  550ee4:	e1a00004 	mov	r0, r4
  550ee8:	e7952003 	ldr	r2, [r5, r3]
  550eec:	eb000988 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550ef0:	e51f33bc 	ldr	r3, [pc, #-956]	; 550b3c <_ZN13ScriptManagerC2Ev+0x138c>
  550ef4:	e3a010df 	mov	r1, #223	; 0xdf
  550ef8:	e1a00004 	mov	r0, r4
  550efc:	e7952003 	ldr	r2, [r5, r3]
  550f00:	eb000983 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f04:	e51f33cc 	ldr	r3, [pc, #-972]	; 550b40 <_ZN13ScriptManagerC2Ev+0x1390>
  550f08:	e3a010e0 	mov	r1, #224	; 0xe0
  550f0c:	e1a00004 	mov	r0, r4
  550f10:	e7952003 	ldr	r2, [r5, r3]
  550f14:	eb00097e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f18:	e51f33dc 	ldr	r3, [pc, #-988]	; 550b44 <_ZN13ScriptManagerC2Ev+0x1394>
  550f1c:	e3a010e1 	mov	r1, #225	; 0xe1
  550f20:	e1a00004 	mov	r0, r4
  550f24:	e7952003 	ldr	r2, [r5, r3]
  550f28:	eb000979 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f2c:	e51f33ec 	ldr	r3, [pc, #-1004]	; 550b48 <_ZN13ScriptManagerC2Ev+0x1398>
  550f30:	e3a010e2 	mov	r1, #226	; 0xe2
  550f34:	e1a00004 	mov	r0, r4
  550f38:	e7952003 	ldr	r2, [r5, r3]
  550f3c:	eb000974 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f40:	e51f33fc 	ldr	r3, [pc, #-1020]	; 550b4c <_ZN13ScriptManagerC2Ev+0x139c>
  550f44:	e3a010ea 	mov	r1, #234	; 0xea
  550f48:	e1a00004 	mov	r0, r4
  550f4c:	e7952003 	ldr	r2, [r5, r3]
  550f50:	eb00096f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f54:	e51f340c 	ldr	r3, [pc, #-1036]	; 550b50 <_ZN13ScriptManagerC2Ev+0x13a0>
  550f58:	e3a010e5 	mov	r1, #229	; 0xe5
  550f5c:	e1a00004 	mov	r0, r4
  550f60:	e7952003 	ldr	r2, [r5, r3]
  550f64:	eb00096a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f68:	e51f341c 	ldr	r3, [pc, #-1052]	; 550b54 <_ZN13ScriptManagerC2Ev+0x13a4>
  550f6c:	e3a010e6 	mov	r1, #230	; 0xe6
  550f70:	e1a00004 	mov	r0, r4
  550f74:	e7952003 	ldr	r2, [r5, r3]
  550f78:	eb000965 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f7c:	e51f342c 	ldr	r3, [pc, #-1068]	; 550b58 <_ZN13ScriptManagerC2Ev+0x13a8>
  550f80:	e3a010e7 	mov	r1, #231	; 0xe7
  550f84:	e1a00004 	mov	r0, r4
  550f88:	e7952003 	ldr	r2, [r5, r3]
  550f8c:	eb000960 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550f90:	e51f343c 	ldr	r3, [pc, #-1084]	; 550b5c <_ZN13ScriptManagerC2Ev+0x13ac>
  550f94:	e3a010e8 	mov	r1, #232	; 0xe8
  550f98:	e1a00004 	mov	r0, r4
  550f9c:	e7952003 	ldr	r2, [r5, r3]
  550fa0:	eb00095b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550fa4:	e51f344c 	ldr	r3, [pc, #-1100]	; 550b60 <_ZN13ScriptManagerC2Ev+0x13b0>
  550fa8:	e3a010eb 	mov	r1, #235	; 0xeb
  550fac:	e1a00004 	mov	r0, r4
  550fb0:	e7952003 	ldr	r2, [r5, r3]
  550fb4:	eb000956 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550fb8:	e51f345c 	ldr	r3, [pc, #-1116]	; 550b64 <_ZN13ScriptManagerC2Ev+0x13b4>
  550fbc:	e3a010ec 	mov	r1, #236	; 0xec
  550fc0:	e1a00004 	mov	r0, r4
  550fc4:	e7952003 	ldr	r2, [r5, r3]
  550fc8:	eb000951 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550fcc:	e51f346c 	ldr	r3, [pc, #-1132]	; 550b68 <_ZN13ScriptManagerC2Ev+0x13b8>
  550fd0:	e3a010ee 	mov	r1, #238	; 0xee
  550fd4:	e1a00004 	mov	r0, r4
  550fd8:	e7952003 	ldr	r2, [r5, r3]
  550fdc:	eb00094c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550fe0:	e51f347c 	ldr	r3, [pc, #-1148]	; 550b6c <_ZN13ScriptManagerC2Ev+0x13bc>
  550fe4:	e3a010ef 	mov	r1, #239	; 0xef
  550fe8:	e1a00004 	mov	r0, r4
  550fec:	e7952003 	ldr	r2, [r5, r3]
  550ff0:	eb000947 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  550ff4:	e51f348c 	ldr	r3, [pc, #-1164]	; 550b70 <_ZN13ScriptManagerC2Ev+0x13c0>
  550ff8:	e3a010f0 	mov	r1, #240	; 0xf0
  550ffc:	e1a00004 	mov	r0, r4
  551000:	e7952003 	ldr	r2, [r5, r3]
  551004:	eb000942 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551008:	e51f349c 	ldr	r3, [pc, #-1180]	; 550b74 <_ZN13ScriptManagerC2Ev+0x13c4>
  55100c:	e3a010ed 	mov	r1, #237	; 0xed
  551010:	e1a00004 	mov	r0, r4
  551014:	e7952003 	ldr	r2, [r5, r3]
  551018:	eb00093d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55101c:	e51f34ac 	ldr	r3, [pc, #-1196]	; 550b78 <_ZN13ScriptManagerC2Ev+0x13c8>
  551020:	e3a010e3 	mov	r1, #227	; 0xe3
  551024:	e1a00004 	mov	r0, r4
  551028:	e7952003 	ldr	r2, [r5, r3]
  55102c:	eb000938 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551030:	e51f34bc 	ldr	r3, [pc, #-1212]	; 550b7c <_ZN13ScriptManagerC2Ev+0x13cc>
  551034:	e3a010e4 	mov	r1, #228	; 0xe4
  551038:	e1a00004 	mov	r0, r4
  55103c:	e7952003 	ldr	r2, [r5, r3]
  551040:	eb000933 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551044:	e51f34cc 	ldr	r3, [pc, #-1228]	; 550b80 <_ZN13ScriptManagerC2Ev+0x13d0>
  551048:	e3a010f1 	mov	r1, #241	; 0xf1
  55104c:	e1a00004 	mov	r0, r4
  551050:	e7952003 	ldr	r2, [r5, r3]
  551054:	eb00092e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551058:	e51f34dc 	ldr	r3, [pc, #-1244]	; 550b84 <_ZN13ScriptManagerC2Ev+0x13d4>
  55105c:	e3a010f2 	mov	r1, #242	; 0xf2
  551060:	e1a00004 	mov	r0, r4
  551064:	e7952003 	ldr	r2, [r5, r3]
  551068:	eb000929 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55106c:	e51f34ec 	ldr	r3, [pc, #-1260]	; 550b88 <_ZN13ScriptManagerC2Ev+0x13d8>
  551070:	e3a010f6 	mov	r1, #246	; 0xf6
  551074:	e1a00004 	mov	r0, r4
  551078:	e7952003 	ldr	r2, [r5, r3]
  55107c:	eb000924 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551080:	e51f34fc 	ldr	r3, [pc, #-1276]	; 550b8c <_ZN13ScriptManagerC2Ev+0x13dc>
  551084:	e3a010f7 	mov	r1, #247	; 0xf7
  551088:	e1a00004 	mov	r0, r4
  55108c:	e7952003 	ldr	r2, [r5, r3]
  551090:	eb00091f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551094:	e51f350c 	ldr	r3, [pc, #-1292]	; 550b90 <_ZN13ScriptManagerC2Ev+0x13e0>
  551098:	e3a010f8 	mov	r1, #248	; 0xf8
  55109c:	e1a00004 	mov	r0, r4
  5510a0:	e7952003 	ldr	r2, [r5, r3]
  5510a4:	eb00091a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5510a8:	e51f351c 	ldr	r3, [pc, #-1308]	; 550b94 <_ZN13ScriptManagerC2Ev+0x13e4>
  5510ac:	e3a010f9 	mov	r1, #249	; 0xf9
  5510b0:	e1a00004 	mov	r0, r4
  5510b4:	e7952003 	ldr	r2, [r5, r3]
  5510b8:	eb000915 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5510bc:	e51f352c 	ldr	r3, [pc, #-1324]	; 550b98 <_ZN13ScriptManagerC2Ev+0x13e8>
  5510c0:	e3a010fc 	mov	r1, #252	; 0xfc
  5510c4:	e1a00004 	mov	r0, r4
  5510c8:	e7952003 	ldr	r2, [r5, r3]
  5510cc:	eb000910 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5510d0:	e51f353c 	ldr	r3, [pc, #-1340]	; 550b9c <_ZN13ScriptManagerC2Ev+0x13ec>
  5510d4:	e3a010fd 	mov	r1, #253	; 0xfd
  5510d8:	e1a00004 	mov	r0, r4
  5510dc:	e7952003 	ldr	r2, [r5, r3]
  5510e0:	eb00090b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5510e4:	e51f354c 	ldr	r3, [pc, #-1356]	; 550ba0 <_ZN13ScriptManagerC2Ev+0x13f0>
  5510e8:	e3a010fe 	mov	r1, #254	; 0xfe
  5510ec:	e1a00004 	mov	r0, r4
  5510f0:	e7952003 	ldr	r2, [r5, r3]
  5510f4:	eb000906 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5510f8:	e51f355c 	ldr	r3, [pc, #-1372]	; 550ba4 <_ZN13ScriptManagerC2Ev+0x13f4>
  5510fc:	e3a010ff 	mov	r1, #255	; 0xff
  551100:	e1a00004 	mov	r0, r4
  551104:	e7952003 	ldr	r2, [r5, r3]
  551108:	eb000901 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55110c:	e51f356c 	ldr	r3, [pc, #-1388]	; 550ba8 <_ZN13ScriptManagerC2Ev+0x13f8>
  551110:	e3a01c01 	mov	r1, #256	; 0x100
  551114:	e1a00004 	mov	r0, r4
  551118:	e7952003 	ldr	r2, [r5, r3]
  55111c:	eb0008fc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551120:	e51f357c 	ldr	r3, [pc, #-1404]	; 550bac <_ZN13ScriptManagerC2Ev+0x13fc>
  551124:	e3001101 	movw	r1, #257	; 0x101
  551128:	e1a00004 	mov	r0, r4
  55112c:	e7952003 	ldr	r2, [r5, r3]
  551130:	eb0008f7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551134:	e51f358c 	ldr	r3, [pc, #-1420]	; 550bb0 <_ZN13ScriptManagerC2Ev+0x1400>
  551138:	e3001102 	movw	r1, #258	; 0x102
  55113c:	e1a00004 	mov	r0, r4
  551140:	e7952003 	ldr	r2, [r5, r3]
  551144:	eb0008f2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551148:	e51f359c 	ldr	r3, [pc, #-1436]	; 550bb4 <_ZN13ScriptManagerC2Ev+0x1404>
  55114c:	e3001103 	movw	r1, #259	; 0x103
  551150:	e1a00004 	mov	r0, r4
  551154:	e7952003 	ldr	r2, [r5, r3]
  551158:	eb0008ed 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55115c:	e51f35ac 	ldr	r3, [pc, #-1452]	; 550bb8 <_ZN13ScriptManagerC2Ev+0x1408>
  551160:	e3a01f41 	mov	r1, #260	; 0x104
  551164:	e1a00004 	mov	r0, r4
  551168:	e7952003 	ldr	r2, [r5, r3]
  55116c:	eb0008e8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551170:	e51f35bc 	ldr	r3, [pc, #-1468]	; 550bbc <_ZN13ScriptManagerC2Ev+0x140c>
  551174:	e3001105 	movw	r1, #261	; 0x105
  551178:	e1a00004 	mov	r0, r4
  55117c:	e7952003 	ldr	r2, [r5, r3]
  551180:	eb0008e3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551184:	e51f35cc 	ldr	r3, [pc, #-1484]	; 550bc0 <_ZN13ScriptManagerC2Ev+0x1410>
  551188:	e3001106 	movw	r1, #262	; 0x106
  55118c:	e1a00004 	mov	r0, r4
  551190:	e7952003 	ldr	r2, [r5, r3]
  551194:	eb0008de 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551198:	e51f35dc 	ldr	r3, [pc, #-1500]	; 550bc4 <_ZN13ScriptManagerC2Ev+0x1414>
  55119c:	e3001107 	movw	r1, #263	; 0x107
  5511a0:	e1a00004 	mov	r0, r4
  5511a4:	e7952003 	ldr	r2, [r5, r3]
  5511a8:	eb0008d9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5511ac:	e51f35ec 	ldr	r3, [pc, #-1516]	; 550bc8 <_ZN13ScriptManagerC2Ev+0x1418>
  5511b0:	e3a01f42 	mov	r1, #264	; 0x108
  5511b4:	e1a00004 	mov	r0, r4
  5511b8:	e7952003 	ldr	r2, [r5, r3]
  5511bc:	eb0008d4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5511c0:	e51f35fc 	ldr	r3, [pc, #-1532]	; 550bcc <_ZN13ScriptManagerC2Ev+0x141c>
  5511c4:	e1a00004 	mov	r0, r4
  5511c8:	e3001109 	movw	r1, #265	; 0x109
  5511cc:	e7952003 	ldr	r2, [r5, r3]
  5511d0:	eb0008cf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5511d4:	e1a00004 	mov	r0, r4
  5511d8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5511dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
