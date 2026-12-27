/* _ZN11Persistence5ResetEv
 * Persistence::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33155
 * Address: 0x00452748  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 33155
 * Status: analysis listing
 */

00452748 <_ZN11Persistence5ResetEv>:
  452748:	e92d4010 	push	{r4, lr}
  45274c:	e5903004 	ldr	r3, [r0, #4]
  452750:	e3530000 	cmp	r3, #0	; 0x0
  452754:	0a000002 	beq	452764 <_ZN11Persistence5ResetEv+0x1c>
  452758:	e5d32004 	ldrb	r2, [r3, #4]
  45275c:	e3520000 	cmp	r2, #0	; 0x0
  452760:	1a000001 	bne	45276c <_ZN11Persistence5ResetEv+0x24>
  452764:	e3a00000 	mov	r0, #0	; 0x0
  452768:	e8bd8010 	pop	{r4, pc}
  45276c:	e3a01000 	mov	r1, #0	; 0x0
  452770:	e1a00003 	mov	r0, r3
  452774:	e1a02001 	mov	r2, r1
  452778:	e5933000 	ldr	r3, [r3]
  45277c:	e1a0e00f 	mov	lr, pc
  452780:	e593f014 	ldr	pc, [r3, #20]
  452784:	e3a00001 	mov	r0, #1	; 0x1
  452788:	e8bd8010 	pop	{r4, pc}
