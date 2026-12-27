/* _ZN11AnalogStickD1Ev
 * AnalogStick::~AnalogStick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8318
 * Address: 0x0041f6cc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8318
 * Status: analysis listing
 */

0041f6cc <_ZN11AnalogStickD1Ev>:
  41f6cc:	e59f2030 	ldr	r2, [pc, #48]	; 41f704 <_ZN11AnalogStickD1Ev+0x38>
  41f6d0:	e59f3030 	ldr	r3, [pc, #48]	; 41f708 <_ZN11AnalogStickD1Ev+0x3c>
  41f6d4:	e08f2002 	add	r2, pc, r2
  41f6d8:	e92d4010 	push	{r4, lr}
  41f6dc:	e7923003 	ldr	r3, [r2, r3]
  41f6e0:	e1a04000 	mov	r4, r0
  41f6e4:	e2832080 	add	r2, r3, #128	; 0x80
  41f6e8:	e580200c 	str	r2, [r0, #12]
  41f6ec:	e2832008 	add	r2, r3, #8	; 0x8
  41f6f0:	e2833060 	add	r3, r3, #96	; 0x60
  41f6f4:	e880000c 	stm	r0, {r2, r3}
  41f6f8:	eb004b4b 	bl	43242c <_ZN10HudElementD2Ev>
  41f6fc:	e1a00004 	mov	r0, r4
  41f700:	e8bd8010 	pop	{r4, pc}
  41f704:	00a65dd0 	.word	0x00a65dd0
  41f708:	00000d08 	.word	0x00000d08
