/* _ZN7MenuMgr14SetOrientationEN6glitch5video13E_ORIENTATIONE
 * MenuMgr::SetOrientation(glitch::video::E_ORIENTATION)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12639
 * Address: 0x005c5954  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12639
 * Status: analysis listing
 */

005c5954 <_ZN7MenuMgr14SetOrientationEN6glitch5video13E_ORIENTATIONE>:
  5c5954:	e3a03001 	mov	r3, #1	; 0x1
  5c5958:	e580109c 	str	r1, [r0, #156]
  5c595c:	e5c030a0 	strb	r3, [r0, #160]
  5c5960:	e12fff1e 	bx	lr
