/* _ZN4Data17ActorRequestToken4readEP11IStreamBase
 * Data::ActorRequestToken::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20734
 * Address: 0x005ef6a4  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorRequestToken
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20734
 * Status: analysis listing
 */

005ef6a4 <_ZN4Data17ActorRequestToken4readEP11IStreamBase>:
  5ef6a4:	e1a03001 	mov	r3, r1
  5ef6a8:	e3a02004 	mov	r2, #4	; 0x4
  5ef6ac:	e92d4010 	push	{r4, lr}
  5ef6b0:	e1a04000 	mov	r4, r0
  5ef6b4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef6b8:	e1a00001 	mov	r0, r1
  5ef6bc:	e593c000 	ldr	ip, [r3]
  5ef6c0:	e2841004 	add	r1, r4, #4	; 0x4
  5ef6c4:	e3a03000 	mov	r3, #0	; 0x0
  5ef6c8:	e1a0e00f 	mov	lr, pc
  5ef6cc:	e59cf014 	ldr	pc, [ip, #20]
  5ef6d0:	e3a03001 	mov	r3, #1	; 0x1
  5ef6d4:	e3530000 	cmp	r3, #0	; 0x0
  5ef6d8:	e58d3004 	str	r3, [sp, #4]
  5ef6dc:	1a00000f 	bne	5ef720 <_ZN4Data17ActorRequestToken4readEP11IStreamBase+0x7c>
  5ef6e0:	e2843006 	add	r3, r4, #6	; 0x6
  5ef6e4:	e2844005 	add	r4, r4, #5	; 0x5
  5ef6e8:	e5d31001 	ldrb	r1, [r3, #1]
  5ef6ec:	e1540003 	cmp	r4, r3
  5ef6f0:	e5542001 	ldrb	r2, [r4, #-1]
  5ef6f4:	e0212002 	eor	r2, r1, r2
  5ef6f8:	e5442001 	strb	r2, [r4, #-1]
  5ef6fc:	e5d31001 	ldrb	r1, [r3, #1]
  5ef700:	e0222001 	eor	r2, r2, r1
  5ef704:	e5c32001 	strb	r2, [r3, #1]
  5ef708:	e5541001 	ldrb	r1, [r4, #-1]
  5ef70c:	e2433001 	sub	r3, r3, #1	; 0x1
  5ef710:	e0222001 	eor	r2, r2, r1
  5ef714:	e5442001 	strb	r2, [r4, #-1]
  5ef718:	e2844001 	add	r4, r4, #1	; 0x1
  5ef71c:	3afffff1 	bcc	5ef6e8 <_ZN4Data17ActorRequestToken4readEP11IStreamBase+0x44>
  5ef720:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef724:	e8bd8010 	pop	{r4, pc}
