/* _ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE
 * SSegmentExt::FindWallOrder(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12239
 * Address: 0x0052db4c  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12239
 * Status: analysis listing
 */

0052db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>:
  52db4c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  52db50:	ed937a01 	flds	s14, [r3, #4]
  52db54:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52db58:	ed936a00 	flds	s12, [r3]
  52db5c:	eddf6a40 	flds	s13, [pc, #256]
  52db60:	e1a0c003 	mov	ip, r3
  52db64:	e59d5028 	ldr	r5, [sp, #40]
  52db68:	edd57a01 	flds	s15, [r5, #4]
  52db6c:	e59d402c 	ldr	r4, [sp, #44]
  52db70:	ee777a67 	fsubs	s15, s14, s15
  52db74:	edd44a01 	flds	s9, [r4, #4]
  52db78:	ed955a00 	flds	s10, [r5]
  52db7c:	edd45a00 	flds	s11, [r4]
  52db80:	e1a06001 	mov	r6, r1
  52db84:	e1a07002 	mov	r7, r2
  52db88:	e59d8030 	ldr	r8, [sp, #48]
  52db8c:	e59da034 	ldr	sl, [sp, #52]
  52db90:	ed934a02 	flds	s8, [r3, #8]
  52db94:	ed953a02 	flds	s6, [r5, #8]
  52db98:	edd43a02 	flds	s7, [r4, #8]
  52db9c:	ee377a64 	fsubs	s14, s14, s9
  52dba0:	ee677aa7 	fmuls	s15, s15, s15
  52dba4:	ee277a07 	fmuls	s14, s14, s14
  52dba8:	ee765a65 	fsubs	s11, s12, s11
  52dbac:	ee366a45 	fsubs	s12, s12, s10
  52dbb0:	ee057aa5 	fmacs	s14, s11, s11
  52dbb4:	ee467a06 	fmacs	s15, s12, s12
  52dbb8:	ee377a26 	fadds	s14, s14, s13
  52dbbc:	ee777aa6 	fadds	s15, s15, s13
  52dbc0:	eef47ac7 	fcmpes	s15, s14
  52dbc4:	eef1fa10 	fmstat
  52dbc8:	5a000010 	bpl	52dc10 <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE+0xc4>
  52dbcc:	ed9f7a25 	flds	s14, [pc, #148]
  52dbd0:	eef47ac7 	fcmpes	s15, s14
  52dbd4:	eef1fa10 	fmstat
  52dbd8:	5a00001f 	bpl	52dc5c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE+0x110>
  52dbdc:	eeb44ac3 	fcmpes	s8, s6
  52dbe0:	e58da004 	str	sl, [sp, #4]
  52dbe4:	eef1fa10 	fmstat
  52dbe8:	41a01003 	movmi	r1, r3
  52dbec:	41a02006 	movmi	r2, r6
  52dbf0:	41a03008 	movmi	r3, r8
  52dbf4:	51a01008 	movpl	r1, r8
  52dbf8:	51a02005 	movpl	r2, r5
  52dbfc:	458d5000 	strmi	r5, [sp]
  52dc00:	558d6000 	strpl	r6, [sp]
  52dc04:	ebffff3c 	bl	52d8fc <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE>
  52dc08:	e3a00001 	mov	r0, #1	; 0x1
  52dc0c:	ea000010 	b	52dc54 <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE+0x108>
  52dc10:	eddf7a14 	flds	s15, [pc, #80]
  52dc14:	eeb47ae7 	fcmpes	s14, s15
  52dc18:	eef1fa10 	fmstat
  52dc1c:	5a00000e 	bpl	52dc5c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE+0x110>
  52dc20:	eeb44ae3 	fcmpes	s8, s7
  52dc24:	e58da004 	str	sl, [sp, #4]
  52dc28:	eef1fa10 	fmstat
  52dc2c:	41a01002 	movmi	r1, r2
  52dc30:	51a01004 	movpl	r1, r4
  52dc34:	41a02003 	movmi	r2, r3
  52dc38:	51a02008 	movpl	r2, r8
  52dc3c:	41a03004 	movmi	r3, r4
  52dc40:	51a03007 	movpl	r3, r7
  52dc44:	458d8000 	strmi	r8, [sp]
  52dc48:	558dc000 	strpl	ip, [sp]
  52dc4c:	ebffff2a 	bl	52d8fc <_ZN11SSegmentExt17MakeWallCollisionERN6glitch4core8vector3dIfEES4_S4_S4_PNS0_5scene10ISceneNodeE>
  52dc50:	e3a00001 	mov	r0, #1	; 0x1
  52dc54:	e28dd00c 	add	sp, sp, #12	; 0xc
  52dc58:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  52dc5c:	e3a00000 	mov	r0, #0	; 0x0
  52dc60:	eafffffb 	b	52dc54 <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE+0x108>
  52dc64:	00000000 	.word	0x00000000
  52dc68:	42c80000 	.word	0x42c80000
