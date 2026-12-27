/* _ZN13VirtualButtonD1Ev
 * VirtualButton::~VirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18090
 * Address: 0x0041f14c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18090
 * Status: analysis listing
 */

0041f14c <_ZN13VirtualButtonD1Ev>:
  41f14c:	e59f2030 	ldr	r2, [pc, #48]	; 41f184 <_ZN13VirtualButtonD1Ev+0x38>
  41f150:	e59f3030 	ldr	r3, [pc, #48]	; 41f188 <_ZN13VirtualButtonD1Ev+0x3c>
  41f154:	e08f2002 	add	r2, pc, r2
  41f158:	e92d4010 	push	{r4, lr}
  41f15c:	e7923003 	ldr	r3, [r2, r3]
  41f160:	e1a04000 	mov	r4, r0
  41f164:	e2832080 	add	r2, r3, #128	; 0x80
  41f168:	e580200c 	str	r2, [r0, #12]
  41f16c:	e2832008 	add	r2, r3, #8	; 0x8
  41f170:	e2833060 	add	r3, r3, #96	; 0x60
  41f174:	e880000c 	stm	r0, {r2, r3}
  41f178:	eb004cab 	bl	43242c <_ZN10HudElementD2Ev>
  41f17c:	e1a00004 	mov	r0, r4
  41f180:	e8bd8010 	pop	{r4, pc}
  41f184:	00a66350 	.word	0x00a66350
  41f188:	000045b4 	.word	0x000045b4
