/* _ZN9GS3DStuff10draw3dAABBERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE
 * GS3DStuff::draw3dAABB(glitch::core::aabbox3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1153
 * Address: 0x003b2dc4  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 1153
 * Status: analysis listing
 */

003b2dc4 <_ZN9GS3DStuff10draw3dAABBERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>:
  3b2dc4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b2dc8:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3b2dcc:	e1a04001 	mov	r4, r1
  3b2dd0:	e28da05c 	add	sl, sp, #92	; 0x5c
  3b2dd4:	e28d7050 	add	r7, sp, #80	; 0x50
  3b2dd8:	e1a05000 	mov	r5, r0
  3b2ddc:	e28d9044 	add	r9, sp, #68	; 0x44
  3b2de0:	ebff79f8 	bl	3915c8 <_Z14GetVideoDriverv>
  3b2de4:	e1a0000a 	mov	r0, sl
  3b2de8:	e1a01007 	mov	r1, r7
  3b2dec:	e1a02004 	mov	r2, r4
  3b2df0:	edd57a02 	flds	s15, [r5, #8]
  3b2df4:	e28d3038 	add	r3, sp, #56	; 0x38
  3b2df8:	edcd7a04 	fsts	s15, [sp, #16]
  3b2dfc:	edd55a03 	flds	s11, [r5, #12]
  3b2e00:	edcd5a08 	fsts	s11, [sp, #32]
  3b2e04:	ed956a04 	flds	s12, [r5, #16]
  3b2e08:	ed8d6a06 	fsts	s12, [sp, #24]
  3b2e0c:	ed955a05 	flds	s10, [r5, #20]
  3b2e10:	ed8d5a10 	fsts	s10, [sp, #64]
  3b2e14:	ed957a00 	flds	s14, [r5]
  3b2e18:	ed8d7a02 	fsts	s14, [sp, #8]
  3b2e1c:	edd56a01 	flds	s13, [r5, #4]
  3b2e20:	e58d3004 	str	r3, [sp, #4]
  3b2e24:	edcd6a03 	fsts	s13, [sp, #12]
  3b2e28:	edcd5a17 	fsts	s11, [sp, #92]
  3b2e2c:	ed8d6a18 	fsts	s12, [sp, #96]
  3b2e30:	ed8d5a19 	fsts	s10, [sp, #100]
  3b2e34:	edcd5a14 	fsts	s11, [sp, #80]
  3b2e38:	edcd6a15 	fsts	s13, [sp, #84]
  3b2e3c:	ed8d5a16 	fsts	s10, [sp, #88]
  3b2e40:	ed8d7a11 	fsts	s14, [sp, #68]
  3b2e44:	ed8d6a12 	fsts	s12, [sp, #72]
  3b2e48:	ed8d5a13 	fsts	s10, [sp, #76]
  3b2e4c:	ed8d7a0e 	fsts	s14, [sp, #56]
  3b2e50:	edcd6a0f 	fsts	s13, [sp, #60]
  3b2e54:	edcd5a0b 	fsts	s11, [sp, #44]
  3b2e58:	ed8d6a0c 	fsts	s12, [sp, #48]
  3b2e5c:	edcd7a0d 	fsts	s15, [sp, #52]
  3b2e60:	edcd6a09 	fsts	s13, [sp, #36]
  3b2e64:	edcd7a0a 	fsts	s15, [sp, #40]
  3b2e68:	ed8d7a05 	fsts	s14, [sp, #20]
  3b2e6c:	edcd7a07 	fsts	s15, [sp, #28]
  3b2e70:	eb000163 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2e74:	e1a00007 	mov	r0, r7
  3b2e78:	e1a01009 	mov	r1, r9
  3b2e7c:	e1a02004 	mov	r2, r4
  3b2e80:	e28d802c 	add	r8, sp, #44	; 0x2c
  3b2e84:	eb00015e 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2e88:	e1a00009 	mov	r0, r9
  3b2e8c:	e59d1004 	ldr	r1, [sp, #4]
  3b2e90:	e1a02004 	mov	r2, r4
  3b2e94:	eb00015a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2e98:	e28d6020 	add	r6, sp, #32	; 0x20
  3b2e9c:	e59d0004 	ldr	r0, [sp, #4]
  3b2ea0:	e1a0100a 	mov	r1, sl
  3b2ea4:	e1a02004 	mov	r2, r4
  3b2ea8:	e28db014 	add	fp, sp, #20	; 0x14
  3b2eac:	eb000154 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2eb0:	e1a00008 	mov	r0, r8
  3b2eb4:	e1a01006 	mov	r1, r6
  3b2eb8:	e1a02004 	mov	r2, r4
  3b2ebc:	eb000150 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2ec0:	e28d5008 	add	r5, sp, #8	; 0x8
  3b2ec4:	e1a00006 	mov	r0, r6
  3b2ec8:	e1a0100b 	mov	r1, fp
  3b2ecc:	e1a02004 	mov	r2, r4
  3b2ed0:	eb00014b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2ed4:	e1a0000b 	mov	r0, fp
  3b2ed8:	e1a01005 	mov	r1, r5
  3b2edc:	e1a02004 	mov	r2, r4
  3b2ee0:	eb000147 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2ee4:	e1a00005 	mov	r0, r5
  3b2ee8:	e1a01008 	mov	r1, r8
  3b2eec:	e1a02004 	mov	r2, r4
  3b2ef0:	eb000143 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2ef4:	e1a0000a 	mov	r0, sl
  3b2ef8:	e1a01008 	mov	r1, r8
  3b2efc:	e1a02004 	mov	r2, r4
  3b2f00:	eb00013f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2f04:	e1a00007 	mov	r0, r7
  3b2f08:	e1a01006 	mov	r1, r6
  3b2f0c:	e1a02004 	mov	r2, r4
  3b2f10:	eb00013b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2f14:	e1a00009 	mov	r0, r9
  3b2f18:	e1a0100b 	mov	r1, fp
  3b2f1c:	e1a02004 	mov	r2, r4
  3b2f20:	eb000137 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2f24:	e59d0004 	ldr	r0, [sp, #4]
  3b2f28:	e1a01005 	mov	r1, r5
  3b2f2c:	e1a02004 	mov	r2, r4
  3b2f30:	eb000133 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2f34:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3b2f38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
