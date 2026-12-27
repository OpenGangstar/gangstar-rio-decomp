/* _ZN7VehicleC2Eb
 * Vehicle::Vehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14906
 * Address: 0x00619dcc  Size: 0x680
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 14906
 * Status: analysis listing
 */

00619dcc <_ZN7VehicleC2Eb>:
  619dcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  619dd0:	ed2d8b02 	vstmdb	sp!, {d8}
  619dd4:	e59f83f0 	ldr	r8, [pc, #1008]	; 61a1cc <_ZN7VehicleC2Eb+0x400>
  619dd8:	ed9f8af8 	flds	s16, [pc, #992]
  619ddc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  619de0:	e1a04000 	mov	r4, r0
  619de4:	ebf6c280 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  619de8:	e59f33e0 	ldr	r3, [pc, #992]	; 61a1d0 <_ZN7VehicleC2Eb+0x404>
  619dec:	e08f8008 	add	r8, pc, r8
  619df0:	e3a05000 	mov	r5, #0	; 0x0
  619df4:	ed848a22 	fsts	s16, [r4, #136]
  619df8:	e584506c 	str	r5, [r4, #108]
  619dfc:	e7983003 	ldr	r3, [r8, r3]
  619e00:	ed848a23 	fsts	s16, [r4, #140]
  619e04:	e5845070 	str	r5, [r4, #112]
  619e08:	ed848a24 	fsts	s16, [r4, #144]
  619e0c:	e2832e1e 	add	r2, r3, #480	; 0x1e0
  619e10:	e5845074 	str	r5, [r4, #116]
  619e14:	e5842004 	str	r2, [r4, #4]
  619e18:	e2833008 	add	r3, r3, #8	; 0x8
  619e1c:	e5845078 	str	r5, [r4, #120]
  619e20:	ed848a25 	fsts	s16, [r4, #148]
  619e24:	e5843000 	str	r3, [r4]
  619e28:	ed848a26 	fsts	s16, [r4, #152]
  619e2c:	e584507c 	str	r5, [r4, #124]
  619e30:	e28400a0 	add	r0, r4, #160	; 0xa0
  619e34:	e5845080 	str	r5, [r4, #128]
  619e38:	e3e06000 	mvn	r6, #0	; 0x0
  619e3c:	e584509c 	str	r5, [r4, #156]
  619e40:	e3a07001 	mov	r7, #1	; 0x1
  619e44:	ebf725cb 	bl	3e3578 <_ZN13CollisionMeshC1Ev>
  619e48:	eeff7a00 	fconsts	s15, #240
  619e4c:	e59fa380 	ldr	sl, [pc, #896]	; 61a1d4 <_ZN7VehicleC2Eb+0x408>
  619e50:	ed848a3d 	fsts	s16, [r4, #244]
  619e54:	e58450dc 	str	r5, [r4, #220]
  619e58:	ed848a40 	fsts	s16, [r4, #256]
  619e5c:	e58450e0 	str	r5, [r4, #224]
  619e60:	ed848a45 	fsts	s16, [r4, #276]
  619e64:	e58460e4 	str	r6, [r4, #228]
  619e68:	ed848a46 	fsts	s16, [r4, #280]
  619e6c:	e5c450e8 	strb	r5, [r4, #232]
  619e70:	ed848a47 	fsts	s16, [r4, #284]
  619e74:	e5c450fc 	strb	r5, [r4, #252]
  619e78:	ed848a4e 	fsts	s16, [r4, #312]
  619e7c:	e5c45104 	strb	r5, [r4, #260]
  619e80:	ed848a4f 	fsts	s16, [r4, #316]
  619e84:	e5845108 	str	r5, [r4, #264]
  619e88:	ed848a50 	fsts	s16, [r4, #320]
  619e8c:	e584510c 	str	r5, [r4, #268]
  619e90:	ed848a51 	fsts	s16, [r4, #324]
  619e94:	e5c45110 	strb	r5, [r4, #272]
  619e98:	ed848a52 	fsts	s16, [r4, #328]
  619e9c:	e5845120 	str	r5, [r4, #288]
  619ea0:	ed848a53 	fsts	s16, [r4, #332]
  619ea4:	e5845124 	str	r5, [r4, #292]
  619ea8:	ed848a5b 	fsts	s16, [r4, #364]
  619eac:	e5845128 	str	r5, [r4, #296]
  619eb0:	ed848a5c 	fsts	s16, [r4, #368]
  619eb4:	e584512c 	str	r5, [r4, #300]
  619eb8:	ed848a5d 	fsts	s16, [r4, #372]
  619ebc:	e5845130 	str	r5, [r4, #304]
  619ec0:	ed848a5e 	fsts	s16, [r4, #376]
  619ec4:	e5845150 	str	r5, [r4, #336]
  619ec8:	ed848a5f 	fsts	s16, [r4, #380]
  619ecc:	e5845154 	str	r5, [r4, #340]
  619ed0:	e3a01f72 	mov	r1, #456	; 0x1c8
  619ed4:	e5845158 	str	r5, [r4, #344]
  619ed8:	ed848a60 	fsts	s16, [r4, #384]
  619edc:	e798a00a 	ldr	sl, [r8, sl]
  619ee0:	edc47a6e 	fsts	s15, [r4, #440]
  619ee4:	e5845184 	str	r5, [r4, #388]
  619ee8:	ed848a62 	fsts	s16, [r4, #392]
  619eec:	e28aa008 	add	sl, sl, #8	; 0x8
  619ef0:	ed848a63 	fsts	s16, [r4, #396]
  619ef4:	ed848a64 	fsts	s16, [r4, #400]
  619ef8:	ed848a65 	fsts	s16, [r4, #404]
  619efc:	ed848a66 	fsts	s16, [r4, #408]
  619f00:	ed848a67 	fsts	s16, [r4, #412]
  619f04:	e58451a4 	str	r5, [r4, #420]
  619f08:	e3e02000 	mvn	r2, #0	; 0x0
  619f0c:	e5c451a8 	strb	r5, [r4, #424]
  619f10:	e3e03000 	mvn	r3, #0	; 0x0
  619f14:	e2840f7d 	add	r0, r4, #500	; 0x1f4
  619f18:	e18420f1 	strd	r2, [r4, r1]
  619f1c:	e284105c 	add	r1, r4, #92	; 0x5c
  619f20:	e5c451a9 	strb	r5, [r4, #425]
  619f24:	e58d100c 	str	r1, [sp, #12]
  619f28:	e3a09e41 	mov	r9, #1040	; 0x410
  619f2c:	e5c451aa 	strb	r5, [r4, #426]
  619f30:	e3a0bffa 	mov	fp, #1000	; 0x3e8
  619f34:	e5c471ab 	strb	r7, [r4, #427]
  619f38:	e58461bc 	str	r6, [r4, #444]
  619f3c:	e58451d0 	str	r5, [r4, #464]
  619f40:	e58451d4 	str	r5, [r4, #468]
  619f44:	e58451d8 	str	r5, [r4, #472]
  619f48:	e58451dc 	str	r5, [r4, #476]
  619f4c:	e58451e0 	str	r5, [r4, #480]
  619f50:	e584a1c0 	str	sl, [r4, #448]
  619f54:	e5c451e8 	strb	r5, [r4, #488]
  619f58:	e58451ec 	str	r5, [r4, #492]
  619f5c:	e5c451f0 	strb	r5, [r4, #496]
  619f60:	e58d2008 	str	r2, [sp, #8]
  619f64:	e58d3004 	str	r3, [sp, #4]
  619f68:	ebfffe1f 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  619f6c:	e2840f89 	add	r0, r4, #548	; 0x224
  619f70:	ebfffe1d 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  619f74:	e2840f95 	add	r0, r4, #596	; 0x254
  619f78:	ebfffe1b 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  619f7c:	eef77a00 	fconsts	s15, #112
  619f80:	ed9f7a8f 	flds	s14, [pc, #572]
  619f84:	ed847ab3 	fsts	s14, [r4, #716]
  619f88:	e59fc248 	ldr	ip, [pc, #584]	; 61a1d8 <_ZN7VehicleC2Eb+0x40c>
  619f8c:	ed848aa4 	fsts	s16, [r4, #656]
  619f90:	e5845284 	str	r5, [r4, #644]
  619f94:	ed848aa6 	fsts	s16, [r4, #664]
  619f98:	e5845288 	str	r5, [r4, #648]
  619f9c:	ed848aa7 	fsts	s16, [r4, #668]
  619fa0:	e584528c 	str	r5, [r4, #652]
  619fa4:	ed848aa8 	fsts	s16, [r4, #672]
  619fa8:	ed848aa9 	fsts	s16, [r4, #676]
  619fac:	ed848aaa 	fsts	s16, [r4, #680]
  619fb0:	ed848aab 	fsts	s16, [r4, #684]
  619fb4:	ed848aac 	fsts	s16, [r4, #688]
  619fb8:	ed848aad 	fsts	s16, [r4, #692]
  619fbc:	ed848aae 	fsts	s16, [r4, #696]
  619fc0:	ed848aaf 	fsts	s16, [r4, #700]
  619fc4:	e58452c4 	str	r5, [r4, #708]
  619fc8:	eeb67a00 	fconsts	s14, #96
  619fcc:	edc47aa5 	fsts	s15, [r4, #660]
  619fd0:	edc47abe 	fsts	s15, [r4, #760]
  619fd4:	e58452c8 	str	r5, [r4, #712]
  619fd8:	ed848ab4 	fsts	s16, [r4, #720]
  619fdc:	ed848ab5 	fsts	s16, [r4, #724]
  619fe0:	ed848ab6 	fsts	s16, [r4, #728]
  619fe4:	e58452dc 	str	r5, [r4, #732]
  619fe8:	e58452e0 	str	r5, [r4, #736]
  619fec:	ed848ab9 	fsts	s16, [r4, #740]
  619ff0:	ed848aba 	fsts	s16, [r4, #744]
  619ff4:	ed848abb 	fsts	s16, [r4, #748]
  619ff8:	e58452f0 	str	r5, [r4, #752]
  619ffc:	ed848abd 	fsts	s16, [r4, #756]
  61a000:	ed848ac1 	fsts	s16, [r4, #772]
  61a004:	ed848ac5 	fsts	s16, [r4, #788]
  61a008:	e5c47324 	strb	r7, [r4, #804]
  61a00c:	ed848aca 	fsts	s16, [r4, #808]
  61a010:	ed848acb 	fsts	s16, [r4, #812]
  61a014:	e3a00d0f 	mov	r0, #960	; 0x3c0
  61a018:	ed847ad2 	fsts	s14, [r4, #840]
  61a01c:	e798c00c 	ldr	ip, [r8, ip]
  61a020:	e59d2008 	ldr	r2, [sp, #8]
  61a024:	ed9f7a67 	flds	s14, [pc, #412]
  61a028:	e59d3004 	ldr	r3, [sp, #4]
  61a02c:	e28cc00c 	add	ip, ip, #12	; 0xc
  61a030:	e28d1018 	add	r1, sp, #24	; 0x18
  61a034:	e284eb02 	add	lr, r4, #2048	; 0x800
  61a038:	e30e8c78 	movw	r8, #60536	; 0xec78
  61a03c:	e28ee008 	add	lr, lr, #8	; 0x8
  61a040:	e18420f0 	strd	r2, [r4, r0]
  61a044:	edc47ad8 	fsts	s15, [r4, #864]
  61a048:	e584c3b0 	str	ip, [r4, #944]
  61a04c:	ed848acc 	fsts	s16, [r4, #816]
  61a050:	e584c3b4 	str	ip, [r4, #948]
  61a054:	ed848acd 	fsts	s16, [r4, #820]
  61a058:	e584b370 	str	fp, [r4, #880]
  61a05c:	ed848acf 	fsts	s16, [r4, #828]
  61a060:	ed848ad0 	fsts	s16, [r4, #832]
  61a064:	e5845344 	str	r5, [r4, #836]
  61a068:	e5c45350 	strb	r5, [r4, #848]
  61a06c:	ed848ad7 	fsts	s16, [r4, #860]
  61a070:	e5845364 	str	r5, [r4, #868]
  61a074:	ed848adf 	fsts	s16, [r4, #892]
  61a078:	e5845374 	str	r5, [r4, #884]
  61a07c:	ed848ae0 	fsts	s16, [r4, #896]
  61a080:	ed848ae1 	fsts	s16, [r4, #900]
  61a084:	ed848ae2 	fsts	s16, [r4, #904]
  61a088:	ed848ae3 	fsts	s16, [r4, #908]
  61a08c:	ed848ae4 	fsts	s16, [r4, #912]
  61a090:	e5c45394 	strb	r5, [r4, #916]
  61a094:	e34f8fff 	movt	r8, #65535	; 0xffff
  61a098:	e58453a0 	str	r5, [r4, #928]
  61a09c:	e59d000c 	ldr	r0, [sp, #12]
  61a0a0:	ed847ad3 	fsts	s14, [r4, #844]
  61a0a4:	e58453a4 	str	r5, [r4, #932]
  61a0a8:	e58463a8 	str	r6, [r4, #936]
  61a0ac:	e58453ac 	str	r5, [r4, #940]
  61a0b0:	e58453c8 	str	r5, [r4, #968]
  61a0b4:	e58453cc 	str	r5, [r4, #972]
  61a0b8:	e58453d0 	str	r5, [r4, #976]
  61a0bc:	e58453d4 	str	r5, [r4, #980]
  61a0c0:	e58453d8 	str	r5, [r4, #984]
  61a0c4:	e584a3b8 	str	sl, [r4, #952]
  61a0c8:	e18420f9 	strd	r2, [r4, r9]
  61a0cc:	e3009438 	movw	r9, #1080	; 0x438
  61a0d0:	e18420f9 	strd	r2, [r4, r9]
  61a0d4:	e584c46c 	str	ip, [r4, #1132]
  61a0d8:	e18420fb 	strd	r2, [r4, fp]
  61a0dc:	e584c464 	str	ip, [r4, #1124]
  61a0e0:	e584c468 	str	ip, [r4, #1128]
  61a0e4:	ee18ca10 	fmrs	ip, s16
  61a0e8:	e58453f0 	str	r5, [r4, #1008]
  61a0ec:	e584c470 	str	ip, [r4, #1136]
  61a0f0:	e584c474 	str	ip, [r4, #1140]
  61a0f4:	e584c478 	str	ip, [r4, #1144]
  61a0f8:	e584c47c 	str	ip, [r4, #1148]
  61a0fc:	e58453f4 	str	r5, [r4, #1012]
  61a100:	e58453f8 	str	r5, [r4, #1016]
  61a104:	e58453fc 	str	r5, [r4, #1020]
  61a108:	e5845400 	str	r5, [r4, #1024]
  61a10c:	e584a3e0 	str	sl, [r4, #992]
  61a110:	e5845418 	str	r5, [r4, #1048]
  61a114:	e584541c 	str	r5, [r4, #1052]
  61a118:	e5845420 	str	r5, [r4, #1056]
  61a11c:	e5845424 	str	r5, [r4, #1060]
  61a120:	e5845428 	str	r5, [r4, #1064]
  61a124:	e584a408 	str	sl, [r4, #1032]
  61a128:	e5845440 	str	r5, [r4, #1088]
  61a12c:	e5845444 	str	r5, [r4, #1092]
  61a130:	e5845448 	str	r5, [r4, #1096]
  61a134:	e584544c 	str	r5, [r4, #1100]
  61a138:	e5845450 	str	r5, [r4, #1104]
  61a13c:	e584a430 	str	sl, [r4, #1072]
  61a140:	e584545c 	str	r5, [r4, #1116]
  61a144:	e5c47460 	strb	r7, [r4, #1120]
  61a148:	e584c480 	str	ip, [r4, #1152]
  61a14c:	ee17ca90 	fmrs	ip, s15
  61a150:	e5845484 	str	r5, [r4, #1156]
  61a154:	e584c498 	str	ip, [r4, #1176]
  61a158:	ee18ca10 	fmrs	ip, s16
  61a15c:	e5845488 	str	r5, [r4, #1160]
  61a160:	e584c494 	str	ip, [r4, #1172]
  61a164:	e584c4ec 	str	ip, [r4, #1260]
  61a168:	e584c4f8 	str	ip, [r4, #1272]
  61a16c:	e584c510 	str	ip, [r4, #1296]
  61a170:	e584c514 	str	ip, [r4, #1300]
  61a174:	e584548c 	str	r5, [r4, #1164]
  61a178:	e5845490 	str	r5, [r4, #1168]
  61a17c:	e584549c 	str	r5, [r4, #1180]
  61a180:	e58454a0 	str	r5, [r4, #1184]
  61a184:	e58454a4 	str	r5, [r4, #1188]
  61a188:	e58454a8 	str	r5, [r4, #1192]
  61a18c:	e58454ac 	str	r5, [r4, #1196]
  61a190:	e58454b0 	str	r5, [r4, #1200]
  61a194:	e58454b4 	str	r5, [r4, #1204]
  61a198:	e58454b8 	str	r5, [r4, #1208]
  61a19c:	e58454bc 	str	r5, [r4, #1212]
  61a1a0:	e58454c0 	str	r5, [r4, #1216]
  61a1a4:	e58454c4 	str	r5, [r4, #1220]
  61a1a8:	e58454c8 	str	r5, [r4, #1224]
  61a1ac:	e58454cc 	str	r5, [r4, #1228]
  61a1b0:	e58454d0 	str	r5, [r4, #1232]
  61a1b4:	e58454d4 	str	r5, [r4, #1236]
  61a1b8:	e58454d8 	str	r5, [r4, #1240]
  61a1bc:	ea000008 	b	61a1e4 <_ZN7VehicleC2Eb+0x418>
  61a1c0:	00000000 	.word	0x00000000
  61a1c4:	3fc90fdb 	.word	0x3fc90fdb
  61a1c8:	3f19999a 	.word	0x3f19999a
  61a1cc:	0086b6b8 	.word	0x0086b6b8
  61a1d0:	00002aac 	.word	0x00002aac
  61a1d4:	00002e28 	.word	0x00002e28
  61a1d8:	000041b8 	.word	0x000041b8
  61a1dc:	447a0000 	.word	0x447a0000
  61a1e0:	40b1c71c 	.word	0x40b1c71c
  61a1e4:	e58454dc 	str	r5, [r4, #1244]
  61a1e8:	e58454e0 	str	r5, [r4, #1248]
  61a1ec:	e58454e4 	str	r5, [r4, #1252]
  61a1f0:	e58464e8 	str	r6, [r4, #1256]
  61a1f4:	e5c454f4 	strb	r5, [r4, #1268]
  61a1f8:	e5c454f5 	strb	r5, [r4, #1269]
  61a1fc:	e5c4750c 	strb	r7, [r4, #1292]
  61a200:	e5845518 	str	r5, [r4, #1304]
  61a204:	e584c520 	str	ip, [r4, #1312]
  61a208:	e584c524 	str	ip, [r4, #1316]
  61a20c:	ee17ca90 	fmrs	ip, s15
  61a210:	e584651c 	str	r6, [r4, #1308]
  61a214:	ed5f7a10 	flds	s15, [pc, #-64]
  61a218:	e584c5a0 	str	ip, [r4, #1440]
  61a21c:	ee18ca10 	fmrs	ip, s16
  61a220:	e5847530 	str	r7, [r4, #1328]
  61a224:	e584c52c 	str	ip, [r4, #1324]
  61a228:	e584c534 	str	ip, [r4, #1332]
  61a22c:	e584c538 	str	ip, [r4, #1336]
  61a230:	e584c53c 	str	ip, [r4, #1340]
  61a234:	e584c550 	str	ip, [r4, #1360]
  61a238:	e584c554 	str	ip, [r4, #1364]
  61a23c:	e584c5a4 	str	ip, [r4, #1444]
  61a240:	e584c5a8 	str	ip, [r4, #1448]
  61a244:	e584c5bc 	str	ip, [r4, #1468]
  61a248:	e584c5c0 	str	ip, [r4, #1472]
  61a24c:	e584c5c4 	str	ip, [r4, #1476]
  61a250:	e3a0c064 	mov	ip, #100	; 0x64
  61a254:	e5c47544 	strb	r7, [r4, #1348]
  61a258:	e5c4554c 	strb	r5, [r4, #1356]
  61a25c:	e5c4554d 	strb	r5, [r4, #1357]
  61a260:	e5c4554e 	strb	r5, [r4, #1358]
  61a264:	e5845558 	str	r5, [r4, #1368]
  61a268:	e584555c 	str	r5, [r4, #1372]
  61a26c:	e5845560 	str	r5, [r4, #1376]
  61a270:	e5845564 	str	r5, [r4, #1380]
  61a274:	e5c4556c 	strb	r5, [r4, #1388]
  61a278:	e5c4556d 	strb	r5, [r4, #1389]
  61a27c:	e5846570 	str	r6, [r4, #1392]
  61a280:	e584557c 	str	r5, [r4, #1404]
  61a284:	e5845580 	str	r5, [r4, #1408]
  61a288:	e5845590 	str	r5, [r4, #1424]
  61a28c:	e5c45594 	strb	r5, [r4, #1428]
  61a290:	e5c455c8 	strb	r5, [r4, #1480]
  61a294:	e5c455c9 	strb	r5, [r4, #1481]
  61a298:	e58455cc 	str	r5, [r4, #1484]
  61a29c:	e584c5d8 	str	ip, [r4, #1496]
  61a2a0:	e584c5dc 	str	ip, [r4, #1500]
  61a2a4:	e3a0cc06 	mov	ip, #1536	; 0x600
  61a2a8:	e5c455d0 	strb	r5, [r4, #1488]
  61a2ac:	e5c455d1 	strb	r5, [r4, #1489]
  61a2b0:	e18420fc 	strd	r2, [r4, ip]
  61a2b4:	e300c628 	movw	ip, #1576	; 0x628
  61a2b8:	e18420fc 	strd	r2, [r4, ip]
  61a2bc:	e3a0ce65 	mov	ip, #1616	; 0x650
  61a2c0:	e18420fc 	strd	r2, [r4, ip]
  61a2c4:	e300c678 	movw	ip, #1656	; 0x678
  61a2c8:	e18420fc 	strd	r2, [r4, ip]
  61a2cc:	e3a0ce7a 	mov	ip, #1952	; 0x7a0
  61a2d0:	e58455e0 	str	r5, [r4, #1504]
  61a2d4:	e58465e8 	str	r6, [r4, #1512]
  61a2d8:	e58455ec 	str	r5, [r4, #1516]
  61a2dc:	e5845608 	str	r5, [r4, #1544]
  61a2e0:	e584560c 	str	r5, [r4, #1548]
  61a2e4:	e5845610 	str	r5, [r4, #1552]
  61a2e8:	e5845614 	str	r5, [r4, #1556]
  61a2ec:	e5845618 	str	r5, [r4, #1560]
  61a2f0:	e584a5f8 	str	sl, [r4, #1528]
  61a2f4:	e5845630 	str	r5, [r4, #1584]
  61a2f8:	e5845634 	str	r5, [r4, #1588]
  61a2fc:	e5845638 	str	r5, [r4, #1592]
  61a300:	e584563c 	str	r5, [r4, #1596]
  61a304:	e5845640 	str	r5, [r4, #1600]
  61a308:	e584a620 	str	sl, [r4, #1568]
  61a30c:	e5845658 	str	r5, [r4, #1624]
  61a310:	e584565c 	str	r5, [r4, #1628]
  61a314:	e5845660 	str	r5, [r4, #1632]
  61a318:	e5845664 	str	r5, [r4, #1636]
  61a31c:	e5845668 	str	r5, [r4, #1640]
  61a320:	e584a648 	str	sl, [r4, #1608]
  61a324:	e5845680 	str	r5, [r4, #1664]
  61a328:	e5845684 	str	r5, [r4, #1668]
  61a32c:	e5845688 	str	r5, [r4, #1672]
  61a330:	e584568c 	str	r5, [r4, #1676]
  61a334:	e5845690 	str	r5, [r4, #1680]
  61a338:	e584a670 	str	sl, [r4, #1648]
  61a33c:	e58456b0 	str	r5, [r4, #1712]
  61a340:	e58486b8 	str	r8, [r4, #1720]
  61a344:	e18420fc 	strd	r2, [r4, ip]
  61a348:	ee18ca10 	fmrs	ip, s16
  61a34c:	ee173a90 	fmrs	r3, s15
  61a350:	e584c708 	str	ip, [r4, #1800]
  61a354:	e58436d4 	str	r3, [r4, #1748]
  61a358:	ed5f7a60 	flds	s15, [pc, #-384]
  61a35c:	e584c6c4 	str	ip, [r4, #1732]
  61a360:	e584c704 	str	ip, [r4, #1796]
  61a364:	e584b6bc 	str	fp, [r4, #1724]
  61a368:	e584a798 	str	sl, [r4, #1944]
  61a36c:	e5c456c0 	strb	r5, [r4, #1728]
  61a370:	e5c456c1 	strb	r5, [r4, #1729]
  61a374:	e5c456c2 	strb	r5, [r4, #1730]
  61a378:	e5c456d0 	strb	r5, [r4, #1744]
  61a37c:	e58456ec 	str	r5, [r4, #1772]
  61a380:	e58456f0 	str	r5, [r4, #1776]
  61a384:	e58456f4 	str	r5, [r4, #1780]
  61a388:	e5c47700 	strb	r7, [r4, #1792]
  61a38c:	e5c4570c 	strb	r5, [r4, #1804]
  61a390:	e5c45790 	strb	r5, [r4, #1936]
  61a394:	e5c45791 	strb	r5, [r4, #1937]
  61a398:	e5c45792 	strb	r5, [r4, #1938]
  61a39c:	e5c45793 	strb	r5, [r4, #1939]
  61a3a0:	e5c45794 	strb	r5, [r4, #1940]
  61a3a4:	e5c45795 	strb	r5, [r4, #1941]
  61a3a8:	e58457a8 	str	r5, [r4, #1960]
  61a3ac:	e58457ac 	str	r5, [r4, #1964]
  61a3b0:	e58457b0 	str	r5, [r4, #1968]
  61a3b4:	e58457b4 	str	r5, [r4, #1972]
  61a3b8:	e58457b8 	str	r5, [r4, #1976]
  61a3bc:	e5c457c0 	strb	r5, [r4, #1984]
  61a3c0:	e58467c4 	str	r6, [r4, #1988]
  61a3c4:	e58467c8 	str	r6, [r4, #1992]
  61a3c8:	e5c457d8 	strb	r5, [r4, #2008]
  61a3cc:	edc47ac7 	fsts	s15, [r4, #796]
  61a3d0:	e5c457d9 	strb	r5, [r4, #2009]
  61a3d4:	e5c457e0 	strb	r5, [r4, #2016]
  61a3d8:	e5c457ec 	strb	r5, [r4, #2028]
  61a3dc:	e521e004 	str	lr, [r1, #-4]!
  61a3e0:	e5846810 	str	r6, [r4, #2064]
  61a3e4:	e5845500 	str	r5, [r4, #1280]
  61a3e8:	e5c476c8 	strb	r7, [r4, #1736]
  61a3ec:	e5c457ed 	strb	r5, [r4, #2029]
  61a3f0:	e5c457ee 	strb	r5, [r4, #2030]
  61a3f4:	e5c457ef 	strb	r5, [r4, #2031]
  61a3f8:	e5c457f0 	strb	r5, [r4, #2032]
  61a3fc:	e58457f8 	str	r5, [r4, #2040]
  61a400:	e58457fc 	str	r5, [r4, #2044]
  61a404:	e5846800 	str	r6, [r4, #2048]
  61a408:	e5c47804 	strb	r7, [r4, #2052]
  61a40c:	e5845808 	str	r5, [r4, #2056]
  61a410:	e584580c 	str	r5, [r4, #2060]
  61a414:	e5c47814 	strb	r7, [r4, #2068]
  61a418:	e5845818 	str	r5, [r4, #2072]
  61a41c:	e5c454fc 	strb	r5, [r4, #1276]
  61a420:	ebfdedb4 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  61a424:	e28d1018 	add	r1, sp, #24	; 0x18
  61a428:	e2843e7f 	add	r3, r4, #2032	; 0x7f0
  61a42c:	e59d000c 	ldr	r0, [sp, #12]
  61a430:	e2833008 	add	r3, r3, #8	; 0x8
  61a434:	e5213008 	str	r3, [r1, #-8]!
  61a438:	ebfdedae 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  61a43c:	e1a00004 	mov	r0, r4
  61a440:	e28dd01c 	add	sp, sp, #28	; 0x1c
  61a444:	ecbd8b02 	vldmia	sp!, {d8}
  61a448:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
