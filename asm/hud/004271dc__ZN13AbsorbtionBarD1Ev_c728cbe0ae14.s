/* _ZN13AbsorbtionBarD1Ev
 * AbsorbtionBar::~AbsorbtionBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23025
 * Address: 0x004271dc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23025
 * Status: analysis listing
 */

004271dc <_ZN13AbsorbtionBarD1Ev>:
  4271dc:	e59f2030 	ldr	r2, [pc, #48]	; 427214 <_ZN13AbsorbtionBarD1Ev+0x38>
  4271e0:	e59f3030 	ldr	r3, [pc, #48]	; 427218 <_ZN13AbsorbtionBarD1Ev+0x3c>
  4271e4:	e08f2002 	add	r2, pc, r2
  4271e8:	e92d4010 	push	{r4, lr}
  4271ec:	e7923003 	ldr	r3, [r2, r3]
  4271f0:	e1a04000 	mov	r4, r0
  4271f4:	e2832080 	add	r2, r3, #128	; 0x80
  4271f8:	e580200c 	str	r2, [r0, #12]
  4271fc:	e2832008 	add	r2, r3, #8	; 0x8
  427200:	e2833060 	add	r3, r3, #96	; 0x60
  427204:	e880000c 	stm	r0, {r2, r3}
  427208:	eb000c26 	bl	42a2a8 <_ZN5GaugeD2Ev>
  42720c:	e1a00004 	mov	r0, r4
  427210:	e8bd8010 	pop	{r4, pc}
  427214:	00a5e2c0 	.word	0x00a5e2c0
  427218:	00003364 	.word	0x00003364
