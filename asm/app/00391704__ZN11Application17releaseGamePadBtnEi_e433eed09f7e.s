/* _ZN11Application17releaseGamePadBtnEi
 * Application::releaseGamePadBtn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3057
 * Address: 0x00391704  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 3057
 * Status: analysis listing
 */

00391704 <_ZN11Application17releaseGamePadBtnEi>:
  391704:	e35100ff 	cmp	r1, #255	; 0xff
  391708:	90801001 	addls	r1, r0, r1
  39170c:	93a03001 	movls	r3, #1	; 0x1
  391710:	92811b5f 	addls	r1, r1, #97280	; 0x17c00
  391714:	92811060 	addls	r1, r1, #96	; 0x60
  391718:	95c13004 	strbls	r3, [r1, #4]
  39171c:	e12fff1e 	bx	lr
