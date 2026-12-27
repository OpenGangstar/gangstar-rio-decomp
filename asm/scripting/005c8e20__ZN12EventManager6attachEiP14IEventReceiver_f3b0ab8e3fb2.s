/* _ZN12EventManager6attachEiP14IEventReceiver
 * EventManager::attach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29540
 * Address: 0x005c8e20  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29540
 * Status: analysis listing
 */

005c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>:
  5c8e20:	e92d4070 	push	{r4, r5, r6, lr}
  5c8e24:	e2804024 	add	r4, r0, #36	; 0x24
  5c8e28:	e3a00014 	mov	r0, #20	; 0x14
  5c8e2c:	e1a05001 	mov	r5, r1
  5c8e30:	e1a06002 	mov	r6, r2
  5c8e34:	ebf70d4b 	bl	38c368 <_Z11CustomAllocj>
  5c8e38:	e1a01004 	mov	r1, r4
  5c8e3c:	e3700008 	cmn	r0, #8	; 0x8
  5c8e40:	1580600c 	strne	r6, [r0, #12]
  5c8e44:	15805008 	strne	r5, [r0, #8]
  5c8e48:	13a03001 	movne	r3, #1	; 0x1
  5c8e4c:	15c03010 	strbne	r3, [r0, #16]
  5c8e50:	eb19c972 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5c8e54:	e3a00001 	mov	r0, #1	; 0x1
  5c8e58:	e8bd8070 	pop	{r4, r5, r6, pc}
