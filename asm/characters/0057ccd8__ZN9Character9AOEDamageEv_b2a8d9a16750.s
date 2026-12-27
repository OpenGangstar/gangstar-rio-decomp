/* _ZN9Character9AOEDamageEv
 * Character::AOEDamage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19378
 * Address: 0x0057ccd8  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19378
 * Status: analysis listing
 */

0057ccd8 <_ZN9Character9AOEDamageEv>:
  57ccd8:	e92d4030 	push	{r4, r5, lr}
  57ccdc:	ed2d8b02 	vstmdb	sp!, {d8}
  57cce0:	e1a04000 	mov	r4, r0
  57cce4:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  57cce8:	e1a01004 	mov	r1, r4
  57ccec:	e28d00bc 	add	r0, sp, #188	; 0xbc
  57ccf0:	e5943000 	ldr	r3, [r4]
  57ccf4:	e1a0e00f 	mov	lr, pc
  57ccf8:	e593f06c 	ldr	pc, [r3, #108]
  57ccfc:	e5943000 	ldr	r3, [r4]
  57cd00:	e1a00004 	mov	r0, r4
  57cd04:	e1a0500d 	mov	r5, sp
  57cd08:	e1a0e00f 	mov	lr, pc
  57cd0c:	e593f164 	ldr	pc, [r3, #356]
  57cd10:	ed9d6a2f 	flds	s12, [sp, #188]
  57cd14:	eddd6a30 	flds	s13, [sp, #192]
  57cd18:	ed9d7a31 	flds	s14, [sp, #196]
  57cd1c:	eddf7a44 	flds	s15, [pc, #272]
  57cd20:	e3a01001 	mov	r1, #1	; 0x1
  57cd24:	ed908a3b 	flds	s16, [r0, #236]
  57cd28:	eeb88ac8 	fsitos	s16, s16
  57cd2c:	e1a0000d 	mov	r0, sp
  57cd30:	ee385a06 	fadds	s10, s16, s12
  57cd34:	ee785a26 	fadds	s11, s16, s13
  57cd38:	ee784a07 	fadds	s9, s16, s14
  57cd3c:	ee366a48 	fsubs	s12, s12, s16
  57cd40:	ee766ac8 	fsubs	s13, s13, s16
  57cd44:	ee377a48 	fsubs	s14, s14, s16
  57cd48:	ee844aa7 	fdivs	s8, s9, s15
  57cd4c:	eec64a27 	fdivs	s9, s12, s15
  57cd50:	ed8d4a2b 	fsts	s8, [sp, #172]
  57cd54:	ee866aa7 	fdivs	s12, s13, s15
  57cd58:	edcd4a26 	fsts	s9, [sp, #152]
  57cd5c:	eec76a27 	fdivs	s13, s14, s15
  57cd60:	ed8d6a27 	fsts	s12, [sp, #156]
  57cd64:	ee857a27 	fdivs	s14, s10, s15
  57cd68:	edcd6a2a 	fsts	s13, [sp, #168]
  57cd6c:	eec57aa7 	fdivs	s15, s11, s15
  57cd70:	ed8d7a28 	fsts	s14, [sp, #160]
  57cd74:	edcd7a29 	fsts	s15, [sp, #164]
  57cd78:	ebf9619c 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  57cd7c:	ed8d8a04 	fsts	s16, [sp, #16]
  57cd80:	e58d4008 	str	r4, [sp, #8]
  57cd84:	e1a00004 	mov	r0, r4
  57cd88:	e5943000 	ldr	r3, [r4]
  57cd8c:	e1a0e00f 	mov	lr, pc
  57cd90:	e593f164 	ldr	pc, [r3, #356]
  57cd94:	e5943000 	ldr	r3, [r4]
  57cd98:	e1a02000 	mov	r2, r0
  57cd9c:	e1a00004 	mov	r0, r4
  57cda0:	e59210e4 	ldr	r1, [r2, #228]
  57cda4:	e59220e8 	ldr	r2, [r2, #232]
  57cda8:	e0822001 	add	r2, r2, r1
  57cdac:	e1a02082 	lsl	r2, r2, #1
  57cdb0:	e58d2014 	str	r2, [sp, #20]
  57cdb4:	e1a0e00f 	mov	lr, pc
  57cdb8:	e593f164 	ldr	pc, [r3, #356]
  57cdbc:	e5943000 	ldr	r3, [r4]
  57cdc0:	e59020e0 	ldr	r2, [r0, #224]
  57cdc4:	e1a00004 	mov	r0, r4
  57cdc8:	e58d2018 	str	r2, [sp, #24]
  57cdcc:	e1a0e00f 	mov	lr, pc
  57cdd0:	e593f164 	ldr	pc, [r3, #356]
  57cdd4:	ebfb33da 	bl	449d44 <_ZNK6Weapon8getAngleEv>
  57cdd8:	e5943000 	ldr	r3, [r4]
  57cddc:	e1a01004 	mov	r1, r4
  57cde0:	ee070a10 	fmsr	s14, r0
  57cde4:	eef87ac7 	fsitos	s15, s14
  57cde8:	e28d00b0 	add	r0, sp, #176	; 0xb0
  57cdec:	edcd7a08 	fsts	s15, [sp, #32]
  57cdf0:	e1a0e00f 	mov	lr, pc
  57cdf4:	e593f078 	ldr	pc, [r3, #120]
  57cdf8:	e59f3038 	ldr	r3, [pc, #56]	; 57ce38 <_ZN9Character9AOEDamageEv+0x160>
  57cdfc:	e1a0100d 	mov	r1, sp
  57ce00:	e28d2098 	add	r2, sp, #152	; 0x98
  57ce04:	e79f3003 	ldr	r3, [pc, r3]
  57ce08:	eddd7a2c 	flds	s15, [sp, #176]
  57ce0c:	edcd7a09 	fsts	s15, [sp, #36]
  57ce10:	eddd7a2d 	flds	s15, [sp, #180]
  57ce14:	e5930000 	ldr	r0, [r3]
  57ce18:	edcd7a0a 	fsts	s15, [sp, #40]
  57ce1c:	eddd7a2e 	flds	s15, [sp, #184]
  57ce20:	edcd7a0b 	fsts	s15, [sp, #44]
  57ce24:	eb0fc01d 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  57ce28:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  57ce2c:	ecbd8b02 	vldmia	sp!, {d8}
  57ce30:	e8bd8030 	pop	{r4, r5, pc}
  57ce34:	42c80000 	.word	0x42c80000
  57ce38:	00909fcc 	.word	0x00909fcc
