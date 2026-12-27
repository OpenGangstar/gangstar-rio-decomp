/* _ZNK9Character17getLinearVelocityEv
 * Character::getLinearVelocity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26943
 * Address: 0x0056adf0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26943
 * Status: analysis listing
 */

0056adf0 <_ZNK9Character17getLinearVelocityEv>:
  56adf0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  56adf4:	ed2d8b02 	vstmdb	sp!, {d8}
  56adf8:	e5913884 	ldr	r3, [r1, #2180]
  56adfc:	e1a04001 	mov	r4, r1
  56ae00:	e1a05000 	mov	r5, r0
  56ae04:	e3530000 	cmp	r3, #0	; 0x0
  56ae08:	0a000007 	beq	56ae2c <_ZNK9Character17getLinearVelocityEv+0x3c>
  56ae0c:	e30038b8 	movw	r3, #2232	; 0x8b8
  56ae10:	e3a00c01 	mov	r0, #256	; 0x100
  56ae14:	e18160d3 	ldrd	r6, [r1, r3]
  56ae18:	e3a01000 	mov	r1, #0	; 0x0
  56ae1c:	e0062000 	and	r2, r6, r0
  56ae20:	e0073001 	and	r3, r7, r1
  56ae24:	e3520c01 	cmp	r2, #256	; 0x100
  56ae28:	0a000010 	beq	56ae70 <_ZNK9Character17getLinearVelocityEv+0x80>
  56ae2c:	e5943000 	ldr	r3, [r4]
  56ae30:	e1a00004 	mov	r0, r4
  56ae34:	e1a0e00f 	mov	lr, pc
  56ae38:	e593f08c 	ldr	pc, [r3, #140]
  56ae3c:	e5943000 	ldr	r3, [r4]
  56ae40:	ed908a15 	flds	s16, [r0, #84]
  56ae44:	e1a00004 	mov	r0, r4
  56ae48:	e1a0e00f 	mov	lr, pc
  56ae4c:	e593f08c 	ldr	pc, [r3, #140]
  56ae50:	edd07a16 	flds	s15, [r0, #88]
  56ae54:	ed858a00 	fsts	s16, [r5]
  56ae58:	edc57a01 	fsts	s15, [r5, #4]
  56ae5c:	e1a00005 	mov	r0, r5
  56ae60:	eddf7a12 	flds	s15, [pc, #72]
  56ae64:	edc57a02 	fsts	s15, [r5, #8]
  56ae68:	ecbd8b02 	vldmia	sp!, {d8}
  56ae6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  56ae70:	e3530000 	cmp	r3, #0	; 0x0
  56ae74:	1affffec 	bne	56ae2c <_ZNK9Character17getLinearVelocityEv+0x3c>
  56ae78:	e5943000 	ldr	r3, [r4]
  56ae7c:	e1a00004 	mov	r0, r4
  56ae80:	e1a0e00f 	mov	lr, pc
  56ae84:	e593f140 	ldr	pc, [r3, #320]
  56ae88:	e5903000 	ldr	r3, [r0]
  56ae8c:	e1a0e00f 	mov	lr, pc
  56ae90:	e593f08c 	ldr	pc, [r3, #140]
  56ae94:	e5943000 	ldr	r3, [r4]
  56ae98:	ed908a15 	flds	s16, [r0, #84]
  56ae9c:	e1a00004 	mov	r0, r4
  56aea0:	e1a0e00f 	mov	lr, pc
  56aea4:	e593f140 	ldr	pc, [r3, #320]
  56aea8:	e5903000 	ldr	r3, [r0]
  56aeac:	eaffffe5 	b	56ae48 <_ZNK9Character17getLinearVelocityEv+0x58>
  56aeb0:	00000000 	.word	0x00000000
