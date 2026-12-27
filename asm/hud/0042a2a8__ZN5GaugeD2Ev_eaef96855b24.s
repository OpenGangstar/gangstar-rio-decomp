/* _ZN5GaugeD2Ev
 * Gauge::~Gauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11147
 * Address: 0x0042a2a8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11147
 * Status: analysis listing
 */

0042a2a8 <_ZN5GaugeD2Ev>:
  42a2a8:	e59f2030 	ldr	r2, [pc, #48]	; 42a2e0 <_ZN5GaugeD2Ev+0x38>
  42a2ac:	e59f3030 	ldr	r3, [pc, #48]	; 42a2e4 <_ZN5GaugeD2Ev+0x3c>
  42a2b0:	e08f2002 	add	r2, pc, r2
  42a2b4:	e92d4010 	push	{r4, lr}
  42a2b8:	e7923003 	ldr	r3, [r2, r3]
  42a2bc:	e1a04000 	mov	r4, r0
  42a2c0:	e2832080 	add	r2, r3, #128	; 0x80
  42a2c4:	e580200c 	str	r2, [r0, #12]
  42a2c8:	e2832008 	add	r2, r3, #8	; 0x8
  42a2cc:	e2833060 	add	r3, r3, #96	; 0x60
  42a2d0:	e880000c 	stm	r0, {r2, r3}
  42a2d4:	eb002054 	bl	43242c <_ZN10HudElementD2Ev>
  42a2d8:	e1a00004 	mov	r0, r4
  42a2dc:	e8bd8010 	pop	{r4, pc}
  42a2e0:	00a5b1f4 	.word	0x00a5b1f4
  42a2e4:	00000b80 	.word	0x00000b80
