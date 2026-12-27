/* _ZN18SpecialFlashLayoutD0Ev
 * SpecialFlashLayout::~SpecialFlashLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21920
 * Address: 0x005b7d5c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecialFlashLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21920
 * Status: analysis listing
 */

005b7d5c <_ZN18SpecialFlashLayoutD0Ev>:
  5b7d5c:	e59f3038 	ldr	r3, [pc, #56]	; 5b7d9c <_ZN18SpecialFlashLayoutD0Ev+0x40>
  5b7d60:	e59f2038 	ldr	r2, [pc, #56]	; 5b7da0 <_ZN18SpecialFlashLayoutD0Ev+0x44>
  5b7d64:	e92d4010 	push	{r4, lr}
  5b7d68:	e08f3003 	add	r3, pc, r3
  5b7d6c:	e5d01008 	ldrb	r1, [r0, #8]
  5b7d70:	e1a04000 	mov	r4, r0
  5b7d74:	e7932002 	ldr	r2, [r3, r2]
  5b7d78:	e3510000 	cmp	r1, #0	; 0x0
  5b7d7c:	e2822008 	add	r2, r2, #8	; 0x8
  5b7d80:	e5802000 	str	r2, [r0]
  5b7d84:	0a000000 	beq	5b7d8c <_ZN18SpecialFlashLayoutD0Ev+0x30>
  5b7d88:	eb000005 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5b7d8c:	e1a00004 	mov	r0, r4
  5b7d90:	ebf75233 	bl	38c664 <_ZdlPv>
  5b7d94:	e1a00004 	mov	r0, r4
  5b7d98:	e8bd8010 	pop	{r4, pc}
  5b7d9c:	008cd73c 	.word	0x008cd73c
  5b7da0:	000038d4 	.word	0x000038d4
