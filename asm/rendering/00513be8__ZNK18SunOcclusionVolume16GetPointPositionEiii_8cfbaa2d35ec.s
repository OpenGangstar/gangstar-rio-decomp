/* _ZNK18SunOcclusionVolume16GetPointPositionEiii
 * SunOcclusionVolume::GetPointPosition(int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33216
 * Address: 0x00513be8  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 33216
 * Status: analysis listing
 */

00513be8 <_ZNK18SunOcclusionVolume16GetPointPositionEiii>:
  513be8:	e92d4010 	push	{r4, lr}
  513bec:	edd17a07 	flds	s15, [r1, #28]
  513bf0:	eef57a40 	fcmpzs	s15
  513bf4:	e1a04000 	mov	r4, r0
  513bf8:	eef1fa10 	fmstat
  513bfc:	0a000012 	beq	513c4c <_ZNK18SunOcclusionVolume16GetPointPositionEiii+0x64>
  513c00:	ed916a01 	flds	s12, [r1, #4]
  513c04:	ed806a00 	fsts	s12, [r0]
  513c08:	edd16a02 	flds	s13, [r1, #8]
  513c0c:	edc06a01 	fsts	s13, [r0, #4]
  513c10:	ee042a90 	fmsr	s9, r2
  513c14:	eeb85ae4 	fsitos	s10, s9
  513c18:	ee043a90 	fmsr	s9, r3
  513c1c:	ed917a03 	flds	s14, [r1, #12]
  513c20:	eef85ae4 	fsitos	s11, s9
  513c24:	eddd4a02 	flds	s9, [sp, #8]
  513c28:	eef84ae4 	fsitos	s9, s9
  513c2c:	ee076a85 	fmacs	s12, s15, s10
  513c30:	ee077aa4 	fmacs	s14, s15, s9
  513c34:	ed806a00 	fsts	s12, [r0]
  513c38:	ee476aa5 	fmacs	s13, s15, s11
  513c3c:	ed807a02 	fsts	s14, [r0, #8]
  513c40:	edc06a01 	fsts	s13, [r0, #4]
  513c44:	e1a00004 	mov	r0, r4
  513c48:	e8bd8010 	pop	{r4, pc}
  513c4c:	edd17a04 	flds	s15, [r1, #16]
  513c50:	edd15a02 	flds	s11, [r1, #8]
  513c54:	edd16a03 	flds	s13, [r1, #12]
  513c58:	ed916a01 	flds	s12, [r1, #4]
  513c5c:	ed917a05 	flds	s14, [r1, #20]
  513c60:	ee366a27 	fadds	s12, s12, s15
  513c64:	edd17a06 	flds	s15, [r1, #24]
  513c68:	e3a01101 	mov	r1, #1073741824	; 0x40000000
  513c6c:	ee357a87 	fadds	s14, s11, s14
  513c70:	ed806a00 	fsts	s12, [r0]
  513c74:	ee767aa7 	fadds	s15, s13, s15
  513c78:	ed807a01 	fsts	s14, [r0, #4]
  513c7c:	edc07a02 	fsts	s15, [r0, #8]
  513c80:	eb00041e 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  513c84:	e1a00004 	mov	r0, r4
  513c88:	e8bd8010 	pop	{r4, pc}
