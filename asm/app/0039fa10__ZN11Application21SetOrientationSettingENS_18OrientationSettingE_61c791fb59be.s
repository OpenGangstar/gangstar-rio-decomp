/* _ZN11Application21SetOrientationSettingENS_18OrientationSettingE
 * Application::SetOrientationSetting(Application::OrientationSetting)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15686
 * Address: 0x0039fa10  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 15686
 * Status: analysis listing
 */

0039fa10 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE>:
  39fa10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  39fa14:	e59f4080 	ldr	r4, [pc, #128]	; 39fa9c <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x8c>
  39fa18:	e59f6080 	ldr	r6, [pc, #128]	; 39faa0 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x90>
  39fa1c:	e3510001 	cmp	r1, #1	; 0x1
  39fa20:	e08f4004 	add	r4, pc, r4
  39fa24:	e3a03001 	mov	r3, #1	; 0x1
  39fa28:	e1a05001 	mov	r5, r1
  39fa2c:	e7942006 	ldr	r2, [r4, r6]
  39fa30:	e5823000 	str	r3, [r2]
  39fa34:	0a00000c 	beq	39fa6c <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x5c>
  39fa38:	e3510002 	cmp	r1, #2	; 0x2
  39fa3c:	0a000002 	beq	39fa4c <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x3c>
  39fa40:	e3510000 	cmp	r1, #0	; 0x0
  39fa44:	01a01003 	moveq	r1, r3
  39fa48:	1a000004 	bne	39fa60 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x50>
  39fa4c:	e59f3050 	ldr	r3, [pc, #80]	; 39faa4 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x94>
  39fa50:	e7943003 	ldr	r3, [r4, r3]
  39fa54:	e5930000 	ldr	r0, [r3]
  39fa58:	ebfff93a 	bl	39df48 <_ZN11Application18SetGameOrientationEi>
  39fa5c:	eb069fa1 	bl	5478e8 <_Z27setAndroidAutoOrentationOffv>
  39fa60:	e7943006 	ldr	r3, [r4, r6]
  39fa64:	e5835000 	str	r5, [r3]
  39fa68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  39fa6c:	e59f3030 	ldr	r3, [pc, #48]	; 39faa4 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE+0x94>
  39fa70:	e7943003 	ldr	r3, [r4, r3]
  39fa74:	e5937000 	ldr	r7, [r3]
  39fa78:	e1a00007 	mov	r0, r7
  39fa7c:	ebff563c 	bl	375374 <_ZNK3glf3App14GetOrientationEv>
  39fa80:	e1a01000 	mov	r1, r0
  39fa84:	e1a00007 	mov	r0, r7
  39fa88:	ebfff92e 	bl	39df48 <_ZN11Application18SetGameOrientationEi>
  39fa8c:	eb069f66 	bl	54782c <_Z26setAndroidAutoOrentationOnv>
  39fa90:	e7943006 	ldr	r3, [r4, r6]
  39fa94:	e5835000 	str	r5, [r3]
  39fa98:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  39fa9c:	00ae5a84 	.word	0x00ae5a84
  39faa0:	00003800 	.word	0x00003800
  39faa4:	000047e0 	.word	0x000047e0
