/* _ZN11CoverObject7ReleaseEv
 * CoverObject::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23112
 * Address: 0x004870d0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 23112
 * Status: analysis listing
 */

004870d0 <_ZN11CoverObject7ReleaseEv>:
  4870d0:	e59f3024 	ldr	r3, [pc, #36]	; 4870fc <_ZN11CoverObject7ReleaseEv+0x2c>
  4870d4:	e280106c 	add	r1, r0, #108	; 0x6c
  4870d8:	e92d4010 	push	{r4, lr}
  4870dc:	e79f3003 	ldr	r3, [pc, r3]
  4870e0:	e1a04000 	mov	r4, r0
  4870e4:	e3a02001 	mov	r2, #1	; 0x1
  4870e8:	e5930000 	ldr	r0, [r3]
  4870ec:	ebfd21c3 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4870f0:	e1a00004 	mov	r0, r4
  4870f4:	e8bd4010 	pop	{r4, lr}
  4870f8:	eafd0e82 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4870fc:	009ffcf4 	.word	0x009ffcf4
