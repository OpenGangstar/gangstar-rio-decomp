/* _Z14UseVoxProfilerv
 * UseVoxProfiler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19675
 * Address: 0x0039157c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:UseVoxProfiler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19675
 * Status: analysis listing
 */

0039157c <_Z14UseVoxProfilerv>:
  39157c:	e59f301c 	ldr	r3, [pc, #28]	; 3915a0 <_Z14UseVoxProfilerv+0x24>
  391580:	e79f3003 	ldr	r3, [pc, r3]
  391584:	e5d30000 	ldrb	r0, [r3]
  391588:	e3500000 	cmp	r0, #0	; 0x0
  39158c:	012fff1e 	bxeq	lr
  391590:	e59f300c 	ldr	r3, [pc, #12]	; 3915a4 <_Z14UseVoxProfilerv+0x28>
  391594:	e79f3003 	ldr	r3, [pc, r3]
  391598:	e5d30000 	ldrb	r0, [r3]
  39159c:	e12fff1e 	bx	lr
  3915a0:	00af85ec 	.word	0x00af85ec
  3915a4:	00af4a80 	.word	0x00af4a80
