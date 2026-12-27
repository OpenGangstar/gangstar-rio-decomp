/* _ZN9GS3DStuff11isStreamingEv
 * GS3DStuff::isStreaming()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8136
 * Address: 0x003b7ad4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 8136
 * Status: analysis listing
 */

003b7ad4 <_ZN9GS3DStuff11isStreamingEv>:
  3b7ad4:	e59f3010 	ldr	r3, [pc, #16]	; 3b7aec <_ZN9GS3DStuff11isStreamingEv+0x18>
  3b7ad8:	e79f3003 	ldr	r3, [pc, r3]
  3b7adc:	e5930000 	ldr	r0, [r3]
  3b7ae0:	e2500000 	subs	r0, r0, #0	; 0x0
  3b7ae4:	13a00001 	movne	r0, #1	; 0x1
  3b7ae8:	e12fff1e 	bx	lr
  3b7aec:	00ace788 	.word	0x00ace788
