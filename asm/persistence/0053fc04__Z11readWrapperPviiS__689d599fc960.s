/* _Z11readWrapperPviiS_
 * readWrapper(void*, int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27073
 * Address: 0x0053fc04  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:readWrapper
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27073
 * Status: analysis listing
 */

0053fc04 <_Z11readWrapperPviiS_>:
  53fc04:	e92d4070 	push	{r4, r5, r6, lr}
  53fc08:	e1a05001 	mov	r5, r1
  53fc0c:	e1a04002 	mov	r4, r2
  53fc10:	e1a01000 	mov	r1, r0
  53fc14:	e0020295 	mul	r2, r5, r2
  53fc18:	e1a00003 	mov	r0, r3
  53fc1c:	e5933000 	ldr	r3, [r3]
  53fc20:	e1a0e00f 	mov	lr, pc
  53fc24:	e593f00c 	ldr	pc, [r3, #12]
  53fc28:	e3540000 	cmp	r4, #0	; 0x0
  53fc2c:	d3a00000 	movle	r0, #0	; 0x0
  53fc30:	d8bd8070 	pople	{r4, r5, r6, pc}
  53fc34:	e1a01005 	mov	r1, r5
  53fc38:	ebf9063c 	bl	381530 <__aeabi_idiv>
  53fc3c:	e8bd8070 	pop	{r4, r5, r6, pc}
