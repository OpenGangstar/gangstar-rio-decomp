/* _ZN10ScopedCStrC1EPKc
 * ScopedCStr::ScopedCStr(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10009
 * Address: 0x0038f08c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ScopedCStr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10009
 * Status: analysis listing
 */

0038f08c <_ZN10ScopedCStrC1EPKc>:
  38f08c:	e92d4070 	push	{r4, r5, r6, lr}
  38f090:	e1a04000 	mov	r4, r0
  38f094:	e3a03000 	mov	r3, #0	; 0x0
  38f098:	e1a00001 	mov	r0, r1
  38f09c:	e5843000 	str	r3, [r4]
  38f0a0:	e1a05001 	mov	r5, r1
  38f0a4:	ebff852e 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  38f0a8:	e2800001 	add	r0, r0, #1	; 0x1
  38f0ac:	ebfff56b 	bl	38c660 <_Znaj>
  38f0b0:	e1a01005 	mov	r1, r5
  38f0b4:	e5840000 	str	r0, [r4]
  38f0b8:	ebff86e2 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  38f0bc:	e1a00004 	mov	r0, r4
  38f0c0:	e8bd8070 	pop	{r4, r5, r6, pc}
