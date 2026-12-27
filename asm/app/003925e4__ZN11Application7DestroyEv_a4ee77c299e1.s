/* _ZN11Application7DestroyEv
 * Application::Destroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12737
 * Address: 0x003925e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 12737
 * Status: analysis listing
 */

003925e4 <_ZN11Application7DestroyEv>:
  3925e4:	e92d4010 	push	{r4, lr}
  3925e8:	e1a04000 	mov	r4, r0
  3925ec:	eb00000a 	bl	39261c <_ZN11Application4QuitEv>
  3925f0:	e3540000 	cmp	r4, #0	; 0x0
  3925f4:	0a000003 	beq	392608 <_ZN11Application7DestroyEv+0x24>
  3925f8:	e1a00004 	mov	r0, r4
  3925fc:	e5943000 	ldr	r3, [r4]
  392600:	e1a0e00f 	mov	lr, pc
  392604:	e593f004 	ldr	pc, [r3, #4]
  392608:	e59f0008 	ldr	r0, [pc, #8]	; 392618 <_ZN11Application7DestroyEv+0x34>
  39260c:	e08f0000 	add	r0, pc, r0
  392610:	e8bd4010 	pop	{r4, lr}
  392614:	ea15ca3b 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  392618:	00a036f8 	.word	0x00a036f8
