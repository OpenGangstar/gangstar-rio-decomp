/* _ZN11AnalogStickD0Ev
 * AnalogStick::~AnalogStick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24606
 * Address: 0x0041f714  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24606
 * Status: analysis listing
 */

0041f714 <_ZN11AnalogStickD0Ev>:
  41f714:	e59f2038 	ldr	r2, [pc, #56]	; 41f754 <_ZN11AnalogStickD0Ev+0x40>
  41f718:	e59f3038 	ldr	r3, [pc, #56]	; 41f758 <_ZN11AnalogStickD0Ev+0x44>
  41f71c:	e08f2002 	add	r2, pc, r2
  41f720:	e92d4010 	push	{r4, lr}
  41f724:	e7923003 	ldr	r3, [r2, r3]
  41f728:	e1a04000 	mov	r4, r0
  41f72c:	e2832080 	add	r2, r3, #128	; 0x80
  41f730:	e580200c 	str	r2, [r0, #12]
  41f734:	e2832008 	add	r2, r3, #8	; 0x8
  41f738:	e2833060 	add	r3, r3, #96	; 0x60
  41f73c:	e880000c 	stm	r0, {r2, r3}
  41f740:	eb004b39 	bl	43242c <_ZN10HudElementD2Ev>
  41f744:	e1a00004 	mov	r0, r4
  41f748:	ebfdb3c5 	bl	38c664 <_ZdlPv>
  41f74c:	e1a00004 	mov	r0, r4
  41f750:	e8bd8010 	pop	{r4, pc}
  41f754:	00a65d88 	.word	0x00a65d88
  41f758:	00000d08 	.word	0x00000d08
