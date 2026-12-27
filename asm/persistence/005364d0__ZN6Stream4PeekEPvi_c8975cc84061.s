/* _ZN6Stream4PeekEPvi
 * Stream::Peek(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11501
 * Address: 0x005364d0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11501
 * Status: analysis listing
 */

005364d0 <_ZN6Stream4PeekEPvi>:
  5364d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5364d4:	e5903000 	ldr	r3, [r0]
  5364d8:	e1a04000 	mov	r4, r0
  5364dc:	e1a07001 	mov	r7, r1
  5364e0:	e1a05002 	mov	r5, r2
  5364e4:	e1a0e00f 	mov	lr, pc
  5364e8:	e593f018 	ldr	pc, [r3, #24]
  5364ec:	e1a01007 	mov	r1, r7
  5364f0:	e1a02005 	mov	r2, r5
  5364f4:	e5943000 	ldr	r3, [r4]
  5364f8:	e1a06000 	mov	r6, r0
  5364fc:	e1a00004 	mov	r0, r4
  536500:	e1a0e00f 	mov	lr, pc
  536504:	e593f00c 	ldr	pc, [r3, #12]
  536508:	e1a01006 	mov	r1, r6
  53650c:	e5943000 	ldr	r3, [r4]
  536510:	e3a02000 	mov	r2, #0	; 0x0
  536514:	e1a05000 	mov	r5, r0
  536518:	e1a00004 	mov	r0, r4
  53651c:	e1a0e00f 	mov	lr, pc
  536520:	e593f014 	ldr	pc, [r3, #20]
  536524:	e1a00005 	mov	r0, r5
  536528:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
