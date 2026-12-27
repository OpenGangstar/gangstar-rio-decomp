/* _ZN9Character11filterSpeedEi
 * Character::filterSpeed(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31067
 * Address: 0x0056aeb4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31067
 * Status: analysis listing
 */

0056aeb4 <_ZN9Character11filterSpeedEi>:
  56aeb4:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  56aeb8:	e5903884 	ldr	r3, [r0, #2180]
  56aebc:	e1a04000 	mov	r4, r0
  56aec0:	e3530000 	cmp	r3, #0	; 0x0
  56aec4:	0a000007 	beq	56aee8 <_ZN9Character11filterSpeedEi+0x34>
  56aec8:	e30038b8 	movw	r3, #2232	; 0x8b8
  56aecc:	e3a06c01 	mov	r6, #256	; 0x100
  56aed0:	e3a07000 	mov	r7, #0	; 0x0
  56aed4:	e18080d3 	ldrd	r8, [r0, r3]
  56aed8:	e0082006 	and	r2, r8, r6
  56aedc:	e0093007 	and	r3, r9, r7
  56aee0:	e3520c01 	cmp	r2, #256	; 0x100
  56aee4:	0a000016 	beq	56af44 <_ZN9Character11filterSpeedEi+0x90>
  56aee8:	e5943000 	ldr	r3, [r4]
  56aeec:	e1a00004 	mov	r0, r4
  56aef0:	e1a0e00f 	mov	lr, pc
  56aef4:	e593f08c 	ldr	pc, [r3, #140]
  56aef8:	e2843e61 	add	r3, r4, #1552	; 0x610
  56aefc:	e2833008 	add	r3, r3, #8	; 0x8
  56af00:	edd36a00 	flds	s13, [r3]
  56af04:	edd07a16 	flds	s15, [r0, #88]
  56af08:	ee677aa7 	fmuls	s15, s15, s15
  56af0c:	ed907a15 	flds	s14, [r0, #84]
  56af10:	ee477a07 	fmacs	s15, s14, s14
  56af14:	ed9f7a11 	flds	s14, [pc, #68]
  56af18:	eef17ae7 	fsqrts	s15, s15
  56af1c:	ee877a87 	fdivs	s14, s15, s14
  56af20:	eddf7a0f 	flds	s15, [pc, #60]
  56af24:	ee277a27 	fmuls	s14, s14, s15
  56af28:	eddf7a0e 	flds	s15, [pc, #56]
  56af2c:	ee667aa7 	fmuls	s15, s13, s15
  56af30:	eddf6a0d 	flds	s13, [pc, #52]
  56af34:	ee477a26 	fmacs	s15, s14, s13
  56af38:	ee173a90 	fmrs	r3, s15
  56af3c:	e5843618 	str	r3, [r4, #1560]
  56af40:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  56af44:	e3530000 	cmp	r3, #0	; 0x0
  56af48:	1affffe6 	bne	56aee8 <_ZN9Character11filterSpeedEi+0x34>
  56af4c:	e5903000 	ldr	r3, [r0]
  56af50:	e1a0e00f 	mov	lr, pc
  56af54:	e593f140 	ldr	pc, [r3, #320]
  56af58:	e5903000 	ldr	r3, [r0]
  56af5c:	eaffffe3 	b	56aef0 <_ZN9Character11filterSpeedEi+0x3c>
  56af60:	447a0000 	.word	0x447a0000
  56af64:	45610000 	.word	0x45610000
  56af68:	3f7d70a4 	.word	0x3f7d70a4
  56af6c:	3c23d70b 	.word	0x3c23d70b
