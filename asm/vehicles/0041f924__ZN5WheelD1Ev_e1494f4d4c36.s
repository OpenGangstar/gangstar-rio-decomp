/* _ZN5WheelD1Ev
 * Wheel::~Wheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10373
 * Address: 0x0041f924  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10373
 * Status: analysis listing
 */

0041f924 <_ZN5WheelD1Ev>:
  41f924:	e59f2030 	ldr	r2, [pc, #48]	; 41f95c <_ZN5WheelD1Ev+0x38>
  41f928:	e59f3030 	ldr	r3, [pc, #48]	; 41f960 <_ZN5WheelD1Ev+0x3c>
  41f92c:	e08f2002 	add	r2, pc, r2
  41f930:	e92d4010 	push	{r4, lr}
  41f934:	e7923003 	ldr	r3, [r2, r3]
  41f938:	e1a04000 	mov	r4, r0
  41f93c:	e2832080 	add	r2, r3, #128	; 0x80
  41f940:	e580200c 	str	r2, [r0, #12]
  41f944:	e2832008 	add	r2, r3, #8	; 0x8
  41f948:	e2833060 	add	r3, r3, #96	; 0x60
  41f94c:	e880000c 	stm	r0, {r2, r3}
  41f950:	eb004ab5 	bl	43242c <_ZN10HudElementD2Ev>
  41f954:	e1a00004 	mov	r0, r4
  41f958:	e8bd8010 	pop	{r4, pc}
  41f95c:	00a65b78 	.word	0x00a65b78
  41f960:	00001060 	.word	0x00001060
