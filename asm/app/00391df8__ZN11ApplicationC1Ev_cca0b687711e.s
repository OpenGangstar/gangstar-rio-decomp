/* _ZN11ApplicationC1Ev
 * Application::Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13179
 * Address: 0x00391df8  Size: 0x490
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 13179
 * Status: analysis listing
 */

00391df8 <_ZN11ApplicationC1Ev>:
  391df8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  391dfc:	e3a01000 	mov	r1, #0	; 0x0
  391e00:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  391e04:	e1a04000 	mov	r4, r0
  391e08:	ebff89ff 	bl	37460c <_ZN3glf3AppC2ENS0_12CreationFlagE>
  391e0c:	e3073abc 	movw	r3, #31420	; 0x7abc
  391e10:	e3403001 	movt	r3, #1	; 0x1
  391e14:	e3072ad0 	movw	r2, #31440	; 0x7ad0
  391e18:	e58d3004 	str	r3, [sp, #4]
  391e1c:	e3073ad4 	movw	r3, #31444	; 0x7ad4
  391e20:	e3402001 	movt	r2, #1	; 0x1
  391e24:	e3403001 	movt	r3, #1	; 0x1
  391e28:	e58d2008 	str	r2, [sp, #8]
  391e2c:	e3072ad8 	movw	r2, #31448	; 0x7ad8
  391e30:	e58d300c 	str	r3, [sp, #12]
  391e34:	e3073ae0 	movw	r3, #31456	; 0x7ae0
  391e38:	e3402001 	movt	r2, #1	; 0x1
  391e3c:	e3403001 	movt	r3, #1	; 0x1
  391e40:	e58d2010 	str	r2, [sp, #16]
  391e44:	e3072ae4 	movw	r2, #31460	; 0x7ae4
  391e48:	e58d3014 	str	r3, [sp, #20]
  391e4c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  391e50:	e3402001 	movt	r2, #1	; 0x1
  391e54:	e3403001 	movt	r3, #1	; 0x1
  391e58:	e58d2018 	str	r2, [sp, #24]
  391e5c:	e3072aec 	movw	r2, #31468	; 0x7aec
  391e60:	e58d301c 	str	r3, [sp, #28]
  391e64:	e3073af0 	movw	r3, #31472	; 0x7af0
  391e68:	e3402001 	movt	r2, #1	; 0x1
  391e6c:	e3403001 	movt	r3, #1	; 0x1
  391e70:	e58d2020 	str	r2, [sp, #32]
  391e74:	e3072af4 	movw	r2, #31476	; 0x7af4
  391e78:	e58d3024 	str	r3, [sp, #36]
  391e7c:	e3073af8 	movw	r3, #31480	; 0x7af8
  391e80:	e3402001 	movt	r2, #1	; 0x1
  391e84:	e3403001 	movt	r3, #1	; 0x1
  391e88:	e58d2028 	str	r2, [sp, #40]
  391e8c:	e3072af9 	movw	r2, #31481	; 0x7af9
  391e90:	e58d302c 	str	r3, [sp, #44]
  391e94:	e3073afc 	movw	r3, #31484	; 0x7afc
  391e98:	e59f63d0 	ldr	r6, [pc, #976]	; 392270 <_ZN11ApplicationC1Ev+0x478>
  391e9c:	e3402001 	movt	r2, #1	; 0x1
  391ea0:	e3403001 	movt	r3, #1	; 0x1
  391ea4:	e58d2030 	str	r2, [sp, #48]
  391ea8:	e58d3034 	str	r3, [sp, #52]
  391eac:	e3072b0c 	movw	r2, #31500	; 0x7b0c
  391eb0:	e59f53bc 	ldr	r5, [pc, #956]	; 392274 <_ZN11ApplicationC1Ev+0x47c>
  391eb4:	e3073b10 	movw	r3, #31504	; 0x7b10
  391eb8:	e08f6006 	add	r6, pc, r6
  391ebc:	e3402001 	movt	r2, #1	; 0x1
  391ec0:	e3403001 	movt	r3, #1	; 0x1
  391ec4:	e58d2038 	str	r2, [sp, #56]
  391ec8:	e58d303c 	str	r3, [sp, #60]
  391ecc:	e3072b14 	movw	r2, #31508	; 0x7b14
  391ed0:	e3073b15 	movw	r3, #31509	; 0x7b15
  391ed4:	e3402001 	movt	r2, #1	; 0x1
  391ed8:	e3403001 	movt	r3, #1	; 0x1
  391edc:	e58d2040 	str	r2, [sp, #64]
  391ee0:	e58d3044 	str	r3, [sp, #68]
  391ee4:	e3072b16 	movw	r2, #31510	; 0x7b16
  391ee8:	e3073b18 	movw	r3, #31512	; 0x7b18
  391eec:	e7965005 	ldr	r5, [r6, r5]
  391ef0:	e3402001 	movt	r2, #1	; 0x1
  391ef4:	e3403001 	movt	r3, #1	; 0x1
  391ef8:	e58d2048 	str	r2, [sp, #72]
  391efc:	e3072b1c 	movw	r2, #31516	; 0x7b1c
  391f00:	e58d304c 	str	r3, [sp, #76]
  391f04:	e3073b20 	movw	r3, #31520	; 0x7b20
  391f08:	e3402001 	movt	r2, #1	; 0x1
  391f0c:	e3403001 	movt	r3, #1	; 0x1
  391f10:	e58d2050 	str	r2, [sp, #80]
  391f14:	e3072b24 	movw	r2, #31524	; 0x7b24
  391f18:	e58d3054 	str	r3, [sp, #84]
  391f1c:	e3073b28 	movw	r3, #31528	; 0x7b28
  391f20:	e3402001 	movt	r2, #1	; 0x1
  391f24:	e3403001 	movt	r3, #1	; 0x1
  391f28:	e58d2058 	str	r2, [sp, #88]
  391f2c:	e2855008 	add	r5, r5, #8	; 0x8
  391f30:	e58d305c 	str	r3, [sp, #92]
  391f34:	e3072b2c 	movw	r2, #31532	; 0x7b2c
  391f38:	e58d2060 	str	r2, [sp, #96]
  391f3c:	e3072b30 	movw	r2, #31536	; 0x7b30
  391f40:	e58d2064 	str	r2, [sp, #100]
  391f44:	e3072b34 	movw	r2, #31540	; 0x7b34
  391f48:	e58d2068 	str	r2, [sp, #104]
  391f4c:	e3072b38 	movw	r2, #31544	; 0x7b38
  391f50:	e58d206c 	str	r2, [sp, #108]
  391f54:	e3072b3c 	movw	r2, #31548	; 0x7b3c
  391f58:	e58d2070 	str	r2, [sp, #112]
  391f5c:	e3072b40 	movw	r2, #31552	; 0x7b40
  391f60:	e58d2074 	str	r2, [sp, #116]
  391f64:	e3072b44 	movw	r2, #31556	; 0x7b44
  391f68:	e58d2078 	str	r2, [sp, #120]
  391f6c:	e3072b48 	movw	r2, #31560	; 0x7b48
  391f70:	e58d207c 	str	r2, [sp, #124]
  391f74:	e3072b49 	movw	r2, #31561	; 0x7b49
  391f78:	e58d2080 	str	r2, [sp, #128]
  391f7c:	e3072b50 	movw	r2, #31568	; 0x7b50
  391f80:	e58d2084 	str	r2, [sp, #132]
  391f84:	e3072b54 	movw	r2, #31572	; 0x7b54
  391f88:	e58d2088 	str	r2, [sp, #136]
  391f8c:	e3072b58 	movw	r2, #31576	; 0x7b58
  391f90:	e58d208c 	str	r2, [sp, #140]
  391f94:	e3072b5c 	movw	r2, #31580	; 0x7b5c
  391f98:	e58d2090 	str	r2, [sp, #144]
  391f9c:	e3072b60 	movw	r2, #31584	; 0x7b60
  391fa0:	e58d2094 	str	r2, [sp, #148]
  391fa4:	e307ba98 	movw	fp, #31384	; 0x7a98
  391fa8:	e5845000 	str	r5, [r4]
  391fac:	e3079a9c 	movw	r9, #31388	; 0x7a9c
  391fb0:	e59d2060 	ldr	r2, [sp, #96]
  391fb4:	e307aaa0 	movw	sl, #31392	; 0x7aa0
  391fb8:	e3078aa4 	movw	r8, #31396	; 0x7aa4
  391fbc:	e3077aa8 	movw	r7, #31400	; 0x7aa8
  391fc0:	e3402001 	movt	r2, #1	; 0x1
  391fc4:	e58d2060 	str	r2, [sp, #96]
  391fc8:	e59d2064 	ldr	r2, [sp, #100]
  391fcc:	e307eaac 	movw	lr, #31404	; 0x7aac
  391fd0:	e307cab0 	movw	ip, #31408	; 0x7ab0
  391fd4:	e3070ab4 	movw	r0, #31412	; 0x7ab4
  391fd8:	e3402001 	movt	r2, #1	; 0x1
  391fdc:	e58d2064 	str	r2, [sp, #100]
  391fe0:	e59d2068 	ldr	r2, [sp, #104]
  391fe4:	e3071ab8 	movw	r1, #31416	; 0x7ab8
  391fe8:	e340e001 	movt	lr, #1	; 0x1
  391fec:	e340c001 	movt	ip, #1	; 0x1
  391ff0:	e3402001 	movt	r2, #1	; 0x1
  391ff4:	e58d2068 	str	r2, [sp, #104]
  391ff8:	e59d206c 	ldr	r2, [sp, #108]
  391ffc:	e340b001 	movt	fp, #1	; 0x1
  392000:	e3409001 	movt	r9, #1	; 0x1
  392004:	e340a001 	movt	sl, #1	; 0x1
  392008:	e3402001 	movt	r2, #1	; 0x1
  39200c:	e58d206c 	str	r2, [sp, #108]
  392010:	e59d2070 	ldr	r2, [sp, #112]
  392014:	e3408001 	movt	r8, #1	; 0x1
  392018:	e3407001 	movt	r7, #1	; 0x1
  39201c:	e3400001 	movt	r0, #1	; 0x1
  392020:	e3402001 	movt	r2, #1	; 0x1
  392024:	e58d2070 	str	r2, [sp, #112]
  392028:	e59d2074 	ldr	r2, [sp, #116]
  39202c:	e3401001 	movt	r1, #1	; 0x1
  392030:	e2843b5e 	add	r3, r4, #96256	; 0x17800
  392034:	e3a05000 	mov	r5, #0	; 0x0
  392038:	e3402001 	movt	r2, #1	; 0x1
  39203c:	e58d2074 	str	r2, [sp, #116]
  392040:	e59d2078 	ldr	r2, [sp, #120]
  392044:	ed9f7a88 	flds	s14, [pc, #544]
  392048:	eef77a00 	fconsts	s15, #112
  39204c:	e3402001 	movt	r2, #1	; 0x1
  392050:	e58d2078 	str	r2, [sp, #120]
  392054:	e59d207c 	ldr	r2, [sp, #124]
  392058:	e3402001 	movt	r2, #1	; 0x1
  39205c:	e58d207c 	str	r2, [sp, #124]
  392060:	e59d2080 	ldr	r2, [sp, #128]
  392064:	e3402001 	movt	r2, #1	; 0x1
  392068:	e58d2080 	str	r2, [sp, #128]
  39206c:	e59d2084 	ldr	r2, [sp, #132]
  392070:	e3402001 	movt	r2, #1	; 0x1
  392074:	e58d2084 	str	r2, [sp, #132]
  392078:	e59d2088 	ldr	r2, [sp, #136]
  39207c:	e3402001 	movt	r2, #1	; 0x1
  392080:	e58d2088 	str	r2, [sp, #136]
  392084:	e59d208c 	ldr	r2, [sp, #140]
  392088:	e3402001 	movt	r2, #1	; 0x1
  39208c:	e58d208c 	str	r2, [sp, #140]
  392090:	e59d2090 	ldr	r2, [sp, #144]
  392094:	e3402001 	movt	r2, #1	; 0x1
  392098:	e58d2090 	str	r2, [sp, #144]
  39209c:	e59d2094 	ldr	r2, [sp, #148]
  3920a0:	e3402001 	movt	r2, #1	; 0x1
  3920a4:	e58d2094 	str	r2, [sp, #148]
  3920a8:	e7c4500b 	strb	r5, [r4, fp]
  3920ac:	e283bfa7 	add	fp, r3, #668	; 0x29c
  3920b0:	e784b009 	str	fp, [r4, r9]
  3920b4:	e784b00a 	str	fp, [r4, sl]
  3920b8:	e283afa9 	add	sl, r3, #676	; 0x2a4
  3920bc:	e784a008 	str	sl, [r4, r8]
  3920c0:	e2838fab 	add	r8, r3, #684	; 0x2ac
  3920c4:	e784a007 	str	sl, [r4, r7]
  3920c8:	e2837fad 	add	r7, r3, #692	; 0x2b4
  3920cc:	e784800e 	str	r8, [r4, lr]
  3920d0:	e784800c 	str	r8, [r4, ip]
  3920d4:	e7847000 	str	r7, [r4, r0]
  3920d8:	e2830fd5 	add	r0, r3, #852	; 0x354
  3920dc:	e7847001 	str	r7, [r4, r1]
  3920e0:	e59d3004 	ldr	r3, [sp, #4]
  3920e4:	e7845003 	str	r5, [r4, r3]
  3920e8:	e59d1008 	ldr	r1, [sp, #8]
  3920ec:	e7845001 	str	r5, [r4, r1]
  3920f0:	e59d200c 	ldr	r2, [sp, #12]
  3920f4:	e7845002 	str	r5, [r4, r2]
  3920f8:	e59d3010 	ldr	r3, [sp, #16]
  3920fc:	e7845003 	str	r5, [r4, r3]
  392100:	e59d1014 	ldr	r1, [sp, #20]
  392104:	e7845001 	str	r5, [r4, r1]
  392108:	e59d2018 	ldr	r2, [sp, #24]
  39210c:	e7845002 	str	r5, [r4, r2]
  392110:	e59d301c 	ldr	r3, [sp, #28]
  392114:	e7845003 	str	r5, [r4, r3]
  392118:	e59d1020 	ldr	r1, [sp, #32]
  39211c:	e7845001 	str	r5, [r4, r1]
  392120:	e59d2024 	ldr	r2, [sp, #36]
  392124:	e7845002 	str	r5, [r4, r2]
  392128:	e59d3028 	ldr	r3, [sp, #40]
  39212c:	e7845003 	str	r5, [r4, r3]
  392130:	e59d102c 	ldr	r1, [sp, #44]
  392134:	e7c45001 	strb	r5, [r4, r1]
  392138:	e59d2030 	ldr	r2, [sp, #48]
  39213c:	e7c45002 	strb	r5, [r4, r2]
  392140:	ee172a10 	fmrs	r2, s14
  392144:	e59d3034 	ldr	r3, [sp, #52]
  392148:	e7845003 	str	r5, [r4, r3]
  39214c:	e59d1038 	ldr	r1, [sp, #56]
  392150:	e7842001 	str	r2, [r4, r1]
  392154:	e59d303c 	ldr	r3, [sp, #60]
  392158:	e7845003 	str	r5, [r4, r3]
  39215c:	e3a03001 	mov	r3, #1	; 0x1
  392160:	e59d1040 	ldr	r1, [sp, #64]
  392164:	e7c45001 	strb	r5, [r4, r1]
  392168:	e59d2044 	ldr	r2, [sp, #68]
  39216c:	e7c43002 	strb	r3, [r4, r2]
  392170:	e59d3048 	ldr	r3, [sp, #72]
  392174:	e7c45003 	strb	r5, [r4, r3]
  392178:	e59d104c 	ldr	r1, [sp, #76]
  39217c:	e7845001 	str	r5, [r4, r1]
  392180:	e59d2050 	ldr	r2, [sp, #80]
  392184:	e7845002 	str	r5, [r4, r2]
  392188:	e59d3054 	ldr	r3, [sp, #84]
  39218c:	e7c45003 	strb	r5, [r4, r3]
  392190:	e59d1058 	ldr	r1, [sp, #88]
  392194:	e59f30dc 	ldr	r3, [pc, #220]	; 392278 <_ZN11ApplicationC1Ev+0x480>
  392198:	e7845001 	str	r5, [r4, r1]
  39219c:	e59d205c 	ldr	r2, [sp, #92]
  3921a0:	e7963003 	ldr	r3, [r6, r3]
  3921a4:	e7845002 	str	r5, [r4, r2]
  3921a8:	e59d1060 	ldr	r1, [sp, #96]
  3921ac:	e7845001 	str	r5, [r4, r1]
  3921b0:	e59d2064 	ldr	r2, [sp, #100]
  3921b4:	e7845002 	str	r5, [r4, r2]
  3921b8:	ee172a90 	fmrs	r2, s15
  3921bc:	e59d1068 	ldr	r1, [sp, #104]
  3921c0:	e7842001 	str	r2, [r4, r1]
  3921c4:	e59d106c 	ldr	r1, [sp, #108]
  3921c8:	e7842001 	str	r2, [r4, r1]
  3921cc:	e59d2070 	ldr	r2, [sp, #112]
  3921d0:	e7c45002 	strb	r5, [r4, r2]
  3921d4:	e59d1074 	ldr	r1, [sp, #116]
  3921d8:	e7845001 	str	r5, [r4, r1]
  3921dc:	e59d2078 	ldr	r2, [sp, #120]
  3921e0:	e7845002 	str	r5, [r4, r2]
  3921e4:	e59d107c 	ldr	r1, [sp, #124]
  3921e8:	e7c45001 	strb	r5, [r4, r1]
  3921ec:	e59d2080 	ldr	r2, [sp, #128]
  3921f0:	e7c45002 	strb	r5, [r4, r2]
  3921f4:	e59d1084 	ldr	r1, [sp, #132]
  3921f8:	e7845001 	str	r5, [r4, r1]
  3921fc:	e59d2088 	ldr	r2, [sp, #136]
  392200:	e7840002 	str	r0, [r4, r2]
  392204:	e59d108c 	ldr	r1, [sp, #140]
  392208:	e7840001 	str	r0, [r4, r1]
  39220c:	e59d2090 	ldr	r2, [sp, #144]
  392210:	e7c45002 	strb	r5, [r4, r2]
  392214:	e59d1094 	ldr	r1, [sp, #148]
  392218:	e7845001 	str	r5, [r4, r1]
  39221c:	e5834000 	str	r4, [r3]
  392220:	ebff8c45 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  392224:	e59f3050 	ldr	r3, [pc, #80]	; 39227c <_ZN11ApplicationC1Ev+0x484>
  392228:	e7963003 	ldr	r3, [r6, r3]
  39222c:	e5c35000 	strb	r5, [r3]
  392230:	ebff8c41 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  392234:	e59f3044 	ldr	r3, [pc, #68]	; 392280 <_ZN11ApplicationC1Ev+0x488>
  392238:	e7963003 	ldr	r3, [r6, r3]
  39223c:	e5c35000 	strb	r5, [r3]
  392240:	ebff8c3d 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  392244:	e59f3038 	ldr	r3, [pc, #56]	; 392284 <_ZN11ApplicationC1Ev+0x48c>
  392248:	e1a00004 	mov	r0, r4
  39224c:	e7963003 	ldr	r3, [r6, r3]
  392250:	e5c35000 	strb	r5, [r3]
  392254:	ebfffcfd 	bl	391650 <_ZN11Application26cleanAllPressedGamePadBtnsEv>
  392258:	e1a00004 	mov	r0, r4
  39225c:	ebfffd04 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  392260:	e1a00004 	mov	r0, r4
  392264:	e28dd09c 	add	sp, sp, #156	; 0x9c
  392268:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39226c:	00000000 	.word	0x00000000
  392270:	00af35ec 	.word	0x00af35ec
  392274:	00000dd0 	.word	0x00000dd0
  392278:	000047e0 	.word	0x000047e0
  39227c:	000009c0 	.word	0x000009c0
  392280:	00003790 	.word	0x00003790
  392284:	00003c28 	.word	0x00003c28
