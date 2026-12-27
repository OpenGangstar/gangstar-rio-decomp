/* _Z23getCurrentStreamingAlgov
 * getCurrentStreamingAlgo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3147
 * Address: 0x003edf40  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:getCurrentStreamingAlgo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3147
 * Status: analysis listing
 */

003edf40 <_Z23getCurrentStreamingAlgov>:
  3edf40:	e59f3024 	ldr	r3, [pc, #36]	; 3edf6c <_Z23getCurrentStreamingAlgov+0x2c>
  3edf44:	e92d4010 	push	{r4, lr}
  3edf48:	e79f4003 	ldr	r4, [pc, r3]
  3edf4c:	e1a00004 	mov	r0, r4
  3edf50:	eb0000a6 	bl	3ee1f0 <_ZN5World12getWorldPartEv>
  3edf54:	e3500000 	cmp	r0, #0	; 0x0
  3edf58:	08bd8010 	popeq	{r4, pc}
  3edf5c:	e1a00004 	mov	r0, r4
  3edf60:	eb0000a2 	bl	3ee1f0 <_ZN5World12getWorldPartEv>
  3edf64:	e5900028 	ldr	r0, [r0, #40]
  3edf68:	e8bd8010 	pop	{r4, pc}
  3edf6c:	00a99b10 	.word	0x00a99b10
