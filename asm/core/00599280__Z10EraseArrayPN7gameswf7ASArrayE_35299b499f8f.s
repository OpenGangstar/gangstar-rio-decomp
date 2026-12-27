/* _Z10EraseArrayPN7gameswf7ASArrayE
 * EraseArray(gameswf::ASArray*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12114
 * Address: 0x00599280  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:EraseArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12114
 * Status: analysis listing
 */

00599280 <_Z10EraseArrayPN7gameswf7ASArrayE>:
  599280:	e92d4070 	push	{r4, r5, r6, lr}
  599284:	e5903054 	ldr	r3, [r0, #84]
  599288:	e1a05000 	mov	r5, r0
  59928c:	e3530000 	cmp	r3, #0	; 0x0
  599290:	d8bd8070 	pople	{r4, r5, r6, pc}
  599294:	e3a06000 	mov	r6, #0	; 0x0
  599298:	e3a01000 	mov	r1, #0	; 0x0
  59929c:	e3a0000c 	mov	r0, #12	; 0xc
  5992a0:	eb0fb66e 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5992a4:	e1a04000 	mov	r4, r0
  5992a8:	e1a01000 	mov	r1, r0
  5992ac:	e1a00005 	mov	r0, r5
  5992b0:	e5c46000 	strb	r6, [r4]
  5992b4:	e5c46001 	strb	r6, [r4, #1]
  5992b8:	eb0f97e7 	bl	97f25c <_ZN7gameswf7ASArray3popEPNS_7ASValueE>
  5992bc:	e1a00004 	mov	r0, r4
  5992c0:	eb11fd80 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5992c4:	e1a00004 	mov	r0, r4
  5992c8:	e3a01000 	mov	r1, #0	; 0x0
  5992cc:	eb0fb63c 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5992d0:	e5953054 	ldr	r3, [r5, #84]
  5992d4:	e3530000 	cmp	r3, #0	; 0x0
  5992d8:	caffffee 	bgt	599298 <_Z10EraseArrayPN7gameswf7ASArrayE+0x18>
  5992dc:	e8bd8070 	pop	{r4, r5, r6, pc}
