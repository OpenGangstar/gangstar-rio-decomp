/* _Z11DestroyBodyP7b2WorldRP6b2Bodyb
 * DestroyBody(b2World*, b2Body*&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8940
 * Address: 0x003cf800  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestroyBody
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8940
 * Status: analysis listing
 */

003cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>:
  3cf800:	e92d4070 	push	{r4, r5, r6, lr}
  3cf804:	e5913000 	ldr	r3, [r1]
  3cf808:	e1a04001 	mov	r4, r1
  3cf80c:	e1a06002 	mov	r6, r2
  3cf810:	e3530000 	cmp	r3, #0	; 0x0
  3cf814:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cf818:	e1a01003 	mov	r1, r3
  3cf81c:	e59350a4 	ldr	r5, [r3, #164]
  3cf820:	eb16715a 	bl	96bd90 <_ZN7b2World11DestroyBodyEP6b2Body>
  3cf824:	e3560000 	cmp	r6, #0	; 0x0
  3cf828:	e3a03000 	mov	r3, #0	; 0x0
  3cf82c:	e5843000 	str	r3, [r4]
  3cf830:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cf834:	e1550003 	cmp	r5, r3
  3cf838:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cf83c:	e3e03000 	mvn	r3, #0	; 0x0
  3cf840:	e1a00005 	mov	r0, r5
  3cf844:	e5853000 	str	r3, [r5]
  3cf848:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cf84c:	eafef384 	b	38c664 <_ZdlPv>
