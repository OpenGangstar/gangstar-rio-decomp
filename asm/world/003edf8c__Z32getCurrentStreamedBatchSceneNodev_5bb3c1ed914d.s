/* _Z32getCurrentStreamedBatchSceneNodev
 * getCurrentStreamedBatchSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30819
 * Address: 0x003edf8c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:getCurrentStreamedBatchSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30819
 * Status: analysis listing
 */

003edf8c <_Z32getCurrentStreamedBatchSceneNodev>:
  3edf8c:	e59f3010 	ldr	r3, [pc, #16]	; 3edfa4 <_Z32getCurrentStreamedBatchSceneNodev+0x18>
  3edf90:	e92d4010 	push	{r4, lr}
  3edf94:	e79f0003 	ldr	r0, [pc, r3]
  3edf98:	eb000094 	bl	3ee1f0 <_ZN5World12getWorldPartEv>
  3edf9c:	e5900024 	ldr	r0, [r0, #36]
  3edfa0:	e8bd8010 	pop	{r4, pc}
  3edfa4:	00a99ac4 	.word	0x00a99ac4
