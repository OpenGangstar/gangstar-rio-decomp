/* _ZN18SpecialFlashLayoutD1Ev
 * SpecialFlashLayout::~SpecialFlashLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27795
 * Address: 0x005b7d1c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecialFlashLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27795
 * Status: analysis listing
 */

005b7d1c <_ZN18SpecialFlashLayoutD1Ev>:
  5b7d1c:	e59f3030 	ldr	r3, [pc, #48]	; 5b7d54 <_ZN18SpecialFlashLayoutD1Ev+0x38>
  5b7d20:	e59f2030 	ldr	r2, [pc, #48]	; 5b7d58 <_ZN18SpecialFlashLayoutD1Ev+0x3c>
  5b7d24:	e92d4010 	push	{r4, lr}
  5b7d28:	e08f3003 	add	r3, pc, r3
  5b7d2c:	e5d01008 	ldrb	r1, [r0, #8]
  5b7d30:	e1a04000 	mov	r4, r0
  5b7d34:	e7932002 	ldr	r2, [r3, r2]
  5b7d38:	e3510000 	cmp	r1, #0	; 0x0
  5b7d3c:	e2822008 	add	r2, r2, #8	; 0x8
  5b7d40:	e5802000 	str	r2, [r0]
  5b7d44:	0a000000 	beq	5b7d4c <_ZN18SpecialFlashLayoutD1Ev+0x30>
  5b7d48:	eb000015 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5b7d4c:	e1a00004 	mov	r0, r4
  5b7d50:	e8bd8010 	pop	{r4, pc}
  5b7d54:	008cd77c 	.word	0x008cd77c
  5b7d58:	000038d4 	.word	0x000038d4
