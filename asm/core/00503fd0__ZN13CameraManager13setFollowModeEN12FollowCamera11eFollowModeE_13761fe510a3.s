/* _ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE
 * CameraManager::setFollowMode(FollowCamera::eFollowMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32801
 * Address: 0x00503fd0  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 32801
 * Status: analysis listing
 */

00503fd0 <_ZN13CameraManager13setFollowModeEN12FollowCamera11eFollowModeE>:
  503fd0:	e92d4070 	push	{r4, r5, r6, lr}
  503fd4:	e1a04000 	mov	r4, r0
  503fd8:	e24dd018 	sub	sp, sp, #24	; 0x18
  503fdc:	e590000c 	ldr	r0, [r0, #12]
  503fe0:	eb000a5e 	bl	506960 <_ZN12FollowCamera13setFollowModeENS_11eFollowModeE>
  503fe4:	e594301c 	ldr	r3, [r4, #28]
  503fe8:	e30c5ccd 	movw	r5, #52429	; 0xcccd
  503fec:	e1a0600d 	mov	r6, sp
  503ff0:	e1a00003 	mov	r0, r3
  503ff4:	e3435dcc 	movt	r5, #15820	; 0x3dcc
  503ff8:	e5933000 	ldr	r3, [r3]
  503ffc:	e1a0e00f 	mov	lr, pc
  504000:	e593f008 	ldr	pc, [r3, #8]
  504004:	e1a02005 	mov	r2, r5
  504008:	e28d100c 	add	r1, sp, #12	; 0xc
  50400c:	e1a03000 	mov	r3, r0
  504010:	e1a00004 	mov	r0, r4
  504014:	edd37a00 	flds	s15, [r3]
  504018:	edcd7a03 	fsts	s15, [sp, #12]
  50401c:	edd37a01 	flds	s15, [r3, #4]
  504020:	edcd7a04 	fsts	s15, [sp, #16]
  504024:	edd37a02 	flds	s15, [r3, #8]
  504028:	edcd7a05 	fsts	s15, [sp, #20]
  50402c:	ebfffa8e 	bl	502a6c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>
  504030:	e594301c 	ldr	r3, [r4, #28]
  504034:	e1a0000d 	mov	r0, sp
  504038:	e1a01003 	mov	r1, r3
  50403c:	e5933000 	ldr	r3, [r3]
  504040:	e1a0e00f 	mov	lr, pc
  504044:	e593f00c 	ldr	pc, [r3, #12]
  504048:	e1a00004 	mov	r0, r4
  50404c:	e1a0100d 	mov	r1, sp
  504050:	e1a02005 	mov	r2, r5
  504054:	ebfffac7 	bl	502b78 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf>
  504058:	e28dd018 	add	sp, sp, #24	; 0x18
  50405c:	e8bd8070 	pop	{r4, r5, r6, pc}
