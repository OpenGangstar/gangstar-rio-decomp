/* _ZN8ThrowBarC1EP7ASpriteiii
 * ThrowBar::ThrowBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18638
 * Address: 0x0043bc70  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18638
 * Status: analysis listing
 */

0043bc70 <_ZN8ThrowBarC1EP7ASpriteiii>:
  43bc70:	e92d4030 	push	{r4, r5, lr}
  43bc74:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43bc78:	e3e0c000 	mvn	ip, #0	; 0x0
  43bc7c:	e59f5050 	ldr	r5, [pc, #80]	; 43bcd4 <_ZN8ThrowBarC1EP7ASpriteiii+0x64>
  43bc80:	e58dc004 	str	ip, [sp, #4]
  43bc84:	e1a04000 	mov	r4, r0
  43bc88:	e59dc018 	ldr	ip, [sp, #24]
  43bc8c:	e08f5005 	add	r5, pc, r5
  43bc90:	e58dc000 	str	ip, [sp]
  43bc94:	ebffb8b3 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  43bc98:	e59f3038 	ldr	r3, [pc, #56]	; 43bcd8 <_ZN8ThrowBarC1EP7ASpriteiii+0x68>
  43bc9c:	eddf7a0b 	flds	s15, [pc, #44]
  43bca0:	e3a02000 	mov	r2, #0	; 0x0
  43bca4:	e1a00004 	mov	r0, r4
  43bca8:	e5842038 	str	r2, [r4, #56]
  43bcac:	edc47a33 	fsts	s15, [r4, #204]
  43bcb0:	e7953003 	ldr	r3, [r5, r3]
  43bcb4:	e2832080 	add	r2, r3, #128	; 0x80
  43bcb8:	e584200c 	str	r2, [r4, #12]
  43bcbc:	e2832008 	add	r2, r3, #8	; 0x8
  43bcc0:	e2833060 	add	r3, r3, #96	; 0x60
  43bcc4:	e884000c 	stm	r4, {r2, r3}
  43bcc8:	e28dd00c 	add	sp, sp, #12	; 0xc
  43bccc:	e8bd8030 	pop	{r4, r5, pc}
  43bcd0:	00000000 	.word	0x00000000
  43bcd4:	00a49818 	.word	0x00a49818
  43bcd8:	00003584 	.word	0x00003584
