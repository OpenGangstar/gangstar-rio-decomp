/* _ZN8TrackingD2Ev
 * Tracking::~Tracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28492
 * Address: 0x0045d1c0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28492
 * Status: analysis listing
 */

0045d1c0 <_ZN8TrackingD2Ev>:
  45d1c0:	e59f3024 	ldr	r3, [pc, #36]	; 45d1ec <_ZN8TrackingD2Ev+0x2c>
  45d1c4:	e59f2024 	ldr	r2, [pc, #36]	; 45d1f0 <_ZN8TrackingD2Ev+0x30>
  45d1c8:	e08f3003 	add	r3, pc, r3
  45d1cc:	e92d4010 	push	{r4, lr}
  45d1d0:	e7932002 	ldr	r2, [r3, r2]
  45d1d4:	e1a04000 	mov	r4, r0
  45d1d8:	e2822008 	add	r2, r2, #8	; 0x8
  45d1dc:	e5802000 	str	r2, [r0]
  45d1e0:	ebffd2d2 	bl	451d30 <_ZN11PersistenceD2Ev>
  45d1e4:	e1a00004 	mov	r0, r4
  45d1e8:	e8bd8010 	pop	{r4, pc}
  45d1ec:	00a282dc 	.word	0x00a282dc
  45d1f0:	000007f4 	.word	0x000007f4
