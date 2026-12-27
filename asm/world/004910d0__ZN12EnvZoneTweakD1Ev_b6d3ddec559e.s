/* _ZN12EnvZoneTweakD1Ev
 * EnvZoneTweak::~EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4987
 * Address: 0x004910d0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4987
 * Status: analysis listing
 */

004910d0 <_ZN12EnvZoneTweakD1Ev>:
  4910d0:	e59f3024 	ldr	r3, [pc, #36]	; 4910fc <_ZN12EnvZoneTweakD1Ev+0x2c>
  4910d4:	e59f2024 	ldr	r2, [pc, #36]	; 491100 <_ZN12EnvZoneTweakD1Ev+0x30>
  4910d8:	e08f3003 	add	r3, pc, r3
  4910dc:	e92d4010 	push	{r4, lr}
  4910e0:	e7932002 	ldr	r2, [r3, r2]
  4910e4:	e1a04000 	mov	r4, r0
  4910e8:	e2822008 	add	r2, r2, #8	; 0x8
  4910ec:	e5802000 	str	r2, [r0]
  4910f0:	eb11f677 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  4910f4:	e1a00004 	mov	r0, r4
  4910f8:	e8bd8010 	pop	{r4, pc}
  4910fc:	009f43cc 	.word	0x009f43cc
  491100:	00003e54 	.word	0x00003e54
