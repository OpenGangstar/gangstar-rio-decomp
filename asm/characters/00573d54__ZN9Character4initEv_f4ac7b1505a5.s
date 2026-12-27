/* _ZN9Character4initEv
 * Character::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4063
 * Address: 0x00573d54  Size: 0x454
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4063
 * Status: analysis listing
 */

00573d54 <_ZN9Character4initEv>:
  573d54:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  573d58:	e1a04000 	mov	r4, r0
  573d5c:	e3a05000 	mov	r5, #0	; 0x0
  573d60:	e24dd018 	sub	sp, sp, #24	; 0x18
  573d64:	e5c05af4 	strb	r5, [r0, #2804]
  573d68:	e3e06000 	mvn	r6, #0	; 0x0
  573d6c:	e5c05af5 	strb	r5, [r0, #2805]
  573d70:	e3a08000 	mov	r8, #0	; 0x0
  573d74:	e5805af8 	str	r5, [r0, #2808]
  573d78:	e3a09000 	mov	r9, #0	; 0x0
  573d7c:	ebffd778 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  573d80:	e1a00004 	mov	r0, r4
  573d84:	e5c45a54 	strb	r5, [r4, #2644]
  573d88:	ebffca51 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  573d8c:	e1a01005 	mov	r1, r5
  573d90:	e1a00004 	mov	r0, r4
  573d94:	eb000e8b 	bl	5777c8 <_ZN9Character19removeMainAnimationEi>
  573d98:	e3a01001 	mov	r1, #1	; 0x1
  573d9c:	e1a00004 	mov	r0, r4
  573da0:	eb0006de 	bl	575920 <_ZN9Character16stopAllParticlesEb>
  573da4:	e1a00004 	mov	r0, r4
  573da8:	eb007985 	bl	5923c4 <_ZN9Character16resetCombatTokenEv>
  573dac:	e5943898 	ldr	r3, [r4, #2200]
  573db0:	e300c8b8 	movw	ip, #2232	; 0x8b8
  573db4:	e5941008 	ldr	r1, [r4, #8]
  573db8:	e1a02005 	mov	r2, r5
  573dbc:	e5845ad0 	str	r5, [r4, #2768]
  573dc0:	e584389c 	str	r3, [r4, #2204]
  573dc4:	e3c11010 	bic	r1, r1, #16	; 0x10
  573dc8:	e5c45625 	strb	r5, [r4, #1573]
  573dcc:	e1a00004 	mov	r0, r4
  573dd0:	e5841008 	str	r1, [r4, #8]
  573dd4:	e1a01005 	mov	r1, r5
  573dd8:	e5845628 	str	r5, [r4, #1576]
  573ddc:	e18480fc 	strd	r8, [r4, ip]
  573de0:	e5843894 	str	r3, [r4, #2196]
  573de4:	e584562c 	str	r5, [r4, #1580]
  573de8:	e58466fc 	str	r6, [r4, #1788]
  573dec:	e5845908 	str	r5, [r4, #2312]
  573df0:	e58458b0 	str	r5, [r4, #2224]
  573df4:	e5c458dc 	strb	r5, [r4, #2268]
  573df8:	e5c458dd 	strb	r5, [r4, #2269]
  573dfc:	eb001ed9 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  573e00:	e3a03001 	mov	r3, #1	; 0x1
  573e04:	e1a00004 	mov	r0, r4
  573e08:	e5c4366c 	strb	r3, [r4, #1644]
  573e0c:	e5c4577d 	strb	r5, [r4, #1917]
  573e10:	e5c4561e 	strb	r5, [r4, #1566]
  573e14:	e5c4561c 	strb	r5, [r4, #1564]
  573e18:	e58459c0 	str	r5, [r4, #2496]
  573e1c:	e58459c4 	str	r5, [r4, #2500]
  573e20:	e58459cc 	str	r5, [r4, #2508]
  573e24:	eb00163f 	bl	579728 <_ZN9Character10resetBurstEv>
  573e28:	e1a00004 	mov	r0, r4
  573e2c:	e58465fc 	str	r6, [r4, #1532]
  573e30:	e5c459b5 	strb	r5, [r4, #2485]
  573e34:	e5c459b6 	strb	r5, [r4, #2486]
  573e38:	e5c458de 	strb	r5, [r4, #2270]
  573e3c:	e5c458df 	strb	r5, [r4, #2271]
  573e40:	e5c455ec 	strb	r5, [r4, #1516]
  573e44:	e5c4566b 	strb	r5, [r4, #1643]
  573e48:	e58455f0 	str	r5, [r4, #1520]
  573e4c:	e58465f4 	str	r6, [r4, #1524]
  573e50:	e58465f8 	str	r6, [r4, #1528]
  573e54:	eb007dff 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  573e58:	e3a03002 	mov	r3, #2	; 0x2
  573e5c:	e1a00004 	mov	r0, r4
  573e60:	e1a01005 	mov	r1, r5
  573e64:	e58436d0 	str	r3, [r4, #1744]
  573e68:	eb0006f8 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  573e6c:	e30e3c78 	movw	r3, #60536	; 0xec78
  573e70:	eddf7ac7 	flds	s15, [pc, #796]
  573e74:	e34f3fff 	movt	r3, #65535	; 0xffff
  573e78:	ee170a90 	fmrs	r0, s15
  573e7c:	e58436e0 	str	r3, [r4, #1760]
  573e80:	e58406bc 	str	r0, [r4, #1724]
  573e84:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  573e88:	e5940848 	ldr	r0, [r4, #2120]
  573e8c:	e58436e4 	str	r3, [r4, #1764]
  573e90:	e594184c 	ldr	r1, [r4, #2124]
  573e94:	e5845778 	str	r5, [r4, #1912]
  573e98:	e5c456dc 	strb	r5, [r4, #1756]
  573e9c:	e5c456dd 	strb	r5, [r4, #1757]
  573ea0:	e5c456de 	strb	r5, [r4, #1758]
  573ea4:	e5c456a8 	strb	r5, [r4, #1704]
  573ea8:	e5c456df 	strb	r5, [r4, #1759]
  573eac:	e5c456e8 	strb	r5, [r4, #1768]
  573eb0:	e5c456e9 	strb	r5, [r4, #1769]
  573eb4:	e5845670 	str	r5, [r4, #1648]
  573eb8:	ebfb69f7 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  573ebc:	e5940848 	ldr	r0, [r4, #2120]
  573ec0:	ebfb69fd 	bl	44e6bc <_ZN12AIController5resetEv>
  573ec4:	e5d43554 	ldrb	r3, [r4, #1364]
  573ec8:	e5c4561f 	strb	r5, [r4, #1567]
  573ecc:	e1530005 	cmp	r3, r5
  573ed0:	e5845a58 	str	r5, [r4, #2648]
  573ed4:	0a000007 	beq	573ef8 <_ZN9Character4initEv+0x1a4>
  573ed8:	e59435ac 	ldr	r3, [r4, #1452]
  573edc:	e1530005 	cmp	r3, r5
  573ee0:	0a000004 	beq	573ef8 <_ZN9Character4initEv+0x1a4>
  573ee4:	e5d3203a 	ldrb	r2, [r3, #58]
  573ee8:	e1520005 	cmp	r2, r5
  573eec:	05933020 	ldreq	r3, [r3, #32]
  573ef0:	059330a4 	ldreq	r3, [r3, #164]
  573ef4:	0583200c 	streq	r2, [r3, #12]
  573ef8:	eef77a00 	fconsts	s15, #112
  573efc:	e3a03000 	mov	r3, #0	; 0x0
  573f00:	e3e02000 	mvn	r2, #0	; 0x0
  573f04:	e3a06001 	mov	r6, #1	; 0x1
  573f08:	e3a0107d 	mov	r1, #125	; 0x7d
  573f0c:	e5c43554 	strb	r3, [r4, #1364]
  573f10:	e5c43558 	strb	r3, [r4, #1368]
  573f14:	e3a00004 	mov	r0, #4	; 0x4
  573f18:	e5c43559 	strb	r3, [r4, #1369]
  573f1c:	ed9f7a9c 	flds	s14, [pc, #624]
  573f20:	e5842560 	str	r2, [r4, #1376]
  573f24:	ee17ca10 	fmrs	ip, s14
  573f28:	e584055c 	str	r0, [r4, #1372]
  573f2c:	e1a00004 	mov	r0, r4
  573f30:	e584c564 	str	ip, [r4, #1380]
  573f34:	e58435ac 	str	r3, [r4, #1452]
  573f38:	e5c435b0 	strb	r3, [r4, #1456]
  573f3c:	ee17ca90 	fmrs	ip, s15
  573f40:	e5c43901 	strb	r3, [r4, #2305]
  573f44:	e584c4b8 	str	ip, [r4, #1208]
  573f48:	e5c43902 	strb	r3, [r4, #2306]
  573f4c:	e5c43903 	strb	r3, [r4, #2307]
  573f50:	e5843890 	str	r3, [r4, #2192]
  573f54:	e5842484 	str	r2, [r4, #1156]
  573f58:	e5842488 	str	r2, [r4, #1160]
  573f5c:	e5c4347c 	strb	r3, [r4, #1148]
  573f60:	e584c490 	str	ip, [r4, #1168]
  573f64:	e5c4347d 	strb	r3, [r4, #1149]
  573f68:	e5c4347e 	strb	r3, [r4, #1150]
  573f6c:	e5843480 	str	r3, [r4, #1152]
  573f70:	e584148c 	str	r1, [r4, #1164]
  573f74:	e5842494 	str	r2, [r4, #1172]
  573f78:	e5843498 	str	r3, [r4, #1176]
  573f7c:	e584349c 	str	r3, [r4, #1180]
  573f80:	e5c434a0 	strb	r3, [r4, #1184]
  573f84:	e58424ac 	str	r2, [r4, #1196]
  573f88:	e58424b0 	str	r2, [r4, #1200]
  573f8c:	e5c434a4 	strb	r3, [r4, #1188]
  573f90:	e5c434a5 	strb	r3, [r4, #1189]
  573f94:	e5c434a6 	strb	r3, [r4, #1190]
  573f98:	e5c46557 	strb	r6, [r4, #1367]
  573f9c:	e5c46621 	strb	r6, [r4, #1569]
  573fa0:	e5c46622 	strb	r6, [r4, #1570]
  573fa4:	e58434a8 	str	r3, [r4, #1192]
  573fa8:	e58414b4 	str	r1, [r4, #1204]
  573fac:	e58424bc 	str	r2, [r4, #1212]
  573fb0:	e5c434c8 	strb	r3, [r4, #1224]
  573fb4:	e58434c0 	str	r3, [r4, #1216]
  573fb8:	e58434c4 	str	r3, [r4, #1220]
  573fbc:	eb019a7e 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  573fc0:	e3500000 	cmp	r0, #0	; 0x0
  573fc4:	0a00005d 	beq	574140 <_ZN9Character4initEv+0x3ec>
  573fc8:	e3a01000 	mov	r1, #0	; 0x0
  573fcc:	e5943000 	ldr	r3, [r4]
  573fd0:	e1a00004 	mov	r0, r4
  573fd4:	e1a0e00f 	mov	lr, pc
  573fd8:	e593f204 	ldr	pc, [r3, #516]
  573fdc:	e1a00004 	mov	r0, r4
  573fe0:	e3a01000 	mov	r1, #0	; 0x0
  573fe4:	eb00326c 	bl	58099c <_ZN9Character11setClimbingEb>
  573fe8:	e5940430 	ldr	r0, [r4, #1072]
  573fec:	e3500000 	cmp	r0, #0	; 0x0
  573ff0:	0a000007 	beq	574014 <_ZN9Character4initEv+0x2c0>
  573ff4:	e5903000 	ldr	r3, [r0]
  573ff8:	eddf7a65 	flds	s15, [pc, #404]
  573ffc:	e28d100c 	add	r1, sp, #12	; 0xc
  574000:	e59330a8 	ldr	r3, [r3, #168]
  574004:	edcd7a05 	fsts	s15, [sp, #20]
  574008:	edcd7a03 	fsts	s15, [sp, #12]
  57400c:	edcd7a04 	fsts	s15, [sp, #16]
  574010:	e12fff33 	blx	r3
  574014:	e59fc180 	ldr	ip, [pc, #384]	; 57419c <_ZN9Character4initEv+0x448>
  574018:	e3a0104f 	mov	r1, #79	; 0x4f
  57401c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  574020:	e3a0307d 	mov	r3, #125	; 0x7d
  574024:	e1a00004 	mov	r0, r4
  574028:	e3a05000 	mov	r5, #0	; 0x0
  57402c:	e79f600c 	ldr	r6, [pc, ip]
  574030:	e58d5004 	str	r5, [sp, #4]
  574034:	e58d6000 	str	r6, [sp]
  574038:	eb000c90 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57403c:	e3a01059 	mov	r1, #89	; 0x59
  574040:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  574044:	e3a0307d 	mov	r3, #125	; 0x7d
  574048:	e1a00004 	mov	r0, r4
  57404c:	e58d6000 	str	r6, [sp]
  574050:	e58d5004 	str	r5, [sp, #4]
  574054:	eb000c89 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  574058:	e2840d25 	add	r0, r4, #2368	; 0x940
  57405c:	e3a03001 	mov	r3, #1	; 0x1
  574060:	e280000c 	add	r0, r0, #12	; 0xc
  574064:	e2841e95 	add	r1, r4, #2384	; 0x950
  574068:	edd06a00 	flds	s13, [r0]
  57406c:	ed917a00 	flds	s14, [r1]
  574070:	eddf7a47 	flds	s15, [pc, #284]
  574074:	e5c438f5 	strb	r3, [r4, #2293]
  574078:	ee17ca90 	fmrs	ip, s15
  57407c:	e5c43520 	strb	r3, [r4, #1312]
  574080:	e584c6bc 	str	ip, [r4, #1724]
  574084:	e3e02000 	mvn	r2, #0	; 0x0
  574088:	e5c43521 	strb	r3, [r4, #1313]
  57408c:	ee161a90 	fmrs	r1, s13
  574090:	e584c660 	str	ip, [r4, #1632]
  574094:	ed9f6a3f 	flds	s12, [pc, #252]
  574098:	e584c664 	str	ip, [r4, #1636]
  57409c:	ee160a10 	fmrs	r0, s12
  5740a0:	e584c640 	str	ip, [r4, #1600]
  5740a4:	e584c648 	str	ip, [r4, #1608]
  5740a8:	e584c644 	str	ip, [r4, #1604]
  5740ac:	e584c64c 	str	ip, [r4, #1612]
  5740b0:	e284ce95 	add	ip, r4, #2384	; 0x950
  5740b4:	e5843650 	str	r3, [r4, #1616]
  5740b8:	e28cc008 	add	ip, ip, #8	; 0x8
  5740bc:	e5c43654 	strb	r3, [r4, #1620]
  5740c0:	e5c438f4 	strb	r3, [r4, #2292]
  5740c4:	e5c438f6 	strb	r3, [r4, #2294]
  5740c8:	e5c438f7 	strb	r3, [r4, #2295]
  5740cc:	e5c438f8 	strb	r3, [r4, #2296]
  5740d0:	e5c4366b 	strb	r3, [r4, #1643]
  5740d4:	e2843e95 	add	r3, r4, #2384	; 0x950
  5740d8:	e5840658 	str	r0, [r4, #1624]
  5740dc:	e2833004 	add	r3, r3, #4	; 0x4
  5740e0:	e5842704 	str	r2, [r4, #1796]
  5740e4:	e5841934 	str	r1, [r4, #2356]
  5740e8:	e5842aa0 	str	r2, [r4, #2720]
  5740ec:	e5842aa4 	str	r2, [r4, #2724]
  5740f0:	e5842600 	str	r2, [r4, #1536]
  5740f4:	e5c4577c 	strb	r5, [r4, #1916]
  5740f8:	e5c4565c 	strb	r5, [r4, #1628]
  5740fc:	e5845778 	str	r5, [r4, #1912]
  574100:	e5c4566a 	strb	r5, [r4, #1642]
  574104:	e5845638 	str	r5, [r4, #1592]
  574108:	e5c45623 	strb	r5, [r4, #1571]
  57410c:	e5c45a07 	strb	r5, [r4, #2567]
  574110:	e5c45a08 	strb	r5, [r4, #2568]
  574114:	e5842708 	str	r2, [r4, #1800]
  574118:	ee172a10 	fmrs	r2, s14
  57411c:	e5842938 	str	r2, [r4, #2360]
  574120:	ed937a00 	flds	s14, [r3]
  574124:	eddc7a00 	flds	s15, [ip]
  574128:	ee170a10 	fmrs	r0, s14
  57412c:	ee171a90 	fmrs	r1, s15
  574130:	e584093c 	str	r0, [r4, #2364]
  574134:	e5841940 	str	r1, [r4, #2368]
  574138:	e28dd018 	add	sp, sp, #24	; 0x18
  57413c:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  574140:	e59f3058 	ldr	r3, [pc, #88]	; 5741a0 <_ZN9Character4initEv+0x44c>
  574144:	e79f5003 	ldr	r5, [pc, r3]
  574148:	e5950000 	ldr	r0, [r5]
  57414c:	e3500000 	cmp	r0, #0	; 0x0
  574150:	0a000002 	beq	574160 <_ZN9Character4initEv+0x40c>
  574154:	e1a01004 	mov	r1, r4
  574158:	eb01c6b6 	bl	5e5c38 <_ZNK16AnimationManager19resetCombatAnimListER9Character>
  57415c:	eaffff99 	b	573fc8 <_ZN9Character4initEv+0x274>
  574160:	e59f103c 	ldr	r1, [pc, #60]	; 5741a4 <_ZN9Character4initEv+0x450>
  574164:	e1a03006 	mov	r3, r6
  574168:	e3a020c0 	mov	r2, #192	; 0xc0
  57416c:	e3a0004c 	mov	r0, #76	; 0x4c
  574170:	e08f1001 	add	r1, pc, r1
  574174:	ebf8604c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  574178:	e1a06000 	mov	r6, r0
  57417c:	eb01c5cd 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  574180:	e1a00006 	mov	r0, r6
  574184:	e5856000 	str	r6, [r5]
  574188:	eb01c61b 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57418c:	e5950000 	ldr	r0, [r5]
  574190:	eaffffef 	b	574154 <_ZN9Character4initEv+0x400>
  574194:	00000000 	.word	0x00000000
  574198:	459c4000 	.word	0x459c4000
  57419c:	009137b8 	.word	0x009137b8
  5741a0:	00915998 	.word	0x00915998
  5741a4:	007c2888 	.word	0x007c2888
