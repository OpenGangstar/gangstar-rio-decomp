/* _ZN16AccelerometerGlfD1Ev
 * AccelerometerGlf::~AccelerometerGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13046
 * Address: 0x0052eb0c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13046
 * Status: analysis listing
 */

0052eb0c <_ZN16AccelerometerGlfD1Ev>:
  52eb0c:	e59f3024 	ldr	r3, [pc, #36]	; 52eb38 <_ZN16AccelerometerGlfD1Ev+0x2c>
  52eb10:	e59f2024 	ldr	r2, [pc, #36]	; 52eb3c <_ZN16AccelerometerGlfD1Ev+0x30>
  52eb14:	e08f3003 	add	r3, pc, r3
  52eb18:	e92d4010 	push	{r4, lr}
  52eb1c:	e7932002 	ldr	r2, [r3, r2]
  52eb20:	e1a04000 	mov	r4, r0
  52eb24:	e2822008 	add	r2, r2, #8	; 0x8
  52eb28:	e5802000 	str	r2, [r0]
  52eb2c:	ebfffecd 	bl	52e668 <_ZN17AccelerometerBaseD2Ev>
  52eb30:	e1a00004 	mov	r0, r4
  52eb34:	e8bd8010 	pop	{r4, pc}
  52eb38:	00956990 	.word	0x00956990
  52eb3c:	000028d8 	.word	0x000028d8
