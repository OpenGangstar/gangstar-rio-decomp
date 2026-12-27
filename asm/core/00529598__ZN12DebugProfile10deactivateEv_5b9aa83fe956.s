/* _ZN12DebugProfile10deactivateEv
 * DebugProfile::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32332
 * Address: 0x00529598  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugProfile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32332
 * Status: analysis listing
 */

00529598 <_ZN12DebugProfile10deactivateEv>:
  529598:	e92d4010 	push	{r4, lr}
  52959c:	e1a04000 	mov	r4, r0
  5295a0:	e59f0014 	ldr	r0, [pc, #20]	; 5295bc <_ZN12DebugProfile10deactivateEv+0x24>
  5295a4:	e5941008 	ldr	r1, [r4, #8]
  5295a8:	e08f0000 	add	r0, pc, r0
  5295ac:	eb0f6e55 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5295b0:	e3a03000 	mov	r3, #0	; 0x0
  5295b4:	e5c43004 	strb	r3, [r4, #4]
  5295b8:	e8bd8010 	pop	{r4, pc}
  5295bc:	0081c888 	.word	0x0081c888
