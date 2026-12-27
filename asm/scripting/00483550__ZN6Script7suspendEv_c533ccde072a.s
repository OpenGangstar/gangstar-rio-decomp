/* _ZN6Script7suspendEv
 * Script::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6342
 * Address: 0x00483550  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 6342
 * Status: analysis listing
 */

00483550 <_ZN6Script7suspendEv>:
  483550:	e92d4010 	push	{r4, lr}
  483554:	e5902008 	ldr	r2, [r0, #8]
  483558:	e5903014 	ldr	r3, [r0, #20]
  48355c:	e1a04000 	mov	r4, r0
  483560:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483564:	e3530000 	cmp	r3, #0	; 0x0
  483568:	0a000003 	beq	48357c <_ZN6Script7suspendEv+0x2c>
  48356c:	e1a00003 	mov	r0, r3
  483570:	e5933000 	ldr	r3, [r3]
  483574:	e1a0e00f 	mov	lr, pc
  483578:	e593f018 	ldr	pc, [r3, #24]
  48357c:	e1a00004 	mov	r0, r4
  483580:	e3a01004 	mov	r1, #4	; 0x4
  483584:	e3e02000 	mvn	r2, #0	; 0x0
  483588:	e8bd4010 	pop	{r4, lr}
  48358c:	eaffffd7 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
