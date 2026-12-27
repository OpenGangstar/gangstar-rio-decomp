/* _ZN7ASprite21GetTransformFromFlagsEj
 * ASprite::GetTransformFromFlags(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7184
 * Address: 0x005e9114  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 7184
 * Status: analysis listing
 */

005e9114 <_ZN7ASprite21GetTransformFromFlagsEj>:
  5e9114:	e3100010 	tst	r0, #16	; 0x10
  5e9118:	0a000003 	beq	5e912c <_ZN7ASprite21GetTransformFromFlagsEj+0x18>
  5e911c:	e3100020 	tst	r0, #32	; 0x20
  5e9120:	13a00002 	movne	r0, #2	; 0x2
  5e9124:	03a00001 	moveq	r0, #1	; 0x1
  5e9128:	e12fff1e 	bx	lr
  5e912c:	e2100020 	ands	r0, r0, #32	; 0x20
  5e9130:	13a00003 	movne	r0, #3	; 0x3
  5e9134:	e12fff1e 	bx	lr
