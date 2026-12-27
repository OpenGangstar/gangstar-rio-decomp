/* _ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE
 * EnvZone::Contains(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28221
 * Address: 0x00488c80  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 28221
 * Status: analysis listing
 */

00488c80 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>:
  488c80:	ed907a22 	flds	s14, [r0, #136]
  488c84:	edd17a00 	flds	s15, [r1]
  488c88:	eeb47ae7 	fcmpes	s14, s15
  488c8c:	eef1fa10 	fmstat
  488c90:	83a03000 	movhi	r3, #0	; 0x0
  488c94:	8a000004 	bhi	488cac <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x2c>
  488c98:	ed907a25 	flds	s14, [r0, #148]
  488c9c:	eef47ac7 	fcmpes	s15, s14
  488ca0:	eef1fa10 	fmstat
  488ca4:	83a03000 	movhi	r3, #0	; 0x0
  488ca8:	93a03001 	movls	r3, #1	; 0x1
  488cac:	edd17a01 	flds	s15, [r1, #4]
  488cb0:	ed907a23 	flds	s14, [r0, #140]
  488cb4:	eeb47ae7 	fcmpes	s14, s15
  488cb8:	eef1fa10 	fmstat
  488cbc:	8a000010 	bhi	488d04 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x84>
  488cc0:	ed907a26 	flds	s14, [r0, #152]
  488cc4:	eef47ac7 	fcmpes	s15, s14
  488cc8:	eef1fa10 	fmstat
  488ccc:	92033001 	andls	r3, r3, #1	; 0x1
  488cd0:	8a00000b 	bhi	488d04 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x84>
  488cd4:	edd17a02 	flds	s15, [r1, #8]
  488cd8:	ed907a24 	flds	s14, [r0, #144]
  488cdc:	eeb47ae7 	fcmpes	s14, s15
  488ce0:	eef1fa10 	fmstat
  488ce4:	8a000004 	bhi	488cfc <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x7c>
  488ce8:	ed907a27 	flds	s14, [r0, #156]
  488cec:	eef47ac7 	fcmpes	s15, s14
  488cf0:	eef1fa10 	fmstat
  488cf4:	91a00003 	movls	r0, r3
  488cf8:	912fff1e 	bxls	lr
  488cfc:	e3a00000 	mov	r0, #0	; 0x0
  488d00:	e12fff1e 	bx	lr
  488d04:	e3a03000 	mov	r3, #0	; 0x0
  488d08:	eafffff1 	b	488cd4 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x54>
