/* _ZN13ScriptManager15updateCinematicEv
 * ScriptManager::updateCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34619
 * Address: 0x0055adfc  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34619
 * Status: analysis listing
 */

0055adfc <_ZN13ScriptManager15updateCinematicEv>:
  55adfc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55ae00:	ed2d8b02 	vstmdb	sp!, {d8}
  55ae04:	e5d0353c 	ldrb	r3, [r0, #1340]
  55ae08:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  55ae0c:	e1a04000 	mov	r4, r0
  55ae10:	e3530000 	cmp	r3, #0	; 0x0
  55ae14:	0a000002 	beq	55ae24 <_ZN13ScriptManager15updateCinematicEv+0x28>
  55ae18:	e28dd02c 	add	sp, sp, #44	; 0x2c
  55ae1c:	ecbd8b02 	vldmia	sp!, {d8}
  55ae20:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55ae24:	ebf9732a 	bl	3b7ad4 <_ZN9GS3DStuff11isStreamingEv>
  55ae28:	e3500000 	cmp	r0, #0	; 0x0
  55ae2c:	1afffff9 	bne	55ae18 <_ZN13ScriptManager15updateCinematicEv+0x1c>
  55ae30:	e5d43574 	ldrb	r3, [r4, #1396]
  55ae34:	e3530000 	cmp	r3, #0	; 0x0
  55ae38:	0a000002 	beq	55ae48 <_ZN13ScriptManager15updateCinematicEv+0x4c>
  55ae3c:	e5d43575 	ldrb	r3, [r4, #1397]
  55ae40:	e3530000 	cmp	r3, #0	; 0x0
  55ae44:	0a000061 	beq	55afd0 <_ZN13ScriptManager15updateCinematicEv+0x1d4>
  55ae48:	e5d43576 	ldrb	r3, [r4, #1398]
  55ae4c:	ed9f7a6a 	flds	s14, [pc, #424]
  55ae50:	e5942550 	ldr	r2, [r4, #1360]
  55ae54:	e3530000 	cmp	r3, #0	; 0x0
  55ae58:	12841e56 	addne	r1, r4, #1376	; 0x560
  55ae5c:	05943548 	ldreq	r3, [r4, #1352]
  55ae60:	1281100c 	addne	r1, r1, #12	; 0xc
  55ae64:	0dd37a01 	fldseq	s15, [r3, #4]
  55ae68:	1dd17a00 	fldsne	s15, [r1]
  55ae6c:	eec78a87 	fdivs	s17, s15, s14
  55ae70:	e5941554 	ldr	r1, [r4, #1364]
  55ae74:	0e173a90 	fmrseq	r3, s15
  55ae78:	0584356c 	streq	r3, [r4, #1388]
  55ae7c:	e0621001 	rsb	r1, r2, r1
  55ae80:	e5943568 	ldr	r3, [r4, #1384]
  55ae84:	e1530141 	cmp	r3, r1, asr #2
  55ae88:	eefd8ae8 	ftosizs	s17, s17
  55ae8c:	2a00001c 	bcs	55af04 <_ZN13ScriptManager15updateCinematicEv+0x108>
  55ae90:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  55ae94:	ee181a90 	fmrs	r1, s17
  55ae98:	e2815001 	add	r5, r1, #1	; 0x1
  55ae9c:	e1520005 	cmp	r2, r5
  55aea0:	d3a06001 	movle	r6, #1	; 0x1
  55aea4:	ca000016 	bgt	55af04 <_ZN13ScriptManager15updateCinematicEv+0x108>
  55aea8:	e594155c 	ldr	r1, [r4, #1372]
  55aeac:	e3a02000 	mov	r2, #0	; 0x0
  55aeb0:	e1a00004 	mov	r0, r4
  55aeb4:	e7911103 	ldr	r1, [r1, r3, lsl #2]
  55aeb8:	ebffee10 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  55aebc:	e1a07000 	mov	r7, r0
  55aec0:	e5c06028 	strb	r6, [r0, #40]
  55aec4:	ebfca1f0 	bl	48368c <_ZN6Script3runEv>
  55aec8:	e1a00007 	mov	r0, r7
  55aecc:	e3a01000 	mov	r1, #0	; 0x0
  55aed0:	ebfca0d7 	bl	483234 <_ZN6Script6updateEi>
  55aed4:	e5941550 	ldr	r1, [r4, #1360]
  55aed8:	e5940554 	ldr	r0, [r4, #1364]
  55aedc:	e5942568 	ldr	r2, [r4, #1384]
  55aee0:	e0610000 	rsb	r0, r1, r0
  55aee4:	e2822001 	add	r2, r2, #1	; 0x1
  55aee8:	e5842568 	str	r2, [r4, #1384]
  55aeec:	e1520140 	cmp	r2, r0, asr #2
  55aef0:	e1a03002 	mov	r3, r2
  55aef4:	2a000002 	bcs	55af04 <_ZN13ScriptManager15updateCinematicEv+0x108>
  55aef8:	e7912102 	ldr	r2, [r1, r2, lsl #2]
  55aefc:	e1520005 	cmp	r2, r5
  55af00:	daffffe8 	ble	55aea8 <_ZN13ScriptManager15updateCinematicEv+0xac>
  55af04:	e59f30f4 	ldr	r3, [pc, #244]	; 55b000 <_ZN13ScriptManager15updateCinematicEv+0x204>
  55af08:	e79f3003 	ldr	r3, [pc, r3]
  55af0c:	e5930000 	ldr	r0, [r3]
  55af10:	ebf86910 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  55af14:	e3a01000 	mov	r1, #0	; 0x0
  55af18:	eb0eb373 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  55af1c:	e2800c01 	add	r0, r0, #256	; 0x100
  55af20:	e2800002 	add	r0, r0, #2	; 0x2
  55af24:	eb0ea96c 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  55af28:	e59f30d4 	ldr	r3, [pc, #212]	; 55b004 <_ZN13ScriptManager15updateCinematicEv+0x208>
  55af2c:	e5945548 	ldr	r5, [r4, #1352]
  55af30:	ed958a01 	flds	s16, [r5, #4]
  55af34:	e79f3003 	ldr	r3, [pc, r3]
  55af38:	e5d33000 	ldrb	r3, [r3]
  55af3c:	e3530000 	cmp	r3, #0	; 0x0
  55af40:	1a000015 	bne	55af9c <_ZN13ScriptManager15updateCinematicEv+0x1a0>
  55af44:	e5953000 	ldr	r3, [r5]
  55af48:	e1a00005 	mov	r0, r5
  55af4c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  55af50:	e1a0e00f 	mov	lr, pc
  55af54:	e593f04c 	ldr	pc, [r3, #76]
  55af58:	e3a03001 	mov	r3, #1	; 0x1
  55af5c:	e5c43023 	strb	r3, [r4, #35]
  55af60:	e59f30a0 	ldr	r3, [pc, #160]	; 55b008 <_ZN13ScriptManager15updateCinematicEv+0x20c>
  55af64:	e79f3003 	ldr	r3, [pc, r3]
  55af68:	e5d33000 	ldrb	r3, [r3]
  55af6c:	e3530000 	cmp	r3, #0	; 0x0
  55af70:	0affffa8 	beq	55ae18 <_ZN13ScriptManager15updateCinematicEv+0x1c>
  55af74:	eeb87ae8 	fsitos	s14, s17
  55af78:	eddf7a1f 	flds	s15, [pc, #124]
  55af7c:	e59f0088 	ldr	r0, [pc, #136]	; 55b00c <_ZN13ScriptManager15updateCinematicEv+0x210>
  55af80:	ee182a90 	fmrs	r2, s17
  55af84:	e08f0000 	add	r0, pc, r0
  55af88:	ee677a27 	fmuls	s15, s14, s15
  55af8c:	eefd7ae7 	ftosizs	s15, s15
  55af90:	ee171a90 	fmrs	r1, s15
  55af94:	eb0ea7db 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55af98:	eaffff9e 	b	55ae18 <_ZN13ScriptManager15updateCinematicEv+0x1c>
  55af9c:	eebd8ac8 	ftosizs	s16, s16
  55afa0:	e1a00005 	mov	r0, r5
  55afa4:	e5953000 	ldr	r3, [r5]
  55afa8:	e3a01000 	mov	r1, #0	; 0x0
  55afac:	e1a0e00f 	mov	lr, pc
  55afb0:	e593f04c 	ldr	pc, [r3, #76]
  55afb4:	e1a00005 	mov	r0, r5
  55afb8:	e5953000 	ldr	r3, [r5]
  55afbc:	eeb88ac8 	fsitos	s16, s16
  55afc0:	ee181a10 	fmrs	r1, s16
  55afc4:	e1a0e00f 	mov	lr, pc
  55afc8:	e593f010 	ldr	pc, [r3, #16]
  55afcc:	eaffffe3 	b	55af60 <_ZN13ScriptManager15updateCinematicEv+0x164>
  55afd0:	ebf8d756 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  55afd4:	e3a03001 	mov	r3, #1	; 0x1
  55afd8:	e5942570 	ldr	r2, [r4, #1392]
  55afdc:	e1a01000 	mov	r1, r0
  55afe0:	e1a0000d 	mov	r0, sp
  55afe4:	eb000298 	bl	55ba4c <_ZNSt6vectorI15CineMeshMapping13GameAllocatorIS0_EED1Ev+0x170>
  55afe8:	e1a0000d 	mov	r0, sp
  55afec:	eb0ef601 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  55aff0:	e3a03001 	mov	r3, #1	; 0x1
  55aff4:	e5c43575 	strb	r3, [r4, #1397]
  55aff8:	eaffff92 	b	55ae48 <_ZN13ScriptManager15updateCinematicEv+0x4c>
  55affc:	42055555 	.word	0x42055555
  55b000:	0092ed7c 	.word	0x0092ed7c
  55b004:	0092e460 	.word	0x0092e460
  55b008:	0092ea24 	.word	0x0092ea24
  55b00c:	007f104c 	.word	0x007f104c
