/* _ZN11WeaponInfosC1Ev
 * WeaponInfos::WeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3742
 * Address: 0x0044aee4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponInfos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3742
 * Status: analysis listing
 */

0044aee4 <_ZN11WeaponInfosC1Ev>:
  44aee4:	e3a03000 	mov	r3, #0	; 0x0
  44aee8:	e3e0c000 	mvn	ip, #0	; 0x0
  44aeec:	e1a02003 	mov	r2, r3
  44aef0:	e1a01003 	mov	r1, r3
  44aef4:	eddf7a10 	flds	s15, [pc, #64]
  44aef8:	e580c124 	str	ip, [r0, #292]
  44aefc:	e58030b0 	str	r3, [r0, #176]
  44af00:	edc07a4b 	fsts	s15, [r0, #300]
  44af04:	e58030b4 	str	r3, [r0, #180]
  44af08:	e58030b8 	str	r3, [r0, #184]
  44af0c:	e58030bc 	str	r3, [r0, #188]
  44af10:	e58030c0 	str	r3, [r0, #192]
  44af14:	e58030c4 	str	r3, [r0, #196]
  44af18:	e5803130 	str	r3, [r0, #304]
  44af1c:	e5c03128 	strb	r3, [r0, #296]
  44af20:	e5c0312b 	strb	r3, [r0, #299]
  44af24:	e5c03129 	strb	r3, [r0, #297]
  44af28:	e7801002 	str	r1, [r0, r2]
  44af2c:	e2822004 	add	r2, r2, #4	; 0x4
  44af30:	e35200b0 	cmp	r2, #176	; 0xb0
  44af34:	1afffffb 	bne	44af28 <_ZN11WeaponInfosC1Ev+0x44>
  44af38:	e12fff1e 	bx	lr
  44af3c:	00000000 	.word	0x00000000
