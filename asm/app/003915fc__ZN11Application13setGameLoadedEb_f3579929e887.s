/* _ZN11Application13setGameLoadedEb
 * Application::setGameLoaded(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24510
 * Address: 0x003915fc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 24510
 * Status: analysis listing
 */

003915fc <_ZN11Application13setGameLoadedEb>:
  3915fc:	e59f3008 	ldr	r3, [pc, #8]	; 39160c <_ZN11Application13setGameLoadedEb+0x10>
  391600:	e79f3003 	ldr	r3, [pc, r3]
  391604:	e5c30000 	strb	r0, [r3]
  391608:	e12fff1e 	bx	lr
  39160c:	00af44b4 	.word	0x00af44b4
