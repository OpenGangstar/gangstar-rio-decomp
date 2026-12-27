/* _ZN13CameraManager9resetZoomEf
 * CameraManager::resetZoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1339
 * Address: 0x00502008  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 1339
 * Status: analysis listing
 */

00502008 <_ZN13CameraManager9resetZoomEf>:
  502008:	e92d4070 	push	{r4, r5, r6, lr}
  50200c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  502010:	e590301c 	ldr	r3, [r0, #28]
  502014:	ee081a10 	fmsr	s16, r1
  502018:	e1a04000 	mov	r4, r0
  50201c:	e3530000 	cmp	r3, #0	; 0x0
  502020:	0a000007 	beq	502044 <_ZN13CameraManager9resetZoomEf+0x3c>
  502024:	e1a00003 	mov	r0, r3
  502028:	e5933000 	ldr	r3, [r3]
  50202c:	e1a0e00f 	mov	lr, pc
  502030:	e593f034 	ldr	pc, [r3, #52]
  502034:	eeb58a40 	fcmpzs	s16
  502038:	e3a05000 	mov	r5, #0	; 0x0
  50203c:	eef1fa10 	fmstat
  502040:	1a000001 	bne	50204c <_ZN13CameraManager9resetZoomEf+0x44>
  502044:	ecbd8b04 	vldmia	sp!, {d8-d9}
  502048:	e8bd8070 	pop	{r4, r5, r6, pc}
  50204c:	e594301c 	ldr	r3, [r4, #28]
  502050:	e1a01005 	mov	r1, r5
  502054:	e1a00003 	mov	r0, r3
  502058:	e5933000 	ldr	r3, [r3]
  50205c:	e1a0e00f 	mov	lr, pc
  502060:	e593f018 	ldr	pc, [r3, #24]
  502064:	e594301c 	ldr	r3, [r4, #28]
  502068:	edd48a14 	flds	s17, [r4, #80]
  50206c:	ed949a15 	flds	s18, [r4, #84]
  502070:	e1a00003 	mov	r0, r3
  502074:	edd49a16 	flds	s19, [r4, #88]
  502078:	e5933000 	ldr	r3, [r3]
  50207c:	e1a0e00f 	mov	lr, pc
  502080:	e593f008 	ldr	pc, [r3, #8]
  502084:	e3a03001 	mov	r3, #1	; 0x1
  502088:	e3a02000 	mov	r2, #0	; 0x0
  50208c:	edd07a02 	flds	s15, [r0, #8]
  502090:	edd06a00 	flds	s13, [r0]
  502094:	ed907a01 	flds	s14, [r0, #4]
  502098:	edc48a14 	fsts	s17, [r4, #80]
  50209c:	ed849a15 	fsts	s18, [r4, #84]
  5020a0:	edc49a16 	fsts	s19, [r4, #88]
  5020a4:	edc46a11 	fsts	s13, [r4, #68]
  5020a8:	ed847a12 	fsts	s14, [r4, #72]
  5020ac:	edc47a13 	fsts	s15, [r4, #76]
  5020b0:	e584505c 	str	r5, [r4, #92]
  5020b4:	ed848a1a 	fsts	s16, [r4, #104]
  5020b8:	edc48a0e 	fsts	s17, [r4, #56]
  5020bc:	ed849a0f 	fsts	s18, [r4, #60]
  5020c0:	edc49a10 	fsts	s19, [r4, #64]
  5020c4:	e5c43035 	strb	r3, [r4, #53]
  5020c8:	e5843060 	str	r3, [r4, #96]
  5020cc:	e5c42036 	strb	r2, [r4, #54]
  5020d0:	e5c43064 	strb	r3, [r4, #100]
  5020d4:	eaffffda 	b	502044 <_ZN13CameraManager9resetZoomEf+0x3c>
