/* _Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_
 * planeBoxOverlap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30604
 * Address: 0x003e4b3c  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:planeBoxOverlap
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30604
 * Status: analysis listing
 */

003e4b3c <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_>:
  3e4b3c:	ed907a00 	flds	s14, [r0]
  3e4b40:	edd26a00 	flds	s13, [r2]
  3e4b44:	eeb57ac0 	fcmpezs	s14
  3e4b48:	edd17a00 	flds	s15, [r1]
  3e4b4c:	e24dd018 	sub	sp, sp, #24	; 0x18
  3e4b50:	eeb16a66 	fnegs	s12, s13
  3e4b54:	eef1fa10 	fmstat
  3e4b58:	de366a67 	fsubsle	s12, s12, s15
  3e4b5c:	ce766ae7 	fsubsgt	s13, s13, s15
  3e4b60:	dd8d6a00 	fstsle	s12, [sp]
  3e4b64:	de767ae7 	fsubsle	s15, s13, s15
  3e4b68:	cdcd6a00 	fstsgt	s13, [sp]
  3e4b6c:	edd26a01 	flds	s13, [r2, #4]
  3e4b70:	ce767a67 	fsubsgt	s15, s12, s15
  3e4b74:	eef15a66 	fnegs	s11, s13
  3e4b78:	edcd7a03 	fsts	s15, [sp, #12]
  3e4b7c:	ed906a01 	flds	s12, [r0, #4]
  3e4b80:	edd17a01 	flds	s15, [r1, #4]
  3e4b84:	eeb56ac0 	fcmpezs	s12
  3e4b88:	eef1fa10 	fmstat
  3e4b8c:	de755ae7 	fsubsle	s11, s11, s15
  3e4b90:	ce766ae7 	fsubsgt	s13, s13, s15
  3e4b94:	ddcd5a01 	fstsle	s11, [sp, #4]
  3e4b98:	de767ae7 	fsubsle	s15, s13, s15
  3e4b9c:	cdcd6a01 	fstsgt	s13, [sp, #4]
  3e4ba0:	ce757ae7 	fsubsgt	s15, s11, s15
  3e4ba4:	edd25a02 	flds	s11, [r2, #8]
  3e4ba8:	edcd7a04 	fsts	s15, [sp, #16]
  3e4bac:	eeb15a65 	fnegs	s10, s11
  3e4bb0:	edd06a02 	flds	s13, [r0, #8]
  3e4bb4:	edd17a02 	flds	s15, [r1, #8]
  3e4bb8:	eef56ac0 	fcmpezs	s13
  3e4bbc:	eef1fa10 	fmstat
  3e4bc0:	ce755ae7 	fsubsgt	s11, s11, s15
  3e4bc4:	de355a67 	fsubsle	s10, s10, s15
  3e4bc8:	cdcd5a02 	fstsgt	s11, [sp, #8]
  3e4bcc:	de757ae7 	fsubsle	s15, s11, s15
  3e4bd0:	eddd5a03 	flds	s11, [sp, #12]
  3e4bd4:	dd8d5a02 	fstsle	s10, [sp, #8]
  3e4bd8:	ce757a67 	fsubsgt	s15, s10, s15
  3e4bdc:	edcd7a05 	fsts	s15, [sp, #20]
  3e4be0:	eddd7a04 	flds	s15, [sp, #16]
  3e4be4:	ee667a27 	fmuls	s15, s12, s15
  3e4be8:	ee477a25 	fmacs	s15, s14, s11
  3e4bec:	eddd5a05 	flds	s11, [sp, #20]
  3e4bf0:	ee467aa5 	fmacs	s15, s13, s11
  3e4bf4:	eef57ac0 	fcmpezs	s15
  3e4bf8:	eef1fa10 	fmstat
  3e4bfc:	c3a00000 	movgt	r0, #0	; 0x0
  3e4c00:	ca000009 	bgt	3e4c2c <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0xf0>
  3e4c04:	eddd7a01 	flds	s15, [sp, #4]
  3e4c08:	ee667a27 	fmuls	s15, s12, s15
  3e4c0c:	ed9d6a00 	flds	s12, [sp]
  3e4c10:	ee477a06 	fmacs	s15, s14, s12
  3e4c14:	ed9d7a02 	flds	s14, [sp, #8]
  3e4c18:	ee467a87 	fmacs	s15, s13, s14
  3e4c1c:	eef57ac0 	fcmpezs	s15
  3e4c20:	eef1fa10 	fmstat
  3e4c24:	b3a00000 	movlt	r0, #0	; 0x0
  3e4c28:	a3a00001 	movge	r0, #1	; 0x1
  3e4c2c:	e28dd018 	add	sp, sp, #24	; 0x18
  3e4c30:	e12fff1e 	bx	lr
