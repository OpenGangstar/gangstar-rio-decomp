/* _ZN9HealthBarC2EP7ASpriteiiii
 * HealthBar::HealthBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 242
 * Address: 0x00431a5c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 242
 * Status: analysis listing
 */

00431a5c <_ZN9HealthBarC2EP7ASpriteiiii>:
  431a5c:	e92d4030 	push	{r4, r5, lr}
  431a60:	e24dd00c 	sub	sp, sp, #12	; 0xc
  431a64:	e59f5040 	ldr	r5, [pc, #64]	; 431aac <_ZN9HealthBarC2EP7ASpriteiiii+0x50>
  431a68:	e1a04000 	mov	r4, r0
  431a6c:	e59dc018 	ldr	ip, [sp, #24]
  431a70:	e08f5005 	add	r5, pc, r5
  431a74:	e58dc000 	str	ip, [sp]
  431a78:	e59dc01c 	ldr	ip, [sp, #28]
  431a7c:	e58dc004 	str	ip, [sp, #4]
  431a80:	ebffe138 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  431a84:	e59f3024 	ldr	r3, [pc, #36]	; 431ab0 <_ZN9HealthBarC2EP7ASpriteiiii+0x54>
  431a88:	e1a00004 	mov	r0, r4
  431a8c:	e7953003 	ldr	r3, [r5, r3]
  431a90:	e2832080 	add	r2, r3, #128	; 0x80
  431a94:	e584200c 	str	r2, [r4, #12]
  431a98:	e2832008 	add	r2, r3, #8	; 0x8
  431a9c:	e2833060 	add	r3, r3, #96	; 0x60
  431aa0:	e884000c 	stm	r4, {r2, r3}
  431aa4:	e28dd00c 	add	sp, sp, #12	; 0xc
  431aa8:	e8bd8030 	pop	{r4, r5, pc}
  431aac:	00a53a34 	.word	0x00a53a34
  431ab0:	00003d10 	.word	0x00003d10
