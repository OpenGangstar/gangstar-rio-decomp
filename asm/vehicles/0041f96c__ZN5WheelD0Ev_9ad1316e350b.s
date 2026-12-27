/* _ZN5WheelD0Ev
 * Wheel::~Wheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22111
 * Address: 0x0041f96c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22111
 * Status: analysis listing
 */

0041f96c <_ZN5WheelD0Ev>:
  41f96c:	e59f2038 	ldr	r2, [pc, #56]	; 41f9ac <_ZN5WheelD0Ev+0x40>
  41f970:	e59f3038 	ldr	r3, [pc, #56]	; 41f9b0 <_ZN5WheelD0Ev+0x44>
  41f974:	e08f2002 	add	r2, pc, r2
  41f978:	e92d4010 	push	{r4, lr}
  41f97c:	e7923003 	ldr	r3, [r2, r3]
  41f980:	e1a04000 	mov	r4, r0
  41f984:	e2832080 	add	r2, r3, #128	; 0x80
  41f988:	e580200c 	str	r2, [r0, #12]
  41f98c:	e2832008 	add	r2, r3, #8	; 0x8
  41f990:	e2833060 	add	r3, r3, #96	; 0x60
  41f994:	e880000c 	stm	r0, {r2, r3}
  41f998:	eb004aa3 	bl	43242c <_ZN10HudElementD2Ev>
  41f99c:	e1a00004 	mov	r0, r4
  41f9a0:	ebfdb32f 	bl	38c664 <_ZdlPv>
  41f9a4:	e1a00004 	mov	r0, r4
  41f9a8:	e8bd8010 	pop	{r4, pc}
  41f9ac:	00a65b30 	.word	0x00a65b30
  41f9b0:	00001060 	.word	0x00001060
