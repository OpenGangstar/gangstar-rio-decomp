/* _ZN12ToggleButtonD1Ev
 * ToggleButton::~ToggleButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21520
 * Address: 0x0041f1e8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21520
 * Status: analysis listing
 */

0041f1e8 <_ZN12ToggleButtonD1Ev>:
  41f1e8:	e59f2030 	ldr	r2, [pc, #48]	; 41f220 <_ZN12ToggleButtonD1Ev+0x38>
  41f1ec:	e59f3030 	ldr	r3, [pc, #48]	; 41f224 <_ZN12ToggleButtonD1Ev+0x3c>
  41f1f0:	e08f2002 	add	r2, pc, r2
  41f1f4:	e92d4010 	push	{r4, lr}
  41f1f8:	e7923003 	ldr	r3, [r2, r3]
  41f1fc:	e1a04000 	mov	r4, r0
  41f200:	e2832080 	add	r2, r3, #128	; 0x80
  41f204:	e580200c 	str	r2, [r0, #12]
  41f208:	e2832008 	add	r2, r3, #8	; 0x8
  41f20c:	e2833060 	add	r3, r3, #96	; 0x60
  41f210:	e880000c 	stm	r0, {r2, r3}
  41f214:	eb004c84 	bl	43242c <_ZN10HudElementD2Ev>
  41f218:	e1a00004 	mov	r0, r4
  41f21c:	e8bd8010 	pop	{r4, pc}
  41f220:	00a662b4 	.word	0x00a662b4
  41f224:	000045b4 	.word	0x000045b4
