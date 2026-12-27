/* _ZN10ScopedCStrC2EPKc
 * ScopedCStr::ScopedCStr(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36208
 * Address: 0x0038f054  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ScopedCStr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36208
 * Status: analysis listing
 */

0038f054 <_ZN10ScopedCStrC2EPKc>:
  38f054:	e92d4070 	push	{r4, r5, r6, lr}
  38f058:	e1a04000 	mov	r4, r0
  38f05c:	e3a03000 	mov	r3, #0	; 0x0
  38f060:	e1a00001 	mov	r0, r1
  38f064:	e5843000 	str	r3, [r4]
  38f068:	e1a05001 	mov	r5, r1
  38f06c:	ebff853c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  38f070:	e2800001 	add	r0, r0, #1	; 0x1
  38f074:	ebfff579 	bl	38c660 <_Znaj>
  38f078:	e1a01005 	mov	r1, r5
  38f07c:	e5840000 	str	r0, [r4]
  38f080:	ebff86f0 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  38f084:	e1a00004 	mov	r0, r4
  38f088:	e8bd8070 	pop	{r4, r5, r6, pc}
