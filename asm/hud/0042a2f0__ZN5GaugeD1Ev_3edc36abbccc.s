/* _ZN5GaugeD1Ev
 * Gauge::~Gauge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4474
 * Address: 0x0042a2f0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4474
 * Status: analysis listing
 */

0042a2f0 <_ZN5GaugeD1Ev>:
  42a2f0:	e59f2030 	ldr	r2, [pc, #48]	; 42a328 <_ZN5GaugeD1Ev+0x38>
  42a2f4:	e59f3030 	ldr	r3, [pc, #48]	; 42a32c <_ZN5GaugeD1Ev+0x3c>
  42a2f8:	e08f2002 	add	r2, pc, r2
  42a2fc:	e92d4010 	push	{r4, lr}
  42a300:	e7923003 	ldr	r3, [r2, r3]
  42a304:	e1a04000 	mov	r4, r0
  42a308:	e2832080 	add	r2, r3, #128	; 0x80
  42a30c:	e580200c 	str	r2, [r0, #12]
  42a310:	e2832008 	add	r2, r3, #8	; 0x8
  42a314:	e2833060 	add	r3, r3, #96	; 0x60
  42a318:	e880000c 	stm	r0, {r2, r3}
  42a31c:	eb002042 	bl	43242c <_ZN10HudElementD2Ev>
  42a320:	e1a00004 	mov	r0, r4
  42a324:	e8bd8010 	pop	{r4, pc}
  42a328:	00a5b1ac 	.word	0x00a5b1ac
  42a32c:	00000b80 	.word	0x00000b80
