/* _ZN16AccelerometerGlfD2Ev
 * AccelerometerGlf::~AccelerometerGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24961
 * Address: 0x0052ead8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24961
 * Status: analysis listing
 */

0052ead8 <_ZN16AccelerometerGlfD2Ev>:
  52ead8:	e59f3024 	ldr	r3, [pc, #36]	; 52eb04 <_ZN16AccelerometerGlfD2Ev+0x2c>
  52eadc:	e59f2024 	ldr	r2, [pc, #36]	; 52eb08 <_ZN16AccelerometerGlfD2Ev+0x30>
  52eae0:	e08f3003 	add	r3, pc, r3
  52eae4:	e92d4010 	push	{r4, lr}
  52eae8:	e7932002 	ldr	r2, [r3, r2]
  52eaec:	e1a04000 	mov	r4, r0
  52eaf0:	e2822008 	add	r2, r2, #8	; 0x8
  52eaf4:	e5802000 	str	r2, [r0]
  52eaf8:	ebfffeda 	bl	52e668 <_ZN17AccelerometerBaseD2Ev>
  52eafc:	e1a00004 	mov	r0, r4
  52eb00:	e8bd8010 	pop	{r4, pc}
  52eb04:	009569c4 	.word	0x009569c4
  52eb08:	000028d8 	.word	0x000028d8
