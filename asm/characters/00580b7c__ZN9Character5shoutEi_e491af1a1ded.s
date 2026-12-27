/* _ZN9Character5shoutEi
 * Character::shout(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16112
 * Address: 0x00580b7c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16112
 * Status: analysis listing
 */

00580b7c <_ZN9Character5shoutEi>:
  580b7c:	e59f2064 	ldr	r2, [pc, #100]	; 580be8 <_ZN9Character5shoutEi+0x6c>
  580b80:	e3073abc 	movw	r3, #31420	; 0x7abc
  580b84:	e92d4070 	push	{r4, r5, r6, lr}
  580b88:	e79f2002 	ldr	r2, [pc, r2]
  580b8c:	e3403001 	movt	r3, #1	; 0x1
  580b90:	e1a04000 	mov	r4, r0
  580b94:	e5922000 	ldr	r2, [r2]
  580b98:	e1a06001 	mov	r6, r1
  580b9c:	e7923003 	ldr	r3, [r2, r3]
  580ba0:	e593301c 	ldr	r3, [r3, #28]
  580ba4:	e1a00003 	mov	r0, r3
  580ba8:	e5933000 	ldr	r3, [r3]
  580bac:	e1a0e00f 	mov	lr, pc
  580bb0:	e593f010 	ldr	pc, [r3, #16]
  580bb4:	e59439ec 	ldr	r3, [r4, #2540]
  580bb8:	e2833e7d 	add	r3, r3, #2000	; 0x7d0
  580bbc:	e1500003 	cmp	r0, r3
  580bc0:	e1a05000 	mov	r5, r0
  580bc4:	33a00000 	movcc	r0, #0	; 0x0
  580bc8:	38bd8070 	popcc	{r4, r5, r6, pc}
  580bcc:	e1a01006 	mov	r1, r6
  580bd0:	e5943000 	ldr	r3, [r4]
  580bd4:	e1a00004 	mov	r0, r4
  580bd8:	e1a0e00f 	mov	lr, pc
  580bdc:	e593f0d8 	ldr	pc, [r3, #216]
  580be0:	e58459ec 	str	r5, [r4, #2540]
  580be4:	e8bd8070 	pop	{r4, r5, r6, pc}
  580be8:	009090fc 	.word	0x009090fc
