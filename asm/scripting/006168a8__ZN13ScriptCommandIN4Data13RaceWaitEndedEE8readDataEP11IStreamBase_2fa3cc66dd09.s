/* _ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::RaceWaitEnded>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35157
 * Address: 0x006168a8  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35157
 * Status: analysis listing
 */

006168a8 <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase>:
  6168a8:	e1a03001 	mov	r3, r1
  6168ac:	e3a02004 	mov	r2, #4	; 0x4
  6168b0:	e92d4010 	push	{r4, lr}
  6168b4:	e1a04000 	mov	r4, r0
  6168b8:	e24dd008 	sub	sp, sp, #8	; 0x8
  6168bc:	e1a00001 	mov	r0, r1
  6168c0:	e593c000 	ldr	ip, [r3]
  6168c4:	e284100c 	add	r1, r4, #12	; 0xc
  6168c8:	e3a03000 	mov	r3, #0	; 0x0
  6168cc:	e1a0e00f 	mov	lr, pc
  6168d0:	e59cf014 	ldr	pc, [ip, #20]
  6168d4:	e3a03001 	mov	r3, #1	; 0x1
  6168d8:	e3530000 	cmp	r3, #0	; 0x0
  6168dc:	e58d3004 	str	r3, [sp, #4]
  6168e0:	1a00000f 	bne	616924 <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase+0x7c>
  6168e4:	e284300e 	add	r3, r4, #14	; 0xe
  6168e8:	e284400d 	add	r4, r4, #13	; 0xd
  6168ec:	e5d31001 	ldrb	r1, [r3, #1]
  6168f0:	e1540003 	cmp	r4, r3
  6168f4:	e5542001 	ldrb	r2, [r4, #-1]
  6168f8:	e0212002 	eor	r2, r1, r2
  6168fc:	e5442001 	strb	r2, [r4, #-1]
  616900:	e5d31001 	ldrb	r1, [r3, #1]
  616904:	e0222001 	eor	r2, r2, r1
  616908:	e5c32001 	strb	r2, [r3, #1]
  61690c:	e5541001 	ldrb	r1, [r4, #-1]
  616910:	e2433001 	sub	r3, r3, #1	; 0x1
  616914:	e0222001 	eor	r2, r2, r1
  616918:	e5442001 	strb	r2, [r4, #-1]
  61691c:	e2844001 	add	r4, r4, #1	; 0x1
  616920:	3afffff1 	bcc	6168ec <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase+0x44>
  616924:	e28dd008 	add	sp, sp, #8	; 0x8
  616928:	e8bd8010 	pop	{r4, pc}
