/* _ZN13CameraManager4zoomEff
 * CameraManager::zoom(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7384
 * Address: 0x00501f38  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 7384
 * Status: analysis listing
 */

00501f38 <_ZN13CameraManager4zoomEff>:
  501f38:	e92d4070 	push	{r4, r5, r6, lr}
  501f3c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  501f40:	e590301c 	ldr	r3, [r0, #28]
  501f44:	ee082a10 	fmsr	s16, r2
  501f48:	e1a04000 	mov	r4, r0
  501f4c:	e3530000 	cmp	r3, #0	; 0x0
  501f50:	0a000007 	beq	501f74 <_ZN13CameraManager4zoomEff+0x3c>
  501f54:	e1a00003 	mov	r0, r3
  501f58:	e5933000 	ldr	r3, [r3]
  501f5c:	e1a0e00f 	mov	lr, pc
  501f60:	e593f030 	ldr	pc, [r3, #48]
  501f64:	eeb58a40 	fcmpzs	s16
  501f68:	e3a05000 	mov	r5, #0	; 0x0
  501f6c:	eef1fa10 	fmstat
  501f70:	1a000001 	bne	501f7c <_ZN13CameraManager4zoomEff+0x44>
  501f74:	ecbd8b04 	vldmia	sp!, {d8-d9}
  501f78:	e8bd8070 	pop	{r4, r5, r6, pc}
  501f7c:	e594301c 	ldr	r3, [r4, #28]
  501f80:	e1a01005 	mov	r1, r5
  501f84:	e1a00003 	mov	r0, r3
  501f88:	e5933000 	ldr	r3, [r3]
  501f8c:	e1a0e00f 	mov	lr, pc
  501f90:	e593f018 	ldr	pc, [r3, #24]
  501f94:	e594301c 	ldr	r3, [r4, #28]
  501f98:	edd48a14 	flds	s17, [r4, #80]
  501f9c:	ed949a15 	flds	s18, [r4, #84]
  501fa0:	e1a00003 	mov	r0, r3
  501fa4:	edd49a16 	flds	s19, [r4, #88]
  501fa8:	e5933000 	ldr	r3, [r3]
  501fac:	e1a0e00f 	mov	lr, pc
  501fb0:	e593f008 	ldr	pc, [r3, #8]
  501fb4:	e3a03001 	mov	r3, #1	; 0x1
  501fb8:	e3a02000 	mov	r2, #0	; 0x0
  501fbc:	edd07a02 	flds	s15, [r0, #8]
  501fc0:	edd06a00 	flds	s13, [r0]
  501fc4:	ed907a01 	flds	s14, [r0, #4]
  501fc8:	edc48a14 	fsts	s17, [r4, #80]
  501fcc:	ed849a15 	fsts	s18, [r4, #84]
  501fd0:	edc49a16 	fsts	s19, [r4, #88]
  501fd4:	edc46a11 	fsts	s13, [r4, #68]
  501fd8:	ed847a12 	fsts	s14, [r4, #72]
  501fdc:	edc47a13 	fsts	s15, [r4, #76]
  501fe0:	e584505c 	str	r5, [r4, #92]
  501fe4:	ed848a1a 	fsts	s16, [r4, #104]
  501fe8:	edc48a0e 	fsts	s17, [r4, #56]
  501fec:	ed849a0f 	fsts	s18, [r4, #60]
  501ff0:	edc49a10 	fsts	s19, [r4, #64]
  501ff4:	e5c43035 	strb	r3, [r4, #53]
  501ff8:	e5843060 	str	r3, [r4, #96]
  501ffc:	e5c42036 	strb	r2, [r4, #54]
  502000:	e5c43064 	strb	r3, [r4, #100]
  502004:	eaffffda 	b	501f74 <_ZN13CameraManager4zoomEff+0x3c>
