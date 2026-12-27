/* _ZN11Application21wasGamePadBtnReleasedEi
 * Application::wasGamePadBtnReleased(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6602
 * Address: 0x00391720  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 6602
 * Status: analysis listing
 */

00391720 <_ZN11Application21wasGamePadBtnReleasedEi>:
  391720:	e35100ff 	cmp	r1, #255	; 0xff
  391724:	8a00000c 	bhi	39175c <_ZN11Application21wasGamePadBtnReleasedEi+0x3c>
  391728:	e0801001 	add	r1, r0, r1
  39172c:	e2813b5f 	add	r3, r1, #97280	; 0x17c00
  391730:	e2833060 	add	r3, r3, #96	; 0x60
  391734:	e5d32004 	ldrb	r2, [r3, #4]
  391738:	e3520000 	cmp	r2, #0	; 0x0
  39173c:	0a000006 	beq	39175c <_ZN11Application21wasGamePadBtnReleasedEi+0x3c>
  391740:	e2811b5e 	add	r1, r1, #96256	; 0x17800
  391744:	e3a02000 	mov	r2, #0	; 0x0
  391748:	e2811e36 	add	r1, r1, #864	; 0x360
  39174c:	e3a00001 	mov	r0, #1	; 0x1
  391750:	e5c12004 	strb	r2, [r1, #4]
  391754:	e5c32004 	strb	r2, [r3, #4]
  391758:	e12fff1e 	bx	lr
  39175c:	e3a00000 	mov	r0, #0	; 0x0
  391760:	e12fff1e 	bx	lr
