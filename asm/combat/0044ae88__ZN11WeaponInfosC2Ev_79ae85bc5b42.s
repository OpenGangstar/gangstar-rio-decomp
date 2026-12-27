/* _ZN11WeaponInfosC2Ev
 * WeaponInfos::WeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10937
 * Address: 0x0044ae88  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponInfos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10937
 * Status: analysis listing
 */

0044ae88 <_ZN11WeaponInfosC2Ev>:
  44ae88:	e3a03000 	mov	r3, #0	; 0x0
  44ae8c:	e3e0c000 	mvn	ip, #0	; 0x0
  44ae90:	e1a02003 	mov	r2, r3
  44ae94:	e1a01003 	mov	r1, r3
  44ae98:	eddf7a10 	flds	s15, [pc, #64]
  44ae9c:	e580c124 	str	ip, [r0, #292]
  44aea0:	e58030b0 	str	r3, [r0, #176]
  44aea4:	edc07a4b 	fsts	s15, [r0, #300]
  44aea8:	e58030b4 	str	r3, [r0, #180]
  44aeac:	e58030b8 	str	r3, [r0, #184]
  44aeb0:	e58030bc 	str	r3, [r0, #188]
  44aeb4:	e58030c0 	str	r3, [r0, #192]
  44aeb8:	e58030c4 	str	r3, [r0, #196]
  44aebc:	e5803130 	str	r3, [r0, #304]
  44aec0:	e5c03128 	strb	r3, [r0, #296]
  44aec4:	e5c0312b 	strb	r3, [r0, #299]
  44aec8:	e5c03129 	strb	r3, [r0, #297]
  44aecc:	e7801002 	str	r1, [r0, r2]
  44aed0:	e2822004 	add	r2, r2, #4	; 0x4
  44aed4:	e35200b0 	cmp	r2, #176	; 0xb0
  44aed8:	1afffffb 	bne	44aecc <_ZN11WeaponInfosC2Ev+0x44>
  44aedc:	e12fff1e 	bx	lr
  44aee0:	00000000 	.word	0x00000000
