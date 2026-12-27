/* _ZN16AnimationManager16isSynchronizableEii
 * AnimationManager::isSynchronizable(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17782
 * Address: 0x005e5e0c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17782
 * Status: analysis listing
 */

005e5e0c <_ZN16AnimationManager16isSynchronizableEii>:
  5e5e0c:	e35100db 	cmp	r1, #219	; 0xdb
  5e5e10:	035000d4 	cmpeq	r0, #212	; 0xd4
  5e5e14:	0a00000a 	beq	5e5e44 <_ZN16AnimationManager16isSynchronizableEii+0x38>
  5e5e18:	e3510095 	cmp	r1, #149	; 0x95
  5e5e1c:	03500092 	cmpeq	r0, #146	; 0x92
  5e5e20:	0a000007 	beq	5e5e44 <_ZN16AnimationManager16isSynchronizableEii+0x38>
  5e5e24:	e351000a 	cmp	r1, #10	; 0xa
  5e5e28:	03500009 	cmpeq	r0, #9	; 0x9
  5e5e2c:	0a000004 	beq	5e5e44 <_ZN16AnimationManager16isSynchronizableEii+0x38>
  5e5e30:	e3510008 	cmp	r1, #8	; 0x8
  5e5e34:	03500007 	cmpeq	r0, #7	; 0x7
  5e5e38:	13a00000 	movne	r0, #0	; 0x0
  5e5e3c:	03a00001 	moveq	r0, #1	; 0x1
  5e5e40:	e12fff1e 	bx	lr
  5e5e44:	e3a00001 	mov	r0, #1	; 0x1
  5e5e48:	e12fff1e 	bx	lr
