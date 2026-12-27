/* _ZN12DebugProfile8activateEv
 * DebugProfile::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31710
 * Address: 0x00529570  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugProfile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31710
 * Status: analysis listing
 */

00529570 <_ZN12DebugProfile8activateEv>:
  529570:	e92d4010 	push	{r4, lr}
  529574:	e1a04000 	mov	r4, r0
  529578:	e59f0014 	ldr	r0, [pc, #20]	; 529594 <_ZN12DebugProfile8activateEv+0x24>
  52957c:	e5941008 	ldr	r1, [r4, #8]
  529580:	e08f0000 	add	r0, pc, r0
  529584:	eb0f6e5f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  529588:	e3a03001 	mov	r3, #1	; 0x1
  52958c:	e5c43004 	strb	r3, [r4, #4]
  529590:	e8bd8010 	pop	{r4, pc}
  529594:	0081c8a0 	.word	0x0081c8a0
