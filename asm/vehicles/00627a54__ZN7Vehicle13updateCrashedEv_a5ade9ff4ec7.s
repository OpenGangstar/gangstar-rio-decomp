/* _ZN7Vehicle13updateCrashedEv
 * Vehicle::updateCrashed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5125
 * Address: 0x00627a54  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5125
 * Status: analysis listing
 */

00627a54 <_ZN7Vehicle13updateCrashedEv>:
  627a54:	e92d4010 	push	{r4, lr}
  627a58:	e5d03394 	ldrb	r3, [r0, #916]
  627a5c:	e24dd018 	sub	sp, sp, #24	; 0x18
  627a60:	e1a04000 	mov	r4, r0
  627a64:	e3530000 	cmp	r3, #0	; 0x0
  627a68:	0a000015 	beq	627ac4 <_ZN7Vehicle13updateCrashedEv+0x70>
  627a6c:	e5903518 	ldr	r3, [r0, #1304]
  627a70:	e3130702 	tst	r3, #524288	; 0x80000
  627a74:	1a000014 	bne	627acc <_ZN7Vehicle13updateCrashedEv+0x78>
  627a78:	e5903000 	ldr	r3, [r0]
  627a7c:	e1a01004 	mov	r1, r4
  627a80:	e1a0000d 	mov	r0, sp
  627a84:	e1a0e00f 	mov	lr, pc
  627a88:	e593f078 	ldr	pc, [r3, #120]
  627a8c:	e5943518 	ldr	r3, [r4, #1304]
  627a90:	ed9d7a01 	flds	s14, [sp, #4]
  627a94:	eddd7a02 	flds	s15, [sp, #8]
  627a98:	eddd6a00 	flds	s13, [sp]
  627a9c:	e3833702 	orr	r3, r3, #524288	; 0x80000
  627aa0:	ee162a90 	fmrs	r2, s13
  627aa4:	e5843518 	str	r3, [r4, #1304]
  627aa8:	e5842534 	str	r2, [r4, #1332]
  627aac:	ee172a10 	fmrs	r2, s14
  627ab0:	e5842538 	str	r2, [r4, #1336]
  627ab4:	ee172a90 	fmrs	r2, s15
  627ab8:	e584253c 	str	r2, [r4, #1340]
  627abc:	e3a03000 	mov	r3, #0	; 0x0
  627ac0:	e5c43394 	strb	r3, [r4, #916]
  627ac4:	e28dd018 	add	sp, sp, #24	; 0x18
  627ac8:	e8bd8010 	pop	{r4, pc}
  627acc:	e5903000 	ldr	r3, [r0]
  627ad0:	e1a01004 	mov	r1, r4
  627ad4:	e28d000c 	add	r0, sp, #12	; 0xc
  627ad8:	e1a0e00f 	mov	lr, pc
  627adc:	e593f078 	ldr	pc, [r3, #120]
  627ae0:	ed9d7a04 	flds	s14, [sp, #16]
  627ae4:	edd47ae3 	flds	s15, [r4, #908]
  627ae8:	ee677a27 	fmuls	s15, s14, s15
  627aec:	edd46ae2 	flds	s13, [r4, #904]
  627af0:	ed9d6a03 	flds	s12, [sp, #12]
  627af4:	ed947ae4 	flds	s14, [r4, #912]
  627af8:	ee467a26 	fmacs	s15, s12, s13
  627afc:	eddd6a05 	flds	s13, [sp, #20]
  627b00:	ee467a87 	fmacs	s15, s13, s14
  627b04:	eef57ac0 	fcmpezs	s15
  627b08:	eef1fa10 	fmstat
  627b0c:	45943518 	ldrmi	r3, [r4, #1304]
  627b10:	43c33702 	bicmi	r3, r3, #524288	; 0x80000
  627b14:	45843518 	strmi	r3, [r4, #1304]
  627b18:	eaffffe7 	b	627abc <_ZN7Vehicle13updateCrashedEv+0x68>
