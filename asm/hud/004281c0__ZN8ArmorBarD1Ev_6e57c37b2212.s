/* _ZN8ArmorBarD1Ev
 * ArmorBar::~ArmorBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21350
 * Address: 0x004281c0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21350
 * Status: analysis listing
 */

004281c0 <_ZN8ArmorBarD1Ev>:
  4281c0:	e59f2030 	ldr	r2, [pc, #48]	; 4281f8 <_ZN8ArmorBarD1Ev+0x38>
  4281c4:	e59f3030 	ldr	r3, [pc, #48]	; 4281fc <_ZN8ArmorBarD1Ev+0x3c>
  4281c8:	e08f2002 	add	r2, pc, r2
  4281cc:	e92d4010 	push	{r4, lr}
  4281d0:	e7923003 	ldr	r3, [r2, r3]
  4281d4:	e1a04000 	mov	r4, r0
  4281d8:	e2832080 	add	r2, r3, #128	; 0x80
  4281dc:	e580200c 	str	r2, [r0, #12]
  4281e0:	e2832008 	add	r2, r3, #8	; 0x8
  4281e4:	e2833060 	add	r3, r3, #96	; 0x60
  4281e8:	e880000c 	stm	r0, {r2, r3}
  4281ec:	eb00082d 	bl	42a2a8 <_ZN5GaugeD2Ev>
  4281f0:	e1a00004 	mov	r0, r4
  4281f4:	e8bd8010 	pop	{r4, pc}
  4281f8:	00a5d2dc 	.word	0x00a5d2dc
  4281fc:	00002000 	.word	0x00002000
