/* _ZN4Data9ActorStop4readEP11IStreamBase
 * Data::ActorStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27118
 * Address: 0x005f12c4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27118
 * Status: analysis listing
 */

005f12c4 <_ZN4Data9ActorStop4readEP11IStreamBase>:
  5f12c4:	e92d4070 	push	{r4, r5, r6, lr}
  5f12c8:	e1a04001 	mov	r4, r1
  5f12cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f12d0:	e2801004 	add	r1, r0, #4	; 0x4
  5f12d4:	e3a03000 	mov	r3, #0	; 0x0
  5f12d8:	e1a05000 	mov	r5, r0
  5f12dc:	e594c000 	ldr	ip, [r4]
  5f12e0:	e1a00004 	mov	r0, r4
  5f12e4:	e3a02004 	mov	r2, #4	; 0x4
  5f12e8:	e1a0e00f 	mov	lr, pc
  5f12ec:	e59cf014 	ldr	pc, [ip, #20]
  5f12f0:	e3a03001 	mov	r3, #1	; 0x1
  5f12f4:	e3530000 	cmp	r3, #0	; 0x0
  5f12f8:	e58d3000 	str	r3, [sp]
  5f12fc:	1a00000f 	bne	5f1340 <_ZN4Data9ActorStop4readEP11IStreamBase+0x7c>
  5f1300:	e2853005 	add	r3, r5, #5	; 0x5
  5f1304:	e2852006 	add	r2, r5, #6	; 0x6
  5f1308:	e5d20001 	ldrb	r0, [r2, #1]
  5f130c:	e1530002 	cmp	r3, r2
  5f1310:	e5531001 	ldrb	r1, [r3, #-1]
  5f1314:	e0201001 	eor	r1, r0, r1
  5f1318:	e5431001 	strb	r1, [r3, #-1]
  5f131c:	e5d20001 	ldrb	r0, [r2, #1]
  5f1320:	e0211000 	eor	r1, r1, r0
  5f1324:	e5c21001 	strb	r1, [r2, #1]
  5f1328:	e5530001 	ldrb	r0, [r3, #-1]
  5f132c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1330:	e0211000 	eor	r1, r1, r0
  5f1334:	e5431001 	strb	r1, [r3, #-1]
  5f1338:	e2833001 	add	r3, r3, #1	; 0x1
  5f133c:	3afffff1 	bcc	5f1308 <_ZN4Data9ActorStop4readEP11IStreamBase+0x44>
  5f1340:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1344:	e3a02004 	mov	r2, #4	; 0x4
  5f1348:	e3a03000 	mov	r3, #0	; 0x0
  5f134c:	e594c000 	ldr	ip, [r4]
  5f1350:	e1a00004 	mov	r0, r4
  5f1354:	e1a01006 	mov	r1, r6
  5f1358:	e1a0e00f 	mov	lr, pc
  5f135c:	e59cf014 	ldr	pc, [ip, #20]
  5f1360:	e2855008 	add	r5, r5, #8	; 0x8
  5f1364:	e1a00006 	mov	r0, r6
  5f1368:	eb00938c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f136c:	e59d1004 	ldr	r1, [sp, #4]
  5f1370:	e1a00005 	mov	r0, r5
  5f1374:	ebfd5d6b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1378:	e1a00005 	mov	r0, r5
  5f137c:	eb009ad8 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1380:	e59d2004 	ldr	r2, [sp, #4]
  5f1384:	e3a03000 	mov	r3, #0	; 0x0
  5f1388:	e1a01000 	mov	r1, r0
  5f138c:	e1a00004 	mov	r0, r4
  5f1390:	ebf67822 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1394:	e28dd008 	add	sp, sp, #8	; 0x8
  5f1398:	e8bd8070 	pop	{r4, r5, r6, pc}
