/* _ZN6Script6resumeEv
 * Script::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25657
 * Address: 0x00483590  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 25657
 * Status: analysis listing
 */

00483590 <_ZN6Script6resumeEv>:
  483590:	e92d4010 	push	{r4, lr}
  483594:	e590301c 	ldr	r3, [r0, #28]
  483598:	e1a04000 	mov	r4, r0
  48359c:	e3530004 	cmp	r3, #4	; 0x4
  4835a0:	18bd8010 	popne	{r4, pc}
  4835a4:	e5902008 	ldr	r2, [r0, #8]
  4835a8:	e5903014 	ldr	r3, [r0, #20]
  4835ac:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4835b0:	e3530000 	cmp	r3, #0	; 0x0
  4835b4:	0a000003 	beq	4835c8 <_ZN6Script6resumeEv+0x38>
  4835b8:	e1a00003 	mov	r0, r3
  4835bc:	e5933000 	ldr	r3, [r3]
  4835c0:	e1a0e00f 	mov	lr, pc
  4835c4:	e593f01c 	ldr	pc, [r3, #28]
  4835c8:	e1a00004 	mov	r0, r4
  4835cc:	e3a01002 	mov	r1, #2	; 0x2
  4835d0:	e3e02000 	mvn	r2, #0	; 0x0
  4835d4:	e8bd4010 	pop	{r4, lr}
  4835d8:	eaffffc4 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
