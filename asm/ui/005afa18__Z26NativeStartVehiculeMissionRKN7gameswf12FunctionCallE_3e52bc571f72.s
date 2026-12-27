/* _Z26NativeStartVehiculeMissionRKN7gameswf12FunctionCallE
 * NativeStartVehiculeMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32877
 * Address: 0x005afa18  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32877
 * Status: analysis listing
 */

005afa18 <_Z26NativeStartVehiculeMissionRKN7gameswf12FunctionCallE>:
  5afa18:	e92d4070 	push	{r4, r5, r6, lr}
  5afa1c:	e1a05000 	mov	r5, r0
  5afa20:	ebf783f9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5afa24:	e595300c 	ldr	r3, [r5, #12]
  5afa28:	e5933000 	ldr	r3, [r3]
  5afa2c:	e1a04000 	mov	r4, r0
  5afa30:	e5950014 	ldr	r0, [r5, #20]
  5afa34:	e0800080 	add	r0, r0, r0, lsl #1
  5afa38:	e0830100 	add	r0, r3, r0, lsl #2
  5afa3c:	eb11a265 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5afa40:	e3a03001 	mov	r3, #1	; 0x1
  5afa44:	e5c430bc 	strb	r3, [r4, #188]
  5afa48:	e3500000 	cmp	r0, #0	; 0x0
  5afa4c:	13a00002 	movne	r0, #2	; 0x2
  5afa50:	01a00003 	moveq	r0, r3
  5afa54:	e58400c0 	str	r0, [r4, #192]
  5afa58:	e8bd8070 	pop	{r4, r5, r6, pc}
