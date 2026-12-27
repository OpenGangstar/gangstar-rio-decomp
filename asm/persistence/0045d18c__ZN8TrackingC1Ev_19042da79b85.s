/* _ZN8TrackingC1Ev
 * Tracking::Tracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8113
 * Address: 0x0045d18c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8113
 * Status: analysis listing
 */

0045d18c <_ZN8TrackingC1Ev>:
  45d18c:	e92d4070 	push	{r4, r5, r6, lr}
  45d190:	e59f4020 	ldr	r4, [pc, #32]	; 45d1b8 <_ZN8TrackingC1Ev+0x2c>
  45d194:	e1a05000 	mov	r5, r0
  45d198:	ebffd2ce 	bl	451cd8 <_ZN11PersistenceC2Ev>
  45d19c:	e59f3018 	ldr	r3, [pc, #24]	; 45d1bc <_ZN8TrackingC1Ev+0x30>
  45d1a0:	e08f4004 	add	r4, pc, r4
  45d1a4:	e1a00005 	mov	r0, r5
  45d1a8:	e7943003 	ldr	r3, [r4, r3]
  45d1ac:	e2833008 	add	r3, r3, #8	; 0x8
  45d1b0:	e5853000 	str	r3, [r5]
  45d1b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  45d1b8:	00a28304 	.word	0x00a28304
  45d1bc:	000007f4 	.word	0x000007f4
