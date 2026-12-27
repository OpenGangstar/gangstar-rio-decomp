/* _ZN11DataSharing12charToStringEPKc
 * DataSharing::charToString(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2895
 * Address: 0x0037fc08  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2895
 * Status: analysis listing
 */

0037fc08 <_ZN11DataSharing12charToStringEPKc>:
  37fc08:	e59f30b8 	ldr	r3, [pc, #184]	; 37fcc8 <_ZN11DataSharing12charToStringEPKc+0xc0>
  37fc0c:	e3002006 	movw	r2, #6	; 0x6
  37fc10:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  37fc14:	e79f5003 	ldr	r5, [pc, r3]
  37fc18:	e24dd00c 	sub	sp, sp, #12	; 0xc
  37fc1c:	e1a07000 	mov	r7, r0
  37fc20:	e5953000 	ldr	r3, [r5]
  37fc24:	e28d4008 	add	r4, sp, #8	; 0x8
  37fc28:	e3402001 	movt	r2, #1	; 0x1
  37fc2c:	e3a06000 	mov	r6, #0	; 0x0
  37fc30:	e1a00003 	mov	r0, r3
  37fc34:	e5246004 	str	r6, [r4, #-4]!
  37fc38:	e1a01004 	mov	r1, r4
  37fc3c:	e5933000 	ldr	r3, [r3]
  37fc40:	e1a0e00f 	mov	lr, pc
  37fc44:	e593f018 	ldr	pc, [r3, #24]
  37fc48:	e3700002 	cmn	r0, #2	; 0x2
  37fc4c:	0a000009 	beq	37fc78 <_ZN11DataSharing12charToStringEPKc+0x70>
  37fc50:	e59d3004 	ldr	r3, [sp, #4]
  37fc54:	e1a01007 	mov	r1, r7
  37fc58:	e1a00003 	mov	r0, r3
  37fc5c:	e5933000 	ldr	r3, [r3]
  37fc60:	e1a0e00f 	mov	lr, pc
  37fc64:	e593f29c 	ldr	pc, [r3, #668]
  37fc68:	e1a04000 	mov	r4, r0
  37fc6c:	e1a00004 	mov	r0, r4
  37fc70:	e28dd00c 	add	sp, sp, #12	; 0xc
  37fc74:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  37fc78:	e5953000 	ldr	r3, [r5]
  37fc7c:	e1a01004 	mov	r1, r4
  37fc80:	e1a02006 	mov	r2, r6
  37fc84:	e1a00003 	mov	r0, r3
  37fc88:	e5933000 	ldr	r3, [r3]
  37fc8c:	e1a0e00f 	mov	lr, pc
  37fc90:	e593f010 	ldr	pc, [r3, #16]
  37fc94:	e59d3004 	ldr	r3, [sp, #4]
  37fc98:	e1a01007 	mov	r1, r7
  37fc9c:	e1a00003 	mov	r0, r3
  37fca0:	e5933000 	ldr	r3, [r3]
  37fca4:	e1a0e00f 	mov	lr, pc
  37fca8:	e593f29c 	ldr	pc, [r3, #668]
  37fcac:	e5953000 	ldr	r3, [r5]
  37fcb0:	e1a04000 	mov	r4, r0
  37fcb4:	e1a00003 	mov	r0, r3
  37fcb8:	e5933000 	ldr	r3, [r3]
  37fcbc:	e1a0e00f 	mov	lr, pc
  37fcc0:	e593f014 	ldr	pc, [r3, #20]
  37fcc4:	eaffffe8 	b	37fc6c <_ZN11DataSharing12charToStringEPKc+0x64>
  37fcc8:	00b08954 	.word	0x00b08954
