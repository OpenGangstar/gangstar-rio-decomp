/* _ZN8SpyGaugeD2Ev
 * SpyGauge::~SpyGauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13794
 * Address: 0x0043b5d0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13794
 * Status: analysis listing
 */

0043b5d0 <_ZN8SpyGaugeD2Ev>:
  43b5d0:	e59f2030 	ldr	r2, [pc, #48]	; 43b608 <_ZN8SpyGaugeD2Ev+0x38>
  43b5d4:	e59f3030 	ldr	r3, [pc, #48]	; 43b60c <_ZN8SpyGaugeD2Ev+0x3c>
  43b5d8:	e08f2002 	add	r2, pc, r2
  43b5dc:	e92d4010 	push	{r4, lr}
  43b5e0:	e7923003 	ldr	r3, [r2, r3]
  43b5e4:	e1a04000 	mov	r4, r0
  43b5e8:	e2832080 	add	r2, r3, #128	; 0x80
  43b5ec:	e580200c 	str	r2, [r0, #12]
  43b5f0:	e2832008 	add	r2, r3, #8	; 0x8
  43b5f4:	e2833060 	add	r3, r3, #96	; 0x60
  43b5f8:	e880000c 	stm	r0, {r2, r3}
  43b5fc:	ebffbb29 	bl	42a2a8 <_ZN5GaugeD2Ev>
  43b600:	e1a00004 	mov	r0, r4
  43b604:	e8bd8010 	pop	{r4, pc}
  43b608:	00a49ecc 	.word	0x00a49ecc
  43b60c:	00004224 	.word	0x00004224
