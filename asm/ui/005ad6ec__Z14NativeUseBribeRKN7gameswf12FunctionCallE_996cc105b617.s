/* _Z14NativeUseBribeRKN7gameswf12FunctionCallE
 * NativeUseBribe(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28134
 * Address: 0x005ad6ec  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28134
 * Status: analysis listing
 */

005ad6ec <_Z14NativeUseBribeRKN7gameswf12FunctionCallE>:
  5ad6ec:	e92d4070 	push	{r4, r5, r6, lr}
  5ad6f0:	e1a05000 	mov	r5, r0
  5ad6f4:	ebf78cc4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ad6f8:	e595300c 	ldr	r3, [r5, #12]
  5ad6fc:	e5933000 	ldr	r3, [r3]
  5ad700:	e1a04000 	mov	r4, r0
  5ad704:	e5950014 	ldr	r0, [r5, #20]
  5ad708:	e0800080 	add	r0, r0, r0, lsl #1
  5ad70c:	e0830100 	add	r0, r3, r0, lsl #2
  5ad710:	eb11ab30 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5ad714:	e3a03001 	mov	r3, #1	; 0x1
  5ad718:	e5c430bc 	strb	r3, [r4, #188]
  5ad71c:	e3500000 	cmp	r0, #0	; 0x0
  5ad720:	13a00002 	movne	r0, #2	; 0x2
  5ad724:	01a00003 	moveq	r0, r3
  5ad728:	e58400c0 	str	r0, [r4, #192]
  5ad72c:	e8bd8070 	pop	{r4, r5, r6, pc}
