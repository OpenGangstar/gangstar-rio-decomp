/* _ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase
 * ScriptCommand<Data::GameSave>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27432
 * Address: 0x00617318  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27432
 * Status: analysis listing
 */

00617318 <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase>:
  617318:	e1a03001 	mov	r3, r1
  61731c:	e3a02004 	mov	r2, #4	; 0x4
  617320:	e92d4010 	push	{r4, lr}
  617324:	e1a04000 	mov	r4, r0
  617328:	e24dd008 	sub	sp, sp, #8	; 0x8
  61732c:	e1a00001 	mov	r0, r1
  617330:	e593c000 	ldr	ip, [r3]
  617334:	e284100c 	add	r1, r4, #12	; 0xc
  617338:	e3a03000 	mov	r3, #0	; 0x0
  61733c:	e1a0e00f 	mov	lr, pc
  617340:	e59cf014 	ldr	pc, [ip, #20]
  617344:	e3a03001 	mov	r3, #1	; 0x1
  617348:	e3530000 	cmp	r3, #0	; 0x0
  61734c:	e58d3004 	str	r3, [sp, #4]
  617350:	1a00000f 	bne	617394 <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase+0x7c>
  617354:	e284300e 	add	r3, r4, #14	; 0xe
  617358:	e284400d 	add	r4, r4, #13	; 0xd
  61735c:	e5d31001 	ldrb	r1, [r3, #1]
  617360:	e1540003 	cmp	r4, r3
  617364:	e5542001 	ldrb	r2, [r4, #-1]
  617368:	e0212002 	eor	r2, r1, r2
  61736c:	e5442001 	strb	r2, [r4, #-1]
  617370:	e5d31001 	ldrb	r1, [r3, #1]
  617374:	e0222001 	eor	r2, r2, r1
  617378:	e5c32001 	strb	r2, [r3, #1]
  61737c:	e5541001 	ldrb	r1, [r4, #-1]
  617380:	e2433001 	sub	r3, r3, #1	; 0x1
  617384:	e0222001 	eor	r2, r2, r1
  617388:	e5442001 	strb	r2, [r4, #-1]
  61738c:	e2844001 	add	r4, r4, #1	; 0x1
  617390:	3afffff1 	bcc	61735c <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase+0x44>
  617394:	e28dd008 	add	sp, sp, #8	; 0x8
  617398:	e8bd8010 	pop	{r4, pc}
