/* _ZN8TrackingD1Ev
 * Tracking::~Tracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17587
 * Address: 0x0045d1f4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17587
 * Status: analysis listing
 */

0045d1f4 <_ZN8TrackingD1Ev>:
  45d1f4:	e59f3024 	ldr	r3, [pc, #36]	; 45d220 <_ZN8TrackingD1Ev+0x2c>
  45d1f8:	e59f2024 	ldr	r2, [pc, #36]	; 45d224 <_ZN8TrackingD1Ev+0x30>
  45d1fc:	e08f3003 	add	r3, pc, r3
  45d200:	e92d4010 	push	{r4, lr}
  45d204:	e7932002 	ldr	r2, [r3, r2]
  45d208:	e1a04000 	mov	r4, r0
  45d20c:	e2822008 	add	r2, r2, #8	; 0x8
  45d210:	e5802000 	str	r2, [r0]
  45d214:	ebffd2c5 	bl	451d30 <_ZN11PersistenceD2Ev>
  45d218:	e1a00004 	mov	r0, r4
  45d21c:	e8bd8010 	pop	{r4, pc}
  45d220:	00a282a8 	.word	0x00a282a8
  45d224:	000007f4 	.word	0x000007f4
