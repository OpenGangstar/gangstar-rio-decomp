/* _ZN11Application26cleanAllPressedGamePadBtnsEv
 * Application::cleanAllPressedGamePadBtns()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19144
 * Address: 0x00391650  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 19144
 * Status: analysis listing
 */

00391650 <_ZN11Application26cleanAllPressedGamePadBtnsEv>:
  391650:	e2802b5f 	add	r2, r0, #97280	; 0x17c00
  391654:	e2803b5e 	add	r3, r0, #96256	; 0x17800
  391658:	e3a01000 	mov	r1, #0	; 0x0
  39165c:	e2833fd9 	add	r3, r3, #868	; 0x364
  391660:	e2822064 	add	r2, r2, #100	; 0x64
  391664:	e4831004 	str	r1, [r3], #4
  391668:	e1530002 	cmp	r3, r2
  39166c:	1afffffc 	bne	391664 <_ZN11Application26cleanAllPressedGamePadBtnsEv+0x14>
  391670:	e12fff1e 	bx	lr
