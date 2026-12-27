/* _Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE
 * NativeCheckCashStoreState(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36144
 * Address: 0x005b12e0  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36144
 * Status: analysis listing
 */

005b12e0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE>:
  5b12e0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5b12e4:	e59f41d4 	ldr	r4, [pc, #468]	; 5b14c0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1e0>
  5b12e8:	e59f51d4 	ldr	r5, [pc, #468]	; 5b14c4 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1e4>
  5b12ec:	e3073afc 	movw	r3, #31484	; 0x7afc
  5b12f0:	e08f4004 	add	r4, pc, r4
  5b12f4:	e59f61cc 	ldr	r6, [pc, #460]	; 5b14c8 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1e8>
  5b12f8:	e3403001 	movt	r3, #1	; 0x1
  5b12fc:	e24dd018 	sub	sp, sp, #24	; 0x18
  5b1300:	e7941005 	ldr	r1, [r4, r5]
  5b1304:	e1a07000 	mov	r7, r0
  5b1308:	e7942006 	ldr	r2, [r4, r6]
  5b130c:	e5d11000 	ldrb	r1, [r1]
  5b1310:	e5922000 	ldr	r2, [r2]
  5b1314:	e3510000 	cmp	r1, #0	; 0x0
  5b1318:	e792a003 	ldr	sl, [r2, r3]
  5b131c:	1a000028 	bne	5b13c4 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0xe4>
  5b1320:	e59f81a4 	ldr	r8, [pc, #420]	; 5b14cc <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1ec>
  5b1324:	e59f91a4 	ldr	r9, [pc, #420]	; 5b14d0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b1328:	e7941006 	ldr	r1, [r4, r6]
  5b132c:	e3a02001 	mov	r2, #1	; 0x1
  5b1330:	e7940008 	ldr	r0, [r4, r8]
  5b1334:	e3073abc 	movw	r3, #31420	; 0x7abc
  5b1338:	e5ca2000 	strb	r2, [sl]
  5b133c:	e3403001 	movt	r3, #1	; 0x1
  5b1340:	e794c005 	ldr	ip, [r4, r5]
  5b1344:	e5911000 	ldr	r1, [r1]
  5b1348:	e5cc2000 	strb	r2, [ip]
  5b134c:	e3a02000 	mov	r2, #0	; 0x0
  5b1350:	e5c02000 	strb	r2, [r0]
  5b1354:	e7913003 	ldr	r3, [r1, r3]
  5b1358:	e593301c 	ldr	r3, [r3, #28]
  5b135c:	e1a00003 	mov	r0, r3
  5b1360:	e5933000 	ldr	r3, [r3]
  5b1364:	e1a0e00f 	mov	lr, pc
  5b1368:	e593f00c 	ldr	pc, [r3, #12]
  5b136c:	e59f2160 	ldr	r2, [pc, #352]	; 5b14d4 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1f4>
  5b1370:	e7943009 	ldr	r3, [r4, r9]
  5b1374:	e7942002 	ldr	r2, [r4, r2]
  5b1378:	e5922000 	ldr	r2, [r2]
  5b137c:	e3520000 	cmp	r2, #0	; 0x0
  5b1380:	e5830000 	str	r0, [r3]
  5b1384:	1a00003f 	bne	5b1488 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1a8>
  5b1388:	e301014a 	movw	r0, #4426	; 0x114a
  5b138c:	eb00052c 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b1390:	e28d400c 	add	r4, sp, #12	; 0xc
  5b1394:	e5970000 	ldr	r0, [r7]
  5b1398:	e1a01004 	mov	r1, r4
  5b139c:	e3a03000 	mov	r3, #0	; 0x0
  5b13a0:	e5cd3010 	strb	r3, [sp, #16]
  5b13a4:	e5cd300d 	strb	r3, [sp, #13]
  5b13a8:	e3a03001 	mov	r3, #1	; 0x1
  5b13ac:	e5cd300c 	strb	r3, [sp, #12]
  5b13b0:	eb119c69 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b13b4:	e1a00004 	mov	r0, r4
  5b13b8:	eb119d42 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b13bc:	e28dd018 	add	sp, sp, #24	; 0x18
  5b13c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5b13c4:	e59f8100 	ldr	r8, [pc, #256]	; 5b14cc <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1ec>
  5b13c8:	e7943008 	ldr	r3, [r4, r8]
  5b13cc:	e5d33000 	ldrb	r3, [r3]
  5b13d0:	e3530000 	cmp	r3, #0	; 0x0
  5b13d4:	159f90f4 	ldrne	r9, [pc, #244]	; 5b14d0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b13d8:	1affffd2 	bne	5b1328 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x48>
  5b13dc:	e3073abc 	movw	r3, #31420	; 0x7abc
  5b13e0:	e59f90e8 	ldr	r9, [pc, #232]	; 5b14d0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1f0>
  5b13e4:	e3403001 	movt	r3, #1	; 0x1
  5b13e8:	e7923003 	ldr	r3, [r2, r3]
  5b13ec:	e593301c 	ldr	r3, [r3, #28]
  5b13f0:	e1a00003 	mov	r0, r3
  5b13f4:	e5933000 	ldr	r3, [r3]
  5b13f8:	e1a0e00f 	mov	lr, pc
  5b13fc:	e593f00c 	ldr	pc, [r3, #12]
  5b1400:	e7942009 	ldr	r2, [r4, r9]
  5b1404:	e30e3e7f 	movw	r3, #61055	; 0xee7f
  5b1408:	e3403036 	movt	r3, #54	; 0x36
  5b140c:	e5922000 	ldr	r2, [r2]
  5b1410:	e0622000 	rsb	r2, r2, r0
  5b1414:	e1520003 	cmp	r2, r3
  5b1418:	8affffc2 	bhi	5b1328 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x48>
  5b141c:	e59a300c 	ldr	r3, [sl, #12]
  5b1420:	e3730002 	cmn	r3, #2	; 0x2
  5b1424:	0a00001d 	beq	5b14a0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1c0>
  5b1428:	e3730003 	cmn	r3, #3	; 0x3
  5b142c:	0a00001b 	beq	5b14a0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1c0>
  5b1430:	e3530002 	cmp	r3, #2	; 0x2
  5b1434:	ca000004 	bgt	5b144c <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b1438:	e59f2094 	ldr	r2, [pc, #148]	; 5b14d4 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1f4>
  5b143c:	e7942002 	ldr	r2, [r4, r2]
  5b1440:	e5922000 	ldr	r2, [r2]
  5b1444:	e3520000 	cmp	r2, #0	; 0x0
  5b1448:	0a000018 	beq	5b14b0 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x1d0>
  5b144c:	e5970000 	ldr	r0, [r7]
  5b1450:	e1a0100d 	mov	r1, sp
  5b1454:	e3530002 	cmp	r3, #2	; 0x2
  5b1458:	d3a03000 	movle	r3, #0	; 0x0
  5b145c:	c3a03001 	movgt	r3, #1	; 0x1
  5b1460:	e5cd3004 	strb	r3, [sp, #4]
  5b1464:	e3a03001 	mov	r3, #1	; 0x1
  5b1468:	e5cd3000 	strb	r3, [sp]
  5b146c:	e3a03000 	mov	r3, #0	; 0x0
  5b1470:	e5cd3001 	strb	r3, [sp, #1]
  5b1474:	eb119c38 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1478:	e1a0000d 	mov	r0, sp
  5b147c:	e1a0400d 	mov	r4, sp
  5b1480:	eb119d10 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b1484:	eaffffcc 	b	5b13bc <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0xdc>
  5b1488:	ebf70302 	bl	372098 <_ZN3glf19AndroidGetWifiStateEv>
  5b148c:	e3500000 	cmp	r0, #0	; 0x0
  5b1490:	1affffbe 	bne	5b1390 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0xb0>
  5b1494:	e301014b 	movw	r0, #4427	; 0x114b
  5b1498:	eb0004e9 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b149c:	eaffffbb 	b	5b1390 <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0xb0>
  5b14a0:	e301014b 	movw	r0, #4427	; 0x114b
  5b14a4:	eb0004e6 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b14a8:	e59a300c 	ldr	r3, [sl, #12]
  5b14ac:	eaffffe6 	b	5b144c <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b14b0:	e301014a 	movw	r0, #4426	; 0x114a
  5b14b4:	eb0004e2 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5b14b8:	e59a300c 	ldr	r3, [sl, #12]
  5b14bc:	eaffffe2 	b	5b144c <_Z25NativeCheckCashStoreStateRKN7gameswf12FunctionCallE+0x16c>
  5b14c0:	008d41b4 	.word	0x008d41b4
  5b14c4:	00002790 	.word	0x00002790
  5b14c8:	000047e0 	.word	0x000047e0
  5b14cc:	00003da0 	.word	0x00003da0
  5b14d0:	00000aa0 	.word	0x00000aa0
  5b14d4:	0000197c 	.word	0x0000197c
