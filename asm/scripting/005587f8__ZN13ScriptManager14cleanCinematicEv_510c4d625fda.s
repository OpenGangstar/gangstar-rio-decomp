/* _ZN13ScriptManager14cleanCinematicEv
 * ScriptManager::cleanCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10240
 * Address: 0x005587f8  Size: 0x414
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 10240
 * Status: analysis listing
 */

005587f8 <_ZN13ScriptManager14cleanCinematicEv>:
  5587f8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5587fc:	e5903540 	ldr	r3, [r0, #1344]
  558800:	e59f53d4 	ldr	r5, [pc, #980]	; 558bdc <_ZN13ScriptManager14cleanCinematicEv+0x3e4>
  558804:	e24dd014 	sub	sp, sp, #20	; 0x14
  558808:	e3530000 	cmp	r3, #0	; 0x0
  55880c:	e1a04000 	mov	r4, r0
  558810:	e08f5005 	add	r5, pc, r5
  558814:	0a00005f 	beq	558998 <_ZN13ScriptManager14cleanCinematicEv+0x1a0>
  558818:	ebfda026 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  55881c:	e3a01000 	mov	r1, #0	; 0x0
  558820:	ebfda735 	bl	4c24fc <_ZN8SpawnMgr5PauseEb>
  558824:	e5943548 	ldr	r3, [r4, #1352]
  558828:	e1a00003 	mov	r0, r3
  55882c:	e5933000 	ldr	r3, [r3]
  558830:	e1a0e00f 	mov	lr, pc
  558834:	e593f034 	ldr	pc, [r3, #52]
  558838:	ee070a90 	fmsr	s15, r0
  55883c:	e2840e56 	add	r0, r4, #1376	; 0x560
  558840:	e280000c 	add	r0, r0, #12	; 0xc
  558844:	ed907a00 	flds	s14, [r0]
  558848:	eef47ac7 	fcmpes	s15, s14
  55884c:	eef1fa10 	fmstat
  558850:	4a000052 	bmi	5589a0 <_ZN13ScriptManager14cleanCinematicEv+0x1a8>
  558854:	e1a00004 	mov	r0, r4
  558858:	eb000967 	bl	55adfc <_ZN13ScriptManager15updateCinematicEv>
  55885c:	e594355c 	ldr	r3, [r4, #1372]
  558860:	e5942560 	ldr	r2, [r4, #1376]
  558864:	e0632002 	rsb	r2, r3, r2
  558868:	e1b02122 	lsrs	r2, r2, #2
  55886c:	0a00000f 	beq	5588b0 <_ZN13ScriptManager14cleanCinematicEv+0xb8>
  558870:	e3a02000 	mov	r2, #0	; 0x0
  558874:	e1a06002 	mov	r6, r2
  558878:	e1a07002 	mov	r7, r2
  55887c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  558880:	e1a00004 	mov	r0, r4
  558884:	e3a02000 	mov	r2, #0	; 0x0
  558888:	e2866001 	add	r6, r6, #1	; 0x1
  55888c:	ebfff79b 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  558890:	e5c07028 	strb	r7, [r0, #40]
  558894:	ebfcab69 	bl	483640 <_ZN6Script4lockEv>
  558898:	e594355c 	ldr	r3, [r4, #1372]
  55889c:	e5941560 	ldr	r1, [r4, #1376]
  5588a0:	e1a02006 	mov	r2, r6
  5588a4:	e0631001 	rsb	r1, r3, r1
  5588a8:	e1560141 	cmp	r6, r1, asr #2
  5588ac:	3afffff2 	bcc	55887c <_ZN13ScriptManager14cleanCinematicEv+0x84>
  5588b0:	e1a00004 	mov	r0, r4
  5588b4:	eb00016d 	bl	558e70 <_ZN13ScriptManager20swapNodesWithObjectsEv>
  5588b8:	e3a01001 	mov	r1, #1	; 0x1
  5588bc:	e1a00004 	mov	r0, r4
  5588c0:	ebfffd03 	bl	557cd4 <_ZN13ScriptManager16setCanSkipDialogEb>
  5588c4:	e1a00004 	mov	r0, r4
  5588c8:	ebfff7f8 	bl	5568b0 <_ZN13ScriptManager22resumeBlockingCommandsEv>
  5588cc:	e3a03000 	mov	r3, #0	; 0x0
  5588d0:	e5c43576 	strb	r3, [r4, #1398]
  5588d4:	ebfc2170 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5588d8:	ebfc2464 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  5588dc:	e3500000 	cmp	r0, #0	; 0x0
  5588e0:	0a00005f 	beq	558a64 <_ZN13ScriptManager14cleanCinematicEv+0x26c>
  5588e4:	e59f72f4 	ldr	r7, [pc, #756]	; 558be0 <_ZN13ScriptManager14cleanCinematicEv+0x3e8>
  5588e8:	e59f62f4 	ldr	r6, [pc, #756]	; 558be4 <_ZN13ScriptManager14cleanCinematicEv+0x3ec>
  5588ec:	e795b007 	ldr	fp, [r5, r7]
  5588f0:	e7952006 	ldr	r2, [r5, r6]
  5588f4:	e59b3000 	ldr	r3, [fp]
  5588f8:	e5931008 	ldr	r1, [r3, #8]
  5588fc:	e3c11902 	bic	r1, r1, #32768	; 0x8000
  558900:	e5831008 	str	r1, [r3, #8]
  558904:	e5d23000 	ldrb	r3, [r2]
  558908:	e3530000 	cmp	r3, #0	; 0x0
  55890c:	0a00002e 	beq	5589cc <_ZN13ScriptManager14cleanCinematicEv+0x1d4>
  558910:	e1a00004 	mov	r0, r4
  558914:	ebffe9fb 	bl	553108 <_ZN13ScriptManager18cleanCinematicNodeEv>
  558918:	e7953006 	ldr	r3, [r5, r6]
  55891c:	e5d33000 	ldrb	r3, [r3]
  558920:	e3530000 	cmp	r3, #0	; 0x0
  558924:	13a03000 	movne	r3, #0	; 0x0
  558928:	15c435a8 	strbne	r3, [r4, #1448]
  55892c:	e59f32b4 	ldr	r3, [pc, #692]	; 558be8 <_ZN13ScriptManager14cleanCinematicEv+0x3f0>
  558930:	e7956003 	ldr	r6, [r5, r3]
  558934:	e5963000 	ldr	r3, [r6]
  558938:	e3130001 	tst	r3, #1	; 0x1
  55893c:	0a000004 	beq	558954 <_ZN13ScriptManager14cleanCinematicEv+0x15c>
  558940:	e59f42a4 	ldr	r4, [pc, #676]	; 558bec <_ZN13ScriptManager14cleanCinematicEv+0x3f4>
  558944:	e7950004 	ldr	r0, [r5, r4]
  558948:	e28dd014 	add	sp, sp, #20	; 0x14
  55894c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  558950:	ea01fb54 	b	5d76a8 <_ZN7DayTime23ClearCinematicLightZoneEv>
  558954:	e1a00006 	mov	r0, r6
  558958:	ebf86156 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  55895c:	e3500000 	cmp	r0, #0	; 0x0
  558960:	0afffff6 	beq	558940 <_ZN13ScriptManager14cleanCinematicEv+0x148>
  558964:	e59f4280 	ldr	r4, [pc, #640]	; 558bec <_ZN13ScriptManager14cleanCinematicEv+0x3f4>
  558968:	e7957004 	ldr	r7, [r5, r4]
  55896c:	e1a00007 	mov	r0, r7
  558970:	eb01e0b7 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  558974:	e1a00006 	mov	r0, r6
  558978:	ebf861fc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  55897c:	e59f326c 	ldr	r3, [pc, #620]	; 558bf0 <_ZN13ScriptManager14cleanCinematicEv+0x3f8>
  558980:	e1a00007 	mov	r0, r7
  558984:	e7951003 	ldr	r1, [r5, r3]
  558988:	e59f3264 	ldr	r3, [pc, #612]	; 558bf4 <_ZN13ScriptManager14cleanCinematicEv+0x3fc>
  55898c:	e7952003 	ldr	r2, [r5, r3]
  558990:	ebf86022 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  558994:	eaffffea 	b	558944 <_ZN13ScriptManager14cleanCinematicEv+0x14c>
  558998:	e28dd014 	add	sp, sp, #20	; 0x14
  55899c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5589a0:	eddf6a8c 	flds	s13, [pc, #560]
  5589a4:	ee877a26 	fdivs	s14, s14, s13
  5589a8:	e59f0248 	ldr	r0, [pc, #584]	; 558bf8 <_ZN13ScriptManager14cleanCinematicEv+0x400>
  5589ac:	e08f0000 	add	r0, pc, r0
  5589b0:	eec76aa6 	fdivs	s13, s15, s13
  5589b4:	eeb75ae6 	fcvtds	d5, s13
  5589b8:	eeb77ac7 	fcvtds	d7, s14
  5589bc:	ec532b15 	vmov	r2, r3, d5
  5589c0:	ed8d7b00 	vstr	d7, [sp]
  5589c4:	eb0eb14f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5589c8:	eaffffa1 	b	558854 <_ZN13ScriptManager14cleanCinematicEv+0x5c>
  5589cc:	e1a00004 	mov	r0, r4
  5589d0:	e3a01003 	mov	r1, #3	; 0x3
  5589d4:	ebfff810 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  5589d8:	e59b3000 	ldr	r3, [fp]
  5589dc:	e5932884 	ldr	r2, [r3, #2180]
  5589e0:	e3520000 	cmp	r2, #0	; 0x0
  5589e4:	0a000009 	beq	558a10 <_ZN13ScriptManager14cleanCinematicEv+0x218>
  5589e8:	e30028b8 	movw	r2, #2232	; 0x8b8
  5589ec:	e18300d2 	ldrd	r0, [r3, r2]
  5589f0:	e1cd00f8 	strd	r0, [sp, #8]
  5589f4:	e3a00c01 	mov	r0, #256	; 0x100
  5589f8:	e1cd80d8 	ldrd	r8, [sp, #8]
  5589fc:	e3a01000 	mov	r1, #0	; 0x0
  558a00:	e0088000 	and	r8, r8, r0
  558a04:	e0099001 	and	r9, r9, r1
  558a08:	e3580c01 	cmp	r8, #256	; 0x100
  558a0c:	0a00002e 	beq	558acc <_ZN13ScriptManager14cleanCinematicEv+0x2d4>
  558a10:	ebfea2e3 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  558a14:	e795c007 	ldr	ip, [r5, r7]
  558a18:	e3a02000 	mov	r2, #0	; 0x0
  558a1c:	e3a03000 	mov	r3, #0	; 0x0
  558a20:	e1a01002 	mov	r1, r2
  558a24:	e58d2000 	str	r2, [sp]
  558a28:	e59c2000 	ldr	r2, [ip]
  558a2c:	ebfea623 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  558a30:	ebfea2db 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  558a34:	e3a01000 	mov	r1, #0	; 0x0
  558a38:	ebfeacc5 	bl	503d54 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE>
  558a3c:	e7953007 	ldr	r3, [r5, r7]
  558a40:	e3a01000 	mov	r1, #0	; 0x0
  558a44:	e5933000 	ldr	r3, [r3]
  558a48:	e1a00003 	mov	r0, r3
  558a4c:	e5933000 	ldr	r3, [r3]
  558a50:	e1a0e00f 	mov	lr, pc
  558a54:	e593f0e0 	ldr	pc, [r3, #224]
  558a58:	ebf8c826 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  558a5c:	ebfb27d8 	bl	4229c4 <_ZN11CHudManager4showEv>
  558a60:	eaffffaa 	b	558910 <_ZN13ScriptManager14cleanCinematicEv+0x118>
  558a64:	e59f3190 	ldr	r3, [pc, #400]	; 558bfc <_ZN13ScriptManager14cleanCinematicEv+0x404>
  558a68:	e7957003 	ldr	r7, [r5, r3]
  558a6c:	e5973000 	ldr	r3, [r7]
  558a70:	e3130001 	tst	r3, #1	; 0x1
  558a74:	0a000003 	beq	558a88 <_ZN13ScriptManager14cleanCinematicEv+0x290>
  558a78:	e59f6180 	ldr	r6, [pc, #384]	; 558c00 <_ZN13ScriptManager14cleanCinematicEv+0x408>
  558a7c:	e7950006 	ldr	r0, [r5, r6]
  558a80:	ebfca788 	bl	4828a8 <_ZN22RandomEncounterManager5StartEv>
  558a84:	eaffff96 	b	5588e4 <_ZN13ScriptManager14cleanCinematicEv+0xec>
  558a88:	e1a00007 	mov	r0, r7
  558a8c:	ebf86109 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  558a90:	e3500000 	cmp	r0, #0	; 0x0
  558a94:	0afffff7 	beq	558a78 <_ZN13ScriptManager14cleanCinematicEv+0x280>
  558a98:	e59f6160 	ldr	r6, [pc, #352]	; 558c00 <_ZN13ScriptManager14cleanCinematicEv+0x408>
  558a9c:	e7958006 	ldr	r8, [r5, r6]
  558aa0:	e1a00008 	mov	r0, r8
  558aa4:	ebfca307 	bl	4816c8 <_ZN22RandomEncounterManagerC1Ev>
  558aa8:	e1a00007 	mov	r0, r7
  558aac:	ebf861af 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  558ab0:	e59f314c 	ldr	r3, [pc, #332]	; 558c04 <_ZN13ScriptManager14cleanCinematicEv+0x40c>
  558ab4:	e1a00008 	mov	r0, r8
  558ab8:	e7951003 	ldr	r1, [r5, r3]
  558abc:	e59f3130 	ldr	r3, [pc, #304]	; 558bf4 <_ZN13ScriptManager14cleanCinematicEv+0x3fc>
  558ac0:	e7952003 	ldr	r2, [r5, r3]
  558ac4:	ebf85fd5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  558ac8:	eaffffeb 	b	558a7c <_ZN13ScriptManager14cleanCinematicEv+0x284>
  558acc:	e3590000 	cmp	r9, #0	; 0x0
  558ad0:	1affffce 	bne	558a10 <_ZN13ScriptManager14cleanCinematicEv+0x218>
  558ad4:	e1a00003 	mov	r0, r3
  558ad8:	e5933000 	ldr	r3, [r3]
  558adc:	e1a0e00f 	mov	lr, pc
  558ae0:	e593f140 	ldr	pc, [r3, #320]
  558ae4:	e59f311c 	ldr	r3, [pc, #284]	; 558c08 <_ZN13ScriptManager14cleanCinematicEv+0x410>
  558ae8:	e7953003 	ldr	r3, [r5, r3]
  558aec:	e5933010 	ldr	r3, [r3, #16]
  558af0:	e5902050 	ldr	r2, [r0, #80]
  558af4:	e1a01302 	lsl	r1, r2, #6
  558af8:	e0412182 	sub	r2, r1, r2, lsl #3
  558afc:	e0833002 	add	r3, r3, r2
  558b00:	e5933010 	ldr	r3, [r3, #16]
  558b04:	e3530007 	cmp	r3, #7	; 0x7
  558b08:	0a000024 	beq	558ba0 <_ZN13ScriptManager14cleanCinematicEv+0x3a8>
  558b0c:	e59b3000 	ldr	r3, [fp]
  558b10:	e1a00003 	mov	r0, r3
  558b14:	e5933000 	ldr	r3, [r3]
  558b18:	e1a0e00f 	mov	lr, pc
  558b1c:	e593f140 	ldr	pc, [r3, #320]
  558b20:	e5900050 	ldr	r0, [r0, #80]
  558b24:	eb0207b6 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  558b28:	e250a000 	subs	sl, r0, #0	; 0x0
  558b2c:	0a00000d 	beq	558b68 <_ZN13ScriptManager14cleanCinematicEv+0x370>
  558b30:	ebfea29b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  558b34:	e59b3000 	ldr	r3, [fp]
  558b38:	e1a0a000 	mov	sl, r0
  558b3c:	e1a00003 	mov	r0, r3
  558b40:	e5933000 	ldr	r3, [r3]
  558b44:	e1a0e00f 	mov	lr, pc
  558b48:	e593f140 	ldr	pc, [r3, #320]
  558b4c:	e3a01007 	mov	r1, #7	; 0x7
  558b50:	e3a03000 	mov	r3, #0	; 0x0
  558b54:	e58d9000 	str	r9, [sp]
  558b58:	e1a02000 	mov	r2, r0
  558b5c:	e1a0000a 	mov	r0, sl
  558b60:	ebfea5d6 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  558b64:	eaffffb1 	b	558a30 <_ZN13ScriptManager14cleanCinematicEv+0x238>
  558b68:	ebfea28d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  558b6c:	e59b3000 	ldr	r3, [fp]
  558b70:	e1a08000 	mov	r8, r0
  558b74:	e1a00003 	mov	r0, r3
  558b78:	e5933000 	ldr	r3, [r3]
  558b7c:	e1a0e00f 	mov	lr, pc
  558b80:	e593f140 	ldr	pc, [r3, #320]
  558b84:	e3a01001 	mov	r1, #1	; 0x1
  558b88:	e3a03000 	mov	r3, #0	; 0x0
  558b8c:	e58da000 	str	sl, [sp]
  558b90:	e1a02000 	mov	r2, r0
  558b94:	e1a00008 	mov	r0, r8
  558b98:	ebfea5c8 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  558b9c:	eaffffa3 	b	558a30 <_ZN13ScriptManager14cleanCinematicEv+0x238>
  558ba0:	ebfea27f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  558ba4:	e59b3000 	ldr	r3, [fp]
  558ba8:	e1a0a000 	mov	sl, r0
  558bac:	e1a00003 	mov	r0, r3
  558bb0:	e5933000 	ldr	r3, [r3]
  558bb4:	e1a0e00f 	mov	lr, pc
  558bb8:	e593f140 	ldr	pc, [r3, #320]
  558bbc:	e3a01002 	mov	r1, #2	; 0x2
  558bc0:	e3a03000 	mov	r3, #0	; 0x0
  558bc4:	e58d9000 	str	r9, [sp]
  558bc8:	e1a02000 	mov	r2, r0
  558bcc:	e1a0000a 	mov	r0, sl
  558bd0:	ebfea5ba 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  558bd4:	eaffff95 	b	558a30 <_ZN13ScriptManager14cleanCinematicEv+0x238>
  558bd8:	42055555 	.word	0x42055555
  558bdc:	0092cc94 	.word	0x0092cc94
  558be0:	00003748 	.word	0x00003748
  558be4:	0000469c 	.word	0x0000469c
  558be8:	00002a20 	.word	0x00002a20
  558bec:	000037d8 	.word	0x000037d8
  558bf0:	00003878 	.word	0x00003878
  558bf4:	00001838 	.word	0x00001838
  558bf8:	007f34f0 	.word	0x007f34f0
  558bfc:	000016dc 	.word	0x000016dc
  558c00:	00003804 	.word	0x00003804
  558c04:	0000265c 	.word	0x0000265c
  558c08:	00003600 	.word	0x00003600
