/* _ZN3Map5cleanEv
 * Map::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17368
 * Address: 0x00433a20  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17368
 * Status: analysis listing
 */

00433a20 <_ZN3Map5cleanEv>:
  433a20:	e92d4010 	push	{r4, lr}
  433a24:	e5903000 	ldr	r3, [r0]
  433a28:	e24dd008 	sub	sp, sp, #8	; 0x8
  433a2c:	e1a04000 	mov	r4, r0
  433a30:	e3530000 	cmp	r3, #0	; 0x0
  433a34:	0a000018 	beq	433a9c <_ZN3Map5cleanEv+0x7c>
  433a38:	e59f2064 	ldr	r2, [pc, #100]	; 433aa4 <_ZN3Map5cleanEv+0x84>
  433a3c:	e79f2002 	ldr	r2, [pc, r2]
  433a40:	e5920000 	ldr	r0, [r2]
  433a44:	e3500000 	cmp	r0, #0	; 0x0
  433a48:	0a00000e 	beq	433a88 <_ZN3Map5cleanEv+0x68>
  433a4c:	e3071abc 	movw	r1, #31420	; 0x7abc
  433a50:	e30f2eee 	movw	r2, #65262	; 0xfeee
  433a54:	e3401001 	movt	r1, #1	; 0x1
  433a58:	e34f2eee 	movt	r2, #65262	; 0xfeee
  433a5c:	e7901001 	ldr	r1, [r0, r1]
  433a60:	e1510002 	cmp	r1, r2
  433a64:	13510000 	cmpne	r1, #0	; 0x0
  433a68:	0a000006 	beq	433a88 <_ZN3Map5cleanEv+0x68>
  433a6c:	e5912008 	ldr	r2, [r1, #8]
  433a70:	e3520000 	cmp	r2, #0	; 0x0
  433a74:	0a000003 	beq	433a88 <_ZN3Map5cleanEv+0x68>
  433a78:	e59200c8 	ldr	r0, [r2, #200]
  433a7c:	e1a01004 	mov	r1, r4
  433a80:	eb0ca270 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  433a84:	e5943000 	ldr	r3, [r4]
  433a88:	e28d0008 	add	r0, sp, #8	; 0x8
  433a8c:	e3a02000 	mov	r2, #0	; 0x0
  433a90:	e5842000 	str	r2, [r4]
  433a94:	e5203004 	str	r3, [r0, #-4]!
  433a98:	ebff03c3 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  433a9c:	e28dd008 	add	sp, sp, #8	; 0x8
  433aa0:	e8bd8010 	pop	{r4, pc}
  433aa4:	00a56248 	.word	0x00a56248
