/* _Z26getCurrentLodStreamingAlgov
 * getCurrentLodStreamingAlgo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5176
 * Address: 0x003edf70  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:getCurrentLodStreamingAlgo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5176
 * Status: analysis listing
 */

003edf70 <_Z26getCurrentLodStreamingAlgov>:
  3edf70:	e59f3010 	ldr	r3, [pc, #16]	; 3edf88 <_Z26getCurrentLodStreamingAlgov+0x18>
  3edf74:	e92d4010 	push	{r4, lr}
  3edf78:	e79f0003 	ldr	r0, [pc, r3]
  3edf7c:	eb00009b 	bl	3ee1f0 <_ZN5World12getWorldPartEv>
  3edf80:	e590002c 	ldr	r0, [r0, #44]
  3edf84:	e8bd8010 	pop	{r4, pc}
  3edf88:	00a99ae0 	.word	0x00a99ae0
