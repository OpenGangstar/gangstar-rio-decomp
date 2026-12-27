/* _ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE
 * CustomBillboardSceneNode::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17741
 * Address: 0x0046da30  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17741
 * Status: analysis listing
 */

0046da30 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE>:
  46da30:	e92d4070 	push	{r4, r5, r6, lr}
  46da34:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  46da38:	e59031ac 	ldr	r3, [r0, #428]
  46da3c:	e24dd060 	sub	sp, sp, #96	; 0x60
  46da40:	e1a06000 	mov	r6, r0
  46da44:	e3530000 	cmp	r3, #0	; 0x0
  46da48:	0a00004a 	beq	46db78 <_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE+0x148>
  46da4c:	e5903000 	ldr	r3, [r0]
  46da50:	e28d5054 	add	r5, sp, #84	; 0x54
  46da54:	e1a0e00f 	mov	lr, pc
  46da58:	e593f050 	ldr	pc, [r3, #80]
  46da5c:	e3a02041 	mov	r2, #65	; 0x41
  46da60:	e3a04000 	mov	r4, #0	; 0x0
  46da64:	e5cd4044 	strb	r4, [sp, #68]
  46da68:	ed9f8a45 	flds	s16, [pc, #276]
  46da6c:	e1a01000 	mov	r1, r0
  46da70:	e28d0004 	add	r0, sp, #4	; 0x4
  46da74:	ebfc0d4e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  46da78:	e1a01006 	mov	r1, r6
  46da7c:	e1a00005 	mov	r0, r5
  46da80:	eddd8a01 	flds	s17, [sp, #4]
  46da84:	ed9d9a02 	flds	s18, [sp, #8]
  46da88:	eddd9a03 	flds	s19, [sp, #12]
  46da8c:	ed9daa05 	flds	s20, [sp, #20]
  46da90:	edddaa06 	flds	s21, [sp, #24]
  46da94:	ed9dba07 	flds	s22, [sp, #28]
  46da98:	edddba09 	flds	s23, [sp, #36]
  46da9c:	edddca0a 	flds	s25, [sp, #40]
  46daa0:	ed9dca0b 	flds	s24, [sp, #44]
  46daa4:	e5cd4044 	strb	r4, [sp, #68]
  46daa8:	eb08ab8c 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46daac:	eddd6a15 	flds	s13, [sp, #84]
  46dab0:	ed9d7a16 	flds	s14, [sp, #88]
  46dab4:	ee486a88 	fmacs	s13, s17, s16
  46dab8:	eddd7a17 	flds	s15, [sp, #92]
  46dabc:	e3a020ff 	mov	r2, #255	; 0xff
  46dac0:	e28d6048 	add	r6, sp, #72	; 0x48
  46dac4:	e7cf2414 	bfi	r2, r4, #8, #8
  46dac8:	e1a00005 	mov	r0, r5
  46dacc:	e7d72814 	bfi	r2, r4, #16, #8
  46dad0:	e1a01006 	mov	r1, r6
  46dad4:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  46dad8:	ee097a08 	fmacs	s14, s18, s16
  46dadc:	edcd6a12 	fsts	s13, [sp, #72]
  46dae0:	ee497a88 	fmacs	s15, s19, s16
  46dae4:	ed8d7a13 	fsts	s14, [sp, #76]
  46dae8:	edcd7a14 	fsts	s15, [sp, #80]
  46daec:	ebfd1644 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  46daf0:	eddd6a15 	flds	s13, [sp, #84]
  46daf4:	ed9d7a16 	flds	s14, [sp, #88]
  46daf8:	ee4a6a08 	fmacs	s13, s20, s16
  46dafc:	eddd7a17 	flds	s15, [sp, #92]
  46db00:	e1a02004 	mov	r2, r4
  46db04:	e1a00005 	mov	r0, r5
  46db08:	e7c72014 	bfi	r2, r4, #0, #8
  46db0c:	e1a01006 	mov	r1, r6
  46db10:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  46db14:	e7d72814 	bfi	r2, r4, #16, #8
  46db18:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  46db1c:	ee0a7a88 	fmacs	s14, s21, s16
  46db20:	edcd6a12 	fsts	s13, [sp, #72]
  46db24:	ee4b7a08 	fmacs	s15, s22, s16
  46db28:	ed8d7a13 	fsts	s14, [sp, #76]
  46db2c:	edcd7a14 	fsts	s15, [sp, #80]
  46db30:	ebfd1633 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  46db34:	eddd6a15 	flds	s13, [sp, #84]
  46db38:	eddd7a16 	flds	s15, [sp, #88]
  46db3c:	ed9d7a17 	flds	s14, [sp, #92]
  46db40:	ee4b6a88 	fmacs	s13, s23, s16
  46db44:	e1a02004 	mov	r2, r4
  46db48:	e1a00005 	mov	r0, r5
  46db4c:	e7c72014 	bfi	r2, r4, #0, #8
  46db50:	e1a01006 	mov	r1, r6
  46db54:	e7cf2414 	bfi	r2, r4, #8, #8
  46db58:	e38228ff 	orr	r2, r2, #16711680	; 0xff0000
  46db5c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  46db60:	ee0c7a08 	fmacs	s14, s24, s16
  46db64:	edcd6a12 	fsts	s13, [sp, #72]
  46db68:	ee4c7a88 	fmacs	s15, s25, s16
  46db6c:	ed8d7a14 	fsts	s14, [sp, #80]
  46db70:	edcd7a13 	fsts	s15, [sp, #76]
  46db74:	ebfd1622 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  46db78:	e28dd060 	add	sp, sp, #96	; 0x60
  46db7c:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  46db80:	e8bd8070 	pop	{r4, r5, r6, pc}
  46db84:	43960000 	.word	0x43960000
