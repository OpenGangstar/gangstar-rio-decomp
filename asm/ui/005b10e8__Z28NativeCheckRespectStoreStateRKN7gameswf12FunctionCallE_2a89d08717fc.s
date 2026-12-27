/* _Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE
 * NativeCheckRespectStoreState(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6237
 * Address: 0x005b10e8  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6237
 * Status: analysis listing
 */

005b10e8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE>:
  5b10e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5b10ec:	e59f41d4 	ldr	r4, [pc, #468]	; 5b12c8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1e0>
  5b10f0:	e59f51d4 	ldr	r5, [pc, #468]	; 5b12cc <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1e4>
  5b10f4:	e3073afc 	movw	r3, #31484	; 0x7afc
  5b10f8:	e08f4004 	add	r4, pc, r4
  5b10fc:	e59f61cc 	ldr	r6, [pc, #460]	; 5b12d0 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1e8>
  5b1100:	e3403001 	movt	r3, #1	; 0x1
  5b1104:	e24dd018 	sub	sp, sp, #24	; 0x18
  5b1108:	e7941005 	ldr	r1, [r4, r5]
  5b110c:	e1a07000 	mov	r7, r0
  5b1110:	e7942006 	ldr	r2, [r4, r6]
  5b1114:	e5d11000 	ldrb	r1, [r1]
  5b1118:	e5922000 	ldr	r2, [r2]
  5b111c:	e3510000 	cmp	r1, #0	; 0x0
  5b1120:	e792a003 	ldr	sl, [r2, r3]
  5b1124:	1a000028 	bne	5b11cc <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0xe4>
  5b1128:	e59f81a4 	ldr	r8, [pc, #420]	; 5b12d4 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1ec>
  5b112c:	e59f91a4 	ldr	r9, [pc, #420]	; 5b12d8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b1130:	e7941006 	ldr	r1, [r4, r6]
  5b1134:	e3a02001 	mov	r2, #1	; 0x1
  5b1138:	e7940008 	ldr	r0, [r4, r8]
  5b113c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5b1140:	e5ca2000 	strb	r2, [sl]
  5b1144:	e3403001 	movt	r3, #1	; 0x1
  5b1148:	e794c005 	ldr	ip, [r4, r5]
  5b114c:	e5911000 	ldr	r1, [r1]
  5b1150:	e5cc2000 	strb	r2, [ip]
  5b1154:	e3a02000 	mov	r2, #0	; 0x0
  5b1158:	e5c02000 	strb	r2, [r0]
  5b115c:	e7913003 	ldr	r3, [r1, r3]
  5b1160:	e593301c 	ldr	r3, [r3, #28]
  5b1164:	e1a00003 	mov	r0, r3
  5b1168:	e5933000 	ldr	r3, [r3]
  5b116c:	e1a0e00f 	mov	lr, pc
  5b1170:	e593f00c 	ldr	pc, [r3, #12]
  5b1174:	e59f2160 	ldr	r2, [pc, #352]	; 5b12dc <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1f4>
  5b1178:	e7943009 	ldr	r3, [r4, r9]
  5b117c:	e7942002 	ldr	r2, [r4, r2]
  5b1180:	e5922000 	ldr	r2, [r2]
  5b1184:	e3520000 	cmp	r2, #0	; 0x0
  5b1188:	e5830000 	str	r0, [r3]
  5b118c:	1a00003f 	bne	5b1290 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1a8>
  5b1190:	e301014a 	movw	r0, #4426	; 0x114a
  5b1194:	eb0005aa 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b1198:	e28d400c 	add	r4, sp, #12	; 0xc
  5b119c:	e5970000 	ldr	r0, [r7]
  5b11a0:	e1a01004 	mov	r1, r4
  5b11a4:	e3a03000 	mov	r3, #0	; 0x0
  5b11a8:	e5cd3010 	strb	r3, [sp, #16]
  5b11ac:	e5cd300d 	strb	r3, [sp, #13]
  5b11b0:	e3a03001 	mov	r3, #1	; 0x1
  5b11b4:	e5cd300c 	strb	r3, [sp, #12]
  5b11b8:	eb119ce7 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b11bc:	e1a00004 	mov	r0, r4
  5b11c0:	eb119dc0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b11c4:	e28dd018 	add	sp, sp, #24	; 0x18
  5b11c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5b11cc:	e59f8100 	ldr	r8, [pc, #256]	; 5b12d4 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1ec>
  5b11d0:	e7943008 	ldr	r3, [r4, r8]
  5b11d4:	e5d33000 	ldrb	r3, [r3]
  5b11d8:	e3530000 	cmp	r3, #0	; 0x0
  5b11dc:	159f90f4 	ldrne	r9, [pc, #244]	; 5b12d8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b11e0:	1affffd2 	bne	5b1130 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x48>
  5b11e4:	e3073abc 	movw	r3, #31420	; 0x7abc
  5b11e8:	e59f90e8 	ldr	r9, [pc, #232]	; 5b12d8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b11ec:	e3403001 	movt	r3, #1	; 0x1
  5b11f0:	e7923003 	ldr	r3, [r2, r3]
  5b11f4:	e593301c 	ldr	r3, [r3, #28]
  5b11f8:	e1a00003 	mov	r0, r3
  5b11fc:	e5933000 	ldr	r3, [r3]
  5b1200:	e1a0e00f 	mov	lr, pc
  5b1204:	e593f00c 	ldr	pc, [r3, #12]
  5b1208:	e7942009 	ldr	r2, [r4, r9]
  5b120c:	e30e3e7f 	movw	r3, #61055	; 0xee7f
  5b1210:	e3403036 	movt	r3, #54	; 0x36
  5b1214:	e5922000 	ldr	r2, [r2]
  5b1218:	e0622000 	rsb	r2, r2, r0
  5b121c:	e1520003 	cmp	r2, r3
  5b1220:	8affffc2 	bhi	5b1130 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x48>
  5b1224:	e59a300c 	ldr	r3, [sl, #12]
  5b1228:	e3730002 	cmn	r3, #2	; 0x2
  5b122c:	0a00001d 	beq	5b12a8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1c0>
  5b1230:	e3730003 	cmn	r3, #3	; 0x3
  5b1234:	0a00001b 	beq	5b12a8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1c0>
  5b1238:	e3530002 	cmp	r3, #2	; 0x2
  5b123c:	ca000004 	bgt	5b1254 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b1240:	e59f2094 	ldr	r2, [pc, #148]	; 5b12dc <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1f4>
  5b1244:	e7942002 	ldr	r2, [r4, r2]
  5b1248:	e5922000 	ldr	r2, [r2]
  5b124c:	e3520000 	cmp	r2, #0	; 0x0
  5b1250:	0a000018 	beq	5b12b8 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x1d0>
  5b1254:	e5970000 	ldr	r0, [r7]
  5b1258:	e1a0100d 	mov	r1, sp
  5b125c:	e3530002 	cmp	r3, #2	; 0x2
  5b1260:	d3a03000 	movle	r3, #0	; 0x0
  5b1264:	c3a03001 	movgt	r3, #1	; 0x1
  5b1268:	e5cd3004 	strb	r3, [sp, #4]
  5b126c:	e3a03001 	mov	r3, #1	; 0x1
  5b1270:	e5cd3000 	strb	r3, [sp]
  5b1274:	e3a03000 	mov	r3, #0	; 0x0
  5b1278:	e5cd3001 	strb	r3, [sp, #1]
  5b127c:	eb119cb6 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1280:	e1a0000d 	mov	r0, sp
  5b1284:	e1a0400d 	mov	r4, sp
  5b1288:	eb119d8e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b128c:	eaffffcc 	b	5b11c4 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0xdc>
  5b1290:	ebf70380 	bl	372098 <_ZN3glf19AndroidGetWifiStateEv>
  5b1294:	e3500000 	cmp	r0, #0	; 0x0
  5b1298:	1affffbe 	bne	5b1198 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0xb0>
  5b129c:	e301014b 	movw	r0, #4427	; 0x114b
  5b12a0:	eb000567 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b12a4:	eaffffbb 	b	5b1198 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0xb0>
  5b12a8:	e301014b 	movw	r0, #4427	; 0x114b
  5b12ac:	eb000564 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b12b0:	e59a300c 	ldr	r3, [sl, #12]
  5b12b4:	eaffffe6 	b	5b1254 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b12b8:	e301014a 	movw	r0, #4426	; 0x114a
  5b12bc:	eb000560 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b12c0:	e59a300c 	ldr	r3, [sl, #12]
  5b12c4:	eaffffe2 	b	5b1254 <_Z28NativeCheckRespectStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b12c8:	008d43ac 	.word	0x008d43ac
  5b12cc:	00002790 	.word	0x00002790
  5b12d0:	000047e0 	.word	0x000047e0
  5b12d4:	00003da0 	.word	0x00003da0
  5b12d8:	00000aa0 	.word	0x00000aa0
  5b12dc:	0000197c 	.word	0x0000197c
