/* _ZN11CByteStream10ReadStringEv
 * CByteStream::ReadString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22507
 * Address: 0x00533a54  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22507
 * Status: analysis listing
 */

00533a54 <_ZN11CByteStream10ReadStringEv>:
  533a54:	e92d4010 	push	{r4, lr}
  533a58:	e5d03034 	ldrb	r3, [r0, #52]
  533a5c:	e1a04000 	mov	r4, r0
  533a60:	e3530000 	cmp	r3, #0	; 0x0
  533a64:	0a00000c 	beq	533a9c <_ZN11CByteStream10ReadStringEv+0x48>
  533a68:	e5d03035 	ldrb	r3, [r0, #53]
  533a6c:	e3530000 	cmp	r3, #0	; 0x0
  533a70:	0a000004 	beq	533a88 <_ZN11CByteStream10ReadStringEv+0x34>
  533a74:	ebfffe15 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533a78:	e59f303c 	ldr	r3, [pc, #60]	; 533abc <_ZN11CByteStream10ReadStringEv+0x68>
  533a7c:	e79f3003 	ldr	r3, [pc, r3]
  533a80:	e1a00003 	mov	r0, r3
  533a84:	e8bd8010 	pop	{r4, pc}
  533a88:	ebfffe10 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533a8c:	e1a01000 	mov	r1, r0
  533a90:	e1a00004 	mov	r0, r4
  533a94:	e8bd4010 	pop	{r4, lr}
  533a98:	ea000550 	b	534fe0 <_ZN11CByteStream10GetStringCEi>
  533a9c:	ebfffe0b 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533aa0:	e59f3018 	ldr	r3, [pc, #24]	; 533ac0 <_ZN11CByteStream10ReadStringEv+0x6c>
  533aa4:	e594200c 	ldr	r2, [r4, #12]
  533aa8:	e79f3003 	ldr	r3, [pc, r3]
  533aac:	e0822000 	add	r2, r2, r0
  533ab0:	e1a00003 	mov	r0, r3
  533ab4:	e584200c 	str	r2, [r4, #12]
  533ab8:	e8bd8010 	pop	{r4, pc}
  533abc:	00955d50 	.word	0x00955d50
  533ac0:	00955d24 	.word	0x00955d24
