/* _ZN11CDrivingHud15toggleCarButtonEb
 * CDrivingHud::toggleCarButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31854
 * Address: 0x003f2bfc  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31854
 * Status: analysis listing
 */

003f2bfc <_ZN11CDrivingHud15toggleCarButtonEb>:
  3f2bfc:	e92d40d0 	push	{r4, r6, r7, lr}
  3f2c00:	e5d03004 	ldrb	r3, [r0, #4]
  3f2c04:	e1a04000 	mov	r4, r0
  3f2c08:	e3530000 	cmp	r3, #0	; 0x0
  3f2c0c:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2c10:	e3510000 	cmp	r1, #0	; 0x0
  3f2c14:	0a000019 	beq	3f2c80 <_ZN11CDrivingHud15toggleCarButtonEb+0x84>
  3f2c18:	e1c020d8 	ldrd	r2, [r0, #8]
  3f2c1c:	e3a06902 	mov	r6, #32768	; 0x8000
  3f2c20:	e3a07000 	mov	r7, #0	; 0x0
  3f2c24:	e0020006 	and	r0, r2, r6
  3f2c28:	e0031007 	and	r1, r3, r7
  3f2c2c:	e190c001 	orrs	ip, r0, r1
  3f2c30:	1a000033 	bne	3f2d04 <_ZN11CDrivingHud15toggleCarButtonEb+0x108>
  3f2c34:	e3a06802 	mov	r6, #131072	; 0x20000
  3f2c38:	e3a07000 	mov	r7, #0	; 0x0
  3f2c3c:	e0020006 	and	r0, r2, r6
  3f2c40:	e0031007 	and	r1, r3, r7
  3f2c44:	e190c001 	orrs	ip, r0, r1
  3f2c48:	1a00001f 	bne	3f2ccc <_ZN11CDrivingHud15toggleCarButtonEb+0xd0>
  3f2c4c:	e3a06602 	mov	r6, #2097152	; 0x200000
  3f2c50:	e3a07000 	mov	r7, #0	; 0x0
  3f2c54:	e0020006 	and	r0, r2, r6
  3f2c58:	e0031007 	and	r1, r3, r7
  3f2c5c:	e1903001 	orrs	r3, r0, r1
  3f2c60:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2c64:	e5943010 	ldr	r3, [r4, #16]
  3f2c68:	e593307c 	ldr	r3, [r3, #124]
  3f2c6c:	e1a00003 	mov	r0, r3
  3f2c70:	e5933000 	ldr	r3, [r3]
  3f2c74:	e1a0e00f 	mov	lr, pc
  3f2c78:	e593f014 	ldr	pc, [r3, #20]
  3f2c7c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2c80:	e5903010 	ldr	r3, [r0, #16]
  3f2c84:	e5933040 	ldr	r3, [r3, #64]
  3f2c88:	e1a00003 	mov	r0, r3
  3f2c8c:	e5933000 	ldr	r3, [r3]
  3f2c90:	e1a0e00f 	mov	lr, pc
  3f2c94:	e593f010 	ldr	pc, [r3, #16]
  3f2c98:	e5943010 	ldr	r3, [r4, #16]
  3f2c9c:	e5933074 	ldr	r3, [r3, #116]
  3f2ca0:	e1a00003 	mov	r0, r3
  3f2ca4:	e5933000 	ldr	r3, [r3]
  3f2ca8:	e1a0e00f 	mov	lr, pc
  3f2cac:	e593f010 	ldr	pc, [r3, #16]
  3f2cb0:	e5943010 	ldr	r3, [r4, #16]
  3f2cb4:	e593307c 	ldr	r3, [r3, #124]
  3f2cb8:	e1a00003 	mov	r0, r3
  3f2cbc:	e5933000 	ldr	r3, [r3]
  3f2cc0:	e1a0e00f 	mov	lr, pc
  3f2cc4:	e593f010 	ldr	pc, [r3, #16]
  3f2cc8:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2ccc:	e5943010 	ldr	r3, [r4, #16]
  3f2cd0:	e3a06602 	mov	r6, #2097152	; 0x200000
  3f2cd4:	e3a07000 	mov	r7, #0	; 0x0
  3f2cd8:	e5933074 	ldr	r3, [r3, #116]
  3f2cdc:	e1a00003 	mov	r0, r3
  3f2ce0:	e5933000 	ldr	r3, [r3]
  3f2ce4:	e1a0e00f 	mov	lr, pc
  3f2ce8:	e593f014 	ldr	pc, [r3, #20]
  3f2cec:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2cf0:	e0020006 	and	r0, r2, r6
  3f2cf4:	e0031007 	and	r1, r3, r7
  3f2cf8:	e1903001 	orrs	r3, r0, r1
  3f2cfc:	08bd80d0 	popeq	{r4, r6, r7, pc}
  3f2d00:	eaffffd7 	b	3f2c64 <_ZN11CDrivingHud15toggleCarButtonEb+0x68>
  3f2d04:	e5943010 	ldr	r3, [r4, #16]
  3f2d08:	e5933040 	ldr	r3, [r3, #64]
  3f2d0c:	e1a00003 	mov	r0, r3
  3f2d10:	e5933000 	ldr	r3, [r3]
  3f2d14:	e1a0e00f 	mov	lr, pc
  3f2d18:	e593f014 	ldr	pc, [r3, #20]
  3f2d1c:	e1c420d8 	ldrd	r2, [r4, #8]
  3f2d20:	eaffffc3 	b	3f2c34 <_ZN11CDrivingHud15toggleCarButtonEb+0x38>
