/* _ZN9Character10updateMassEv
 * Character::updateMass()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4538
 * Address: 0x0056ee0c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4538
 * Status: analysis listing
 */

0056ee0c <_ZN9Character10updateMassEv>:
  56ee0c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  56ee10:	e5903880 	ldr	r3, [r0, #2176]
  56ee14:	e24dd014 	sub	sp, sp, #20	; 0x14
  56ee18:	e3530000 	cmp	r3, #0	; 0x0
  56ee1c:	0a00001c 	beq	56ee94 <_ZN9Character10updateMassEv+0x88>
  56ee20:	e593106c 	ldr	r1, [r3, #108]
  56ee24:	e30921d4 	movw	r2, #37332	; 0x91d4
  56ee28:	e3402001 	movt	r2, #1	; 0x1
  56ee2c:	e7912002 	ldr	r2, [r1, r2]
  56ee30:	e3120002 	tst	r2, #2	; 0x2
  56ee34:	1a000016 	bne	56ee94 <_ZN9Character10updateMassEv+0x88>
  56ee38:	edd37a22 	flds	s15, [r3, #136]
  56ee3c:	edcd7a00 	fsts	s15, [sp]
  56ee40:	edd37a0e 	flds	s15, [r3, #56]
  56ee44:	ee277aa7 	fmuls	s14, s15, s15
  56ee48:	edd36a0d 	flds	s13, [r3, #52]
  56ee4c:	edd35a22 	flds	s11, [r3, #136]
  56ee50:	edd37a24 	flds	s15, [r3, #144]
  56ee54:	e2831034 	add	r1, r3, #52	; 0x34
  56ee58:	e2800e63 	add	r0, r0, #1584	; 0x630
  56ee5c:	e28d2010 	add	r2, sp, #16	; 0x10
  56ee60:	e2800004 	add	r0, r0, #4	; 0x4
  56ee64:	ed906a00 	flds	s12, [r0]
  56ee68:	e28dc004 	add	ip, sp, #4	; 0x4
  56ee6c:	ee16ea10 	fmrs	lr, s12
  56ee70:	ee067aa6 	fmacs	s14, s13, s13
  56ee74:	ee477a25 	fmacs	s15, s14, s11
  56ee78:	edcd7a03 	fsts	s15, [sp, #12]
  56ee7c:	e8910003 	ldm	r1, {r0, r1}
  56ee80:	e522e010 	str	lr, [r2, #-16]!
  56ee84:	e88c0003 	stm	ip, {r0, r1}
  56ee88:	e1a00003 	mov	r0, r3
  56ee8c:	e1a0100d 	mov	r1, sp
  56ee90:	eb0febac 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  56ee94:	e28dd014 	add	sp, sp, #20	; 0x14
  56ee98:	e8bd8000 	pop	{pc}
