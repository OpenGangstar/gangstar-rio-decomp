/* _ZN11Application12isGameLoadedEv
 * Application::isGameLoaded()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3981
 * Address: 0x003915e8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 3981
 * Status: analysis listing
 */

003915e8 <_ZN11Application12isGameLoadedEv>:
  3915e8:	e59f3008 	ldr	r3, [pc, #8]	; 3915f8 <_ZN11Application12isGameLoadedEv+0x10>
  3915ec:	e79f3003 	ldr	r3, [pc, r3]
  3915f0:	e5d30000 	ldrb	r0, [r3]
  3915f4:	e12fff1e 	bx	lr
  3915f8:	00af44c8 	.word	0x00af44c8
