/* _ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE
 * Application::ConvertPosDeviceToScreen(glf::Point<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16969
 * Address: 0x0039fabc  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 16969
 * Status: analysis listing
 */

0039fabc <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE>:
  39fabc:	e92d4030 	push	{r4, r5, lr}
  39fac0:	e24dd014 	sub	sp, sp, #20	; 0x14
  39fac4:	e1a05001 	mov	r5, r1
  39fac8:	e1a04000 	mov	r4, r0
  39facc:	ebfffff5 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  39fad0:	e3500001 	cmp	r0, #1	; 0x1
  39fad4:	0a000019 	beq	39fb40 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x84>
  39fad8:	e3500002 	cmp	r0, #2	; 0x2
  39fadc:	0a000010 	beq	39fb24 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x68>
  39fae0:	e3500000 	cmp	r0, #0	; 0x0
  39fae4:	0a00000e 	beq	39fb24 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x68>
  39fae8:	e1a00004 	mov	r0, r4
  39faec:	e1a01005 	mov	r1, r5
  39faf0:	ebff5656 	bl	375450 <_ZNK3glf3App24ConvertPosDeviceToScreenERKNS_5PointIfEE>
  39faf4:	e1cd00b0 	strh	r0, [sp]
  39faf8:	e7ef0850 	ubfx	r0, r0, #16, #16
  39fafc:	e1cd00b2 	strh	r0, [sp, #2]
  39fb00:	e3a00000 	mov	r0, #0	; 0x0
  39fb04:	e59d3000 	ldr	r3, [sp]
  39fb08:	e58d300c 	str	r3, [sp, #12]
  39fb0c:	e1dd20bc 	ldrh	r2, [sp, #12]
  39fb10:	e1dd30be 	ldrh	r3, [sp, #14]
  39fb14:	e7cf0012 	bfi	r0, r2, #0, #16
  39fb18:	e7df0813 	bfi	r0, r3, #16, #16
  39fb1c:	e28dd014 	add	sp, sp, #20	; 0x14
  39fb20:	e8bd8030 	pop	{r4, r5, pc}
  39fb24:	e1a00004 	mov	r0, r4
  39fb28:	ebffffde 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  39fb2c:	e1a01005 	mov	r1, r5
  39fb30:	e1a02000 	mov	r2, r0
  39fb34:	e1a00004 	mov	r0, r4
  39fb38:	eb000018 	bl	39fba0 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE>
  39fb3c:	eaffffec 	b	39faf4 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x38>
  39fb40:	ebffc4e5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39fb44:	eb0158e5 	bl	3f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>
  39fb48:	e3500000 	cmp	r0, #0	; 0x0
  39fb4c:	1a000011 	bne	39fb98 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0xdc>
  39fb50:	eb0066b6 	bl	3b9630 <_ZN9GS3DStuff21GetCurrentOrientationEv>
  39fb54:	e3500003 	cmp	r0, #3	; 0x3
  39fb58:	908ff100 	addls	pc, pc, r0, lsl #2
  39fb5c:	eaffffe1 	b	39fae8 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x2c>
  39fb60:	ea000007 	b	39fb84 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0xc8>
  39fb64:	ea000001 	b	39fb70 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0xb4>
  39fb68:	ea000000 	b	39fb70 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0xb4>
  39fb6c:	ea000004 	b	39fb84 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0xc8>
  39fb70:	e1a00004 	mov	r0, r4
  39fb74:	e1a01005 	mov	r1, r5
  39fb78:	e3a02002 	mov	r2, #2	; 0x2
  39fb7c:	eb000007 	bl	39fba0 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE>
  39fb80:	eaffffdb 	b	39faf4 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x38>
  39fb84:	e1a00004 	mov	r0, r4
  39fb88:	e1a01005 	mov	r1, r5
  39fb8c:	e3a02000 	mov	r2, #0	; 0x0
  39fb90:	eb000002 	bl	39fba0 <_ZNK11Application27GS3ConvertPosDeviceToScreenERKN3glf5PointIfEENS_18OrientationSettingE>
  39fb94:	eaffffd6 	b	39faf4 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x38>
  39fb98:	eb006687 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  39fb9c:	eaffffeb 	b	39fb50 <_ZNK11Application24ConvertPosDeviceToScreenERKN3glf5PointIfEE+0x94>
