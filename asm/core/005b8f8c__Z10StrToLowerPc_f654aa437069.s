/* _Z10StrToLowerPc
 * StrToLower(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34608
 * Address: 0x005b8f8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:StrToLower
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34608
 * Status: analysis listing
 */

005b8f8c <_Z10StrToLowerPc>:
  5b8f8c:	e92d4070 	push	{r4, r5, r6, lr}
  5b8f90:	e1a06000 	mov	r6, r0
  5b8f94:	ebf6dd72 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b8f98:	e3500000 	cmp	r0, #0	; 0x0
  5b8f9c:	da000006 	ble	5b8fbc <_Z10StrToLowerPc+0x30>
  5b8fa0:	e0805006 	add	r5, r0, r6
  5b8fa4:	e1a04006 	mov	r4, r6
  5b8fa8:	e1d400d0 	ldrsb	r0, [r4]
  5b8fac:	ebf6def8 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  5b8fb0:	e4c40001 	strb	r0, [r4], #1
  5b8fb4:	e1540005 	cmp	r4, r5
  5b8fb8:	1afffffa 	bne	5b8fa8 <_Z10StrToLowerPc+0x1c>
  5b8fbc:	e1a00006 	mov	r0, r6
  5b8fc0:	e8bd8070 	pop	{r4, r5, r6, pc}
