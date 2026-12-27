/* _ZN9Character11hasAttackedEj
 * Character::hasAttacked(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29833
 * Address: 0x0057a23c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29833
 * Status: analysis listing
 */

0057a23c <_ZN9Character11hasAttackedEj>:
  57a23c:	e59f2048 	ldr	r2, [pc, #72]	; 57a28c <_ZN9Character11hasAttackedEj+0x50>
  57a240:	e3073abc 	movw	r3, #31420	; 0x7abc
  57a244:	e92d4070 	push	{r4, r5, r6, lr}
  57a248:	e79f2002 	ldr	r2, [pc, r2]
  57a24c:	e3403001 	movt	r3, #1	; 0x1
  57a250:	e1a04000 	mov	r4, r0
  57a254:	e5922000 	ldr	r2, [r2]
  57a258:	e1a05001 	mov	r5, r1
  57a25c:	e7923003 	ldr	r3, [r2, r3]
  57a260:	e593301c 	ldr	r3, [r3, #28]
  57a264:	e1a00003 	mov	r0, r3
  57a268:	e5933000 	ldr	r3, [r3]
  57a26c:	e1a0e00f 	mov	lr, pc
  57a270:	e593f010 	ldr	pc, [r3, #16]
  57a274:	e59439c4 	ldr	r3, [r4, #2500]
  57a278:	e0630000 	rsb	r0, r3, r0
  57a27c:	e1500005 	cmp	r0, r5
  57a280:	83a00000 	movhi	r0, #0	; 0x0
  57a284:	93a00001 	movls	r0, #1	; 0x1
  57a288:	e8bd8070 	pop	{r4, r5, r6, pc}
  57a28c:	0090fa3c 	.word	0x0090fa3c
