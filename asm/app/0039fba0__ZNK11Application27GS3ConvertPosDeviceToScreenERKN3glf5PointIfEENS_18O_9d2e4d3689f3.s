/* _ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE
 * Application::GS3ConvertPosDeviceToScreen(glf::Point<float> const&, Application::OrientationSetting) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17560
 * Address: 0x0039fba0  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 17560
 * Status: analysis listing
 */

0039fba0 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE>:
  39fba0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  39fba4:	e24dd014 	sub	sp, sp, #20	; 0x14
  39fba8:	e1a04001 	mov	r4, r1
  39fbac:	e1a07002 	mov	r7, r2
  39fbb0:	e1a06000 	mov	r6, r0
  39fbb4:	ebff5524 	bl	37504c <_ZNK3glf3App14GetAppSettingsEv>
  39fbb8:	ed947a01 	flds	s14, [r4, #4]
  39fbbc:	edd46a00 	flds	s13, [r4]
  39fbc0:	e28d100c 	add	r1, sp, #12	; 0xc
  39fbc4:	e28d2008 	add	r2, sp, #8	; 0x8
  39fbc8:	e3a03000 	mov	r3, #0	; 0x0
  39fbcc:	edd07a03 	flds	s15, [r0, #12]
  39fbd0:	ee277a87 	fmuls	s14, s15, s14
  39fbd4:	e1a00006 	mov	r0, r6
  39fbd8:	ee677aa6 	fmuls	s15, s15, s13
  39fbdc:	eebd7ac7 	ftosizs	s14, s14
  39fbe0:	eefd7ae7 	ftosizs	s15, s15
  39fbe4:	ee175a10 	fmrs	r5, s14
  39fbe8:	e6ff5075 	uxth	r5, r5
  39fbec:	ee174a90 	fmrs	r4, s15
  39fbf0:	ebff5606 	bl	375410 <_ZNK3glf3App13GetWindowSizeERiS1_i>
  39fbf4:	e3570002 	cmp	r7, #2	; 0x2
  39fbf8:	e6ff4074 	uxth	r4, r4
  39fbfc:	0a000002 	beq	39fc0c <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE+0x6c>
  39fc00:	e1840805 	orr	r0, r4, r5, lsl #16
  39fc04:	e28dd014 	add	sp, sp, #20	; 0x14
  39fc08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  39fc0c:	eb006687 	bl	3b9630 <_ZN9GS3DStuff21GetCurrentOrientationEv>
  39fc10:	e3073b49 	movw	r3, #31561	; 0x7b49
  39fc14:	e3403001 	movt	r3, #1	; 0x1
  39fc18:	e7d63003 	ldrb	r3, [r6, r3]
  39fc1c:	e3530000 	cmp	r3, #0	; 0x0
  39fc20:	0a000001 	beq	39fc2c <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE+0x8c>
  39fc24:	e3500000 	cmp	r0, #0	; 0x0
  39fc28:	0afffff4 	beq	39fc00 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE+0x60>
  39fc2c:	e59d300c 	ldr	r3, [sp, #12]
  39fc30:	e0644003 	rsb	r4, r4, r3
  39fc34:	e59d3008 	ldr	r3, [sp, #8]
  39fc38:	e0655003 	rsb	r5, r5, r3
  39fc3c:	e6ff4074 	uxth	r4, r4
  39fc40:	e6ff5075 	uxth	r5, r5
  39fc44:	eaffffed 	b	39fc00 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE+0x60>
