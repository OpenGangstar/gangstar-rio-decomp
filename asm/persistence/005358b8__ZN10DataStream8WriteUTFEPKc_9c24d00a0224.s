/* _ZN10DataStream8WriteUTFEPKc
 * DataStream::WriteUTF(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21446
 * Address: 0x005358b8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21446
 * Status: analysis listing
 */

005358b8 <_ZN10DataStream8WriteUTFEPKc>:
  5358b8:	e92d4070 	push	{r4, r5, r6, lr}
  5358bc:	e1a04000 	mov	r4, r0
  5358c0:	e1a00001 	mov	r0, r1
  5358c4:	e1a06001 	mov	r6, r1
  5358c8:	ebf8eb25 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5358cc:	e1a05000 	mov	r5, r0
  5358d0:	e1a00004 	mov	r0, r4
  5358d4:	e1a01005 	mov	r1, r5
  5358d8:	ebffffa3 	bl	53576c <_ZN10DataStream10WriteShortEi>
  5358dc:	e1a00004 	mov	r0, r4
  5358e0:	e1a01006 	mov	r1, r6
  5358e4:	e1a02005 	mov	r2, r5
  5358e8:	e5943000 	ldr	r3, [r4]
  5358ec:	e1a0e00f 	mov	lr, pc
  5358f0:	e593f010 	ldr	pc, [r3, #16]
  5358f4:	e8bd8070 	pop	{r4, r5, r6, pc}
