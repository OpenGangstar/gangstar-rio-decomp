/* _ZN10CFlyingHud15toggleCarButtonEb
 * CFlyingHud::toggleCarButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26697
 * Address: 0x003f3eac  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26697
 * Status: analysis listing
 */

003f3eac <_ZN10CFlyingHud15toggleCarButtonEb>:
  3f3eac:	e92d40d0 	push	{r4, r6, r7, lr}
  3f3eb0:	e5d03004 	ldrb	r3, [r0, #4]
  3f3eb4:	e1a04000 	mov	r4, r0
  3f3eb8:	e3530000 	cmp	r3, #0	; 0x0
  3f3ebc:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f3ec0:	e3510000 	cmp	r1, #0	; 0x0
  3f3ec4:	0a000019 	beq	3f3f30 <_ZN10CFlyingHud15toggleCarButtonEb+0x84>
  3f3ec8:	e1c020d8 	ldrd	r2, [r0, #8]
  3f3ecc:	e3a06902 	mov	r6, #32768	; 0x8000
  3f3ed0:	e3a07000 	mov	r7, #0	; 0x0
  3f3ed4:	e0020006 	and	r0, r2, r6
  3f3ed8:	e0031007 	and	r1, r3, r7
  3f3edc:	e190c001 	orrs	ip, r0, r1
  3f3ee0:	1a000033 	bne	3f3fb4 <_ZN10CFlyingHud15toggleCarButtonEb+0x108>
  3f3ee4:	e3a06802 	mov	r6, #131072	; 0x20000
  3f3ee8:	e3a07000 	mov	r7, #0	; 0x0
  3f3eec:	e0020006 	and	r0, r2, r6
  3f3ef0:	e0031007 	and	r1, r3, r7
  3f3ef4:	e190c001 	orrs	ip, r0, r1
  3f3ef8:	1a00001f 	bne	3f3f7c <_ZN10CFlyingHud15toggleCarButtonEb+0xd0>
  3f3efc:	e3a06602 	mov	r6, #2097152	; 0x200000
  3f3f00:	e3a07000 	mov	r7, #0	; 0x0
  3f3f04:	e0020006 	and	r0, r2, r6
  3f3f08:	e0031007 	and	r1, r3, r7
  3f3f0c:	e1903001 	orrs	r3, r0, r1
  3f3f10:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f3f14:	e5943010 	ldr	r3, [r4, #16]
  3f3f18:	e593307c 	ldr	r3, [r3, #124]
  3f3f1c:	e1a00003 	mov	r0, r3
  3f3f20:	e5933000 	ldr	r3, [r3]
  3f3f24:	e1a0e00f 	mov	lr, pc
  3f3f28:	e593f014 	ldr	pc, [r3, #20]
  3f3f2c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f3f30:	e5903010 	ldr	r3, [r0, #16]
  3f3f34:	e5933040 	ldr	r3, [r3, #64]
  3f3f38:	e1a00003 	mov	r0, r3
  3f3f3c:	e5933000 	ldr	r3, [r3]
  3f3f40:	e1a0e00f 	mov	lr, pc
  3f3f44:	e593f010 	ldr	pc, [r3, #16]
  3f3f48:	e5943010 	ldr	r3, [r4, #16]
  3f3f4c:	e5933074 	ldr	r3, [r3, #116]
  3f3f50:	e1a00003 	mov	r0, r3
  3f3f54:	e5933000 	ldr	r3, [r3]
  3f3f58:	e1a0e00f 	mov	lr, pc
  3f3f5c:	e593f010 	ldr	pc, [r3, #16]
  3f3f60:	e5943010 	ldr	r3, [r4, #16]
  3f3f64:	e593307c 	ldr	r3, [r3, #124]
  3f3f68:	e1a00003 	mov	r0, r3
  3f3f6c:	e5933000 	ldr	r3, [r3]
  3f3f70:	e1a0e00f 	mov	lr, pc
  3f3f74:	e593f010 	ldr	pc, [r3, #16]
  3f3f78:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f3f7c:	e5943010 	ldr	r3, [r4, #16]
  3f3f80:	e3a06602 	mov	r6, #2097152	; 0x200000
  3f3f84:	e3a07000 	mov	r7, #0	; 0x0
  3f3f88:	e5933074 	ldr	r3, [r3, #116]
  3f3f8c:	e1a00003 	mov	r0, r3
  3f3f90:	e5933000 	ldr	r3, [r3]
  3f3f94:	e1a0e00f 	mov	lr, pc
  3f3f98:	e593f014 	ldr	pc, [r3, #20]
  3f3f9c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3fa0:	e0020006 	and	r0, r2, r6
  3f3fa4:	e0031007 	and	r1, r3, r7
  3f3fa8:	e1903001 	orrs	r3, r0, r1
  3f3fac:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f3fb0:	eaffffd7 	b	3f3f14 <_ZN10CFlyingHud15toggleCarButtonEb+0x68>
  3f3fb4:	e5943010 	ldr	r3, [r4, #16]
  3f3fb8:	e5933040 	ldr	r3, [r3, #64]
  3f3fbc:	e1a00003 	mov	r0, r3
  3f3fc0:	e5933000 	ldr	r3, [r3]
  3f3fc4:	e1a0e00f 	mov	lr, pc
  3f3fc8:	e593f014 	ldr	pc, [r3, #20]
  3f3fcc:	e1c420d8 	ldrd	r2, [r4, #8]
  3f3fd0:	eaffffc3 	b	3f3ee4 <_ZN10CFlyingHud15toggleCarButtonEb+0x38>
