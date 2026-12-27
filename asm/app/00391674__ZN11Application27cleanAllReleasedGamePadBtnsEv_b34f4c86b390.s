/* _ZN11Application27cleanAllReleasedGamePadBtnsEv
 * Application::cleanAllReleasedGamePadBtns()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26558
 * Address: 0x00391674  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 26558
 * Status: analysis listing
 */

00391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>:
  391674:	e2803b5f 	add	r3, r0, #97280	; 0x17c00
  391678:	e3a01000 	mov	r1, #0	; 0x0
  39167c:	e2832f59 	add	r2, r3, #356	; 0x164
  391680:	e2833064 	add	r3, r3, #100	; 0x64
  391684:	e4831004 	str	r1, [r3], #4
  391688:	e1530002 	cmp	r3, r2
  39168c:	1afffffc 	bne	391684 <_ZN11Application27cleanAllReleasedGamePadBtnsEv+0x10>
  391690:	e12fff1e 	bx	lr
