/* _ZN8SpyGaugeD1Ev
 * SpyGauge::~SpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11600
 * Address: 0x0043b618  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11600
 * Status: analysis listing
 */

0043b618 <_ZN8SpyGaugeD1Ev>:
  43b618:	e59f2030 	ldr	r2, [pc, #48]	; 43b650 <_ZN8SpyGaugeD1Ev+0x38>
  43b61c:	e59f3030 	ldr	r3, [pc, #48]	; 43b654 <_ZN8SpyGaugeD1Ev+0x3c>
  43b620:	e08f2002 	add	r2, pc, r2
  43b624:	e92d4010 	push	{r4, lr}
  43b628:	e7923003 	ldr	r3, [r2, r3]
  43b62c:	e1a04000 	mov	r4, r0
  43b630:	e2832080 	add	r2, r3, #128	; 0x80
  43b634:	e580200c 	str	r2, [r0, #12]
  43b638:	e2832008 	add	r2, r3, #8	; 0x8
  43b63c:	e2833060 	add	r3, r3, #96	; 0x60
  43b640:	e880000c 	stm	r0, {r2, r3}
  43b644:	ebffbb17 	bl	42a2a8 <_ZN5GaugeD2Ev>
  43b648:	e1a00004 	mov	r0, r4
  43b64c:	e8bd8010 	pop	{r4, pc}
  43b650:	00a49e84 	.word	0x00a49e84
  43b654:	00004224 	.word	0x00004224
