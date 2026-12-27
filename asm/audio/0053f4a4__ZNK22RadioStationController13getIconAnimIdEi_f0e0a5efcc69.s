/* _ZNK22RadioStationController13getIconAnimIdEi
 * RadioStationController::getIconAnimId(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2180
 * Address: 0x0053f4a4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 2180
 * Status: analysis listing
 */

0053f4a4 <_ZNK22RadioStationController13getIconAnimIdEi>:
  53f4a4:	e92d4070 	push	{r4, r5, r6, lr}
  53f4a8:	e2514000 	subs	r4, r1, #0	; 0x0
  53f4ac:	e1a05000 	mov	r5, r0
  53f4b0:	ba000002 	blt	53f4c0 <_ZNK22RadioStationController13getIconAnimIdEi+0x1c>
  53f4b4:	e5903038 	ldr	r3, [r0, #56]
  53f4b8:	e1540003 	cmp	r4, r3
  53f4bc:	ba000002 	blt	53f4cc <_ZNK22RadioStationController13getIconAnimIdEi+0x28>
  53f4c0:	e59f0030 	ldr	r0, [pc, #48]	; 53f4f8 <_ZNK22RadioStationController13getIconAnimIdEi+0x54>
  53f4c4:	e08f0000 	add	r0, pc, r0
  53f4c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  53f4cc:	ebf94617 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  53f4d0:	eb001107 	bl	5438f4 <_ZN12SoundManager18isUserMediaPlayingEv>
  53f4d4:	e3500000 	cmp	r0, #0	; 0x0
  53f4d8:	1a000003 	bne	53f4ec <_ZNK22RadioStationController13getIconAnimIdEi+0x48>
  53f4dc:	e595302c 	ldr	r3, [r5, #44]
  53f4e0:	e0834284 	add	r4, r3, r4, lsl #5
  53f4e4:	e5940018 	ldr	r0, [r4, #24]
  53f4e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  53f4ec:	e59f0008 	ldr	r0, [pc, #8]	; 53f4fc <_ZNK22RadioStationController13getIconAnimIdEi+0x58>
  53f4f0:	e08f0000 	add	r0, pc, r0
  53f4f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  53f4f8:	00835020 	.word	0x00835020
  53f4fc:	008071a4 	.word	0x008071a4
