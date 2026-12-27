/* _ZN10HitWarningC2EP7ASpritei
 * HitWarning::HitWarning(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10167
 * Address: 0x00431de8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10167
 * Status: analysis listing
 */

00431de8 <_ZN10HitWarningC2EP7ASpritei>:
  431de8:	e92d4070 	push	{r4, r5, r6, lr}
  431dec:	e3a03001 	mov	r3, #1	; 0x1
  431df0:	e59f6060 	ldr	r6, [pc, #96]	; 431e58 <_ZN10HitWarningC2EP7ASpritei+0x70>
  431df4:	e1a04000 	mov	r4, r0
  431df8:	e1a05002 	mov	r5, r2
  431dfc:	eb000102 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  431e00:	e59f3054 	ldr	r3, [pc, #84]	; 431e5c <_ZN10HitWarningC2EP7ASpritei+0x74>
  431e04:	e08f6006 	add	r6, pc, r6
  431e08:	e2852003 	add	r2, r5, #3	; 0x3
  431e0c:	e2851001 	add	r1, r5, #1	; 0x1
  431e10:	e5842084 	str	r2, [r4, #132]
  431e14:	e3a02000 	mov	r2, #0	; 0x0
  431e18:	e7963003 	ldr	r3, [r6, r3]
  431e1c:	e1a00004 	mov	r0, r4
  431e20:	e584107c 	str	r1, [r4, #124]
  431e24:	e5842074 	str	r2, [r4, #116]
  431e28:	e2831080 	add	r1, r3, #128	; 0x80
  431e2c:	e5842068 	str	r2, [r4, #104]
  431e30:	e584100c 	str	r1, [r4, #12]
  431e34:	e2831008 	add	r1, r3, #8	; 0x8
  431e38:	e584206c 	str	r2, [r4, #108]
  431e3c:	e2833060 	add	r3, r3, #96	; 0x60
  431e40:	e884000a 	stm	r4, {r1, r3}
  431e44:	e2853002 	add	r3, r5, #2	; 0x2
  431e48:	e5842070 	str	r2, [r4, #112]
  431e4c:	e5843080 	str	r3, [r4, #128]
  431e50:	e5845078 	str	r5, [r4, #120]
  431e54:	e8bd8070 	pop	{r4, r5, r6, pc}
  431e58:	00a536a0 	.word	0x00a536a0
  431e5c:	00002f7c 	.word	0x00002f7c
