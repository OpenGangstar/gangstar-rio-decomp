/* _ZN10HitWarningC1EP7ASpritei
 * HitWarning::HitWarning(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1694
 * Address: 0x00431e60  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1694
 * Status: analysis listing
 */

00431e60 <_ZN10HitWarningC1EP7ASpritei>:
  431e60:	e92d4070 	push	{r4, r5, r6, lr}
  431e64:	e3a03001 	mov	r3, #1	; 0x1
  431e68:	e59f6060 	ldr	r6, [pc, #96]	; 431ed0 <_ZN10HitWarningC1EP7ASpritei+0x70>
  431e6c:	e1a04000 	mov	r4, r0
  431e70:	e1a05002 	mov	r5, r2
  431e74:	eb0000e4 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  431e78:	e59f3054 	ldr	r3, [pc, #84]	; 431ed4 <_ZN10HitWarningC1EP7ASpritei+0x74>
  431e7c:	e08f6006 	add	r6, pc, r6
  431e80:	e2852003 	add	r2, r5, #3	; 0x3
  431e84:	e2851001 	add	r1, r5, #1	; 0x1
  431e88:	e5842084 	str	r2, [r4, #132]
  431e8c:	e3a02000 	mov	r2, #0	; 0x0
  431e90:	e7963003 	ldr	r3, [r6, r3]
  431e94:	e1a00004 	mov	r0, r4
  431e98:	e584107c 	str	r1, [r4, #124]
  431e9c:	e5842074 	str	r2, [r4, #116]
  431ea0:	e2831080 	add	r1, r3, #128	; 0x80
  431ea4:	e5842068 	str	r2, [r4, #104]
  431ea8:	e584100c 	str	r1, [r4, #12]
  431eac:	e2831008 	add	r1, r3, #8	; 0x8
  431eb0:	e584206c 	str	r2, [r4, #108]
  431eb4:	e2833060 	add	r3, r3, #96	; 0x60
  431eb8:	e884000a 	stm	r4, {r1, r3}
  431ebc:	e2853002 	add	r3, r5, #2	; 0x2
  431ec0:	e5842070 	str	r2, [r4, #112]
  431ec4:	e5843080 	str	r3, [r4, #128]
  431ec8:	e5845078 	str	r5, [r4, #120]
  431ecc:	e8bd8070 	pop	{r4, r5, r6, pc}
  431ed0:	00a53628 	.word	0x00a53628
  431ed4:	00002f7c 	.word	0x00002f7c
