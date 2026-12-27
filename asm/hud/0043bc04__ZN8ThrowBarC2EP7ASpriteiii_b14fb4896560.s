/* _ZN8ThrowBarC2EP7ASpriteiii
 * ThrowBar::ThrowBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24850
 * Address: 0x0043bc04  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24850
 * Status: analysis listing
 */

0043bc04 <_ZN8ThrowBarC2EP7ASpriteiii>:
  43bc04:	e92d4030 	push	{r4, r5, lr}
  43bc08:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43bc0c:	e3e0c000 	mvn	ip, #0	; 0x0
  43bc10:	e59f5050 	ldr	r5, [pc, #80]	; 43bc68 <_ZN8ThrowBarC2EP7ASpriteiii+0x64>
  43bc14:	e58dc004 	str	ip, [sp, #4]
  43bc18:	e1a04000 	mov	r4, r0
  43bc1c:	e59dc018 	ldr	ip, [sp, #24]
  43bc20:	e08f5005 	add	r5, pc, r5
  43bc24:	e58dc000 	str	ip, [sp]
  43bc28:	ebffb8ce 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  43bc2c:	e59f3038 	ldr	r3, [pc, #56]	; 43bc6c <_ZN8ThrowBarC2EP7ASpriteiii+0x68>
  43bc30:	eddf7a0b 	flds	s15, [pc, #44]
  43bc34:	e3a02000 	mov	r2, #0	; 0x0
  43bc38:	e1a00004 	mov	r0, r4
  43bc3c:	e5842038 	str	r2, [r4, #56]
  43bc40:	edc47a33 	fsts	s15, [r4, #204]
  43bc44:	e7953003 	ldr	r3, [r5, r3]
  43bc48:	e2832080 	add	r2, r3, #128	; 0x80
  43bc4c:	e584200c 	str	r2, [r4, #12]
  43bc50:	e2832008 	add	r2, r3, #8	; 0x8
  43bc54:	e2833060 	add	r3, r3, #96	; 0x60
  43bc58:	e884000c 	stm	r4, {r2, r3}
  43bc5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  43bc60:	e8bd8030 	pop	{r4, r5, pc}
  43bc64:	00000000 	.word	0x00000000
  43bc68:	00a49884 	.word	0x00a49884
  43bc6c:	00003584 	.word	0x00003584
