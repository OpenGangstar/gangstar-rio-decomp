/* _ZN12ToggleButtonD0Ev
 * ToggleButton::~ToggleButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32222
 * Address: 0x0041f230  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32222
 * Status: analysis listing
 */

0041f230 <_ZN12ToggleButtonD0Ev>:
  41f230:	e59f2038 	ldr	r2, [pc, #56]	; 41f270 <_ZN12ToggleButtonD0Ev+0x40>
  41f234:	e59f3038 	ldr	r3, [pc, #56]	; 41f274 <_ZN12ToggleButtonD0Ev+0x44>
  41f238:	e08f2002 	add	r2, pc, r2
  41f23c:	e92d4010 	push	{r4, lr}
  41f240:	e7923003 	ldr	r3, [r2, r3]
  41f244:	e1a04000 	mov	r4, r0
  41f248:	e2832080 	add	r2, r3, #128	; 0x80
  41f24c:	e580200c 	str	r2, [r0, #12]
  41f250:	e2832008 	add	r2, r3, #8	; 0x8
  41f254:	e2833060 	add	r3, r3, #96	; 0x60
  41f258:	e880000c 	stm	r0, {r2, r3}
  41f25c:	eb004c72 	bl	43242c <_ZN10HudElementD2Ev>
  41f260:	e1a00004 	mov	r0, r4
  41f264:	ebfdb4fe 	bl	38c664 <_ZdlPv>
  41f268:	e1a00004 	mov	r0, r4
  41f26c:	e8bd8010 	pop	{r4, pc}
  41f270:	00a6626c 	.word	0x00a6626c
  41f274:	000045b4 	.word	0x000045b4
