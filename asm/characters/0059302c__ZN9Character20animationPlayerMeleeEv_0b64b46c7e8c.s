/* _ZN9Character20animationPlayerMeleeEv
 * Character::animationPlayerMelee()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7333
 * Address: 0x0059302c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7333
 * Status: analysis listing
 */

0059302c <_ZN9Character20animationPlayerMeleeEv>:
  59302c:	e92d4010 	push	{r4, lr}
  593030:	e1a04000 	mov	r4, r0
  593034:	ebffffcf 	bl	592f78 <_ZN9Character20animationPlayerClearEv>
  593038:	e1a00004 	mov	r0, r4
  59303c:	e3a0107e 	mov	r1, #126	; 0x7e
  593040:	ebffff51 	bl	592d8c <_ZN9Character18animationPlayerAddEi>
  593044:	e1a00004 	mov	r0, r4
  593048:	e3a0107f 	mov	r1, #127	; 0x7f
  59304c:	ebffff4e 	bl	592d8c <_ZN9Character18animationPlayerAddEi>
  593050:	e1a00004 	mov	r0, r4
  593054:	e3a01080 	mov	r1, #128	; 0x80
  593058:	ebffff4b 	bl	592d8c <_ZN9Character18animationPlayerAddEi>
  59305c:	e1a00004 	mov	r0, r4
  593060:	e8bd4010 	pop	{r4, lr}
  593064:	eaffffc6 	b	592f84 <_ZN9Character20animationPlayerStartEv>
