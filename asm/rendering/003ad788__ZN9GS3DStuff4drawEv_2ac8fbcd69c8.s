/* _ZN9GS3DStuff4drawEv
 * GS3DStuff::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26546
 * Address: 0x003ad788  Size: 0x3e98
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 26546
 * Status: analysis listing
 */

003ad788 <_ZN9GS3DStuff4drawEv>:
  3ad788:	e59f042c 	ldr	r0, [pc, #1068]	; 3adbbc <_ZN9GS3DStuff4drawEv+0x434>
  3ad78c:	e59f142c 	ldr	r1, [pc, #1068]	; 3adbc0 <_ZN9GS3DStuff4drawEv+0x438>
  3ad790:	e08f0000 	add	r0, pc, r0
  3ad794:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ad798:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  3ad79c:	e7903001 	ldr	r3, [r0, r1]
  3ad7a0:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  3ad7a4:	e24dd004 	sub	sp, sp, #4	; 0x4
  3ad7a8:	e5d33000 	ldrb	r3, [r3]
  3ad7ac:	e58d002c 	str	r0, [sp, #44]
  3ad7b0:	e3530000 	cmp	r3, #0	; 0x0
  3ad7b4:	e58d10bc 	str	r1, [sp, #188]
  3ad7b8:	1a000713 	bne	3af40c <_ZN9GS3DStuff4drawEv+0x1c84>
  3ad7bc:	e59f3400 	ldr	r3, [pc, #1024]	; 3adbc4 <_ZN9GS3DStuff4drawEv+0x43c>
  3ad7c0:	e59d402c 	ldr	r4, [sp, #44]
  3ad7c4:	e7943003 	ldr	r3, [r4, r3]
  3ad7c8:	e5d33000 	ldrb	r3, [r3]
  3ad7cc:	e3530000 	cmp	r3, #0	; 0x0
  3ad7d0:	0a000712 	beq	3af420 <_ZN9GS3DStuff4drawEv+0x1c98>
  3ad7d4:	e59f53ec 	ldr	r5, [pc, #1004]	; 3adbc8 <_ZN9GS3DStuff4drawEv+0x440>
  3ad7d8:	e59f43ec 	ldr	r4, [pc, #1004]	; 3adbcc <_ZN9GS3DStuff4drawEv+0x444>
  3ad7dc:	e59fa3ec 	ldr	sl, [pc, #1004]	; 3adbd0 <_ZN9GS3DStuff4drawEv+0x448>
  3ad7e0:	e58d50b0 	str	r5, [sp, #176]
  3ad7e4:	ebff8f77 	bl	3915c8 <_Z14GetVideoDriverv>
  3ad7e8:	e30f3fff 	movw	r3, #65535	; 0xffff
  3ad7ec:	e58d007c 	str	r0, [sp, #124]
  3ad7f0:	e59060c4 	ldr	r6, [r0, #196]
  3ad7f4:	e1d626b0 	ldrh	r2, [r6, #96]
  3ad7f8:	e1520003 	cmp	r2, r3
  3ad7fc:	0a000a8a 	beq	3b022c <_ZN9GS3DStuff4drawEv+0x2aa4>
  3ad800:	e28d5e5b 	add	r5, sp, #1456	; 0x5b0
  3ad804:	e1a01006 	mov	r1, r6
  3ad808:	e285500c 	add	r5, r5, #12	; 0xc
  3ad80c:	e3a03001 	mov	r3, #1	; 0x1
  3ad810:	e1a00005 	mov	r0, r5
  3ad814:	eb0e996d 	bl	753dd0 <_ZN6glitch5video24CMaterialRendererManager19getMaterialInstanceEtb>
  3ad818:	e59d05bc 	ldr	r0, [sp, #1468]
  3ad81c:	e3500000 	cmp	r0, #0	; 0x0
  3ad820:	03a020ff 	moveq	r2, #255	; 0xff
  3ad824:	0a000001 	beq	3ad830 <_ZN9GS3DStuff4drawEv+0xa8>
  3ad828:	eb0e7881 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  3ad82c:	e1a02000 	mov	r2, r0
  3ad830:	e1a01005 	mov	r1, r5
  3ad834:	e3a03000 	mov	r3, #0	; 0x0
  3ad838:	e59d007c 	ldr	r0, [sp, #124]
  3ad83c:	e28d6e15 	add	r6, sp, #336	; 0x150
  3ad840:	eb0f29ea 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  3ad844:	e1a00005 	mov	r0, r5
  3ad848:	eb011c75 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3ad84c:	e59de07c 	ldr	lr, [sp, #124]
  3ad850:	e246600c 	sub	r6, r6, #12	; 0xc
  3ad854:	e3a07000 	mov	r7, #0	; 0x0
  3ad858:	e1a00006 	mov	r0, r6
  3ad85c:	e59e3000 	ldr	r3, [lr]
  3ad860:	e593504c 	ldr	r5, [r3, #76]
  3ad864:	e5cd7184 	strb	r7, [sp, #388]
  3ad868:	eb011d48 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3ad86c:	e59d007c 	ldr	r0, [sp, #124]
  3ad870:	e1a01007 	mov	r1, r7
  3ad874:	e1a02006 	mov	r2, r6
  3ad878:	e12fff35 	blx	r5
  3ad87c:	e59d007c 	ldr	r0, [sp, #124]
  3ad880:	e3a01004 	mov	r1, #4	; 0x4
  3ad884:	e3a02001 	mov	r2, #1	; 0x1
  3ad888:	e5903000 	ldr	r3, [r0]
  3ad88c:	e1a0e00f 	mov	lr, pc
  3ad890:	e593f084 	ldr	pc, [r3, #132]
  3ad894:	e59f3338 	ldr	r3, [pc, #824]	; 3adbd4 <_ZN9GS3DStuff4drawEv+0x44c>
  3ad898:	e59d102c 	ldr	r1, [sp, #44]
  3ad89c:	e7910003 	ldr	r0, [r1, r3]
  3ad8a0:	eb0447dd 	bl	4bf81c <_ZN8SpawnMgr14DbgDrawCirclesEv>
  3ad8a4:	e59d202c 	ldr	r2, [sp, #44]
  3ad8a8:	e7923004 	ldr	r3, [r2, r4]
  3ad8ac:	e5d33000 	ldrb	r3, [r3]
  3ad8b0:	e3530000 	cmp	r3, #0	; 0x0
  3ad8b4:	1a000d90 	bne	3b0efc <_ZN9GS3DStuff4drawEv+0x3774>
  3ad8b8:	e59f3318 	ldr	r3, [pc, #792]	; 3adbd8 <_ZN9GS3DStuff4drawEv+0x450>
  3ad8bc:	e59d202c 	ldr	r2, [sp, #44]
  3ad8c0:	e7923003 	ldr	r3, [r2, r3]
  3ad8c4:	e5d33000 	ldrb	r3, [r3]
  3ad8c8:	e3530000 	cmp	r3, #0	; 0x0
  3ad8cc:	1a000a9c 	bne	3b0344 <_ZN9GS3DStuff4drawEv+0x2bbc>
  3ad8d0:	e59d402c 	ldr	r4, [sp, #44]
  3ad8d4:	e794300a 	ldr	r3, [r4, sl]
  3ad8d8:	e5d33000 	ldrb	r3, [r3]
  3ad8dc:	e3530000 	cmp	r3, #0	; 0x0
  3ad8e0:	1a0009e6 	bne	3b0080 <_ZN9GS3DStuff4drawEv+0x28f8>
  3ad8e4:	eddf8ac0 	flds	s17, [pc, #768]
  3ad8e8:	eeb08a68 	fcpys	s16, s17
  3ad8ec:	e59f72e8 	ldr	r7, [pc, #744]	; 3adbdc <_ZN9GS3DStuff4drawEv+0x454>
  3ad8f0:	e3e03000 	mvn	r3, #0	; 0x0
  3ad8f4:	e3a02000 	mov	r2, #0	; 0x0
  3ad8f8:	e3a0100f 	mov	r1, #15	; 0xf
  3ad8fc:	e58d2040 	str	r2, [sp, #64]
  3ad900:	e58d7048 	str	r7, [sp, #72]
  3ad904:	e5cd2189 	strb	r2, [sp, #393]
  3ad908:	e5cd218a 	strb	r2, [sp, #394]
  3ad90c:	e5cd2190 	strb	r2, [sp, #400]
  3ad910:	e5cd11a6 	strb	r1, [sp, #422]
  3ad914:	e5cd3188 	strb	r3, [sp, #392]
  3ad918:	e5cd318b 	strb	r3, [sp, #395]
  3ad91c:	e5cd318c 	strb	r3, [sp, #396]
  3ad920:	e5cd318d 	strb	r3, [sp, #397]
  3ad924:	e5cd318e 	strb	r3, [sp, #398]
  3ad928:	e5cd318f 	strb	r3, [sp, #399]
  3ad92c:	e5cd3191 	strb	r3, [sp, #401]
  3ad930:	e5cd2192 	strb	r2, [sp, #402]
  3ad934:	e5cd3193 	strb	r3, [sp, #403]
  3ad938:	e5cd1194 	strb	r1, [sp, #404]
  3ad93c:	e5cd1195 	strb	r1, [sp, #405]
  3ad940:	e5cd1196 	strb	r1, [sp, #406]
  3ad944:	e5cd3197 	strb	r3, [sp, #407]
  3ad948:	e5cd1198 	strb	r1, [sp, #408]
  3ad94c:	e5cd2199 	strb	r2, [sp, #409]
  3ad950:	e5cd219a 	strb	r2, [sp, #410]
  3ad954:	e5cd319b 	strb	r3, [sp, #411]
  3ad958:	e5cd219c 	strb	r2, [sp, #412]
  3ad95c:	e5cd219d 	strb	r2, [sp, #413]
  3ad960:	e5cd219e 	strb	r2, [sp, #414]
  3ad964:	e5cd319f 	strb	r3, [sp, #415]
  3ad968:	e5cd21a0 	strb	r2, [sp, #416]
  3ad96c:	e5cd21a1 	strb	r2, [sp, #417]
  3ad970:	e5cd31a2 	strb	r3, [sp, #418]
  3ad974:	e5cd31a3 	strb	r3, [sp, #419]
  3ad978:	e5cd21a4 	strb	r2, [sp, #420]
  3ad97c:	e5cd21a5 	strb	r2, [sp, #421]
  3ad980:	e5cd31a7 	strb	r3, [sp, #423]
  3ad984:	e5cd31a8 	strb	r3, [sp, #424]
  3ad988:	e5cd31a9 	strb	r3, [sp, #425]
  3ad98c:	e5cd31ab 	strb	r3, [sp, #427]
  3ad990:	e5cd21aa 	strb	r2, [sp, #426]
  3ad994:	e59d902c 	ldr	r9, [sp, #44]
  3ad998:	e59d8048 	ldr	r8, [sp, #72]
  3ad99c:	e7993008 	ldr	r3, [r9, r8]
  3ad9a0:	e5d33000 	ldrb	r3, [r3]
  3ad9a4:	e3530000 	cmp	r3, #0	; 0x0
  3ad9a8:	1a000006 	bne	3ad9c8 <_ZN9GS3DStuff4drawEv+0x240>
  3ad9ac:	e59f322c 	ldr	r3, [pc, #556]	; 3adbe0 <_ZN9GS3DStuff4drawEv+0x458>
  3ad9b0:	e59d002c 	ldr	r0, [sp, #44]
  3ad9b4:	e59d1040 	ldr	r1, [sp, #64]
  3ad9b8:	e7903003 	ldr	r3, [r0, r3]
  3ad9bc:	e7d13003 	ldrb	r3, [r1, r3]
  3ad9c0:	e3530000 	cmp	r3, #0	; 0x0
  3ad9c4:	0a00012d 	beq	3ade80 <_ZN9GS3DStuff4drawEv+0x6f8>
  3ad9c8:	e59fb218 	ldr	fp, [pc, #536]	; 3adbe8 <_ZN9GS3DStuff4drawEv+0x460>
  3ad9cc:	e3082e39 	movw	r2, #36409	; 0x8e39
  3ad9d0:	e59dc02c 	ldr	ip, [sp, #44]
  3ad9d4:	e34328e3 	movt	r2, #14563	; 0x38e3
  3ad9d8:	e58db028 	str	fp, [sp, #40]
  3ad9dc:	e79c300b 	ldr	r3, [ip, fp]
  3ad9e0:	e5931010 	ldr	r1, [r3, #16]
  3ad9e4:	e593300c 	ldr	r3, [r3, #12]
  3ad9e8:	e0631001 	rsb	r1, r3, r1
  3ad9ec:	e1a01141 	asr	r1, r1, #2
  3ad9f0:	e0020192 	mul	r2, r2, r1
  3ad9f4:	e3520000 	cmp	r2, #0	; 0x0
  3ad9f8:	0a000120 	beq	3ade80 <_ZN9GS3DStuff4drawEv+0x6f8>
  3ad9fc:	e59d4040 	ldr	r4, [sp, #64]
  3ada00:	e3a05000 	mov	r5, #0	; 0x0
  3ada04:	e28d2d17 	add	r2, sp, #1472	; 0x5c0
  3ada08:	e1a0c003 	mov	ip, r3
  3ada0c:	e58d5058 	str	r5, [sp, #88]
  3ada10:	e0826104 	add	r6, r2, r4, lsl #2
  3ada14:	e1a02005 	mov	r2, r5
  3ada18:	e58d503c 	str	r5, [sp, #60]
  3ada1c:	e2466e43 	sub	r6, r6, #1072	; 0x430
  3ada20:	e0821182 	add	r1, r2, r2, lsl #3
  3ada24:	e2466008 	sub	r6, r6, #8	; 0x8
  3ada28:	e7dc2101 	ldrb	r2, [ip, r1, lsl #2]
  3ada2c:	e1a01101 	lsl	r1, r1, #2
  3ada30:	e08cc001 	add	ip, ip, r1
  3ada34:	e58d104c 	str	r1, [sp, #76]
  3ada38:	e3520007 	cmp	r2, #7	; 0x7
  3ada3c:	e58dc044 	str	ip, [sp, #68]
  3ada40:	9a000105 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada44:	e5dc2001 	ldrb	r2, [ip, #1]
  3ada48:	e3520007 	cmp	r2, #7	; 0x7
  3ada4c:	9a000102 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada50:	e59d7044 	ldr	r7, [sp, #68]
  3ada54:	e5d72002 	ldrb	r2, [r7, #2]
  3ada58:	e3520007 	cmp	r2, #7	; 0x7
  3ada5c:	9a0000fe 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada60:	e5d72003 	ldrb	r2, [r7, #3]
  3ada64:	e3520007 	cmp	r2, #7	; 0x7
  3ada68:	9a0000fb 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada6c:	e5d72004 	ldrb	r2, [r7, #4]
  3ada70:	e3520007 	cmp	r2, #7	; 0x7
  3ada74:	9a0000f8 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada78:	e5d72005 	ldrb	r2, [r7, #5]
  3ada7c:	e3520007 	cmp	r2, #7	; 0x7
  3ada80:	9a0000f5 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada84:	e5d72006 	ldrb	r2, [r7, #6]
  3ada88:	e3520007 	cmp	r2, #7	; 0x7
  3ada8c:	9a0000f2 	bls	3ade5c <_ZN9GS3DStuff4drawEv+0x6d4>
  3ada90:	e5d72007 	ldrb	r2, [r7, #7]
  3ada94:	e3520007 	cmp	r2, #7	; 0x7
  3ada98:	83a02000 	movhi	r2, #0	; 0x0
  3ada9c:	93a02001 	movls	r2, #1	; 0x1
  3adaa0:	e58d206c 	str	r2, [sp, #108]
  3adaa4:	e59d8044 	ldr	r8, [sp, #68]
  3adaa8:	e3062db7 	movw	r2, #28087	; 0x6db7
  3adaac:	e34b26db 	movt	r2, #46811	; 0xb6db
  3adab0:	e598000c 	ldr	r0, [r8, #12]
  3adab4:	e598c008 	ldr	ip, [r8, #8]
  3adab8:	e06c1000 	rsb	r1, ip, r0
  3adabc:	e1a01141 	asr	r1, r1, #2
  3adac0:	e0020192 	mul	r2, r2, r1
  3adac4:	e3520000 	cmp	r2, #0	; 0x0
  3adac8:	0a0000c3 	beq	3adddc <_ZN9GS3DStuff4drawEv+0x654>
  3adacc:	e59d9058 	ldr	r9, [sp, #88]
  3adad0:	e3a01000 	mov	r1, #0	; 0x0
  3adad4:	e1a0200c 	mov	r2, ip
  3adad8:	e58d1034 	str	r1, [sp, #52]
  3adadc:	e0894189 	add	r4, r9, r9, lsl #3
  3adae0:	e1a04104 	lsl	r4, r4, #2
  3adae4:	e58d4038 	str	r4, [sp, #56]
  3adae8:	ea000017 	b	3adb4c <_ZN9GS3DStuff4drawEv+0x3c4>
  3adaec:	e59d504c 	ldr	r5, [sp, #76]
  3adaf0:	e59d7040 	ldr	r7, [sp, #64]
  3adaf4:	e0834005 	add	r4, r3, r5
  3adaf8:	e59d8034 	ldr	r8, [sp, #52]
  3adafc:	e7d44007 	ldrb	r4, [r4, r7]
  3adb00:	e1540008 	cmp	r4, r8
  3adb04:	11a0200c 	movne	r2, ip
  3adb08:	0a000015 	beq	3adb64 <_ZN9GS3DStuff4drawEv+0x3dc>
  3adb0c:	e0625000 	rsb	r5, r2, r0
  3adb10:	e3064db7 	movw	r4, #28087	; 0x6db7
  3adb14:	e34b46db 	movt	r4, #46811	; 0xb6db
  3adb18:	e59d7034 	ldr	r7, [sp, #52]
  3adb1c:	e1a05145 	asr	r5, r5, #2
  3adb20:	e2877001 	add	r7, r7, #1	; 0x1
  3adb24:	e58d7034 	str	r7, [sp, #52]
  3adb28:	e0040594 	mul	r4, r4, r5
  3adb2c:	e1a01007 	mov	r1, r7
  3adb30:	e1570004 	cmp	r7, r4
  3adb34:	2a0000a8 	bcs	3adddc <_ZN9GS3DStuff4drawEv+0x654>
  3adb38:	e59d902c 	ldr	r9, [sp, #44]
  3adb3c:	e1a0c002 	mov	ip, r2
  3adb40:	e59d8028 	ldr	r8, [sp, #40]
  3adb44:	e7993008 	ldr	r3, [r9, r8]
  3adb48:	e593300c 	ldr	r3, [r3, #12]
  3adb4c:	e59db040 	ldr	fp, [sp, #64]
  3adb50:	e35b0008 	cmp	fp, #8	; 0x8
  3adb54:	1affffe4 	bne	3adaec <_ZN9GS3DStuff4drawEv+0x364>
  3adb58:	e59d406c 	ldr	r4, [sp, #108]
  3adb5c:	e3540000 	cmp	r4, #0	; 0x0
  3adb60:	1affffe1 	bne	3adaec <_ZN9GS3DStuff4drawEv+0x364>
  3adb64:	e1a04281 	lsl	r4, r1, #5
  3adb68:	e0441101 	sub	r1, r4, r1, lsl #2
  3adb6c:	e0828001 	add	r8, r2, r1
  3adb70:	e7922001 	ldr	r2, [r2, r1]
  3adb74:	e5981004 	ldr	r1, [r8, #4]
  3adb78:	e0622001 	rsb	r2, r2, r1
  3adb7c:	e1b022a2 	lsrs	r2, r2, #5
  3adb80:	0a0000b8 	beq	3ade68 <_ZN9GS3DStuff4drawEv+0x6e0>
  3adb84:	e59dc034 	ldr	ip, [sp, #52]
  3adb88:	e28d7e1b 	add	r7, sp, #432	; 0x1b0
  3adb8c:	e3a04000 	mov	r4, #0	; 0x0
  3adb90:	e2477004 	sub	r7, r7, #4	; 0x4
  3adb94:	e20c2007 	and	r2, ip, #7	; 0x7
  3adb98:	eeb39a0e 	fconsts	s18, #62
  3adb9c:	e1a05004 	mov	r5, r4
  3adba0:	e28d9e2f 	add	r9, sp, #752	; 0x2f0
  3adba4:	e1a01282 	lsl	r1, r2, #5
  3adba8:	e28dbc01 	add	fp, sp, #256	; 0x100
  3adbac:	e1a0a007 	mov	sl, r7
  3adbb0:	e0411102 	sub	r1, r1, r2, lsl #2
  3adbb4:	e58d1030 	str	r1, [sp, #48]
  3adbb8:	ea000012 	b	3adc08 <_ZN9GS3DStuff4drawEv+0x480>
  3adbbc:	00ad7d14 	.word	0x00ad7d14
  3adbc0:	00001138 	.word	0x00001138
  3adbc4:	00004768 	.word	0x00004768
  3adbc8:	0000140c 	.word	0x0000140c
  3adbcc:	00004af8 	.word	0x00004af8
  3adbd0:	00000bf0 	.word	0x00000bf0
  3adbd4:	000029f4 	.word	0x000029f4
  3adbd8:	00001be4 	.word	0x00001be4
  3adbdc:	000019e4 	.word	0x000019e4
  3adbe0:	00002b98 	.word	0x00002b98
  3adbe4:	00002f88 	.word	0x00002f88
  3adbe8:	00004680 	.word	0x00004680
  3adbec:	00000000 	.word	0x00000000
  3adbf0:	43fa0000 	.word	0x43fa0000
  3adbf4:	42700000 	.word	0x42700000
  3adbf8:	e59d102c 	ldr	r1, [sp, #44]
  3adbfc:	e59d0028 	ldr	r0, [sp, #40]
  3adc00:	e7913000 	ldr	r3, [r1, r0]
  3adc04:	e593300c 	ldr	r3, [r3, #12]
  3adc08:	e59de038 	ldr	lr, [sp, #56]
  3adc0c:	ed8d8abc 	fsts	s16, [sp, #752]
  3adc10:	ed8d8abd 	fsts	s16, [sp, #756]
  3adc14:	ed8d8abe 	fsts	s16, [sp, #760]
  3adc18:	e083300e 	add	r3, r3, lr
  3adc1c:	ed8d8a6b 	fsts	s16, [sp, #428]
  3adc20:	ed8d8a6c 	fsts	s16, [sp, #432]
  3adc24:	ed8d8a6d 	fsts	s16, [sp, #436]
  3adc28:	ed8d8a40 	fsts	s16, [sp, #256]
  3adc2c:	ed8d8a41 	fsts	s16, [sp, #260]
  3adc30:	ed8d8a42 	fsts	s16, [sp, #264]
  3adc34:	e59de030 	ldr	lr, [sp, #48]
  3adc38:	e5932008 	ldr	r2, [r3, #8]
  3adc3c:	e1a00009 	mov	r0, r9
  3adc40:	e5937014 	ldr	r7, [r3, #20]
  3adc44:	e1a0100a 	mov	r1, sl
  3adc48:	e2855001 	add	r5, r5, #1	; 0x1
  3adc4c:	e792c00e 	ldr	ip, [r2, lr]
  3adc50:	e08cc284 	add	ip, ip, r4, lsl #5
  3adc54:	e2844001 	add	r4, r4, #1	; 0x1
  3adc58:	e28c200c 	add	r2, ip, #12	; 0xc
  3adc5c:	e1dce0bc 	ldrh	lr, [ip, #12]
  3adc60:	e1a04884 	lsl	r4, r4, #17
  3adc64:	e1a048a4 	lsr	r4, r4, #17
  3adc68:	e08ee08e 	add	lr, lr, lr, lsl #1
  3adc6c:	e1a0e08e 	lsl	lr, lr, #1
  3adc70:	e087c00e 	add	ip, r7, lr
  3adc74:	e19770fe 	ldrsh	r7, [r7, lr]
  3adc78:	e1dce0f2 	ldrsh	lr, [ip, #2]
  3adc7c:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3adc80:	ee06ca10 	fmsr	s12, ip
  3adc84:	e1a07107 	lsl	r7, r7, #2
  3adc88:	eeb86ac6 	fsitos	s12, s12
  3adc8c:	ee077a90 	fmsr	s15, r7
  3adc90:	e1a0e10e 	lsl	lr, lr, #2
  3adc94:	ee07ea10 	fmsr	s14, lr
  3adc98:	eef87ae7 	fsitos	s15, s15
  3adc9c:	ed8d6abe 	fsts	s12, [sp, #760]
  3adca0:	eeb87ac7 	fsitos	s14, s14
  3adca4:	edcd7abc 	fsts	s15, [sp, #752]
  3adca8:	ed8d7abd 	fsts	s14, [sp, #756]
  3adcac:	e1d2e0b2 	ldrh	lr, [r2, #2]
  3adcb0:	e5937014 	ldr	r7, [r3, #20]
  3adcb4:	ee374a28 	fadds	s8, s14, s17
  3adcb8:	e08ee08e 	add	lr, lr, lr, lsl #1
  3adcbc:	e1a0e08e 	lsl	lr, lr, #1
  3adcc0:	e087c00e 	add	ip, r7, lr
  3adcc4:	e19770fe 	ldrsh	r7, [r7, lr]
  3adcc8:	e1dce0f2 	ldrsh	lr, [ip, #2]
  3adccc:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3adcd0:	e1a07107 	lsl	r7, r7, #2
  3adcd4:	ee067a90 	fmsr	s13, r7
  3adcd8:	e1a0e10e 	lsl	lr, lr, #2
  3adcdc:	ee775aa8 	fadds	s11, s15, s17
  3adce0:	ee07ea10 	fmsr	s14, lr
  3adce4:	ee07ca90 	fmsr	s15, ip
  3adce8:	eef86ae6 	fsitos	s13, s13
  3adcec:	eeb87ac7 	fsitos	s14, s14
  3adcf0:	edcd6a6b 	fsts	s13, [sp, #428]
  3adcf4:	eef87ae7 	fsitos	s15, s15
  3adcf8:	ed8d7a6c 	fsts	s14, [sp, #432]
  3adcfc:	edcd7a6d 	fsts	s15, [sp, #436]
  3add00:	e1d220b4 	ldrh	r2, [r2, #4]
  3add04:	ee766aa8 	fadds	s13, s13, s17
  3add08:	e593c014 	ldr	ip, [r3, #20]
  3add0c:	e0822082 	add	r2, r2, r2, lsl #1
  3add10:	e1a02082 	lsl	r2, r2, #1
  3add14:	e08c3002 	add	r3, ip, r2
  3add18:	e19cc0f2 	ldrsh	ip, [ip, r2]
  3add1c:	e1d320f2 	ldrsh	r2, [r3, #2]
  3add20:	e1d330f4 	ldrsh	r3, [r3, #4]
  3add24:	edcd5abc 	fsts	s11, [sp, #752]
  3add28:	ee053a10 	fmsr	s10, r3
  3add2c:	e1a0c10c 	lsl	ip, ip, #2
  3add30:	ee377a28 	fadds	s14, s14, s17
  3add34:	e1a02102 	lsl	r2, r2, #2
  3add38:	edcd6a6b 	fsts	s13, [sp, #428]
  3add3c:	ee052a90 	fmsr	s11, r2
  3add40:	e5962000 	ldr	r2, [r6]
  3add44:	ed8d4abd 	fsts	s8, [sp, #756]
  3add48:	ee777a89 	fadds	s15, s15, s18
  3add4c:	ed8d7a6c 	fsts	s14, [sp, #432]
  3add50:	ee764a09 	fadds	s9, s12, s18
  3add54:	ee06ca10 	fmsr	s12, ip
  3add58:	edcd7a6d 	fsts	s15, [sp, #436]
  3add5c:	eef85ae5 	fsitos	s11, s11
  3add60:	edcd4abe 	fsts	s9, [sp, #760]
  3add64:	eef86ac5 	fsitos	s13, s10
  3add68:	eeb86ac6 	fsitos	s12, s12
  3add6c:	ee357aa8 	fadds	s14, s11, s17
  3add70:	ee366a28 	fadds	s12, s12, s17
  3add74:	ed8d7a41 	fsts	s14, [sp, #260]
  3add78:	ee767a89 	fadds	s15, s13, s18
  3add7c:	ed8d6a40 	fsts	s12, [sp, #256]
  3add80:	edcd7a42 	fsts	s15, [sp, #264]
  3add84:	eb00159e 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3add88:	e1a0000a 	mov	r0, sl
  3add8c:	e1a0100b 	mov	r1, fp
  3add90:	e5962000 	ldr	r2, [r6]
  3add94:	eb00159a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3add98:	e5962000 	ldr	r2, [r6]
  3add9c:	e1a0000b 	mov	r0, fp
  3adda0:	e1a01009 	mov	r1, r9
  3adda4:	eb001596 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3adda8:	e5982004 	ldr	r2, [r8, #4]
  3addac:	e5983000 	ldr	r3, [r8]
  3addb0:	e0633002 	rsb	r3, r3, r2
  3addb4:	e15502c3 	cmp	r5, r3, asr #5
  3addb8:	3affff8e 	bcc	3adbf8 <_ZN9GS3DStuff4drawEv+0x470>
  3addbc:	e59d2028 	ldr	r2, [sp, #40]
  3addc0:	e59d402c 	ldr	r4, [sp, #44]
  3addc4:	e59d5044 	ldr	r5, [sp, #68]
  3addc8:	e7943002 	ldr	r3, [r4, r2]
  3addcc:	e595000c 	ldr	r0, [r5, #12]
  3addd0:	e5952008 	ldr	r2, [r5, #8]
  3addd4:	e593300c 	ldr	r3, [r3, #12]
  3addd8:	eaffff4b 	b	3adb0c <_ZN9GS3DStuff4drawEv+0x384>
  3adddc:	e59d002c 	ldr	r0, [sp, #44]
  3adde0:	e1a0c003 	mov	ip, r3
  3adde4:	e59db028 	ldr	fp, [sp, #40]
  3adde8:	e3083e39 	movw	r3, #36409	; 0x8e39
  3addec:	e59d4058 	ldr	r4, [sp, #88]
  3addf0:	e34338e3 	movt	r3, #14563	; 0x38e3
  3addf4:	e59d503c 	ldr	r5, [sp, #60]
  3addf8:	e790100b 	ldr	r1, [r0, fp]
  3addfc:	e2842001 	add	r2, r4, #1	; 0x1
  3ade00:	e2855001 	add	r5, r5, #1	; 0x1
  3ade04:	e58d503c 	str	r5, [sp, #60]
  3ade08:	e1a02982 	lsl	r2, r2, #19
  3ade0c:	e58d2058 	str	r2, [sp, #88]
  3ade10:	e5911010 	ldr	r1, [r1, #16]
  3ade14:	e1a02005 	mov	r2, r5
  3ade18:	e59d7058 	ldr	r7, [sp, #88]
  3ade1c:	e06c1001 	rsb	r1, ip, r1
  3ade20:	e1a01141 	asr	r1, r1, #2
  3ade24:	e1a079a7 	lsr	r7, r7, #19
  3ade28:	e58d7058 	str	r7, [sp, #88]
  3ade2c:	e0030193 	mul	r3, r3, r1
  3ade30:	e1550003 	cmp	r5, r3
  3ade34:	2a000011 	bcs	3ade80 <_ZN9GS3DStuff4drawEv+0x6f8>
  3ade38:	e0821182 	add	r1, r2, r2, lsl #3
  3ade3c:	e1a0300c 	mov	r3, ip
  3ade40:	e7dc2101 	ldrb	r2, [ip, r1, lsl #2]
  3ade44:	e1a01101 	lsl	r1, r1, #2
  3ade48:	e08cc001 	add	ip, ip, r1
  3ade4c:	e58d104c 	str	r1, [sp, #76]
  3ade50:	e3520007 	cmp	r2, #7	; 0x7
  3ade54:	e58dc044 	str	ip, [sp, #68]
  3ade58:	8afffef9 	bhi	3ada44 <_ZN9GS3DStuff4drawEv+0x2bc>
  3ade5c:	e3a07001 	mov	r7, #1	; 0x1
  3ade60:	e58d706c 	str	r7, [sp, #108]
  3ade64:	eaffff0e 	b	3adaa4 <_ZN9GS3DStuff4drawEv+0x31c>
  3ade68:	e59db02c 	ldr	fp, [sp, #44]
  3ade6c:	e1a0200c 	mov	r2, ip
  3ade70:	e59d9028 	ldr	r9, [sp, #40]
  3ade74:	e79b3009 	ldr	r3, [fp, r9]
  3ade78:	e593300c 	ldr	r3, [r3, #12]
  3ade7c:	eaffff22 	b	3adb0c <_ZN9GS3DStuff4drawEv+0x384>
  3ade80:	e59d8040 	ldr	r8, [sp, #64]
  3ade84:	e2888001 	add	r8, r8, #1	; 0x1
  3ade88:	e58d8040 	str	r8, [sp, #64]
  3ade8c:	e3580009 	cmp	r8, #9	; 0x9
  3ade90:	1afffebf 	bne	3ad994 <_ZN9GS3DStuff4drawEv+0x20c>
  3ade94:	e51f32b8 	ldr	r3, [pc, #-696]	; 3adbe4 <_ZN9GS3DStuff4drawEv+0x45c>
  3ade98:	e59d902c 	ldr	r9, [sp, #44]
  3ade9c:	e7993003 	ldr	r3, [r9, r3]
  3adea0:	e5d33000 	ldrb	r3, [r3]
  3adea4:	e3530000 	cmp	r3, #0	; 0x0
  3adea8:	0a0003da 	beq	3aee18 <_ZN9GS3DStuff4drawEv+0x1690>
  3adeac:	e51fc2cc 	ldr	ip, [pc, #-716]	; 3adbe8 <_ZN9GS3DStuff4drawEv+0x460>
  3adeb0:	e3a0b000 	mov	fp, #0	; 0x0
  3adeb4:	e59d8050 	ldr	r8, [sp, #80]
  3adeb8:	ed1f8ab5 	flds	s16, [pc, #-724]
  3adebc:	e59d5064 	ldr	r5, [sp, #100]
  3adec0:	ed5f8ab6 	flds	s17, [pc, #-728]
  3adec4:	e58db0ac 	str	fp, [sp, #172]
  3adec8:	ed1fdab7 	flds	s26, [pc, #-732]
  3adecc:	e58dc04c 	str	ip, [sp, #76]
  3aded0:	e58db044 	str	fp, [sp, #68]
  3aded4:	e58db0b8 	str	fp, [sp, #184]
  3aded8:	e59d102c 	ldr	r1, [sp, #44]
  3adedc:	e3083e39 	movw	r3, #36409	; 0x8e39
  3adee0:	e59d004c 	ldr	r0, [sp, #76]
  3adee4:	e34338e3 	movt	r3, #14563	; 0x38e3
  3adee8:	e59d40b8 	ldr	r4, [sp, #184]
  3adeec:	e7912000 	ldr	r2, [r1, r0]
  3adef0:	e5921010 	ldr	r1, [r2, #16]
  3adef4:	e592200c 	ldr	r2, [r2, #12]
  3adef8:	e0621001 	rsb	r1, r2, r1
  3adefc:	e1a01141 	asr	r1, r1, #2
  3adf00:	e0030193 	mul	r3, r3, r1
  3adf04:	e1540003 	cmp	r4, r3
  3adf08:	2a0003c2 	bcs	3aee18 <_ZN9GS3DStuff4drawEv+0x1690>
  3adf0c:	e59d0044 	ldr	r0, [sp, #68]
  3adf10:	e3063db7 	movw	r3, #28087	; 0x6db7
  3adf14:	e34b36db 	movt	r3, #46811	; 0xb6db
  3adf18:	e0822000 	add	r2, r2, r0
  3adf1c:	e58d20b4 	str	r2, [sp, #180]
  3adf20:	e5920008 	ldr	r0, [r2, #8]
  3adf24:	e592c00c 	ldr	ip, [r2, #12]
  3adf28:	e1a02000 	mov	r2, r0
  3adf2c:	e060100c 	rsb	r1, r0, ip
  3adf30:	e1a01141 	asr	r1, r1, #2
  3adf34:	e0030193 	mul	r3, r3, r1
  3adf38:	e3530000 	cmp	r3, #0	; 0x0
  3adf3c:	0a00039c 	beq	3aedb4 <_ZN9GS3DStuff4drawEv+0x162c>
  3adf40:	e59d60ac 	ldr	r6, [sp, #172]
  3adf44:	e3a04024 	mov	r4, #36	; 0x24
  3adf48:	e1a03000 	mov	r3, r0
  3adf4c:	e3a01000 	mov	r1, #0	; 0x0
  3adf50:	e58d1078 	str	r1, [sp, #120]
  3adf54:	e0040694 	mul	r4, r4, r6
  3adf58:	e58d1030 	str	r1, [sp, #48]
  3adf5c:	e58d4040 	str	r4, [sp, #64]
  3adf60:	e1a04281 	lsl	r4, r1, #5
  3adf64:	e0441101 	sub	r1, r4, r1, lsl #2
  3adf68:	e58d106c 	str	r1, [sp, #108]
  3adf6c:	e083a001 	add	sl, r3, r1
  3adf70:	e5da1018 	ldrb	r1, [sl, #24]
  3adf74:	e3510000 	cmp	r1, #0	; 0x0
  3adf78:	01a03002 	moveq	r3, r2
  3adf7c:	0a0002dd 	beq	3aeaf8 <_ZN9GS3DStuff4drawEv+0x1370>
  3adf80:	e59d706c 	ldr	r7, [sp, #108]
  3adf84:	e59a2004 	ldr	r2, [sl, #4]
  3adf88:	e7933007 	ldr	r3, [r3, r7]
  3adf8c:	e0633002 	rsb	r3, r3, r2
  3adf90:	e1b032a3 	lsrs	r3, r3, #5
  3adf94:	0a0002d6 	beq	3aeaf4 <_ZN9GS3DStuff4drawEv+0x136c>
  3adf98:	e59db02c 	ldr	fp, [sp, #44]
  3adf9c:	e3a04000 	mov	r4, #0	; 0x0
  3adfa0:	e59d904c 	ldr	r9, [sp, #76]
  3adfa4:	e3050556 	movw	r0, #21846	; 0x5556
  3adfa8:	e59dc078 	ldr	ip, [sp, #120]
  3adfac:	e3450555 	movt	r0, #21845	; 0x5555
  3adfb0:	e58d4034 	str	r4, [sp, #52]
  3adfb4:	e1a06004 	mov	r6, r4
  3adfb8:	e79b3009 	ldr	r3, [fp, r9]
  3adfbc:	e1a0228c 	lsl	r2, ip, #5
  3adfc0:	e58d0058 	str	r0, [sp, #88]
  3adfc4:	e58d8010 	str	r8, [sp, #16]
  3adfc8:	e042210c 	sub	r2, r2, ip, lsl #2
  3adfcc:	e593000c 	ldr	r0, [r3, #12]
  3adfd0:	e58d2038 	str	r2, [sp, #56]
  3adfd4:	e58d500c 	str	r5, [sp, #12]
  3adfd8:	ea00000f 	b	3ae01c <_ZN9GS3DStuff4drawEv+0x894>
  3adfdc:	e59d2044 	ldr	r2, [sp, #68]
  3adfe0:	e0803002 	add	r3, r0, r2
  3adfe4:	e5d32005 	ldrb	r2, [r3, #5]
  3adfe8:	e59d9030 	ldr	r9, [sp, #48]
  3adfec:	e1520009 	cmp	r2, r9
  3adff0:	0a000024 	beq	3ae088 <_ZN9GS3DStuff4drawEv+0x900>
  3adff4:	e59a2004 	ldr	r2, [sl, #4]
  3adff8:	e2844001 	add	r4, r4, #1	; 0x1
  3adffc:	e59a3000 	ldr	r3, [sl]
  3ae000:	e2866001 	add	r6, r6, #1	; 0x1
  3ae004:	e1a04884 	lsl	r4, r4, #17
  3ae008:	e58d6034 	str	r6, [sp, #52]
  3ae00c:	e0633002 	rsb	r3, r3, r2
  3ae010:	e1a048a4 	lsr	r4, r4, #17
  3ae014:	e15602c3 	cmp	r6, r3, asr #5
  3ae018:	2a0002b0 	bcs	3aeae0 <_ZN9GS3DStuff4drawEv+0x1358>
  3ae01c:	e59d1040 	ldr	r1, [sp, #64]
  3ae020:	e1a03284 	lsl	r3, r4, #5
  3ae024:	e59d5038 	ldr	r5, [sp, #56]
  3ae028:	e0802001 	add	r2, r0, r1
  3ae02c:	e58d3028 	str	r3, [sp, #40]
  3ae030:	e59d7028 	ldr	r7, [sp, #40]
  3ae034:	e5923008 	ldr	r3, [r2, #8]
  3ae038:	e7933005 	ldr	r3, [r3, r5]
  3ae03c:	e0833007 	add	r3, r3, r7
  3ae040:	e5d37012 	ldrb	r7, [r3, #18]
  3ae044:	e2171003 	ands	r1, r7, #3	; 0x3
  3ae048:	e7e19157 	ubfx	r9, r7, #2, #2
  3ae04c:	e7e1b257 	ubfx	fp, r7, #4, #2
  3ae050:	e1a07327 	lsr	r7, r7, #6
  3ae054:	1a00020d 	bne	3ae890 <_ZN9GS3DStuff4drawEv+0x1108>
  3ae058:	e3590000 	cmp	r9, #0	; 0x0
  3ae05c:	1a000164 	bne	3ae5f4 <_ZN9GS3DStuff4drawEv+0xe6c>
  3ae060:	e35b0000 	cmp	fp, #0	; 0x0
  3ae064:	1a0000bf 	bne	3ae368 <_ZN9GS3DStuff4drawEv+0xbe0>
  3ae068:	e3570000 	cmp	r7, #0	; 0x0
  3ae06c:	0affffda 	beq	3adfdc <_ZN9GS3DStuff4drawEv+0x854>
  3ae070:	e59d5044 	ldr	r5, [sp, #68]
  3ae074:	e59d8030 	ldr	r8, [sp, #48]
  3ae078:	e0803005 	add	r3, r0, r5
  3ae07c:	e5d32004 	ldrb	r2, [r3, #4]
  3ae080:	e1520008 	cmp	r2, r8
  3ae084:	1affffd6 	bne	3adfe4 <_ZN9GS3DStuff4drawEv+0x85c>
  3ae088:	e5933008 	ldr	r3, [r3, #8]
  3ae08c:	e59db06c 	ldr	fp, [sp, #108]
  3ae090:	e59dc034 	ldr	ip, [sp, #52]
  3ae094:	e793200b 	ldr	r2, [r3, fp]
  3ae098:	e082328c 	add	r3, r2, ip, lsl #5
  3ae09c:	e792228c 	ldr	r2, [r2, ip, lsl #5]
  3ae0a0:	e3720001 	cmn	r2, #1	; 0x1
  3ae0a4:	0a00000c 	beq	3ae0dc <_ZN9GS3DStuff4drawEv+0x954>
  3ae0a8:	e1d310b2 	ldrh	r1, [r3, #2]
  3ae0ac:	e5d32002 	ldrb	r2, [r3, #2]
  3ae0b0:	e1a011a1 	lsr	r1, r1, #3
  3ae0b4:	e2022007 	and	r2, r2, #7	; 0x7
  3ae0b8:	e0811181 	add	r1, r1, r1, lsl #3
  3ae0bc:	e1a0c282 	lsl	ip, r2, #5
  3ae0c0:	e0809101 	add	r9, r0, r1, lsl #2
  3ae0c4:	e04cc102 	sub	ip, ip, r2, lsl #2
  3ae0c8:	e5999008 	ldr	r9, [r9, #8]
  3ae0cc:	e089c00c 	add	ip, r9, ip
  3ae0d0:	e5dcc018 	ldrb	ip, [ip, #24]
  3ae0d4:	e35c0000 	cmp	ip, #0	; 0x0
  3ae0d8:	1a000297 	bne	3aeb3c <_ZN9GS3DStuff4drawEv+0x13b4>
  3ae0dc:	e5932004 	ldr	r2, [r3, #4]
  3ae0e0:	e3720001 	cmn	r2, #1	; 0x1
  3ae0e4:	0a00000c 	beq	3ae11c <_ZN9GS3DStuff4drawEv+0x994>
  3ae0e8:	e1d310b6 	ldrh	r1, [r3, #6]
  3ae0ec:	e5d32006 	ldrb	r2, [r3, #6]
  3ae0f0:	e1a011a1 	lsr	r1, r1, #3
  3ae0f4:	e2022007 	and	r2, r2, #7	; 0x7
  3ae0f8:	e0811181 	add	r1, r1, r1, lsl #3
  3ae0fc:	e1a0c282 	lsl	ip, r2, #5
  3ae100:	e0809101 	add	r9, r0, r1, lsl #2
  3ae104:	e04cc102 	sub	ip, ip, r2, lsl #2
  3ae108:	e5999008 	ldr	r9, [r9, #8]
  3ae10c:	e089c00c 	add	ip, r9, ip
  3ae110:	e5dcc018 	ldrb	ip, [ip, #24]
  3ae114:	e35c0000 	cmp	ip, #0	; 0x0
  3ae118:	1a00028d 	bne	3aeb54 <_ZN9GS3DStuff4drawEv+0x13cc>
  3ae11c:	e5932008 	ldr	r2, [r3, #8]
  3ae120:	e3720001 	cmn	r2, #1	; 0x1
  3ae124:	0affffb2 	beq	3adff4 <_ZN9GS3DStuff4drawEv+0x86c>
  3ae128:	e1d320ba 	ldrh	r2, [r3, #10]
  3ae12c:	e5d3300a 	ldrb	r3, [r3, #10]
  3ae130:	e1a021a2 	lsr	r2, r2, #3
  3ae134:	e2033007 	and	r3, r3, #7	; 0x7
  3ae138:	e0822182 	add	r2, r2, r2, lsl #3
  3ae13c:	e1a01283 	lsl	r1, r3, #5
  3ae140:	e080c102 	add	ip, r0, r2, lsl #2
  3ae144:	e0411103 	sub	r1, r1, r3, lsl #2
  3ae148:	e59cc008 	ldr	ip, [ip, #8]
  3ae14c:	e08c1001 	add	r1, ip, r1
  3ae150:	e5d11018 	ldrb	r1, [r1, #24]
  3ae154:	e3510000 	cmp	r1, #0	; 0x0
  3ae158:	0affffa5 	beq	3adff4 <_ZN9GS3DStuff4drawEv+0x86c>
  3ae15c:	e7d02102 	ldrb	r2, [r0, r2, lsl #2]
  3ae160:	e1530002 	cmp	r3, r2
  3ae164:	0affffa2 	beq	3adff4 <_ZN9GS3DStuff4drawEv+0x86c>
  3ae168:	e3a02001 	mov	r2, #1	; 0x1
  3ae16c:	e3a03002 	mov	r3, #2	; 0x2
  3ae170:	e1a0c082 	lsl	ip, r2, #1
  3ae174:	e1a03083 	lsl	r3, r3, #1
  3ae178:	e59d1040 	ldr	r1, [sp, #64]
  3ae17c:	e59d5038 	ldr	r5, [sp, #56]
  3ae180:	e0800001 	add	r0, r0, r1
  3ae184:	e59d8028 	ldr	r8, [sp, #40]
  3ae188:	e5901008 	ldr	r1, [r0, #8]
  3ae18c:	e5902014 	ldr	r2, [r0, #20]
  3ae190:	e7911005 	ldr	r1, [r1, r5]
  3ae194:	e0811008 	add	r1, r1, r8
  3ae198:	e281100c 	add	r1, r1, #12	; 0xc
  3ae19c:	e19100b3 	ldrh	r0, [r1, r3]
  3ae1a0:	e19130bc 	ldrh	r3, [r1, ip]
  3ae1a4:	e0800080 	add	r0, r0, r0, lsl #1
  3ae1a8:	e0833083 	add	r3, r3, r3, lsl #1
  3ae1ac:	e1a01080 	lsl	r1, r0, #1
  3ae1b0:	e1a03083 	lsl	r3, r3, #1
  3ae1b4:	e082c001 	add	ip, r2, r1
  3ae1b8:	e0820003 	add	r0, r2, r3
  3ae1bc:	e19210f1 	ldrsh	r1, [r2, r1]
  3ae1c0:	e1dc90f2 	ldrsh	r9, [ip, #2]
  3ae1c4:	e1d0b0f2 	ldrsh	fp, [r0, #2]
  3ae1c8:	e19230f3 	ldrsh	r3, [r2, r3]
  3ae1cc:	e1a01101 	lsl	r1, r1, #2
  3ae1d0:	e1a09109 	lsl	r9, r9, #2
  3ae1d4:	ee0a9a10 	fmsr	s20, r9
  3ae1d8:	e1a0b10b 	lsl	fp, fp, #2
  3ae1dc:	eeb8aaca 	fsitos	s20, s20
  3ae1e0:	ee0bba90 	fmsr	s23, fp
  3ae1e4:	ee091a90 	fmsr	s19, r1
  3ae1e8:	e1a03103 	lsl	r3, r3, #2
  3ae1ec:	ee0b3a10 	fmsr	s22, r3
  3ae1f0:	e1d000f4 	ldrsh	r0, [r0, #4]
  3ae1f4:	ee0c0a10 	fmsr	s24, r0
  3ae1f8:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3ae1fc:	ee0aca90 	fmsr	s21, ip
  3ae200:	eef8baeb 	fsitos	s23, s23
  3ae204:	ee3aaa6b 	fsubs	s20, s20, s23
  3ae208:	eef89ae9 	fsitos	s19, s19
  3ae20c:	eeb8bacb 	fsitos	s22, s22
  3ae210:	ee6a7a0a 	fmuls	s15, s20, s20
  3ae214:	ee799acb 	fsubs	s19, s19, s22
  3ae218:	ee497aa9 	fmacs	s15, s19, s19
  3ae21c:	eeb8cacc 	fsitos	s24, s24
  3ae220:	eef8aaea 	fsitos	s21, s21
  3ae224:	ee7aaacc 	fsubs	s21, s21, s24
  3ae228:	ee4a7aaa 	fmacs	s15, s21, s21
  3ae22c:	eef57a40 	fcmpzs	s15
  3ae230:	eef1fa10 	fmstat
  3ae234:	1a0002ea 	bne	3aede4 <_ZN9GS3DStuff4drawEv+0x165c>
  3ae238:	e3570000 	cmp	r7, #0	; 0x0
  3ae23c:	0a00046d 	beq	3af3f8 <_ZN9GS3DStuff4drawEv+0x1c70>
  3ae240:	e3a09000 	mov	r9, #0	; 0x0
  3ae244:	e0671407 	rsb	r1, r7, r7, lsl #8
  3ae248:	e28d2fe9 	add	r2, sp, #932	; 0x3a4
  3ae24c:	e28d3fe6 	add	r3, sp, #920	; 0x398
  3ae250:	e58da03c 	str	sl, [sp, #60]
  3ae254:	e1a0b009 	mov	fp, r9
  3ae258:	e59d8010 	ldr	r8, [sp, #16]
  3ae25c:	e1a05002 	mov	r5, r2
  3ae260:	e59da00c 	ldr	sl, [sp, #12]
  3ae264:	ed9f9ae0 	flds	s18, [pc, #896]
  3ae268:	e58d4028 	str	r4, [sp, #40]
  3ae26c:	e1a04001 	mov	r4, r1
  3ae270:	e58d6034 	str	r6, [sp, #52]
  3ae274:	e1a06003 	mov	r6, r3
  3ae278:	ee296a2a 	fmuls	s12, s18, s21
  3ae27c:	e28bb001 	add	fp, fp, #1	; 0x1
  3ae280:	ee03ba10 	fmsr	s6, fp
  3ae284:	e1a00009 	mov	r0, r9
  3ae288:	e1a01007 	mov	r1, r7
  3ae28c:	e7c7801f 	bfc	r8, #0, #8
  3ae290:	e28990ff 	add	r9, r9, #255	; 0xff
  3ae294:	ee295a29 	fmuls	s10, s18, s19
  3ae298:	ee695a0a 	fmuls	s11, s18, s20
  3ae29c:	eeb04a4b 	fcpys	s8, s22
  3ae2a0:	eeb89ac3 	fsitos	s18, s6
  3ae2a4:	eef04a6b 	fcpys	s9, s23
  3ae2a8:	eeb03a4c 	fcpys	s6, s24
  3ae2ac:	ee054a28 	fmacs	s8, s10, s17
  3ae2b0:	ee454aa8 	fmacs	s9, s11, s17
  3ae2b4:	ee063a28 	fmacs	s6, s12, s17
  3ae2b8:	ee696a29 	fmuls	s13, s18, s19
  3ae2bc:	ee297a0a 	fmuls	s14, s18, s20
  3ae2c0:	ee697a2a 	fmuls	s15, s18, s21
  3ae2c4:	eeb05a44 	fcpys	s10, s8
  3ae2c8:	eef05a64 	fcpys	s11, s9
  3ae2cc:	eeb06a43 	fcpys	s12, s6
  3ae2d0:	eeb04a4b 	fcpys	s8, s22
  3ae2d4:	eef04a6b 	fcpys	s9, s23
  3ae2d8:	eeb03a4c 	fcpys	s6, s24
  3ae2dc:	ee064aa8 	fmacs	s8, s13, s17
  3ae2e0:	ee474a28 	fmacs	s9, s14, s17
  3ae2e4:	ee073aa8 	fmacs	s6, s15, s17
  3ae2e8:	ee355a08 	fadds	s10, s10, s16
  3ae2ec:	ee755a88 	fadds	s11, s11, s16
  3ae2f0:	ed8d5ae9 	fsts	s10, [sp, #932]
  3ae2f4:	ee366a0d 	fadds	s12, s12, s26
  3ae2f8:	edcd5aea 	fsts	s11, [sp, #936]
  3ae2fc:	ee746a08 	fadds	s13, s8, s16
  3ae300:	ed8d6aeb 	fsts	s12, [sp, #940]
  3ae304:	ee347a88 	fadds	s14, s9, s16
  3ae308:	edcd6ae6 	fsts	s13, [sp, #920]
  3ae30c:	ee737a0d 	fadds	s15, s6, s26
  3ae310:	ed8d7ae7 	fsts	s14, [sp, #924]
  3ae314:	edcd7ae8 	fsts	s15, [sp, #928]
  3ae318:	ebff4c84 	bl	381530 <__aeabi_idiv>
  3ae31c:	e1a01006 	mov	r1, r6
  3ae320:	e7cf8410 	bfi	r8, r0, #8, #8
  3ae324:	e1a00005 	mov	r0, r5
  3ae328:	e7d7881f 	bfc	r8, #16, #8
  3ae32c:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  3ae330:	e1a02008 	mov	r2, r8
  3ae334:	eb001432 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ae338:	e1590004 	cmp	r9, r4
  3ae33c:	1affffcd 	bne	3ae278 <_ZN9GS3DStuff4drawEv+0xaf0>
  3ae340:	e59d004c 	ldr	r0, [sp, #76]
  3ae344:	e59d102c 	ldr	r1, [sp, #44]
  3ae348:	e58da00c 	str	sl, [sp, #12]
  3ae34c:	e59d4028 	ldr	r4, [sp, #40]
  3ae350:	e7913000 	ldr	r3, [r1, r0]
  3ae354:	e59d6034 	ldr	r6, [sp, #52]
  3ae358:	e58d8010 	str	r8, [sp, #16]
  3ae35c:	e59da03c 	ldr	sl, [sp, #60]
  3ae360:	e593000c 	ldr	r0, [r3, #12]
  3ae364:	eaffff22 	b	3adff4 <_ZN9GS3DStuff4drawEv+0x86c>
  3ae368:	e59d3058 	ldr	r3, [sp, #88]
  3ae36c:	eeb16a04 	fconsts	s12, #20
  3ae370:	e59d5040 	ldr	r5, [sp, #64]
  3ae374:	ed9f7a9d 	flds	s14, [pc, #628]
  3ae378:	e59d805c 	ldr	r8, [sp, #92]
  3ae37c:	e0c23b93 	smull	r3, r2, r3, fp
  3ae380:	e0800005 	add	r0, r0, r5
  3ae384:	e59d9038 	ldr	r9, [sp, #56]
  3ae388:	e7c7801f 	bfc	r8, #0, #8
  3ae38c:	e5901008 	ldr	r1, [r0, #8]
  3ae390:	e7cf841f 	bfc	r8, #8, #8
  3ae394:	e38888ff 	orr	r8, r8, #16711680	; 0xff0000
  3ae398:	e5903014 	ldr	r3, [r0, #20]
  3ae39c:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  3ae3a0:	e59dc028 	ldr	ip, [sp, #40]
  3ae3a4:	e58d805c 	str	r8, [sp, #92]
  3ae3a8:	eef36a0e 	fconsts	s13, #62
  3ae3ac:	e791e009 	ldr	lr, [r1, r9]
  3ae3b0:	e1a09082 	lsl	r9, r2, #1
  3ae3b4:	e0899002 	add	r9, r9, r2
  3ae3b8:	e1a02008 	mov	r2, r8
  3ae3bc:	e08ee00c 	add	lr, lr, ip
  3ae3c0:	e069900b 	rsb	r9, r9, fp
  3ae3c4:	e28ec00c 	add	ip, lr, #12	; 0xc
  3ae3c8:	e28d0fef 	add	r0, sp, #956	; 0x3bc
  3ae3cc:	e08cb08b 	add	fp, ip, fp, lsl #1
  3ae3d0:	e1a08089 	lsl	r8, r9, #1
  3ae3d4:	e1dee0bc 	ldrh	lr, [lr, #12]
  3ae3d8:	e28d1e3b 	add	r1, sp, #944	; 0x3b0
  3ae3dc:	e15b90b2 	ldrh	r9, [fp, #-2]
  3ae3e0:	e19cb0b8 	ldrh	fp, [ip, r8]
  3ae3e4:	e1dc80b2 	ldrh	r8, [ip, #2]
  3ae3e8:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ae3ec:	e1dcc0b4 	ldrh	ip, [ip, #4]
  3ae3f0:	e0895089 	add	r5, r9, r9, lsl #1
  3ae3f4:	e08bb08b 	add	fp, fp, fp, lsl #1
  3ae3f8:	e1a0908e 	lsl	r9, lr, #1
  3ae3fc:	e0888088 	add	r8, r8, r8, lsl #1
  3ae400:	eef67a00 	fconsts	s15, #96
  3ae404:	e58dc054 	str	ip, [sp, #84]
  3ae408:	e1a0c085 	lsl	ip, r5, #1
  3ae40c:	e1a0e08b 	lsl	lr, fp, #1
  3ae410:	e1a0b088 	lsl	fp, r8, #1
  3ae414:	e083500c 	add	r5, r3, ip
  3ae418:	e083800e 	add	r8, r3, lr
  3ae41c:	e58d5064 	str	r5, [sp, #100]
  3ae420:	e0835009 	add	r5, r3, r9
  3ae424:	e58d8050 	str	r8, [sp, #80]
  3ae428:	e083800b 	add	r8, r3, fp
  3ae42c:	e58d5048 	str	r5, [sp, #72]
  3ae430:	e58d803c 	str	r8, [sp, #60]
  3ae434:	e193c0fc 	ldrsh	ip, [r3, ip]
  3ae438:	e59d5054 	ldr	r5, [sp, #84]
  3ae43c:	e58dc070 	str	ip, [sp, #112]
  3ae440:	e193e0fe 	ldrsh	lr, [r3, lr]
  3ae444:	e085c085 	add	ip, r5, r5, lsl #1
  3ae448:	e59d5064 	ldr	r5, [sp, #100]
  3ae44c:	e58de054 	str	lr, [sp, #84]
  3ae450:	e1a0e08c 	lsl	lr, ip, #1
  3ae454:	e19380f9 	ldrsh	r8, [r3, r9]
  3ae458:	e59d9070 	ldr	r9, [sp, #112]
  3ae45c:	e193c0fb 	ldrsh	ip, [r3, fp]
  3ae460:	e1d5b0f2 	ldrsh	fp, [r5, #2]
  3ae464:	e1a08108 	lsl	r8, r8, #2
  3ae468:	e59d5050 	ldr	r5, [sp, #80]
  3ae46c:	e1a09109 	lsl	r9, r9, #2
  3ae470:	ee029a10 	fmsr	s4, r9
  3ae474:	e59d9054 	ldr	r9, [sp, #84]
  3ae478:	ee0a8a10 	fmsr	s20, r8
  3ae47c:	e1a0c10c 	lsl	ip, ip, #2
  3ae480:	e1a0b10b 	lsl	fp, fp, #2
  3ae484:	ee00ca90 	fmsr	s1, ip
  3ae488:	e1a09109 	lsl	r9, r9, #2
  3ae48c:	ee059a10 	fmsr	s10, r9
  3ae490:	e1d590f2 	ldrsh	r9, [r5, #2]
  3ae494:	ee02ba90 	fmsr	s5, fp
  3ae498:	e59d5048 	ldr	r5, [sp, #72]
  3ae49c:	eeb8aaca 	fsitos	s20, s20
  3ae4a0:	e59db064 	ldr	fp, [sp, #100]
  3ae4a4:	e1a09109 	lsl	r9, r9, #2
  3ae4a8:	ee059a90 	fmsr	s11, r9
  3ae4ac:	e1d580f2 	ldrsh	r8, [r5, #2]
  3ae4b0:	e59d503c 	ldr	r5, [sp, #60]
  3ae4b4:	e59d903c 	ldr	r9, [sp, #60]
  3ae4b8:	e1a08108 	lsl	r8, r8, #2
  3ae4bc:	ee098a90 	fmsr	s19, r8
  3ae4c0:	e1d5c0f2 	ldrsh	ip, [r5, #2]
  3ae4c4:	eef89ae9 	fsitos	s19, s19
  3ae4c8:	e59d5050 	ldr	r5, [sp, #80]
  3ae4cc:	e59d8048 	ldr	r8, [sp, #72]
  3ae4d0:	e1dbb0f4 	ldrsh	fp, [fp, #4]
  3ae4d4:	ee03ba10 	fmsr	s6, fp
  3ae4d8:	e1d550f4 	ldrsh	r5, [r5, #4]
  3ae4dc:	ee045a10 	fmsr	s8, r5
  3ae4e0:	e1d880f4 	ldrsh	r8, [r8, #4]
  3ae4e4:	ee098a10 	fmsr	s18, r8
  3ae4e8:	e1d990f4 	ldrsh	r9, [r9, #4]
  3ae4ec:	ee019a90 	fmsr	s3, r9
  3ae4f0:	eeb83ac3 	fsitos	s6, s6
  3ae4f4:	e1a0c10c 	lsl	ip, ip, #2
  3ae4f8:	ee01ca10 	fmsr	s2, ip
  3ae4fc:	e083c00e 	add	ip, r3, lr
  3ae500:	e193e0fe 	ldrsh	lr, [r3, lr]
  3ae504:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3ae508:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3ae50c:	ee03ca90 	fmsr	s7, ip
  3ae510:	e1a0e10e 	lsl	lr, lr, #2
  3ae514:	ee00ea10 	fmsr	s0, lr
  3ae518:	e1a03103 	lsl	r3, r3, #2
  3ae51c:	ee043a90 	fmsr	s9, r3
  3ae520:	eeb84ac4 	fsitos	s8, s8
  3ae524:	eeb89ac9 	fsitos	s18, s18
  3ae528:	eef81ae1 	fsitos	s3, s3
  3ae52c:	ee333a06 	fadds	s6, s6, s12
  3ae530:	ee344a06 	fadds	s8, s8, s12
  3ae534:	ee791a21 	fadds	s3, s18, s3
  3ae538:	eef83ae3 	fsitos	s7, s7
  3ae53c:	ee334a04 	fadds	s8, s6, s8
  3ae540:	ee713aa3 	fadds	s7, s3, s7
  3ae544:	eeb03a66 	fcpys	s6, s13
  3ae548:	eeb81ac1 	fsitos	s2, s2
  3ae54c:	ee436a87 	fmacs	s13, s7, s14
  3ae550:	ee043a27 	fmacs	s6, s8, s15
  3ae554:	ee391a81 	fadds	s2, s19, s2
  3ae558:	ed8d3aee 	fsts	s6, [sp, #952]
  3ae55c:	edcd6af1 	fsts	s13, [sp, #964]
  3ae560:	eef84ae4 	fsitos	s9, s9
  3ae564:	ee714a24 	fadds	s9, s2, s9
  3ae568:	eef80ae0 	fsitos	s1, s1
  3ae56c:	eef06a48 	fcpys	s13, s16
  3ae570:	ee446a87 	fmacs	s13, s9, s14
  3ae574:	ee7a0a20 	fadds	s1, s20, s1
  3ae578:	eeb82ac2 	fsitos	s4, s4
  3ae57c:	eef82ae2 	fsitos	s5, s5
  3ae580:	eeb85ac5 	fsitos	s10, s10
  3ae584:	eef85ae5 	fsitos	s11, s11
  3ae588:	eeb86ac0 	fsitos	s12, s0
  3ae58c:	ee322a08 	fadds	s4, s4, s16
  3ae590:	ee722a88 	fadds	s5, s5, s16
  3ae594:	ee355a08 	fadds	s10, s10, s16
  3ae598:	ee755a88 	fadds	s11, s11, s16
  3ae59c:	ee306a86 	fadds	s12, s1, s12
  3ae5a0:	eeb04a48 	fcpys	s8, s16
  3ae5a4:	ee325a05 	fadds	s10, s4, s10
  3ae5a8:	ee725aa5 	fadds	s11, s5, s11
  3ae5ac:	ee064a07 	fmacs	s8, s12, s14
  3ae5b0:	eeb07a66 	fcpys	s14, s13
  3ae5b4:	ed8d4aef 	fsts	s8, [sp, #956]
  3ae5b8:	ed8d7af0 	fsts	s14, [sp, #960]
  3ae5bc:	eef06a48 	fcpys	s13, s16
  3ae5c0:	eeb07a48 	fcpys	s14, s16
  3ae5c4:	ee456a27 	fmacs	s13, s10, s15
  3ae5c8:	ee057aa7 	fmacs	s14, s11, s15
  3ae5cc:	edcd6aec 	fsts	s13, [sp, #944]
  3ae5d0:	ed8d7aed 	fsts	s14, [sp, #948]
  3ae5d4:	eb00138a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ae5d8:	e59d004c 	ldr	r0, [sp, #76]
  3ae5dc:	e59d102c 	ldr	r1, [sp, #44]
  3ae5e0:	e7913000 	ldr	r3, [r1, r0]
  3ae5e4:	e593000c 	ldr	r0, [r3, #12]
  3ae5e8:	eafffe9e 	b	3ae068 <_ZN9GS3DStuff4drawEv+0x8e0>
  3ae5ec:	00000000 	.word	0x00000000
  3ae5f0:	3eaaaaab 	.word	0x3eaaaaab
  3ae5f4:	e59d3058 	ldr	r3, [sp, #88]
  3ae5f8:	ed1f7a04 	flds	s14, [pc, #-16]
  3ae5fc:	e59d2040 	ldr	r2, [sp, #64]
  3ae600:	eef67a00 	fconsts	s15, #96
  3ae604:	e59d5060 	ldr	r5, [sp, #96]
  3ae608:	e28d1e3e 	add	r1, sp, #992	; 0x3e0
  3ae60c:	e0cc3993 	smull	r3, ip, r3, r9
  3ae610:	e0800002 	add	r0, r0, r2
  3ae614:	e59d8038 	ldr	r8, [sp, #56]
  3ae618:	e38550ff 	orr	r5, r5, #255	; 0xff
  3ae61c:	e5902008 	ldr	r2, [r0, #8]
  3ae620:	e7cf541f 	bfc	r5, #8, #8
  3ae624:	e7d7581f 	bfc	r5, #16, #8
  3ae628:	e5903014 	ldr	r3, [r0, #20]
  3ae62c:	e38554ff 	orr	r5, r5, #-16777216	; 0xff000000
  3ae630:	e28d0ffb 	add	r0, sp, #1004	; 0x3ec
  3ae634:	e7922008 	ldr	r2, [r2, r8]
  3ae638:	e1a0808c 	lsl	r8, ip, #1
  3ae63c:	e58d5060 	str	r5, [sp, #96]
  3ae640:	e088c00c 	add	ip, r8, ip
  3ae644:	e59d5028 	ldr	r5, [sp, #40]
  3ae648:	e06cc009 	rsb	ip, ip, r9
  3ae64c:	e082e005 	add	lr, r2, r5
  3ae650:	e1a0508c 	lsl	r5, ip, #1
  3ae654:	e28e200c 	add	r2, lr, #12	; 0xc
  3ae658:	e1dee0bc 	ldrh	lr, [lr, #12]
  3ae65c:	e0829089 	add	r9, r2, r9, lsl #1
  3ae660:	e1d280b2 	ldrh	r8, [r2, #2]
  3ae664:	e58d5064 	str	r5, [sp, #100]
  3ae668:	e1d250b4 	ldrh	r5, [r2, #4]
  3ae66c:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ae670:	e0888088 	add	r8, r8, r8, lsl #1
  3ae674:	e58d5048 	str	r5, [sp, #72]
  3ae678:	e59d5064 	ldr	r5, [sp, #100]
  3ae67c:	e15990b2 	ldrh	r9, [r9, #-2]
  3ae680:	e58d9050 	str	r9, [sp, #80]
  3ae684:	e19290b5 	ldrh	r9, [r2, r5]
  3ae688:	e1a0208e 	lsl	r2, lr, #1
  3ae68c:	e59de048 	ldr	lr, [sp, #72]
  3ae690:	e0899089 	add	r9, r9, r9, lsl #1
  3ae694:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ae698:	e58de074 	str	lr, [sp, #116]
  3ae69c:	e1a0e088 	lsl	lr, r8, #1
  3ae6a0:	e0838002 	add	r8, r3, r2
  3ae6a4:	e083500e 	add	r5, r3, lr
  3ae6a8:	e58d503c 	str	r5, [sp, #60]
  3ae6ac:	e19320f2 	ldrsh	r2, [r3, r2]
  3ae6b0:	e1a09089 	lsl	r9, r9, #1
  3ae6b4:	e58d2054 	str	r2, [sp, #84]
  3ae6b8:	e193e0fe 	ldrsh	lr, [r3, lr]
  3ae6bc:	e58de070 	str	lr, [sp, #112]
  3ae6c0:	e59de050 	ldr	lr, [sp, #80]
  3ae6c4:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ae6c8:	e58de050 	str	lr, [sp, #80]
  3ae6cc:	e1d520f2 	ldrsh	r2, [r5, #2]
  3ae6d0:	e59d5054 	ldr	r5, [sp, #84]
  3ae6d4:	e1d8e0f2 	ldrsh	lr, [r8, #2]
  3ae6d8:	e1d880f4 	ldrsh	r8, [r8, #4]
  3ae6dc:	ee008a90 	fmsr	s1, r8
  3ae6e0:	e1a05105 	lsl	r5, r5, #2
  3ae6e4:	ee095a10 	fmsr	s18, r5
  3ae6e8:	e59d503c 	ldr	r5, [sp, #60]
  3ae6ec:	e1a02102 	lsl	r2, r2, #2
  3ae6f0:	e59d8070 	ldr	r8, [sp, #112]
  3ae6f4:	ee012a90 	fmsr	s3, r2
  3ae6f8:	e1a0e10e 	lsl	lr, lr, #2
  3ae6fc:	ee00ea10 	fmsr	s0, lr
  3ae700:	e1d550f4 	ldrsh	r5, [r5, #4]
  3ae704:	ee025a10 	fmsr	s4, r5
  3ae708:	e59d5074 	ldr	r5, [sp, #116]
  3ae70c:	e1a08108 	lsl	r8, r8, #2
  3ae710:	ee018a10 	fmsr	s2, r8
  3ae714:	e59d8050 	ldr	r8, [sp, #80]
  3ae718:	eef80ae0 	fsitos	s1, s1
  3ae71c:	e1a02085 	lsl	r2, r5, #1
  3ae720:	e0835009 	add	r5, r3, r9
  3ae724:	e1a0e088 	lsl	lr, r8, #1
  3ae728:	e083800e 	add	r8, r3, lr
  3ae72c:	e58d8050 	str	r8, [sp, #80]
  3ae730:	e58d5048 	str	r5, [sp, #72]
  3ae734:	e0838002 	add	r8, r3, r2
  3ae738:	e58d803c 	str	r8, [sp, #60]
  3ae73c:	e19320f2 	ldrsh	r2, [r3, r2]
  3ae740:	eeb82ac2 	fsitos	s4, s4
  3ae744:	e58d2074 	str	r2, [sp, #116]
  3ae748:	e19350fe 	ldrsh	r5, [r3, lr]
  3ae74c:	e193e0f9 	ldrsh	lr, [r3, r9]
  3ae750:	e59d3050 	ldr	r3, [sp, #80]
  3ae754:	e1a05105 	lsl	r5, r5, #2
  3ae758:	ee025a90 	fmsr	s5, r5
  3ae75c:	e59d503c 	ldr	r5, [sp, #60]
  3ae760:	e1a0e10e 	lsl	lr, lr, #2
  3ae764:	e1d390f2 	ldrsh	r9, [r3, #2]
  3ae768:	ee05ea90 	fmsr	s11, lr
  3ae76c:	e59d3048 	ldr	r3, [sp, #72]
  3ae770:	ee302a82 	fadds	s4, s1, s4
  3ae774:	e59de050 	ldr	lr, [sp, #80]
  3ae778:	e1a09109 	lsl	r9, r9, #2
  3ae77c:	ee039a10 	fmsr	s6, r9
  3ae780:	e1d380f2 	ldrsh	r8, [r3, #2]
  3ae784:	e1d530f2 	ldrsh	r3, [r5, #2]
  3ae788:	e59d5048 	ldr	r5, [sp, #72]
  3ae78c:	e1a08108 	lsl	r8, r8, #2
  3ae790:	ee068a10 	fmsr	s12, r8
  3ae794:	e59d803c 	ldr	r8, [sp, #60]
  3ae798:	e1a03103 	lsl	r3, r3, #2
  3ae79c:	e1dee0f4 	ldrsh	lr, [lr, #4]
  3ae7a0:	ee04ea10 	fmsr	s8, lr
  3ae7a4:	e1d550f4 	ldrsh	r5, [r5, #4]
  3ae7a8:	ee065a90 	fmsr	s13, r5
  3ae7ac:	e1d880f4 	ldrsh	r8, [r8, #4]
  3ae7b0:	eef86ae6 	fsitos	s13, s13
  3ae7b4:	ee038a90 	fmsr	s7, r8
  3ae7b8:	ee043a90 	fmsr	s9, r3
  3ae7bc:	e59d9074 	ldr	r9, [sp, #116]
  3ae7c0:	e59d2060 	ldr	r2, [sp, #96]
  3ae7c4:	e58dc020 	str	ip, [sp, #32]
  3ae7c8:	e1a09109 	lsl	r9, r9, #2
  3ae7cc:	ee059a10 	fmsr	s10, r9
  3ae7d0:	eeb84ac4 	fsitos	s8, s8
  3ae7d4:	eef83ae3 	fsitos	s7, s7
  3ae7d8:	ee344a26 	fadds	s8, s8, s13
  3ae7dc:	ee723a23 	fadds	s7, s4, s7
  3ae7e0:	eef36a0e 	fconsts	s13, #62
  3ae7e4:	eeb83ac3 	fsitos	s6, s6
  3ae7e8:	eeb86ac6 	fsitos	s12, s12
  3ae7ec:	eeb80ac0 	fsitos	s0, s0
  3ae7f0:	eef81ae1 	fsitos	s3, s3
  3ae7f4:	ee336a06 	fadds	s12, s6, s12
  3ae7f8:	eeb03a66 	fcpys	s6, s13
  3ae7fc:	ee436a87 	fmacs	s13, s7, s14
  3ae800:	ee701a21 	fadds	s3, s0, s3
  3ae804:	edcd6afd 	fsts	s13, [sp, #1012]
  3ae808:	eef84ae4 	fsitos	s9, s9
  3ae80c:	ee714aa4 	fadds	s9, s3, s9
  3ae810:	eeb89ac9 	fsitos	s18, s18
  3ae814:	eeb81ac1 	fsitos	s2, s2
  3ae818:	eef06a48 	fcpys	s13, s16
  3ae81c:	ee446a87 	fmacs	s13, s9, s14
  3ae820:	ee391a01 	fadds	s2, s18, s2
  3ae824:	eeb85ac5 	fsitos	s10, s10
  3ae828:	ee315a05 	fadds	s10, s2, s10
  3ae82c:	eef82ae2 	fsitos	s5, s5
  3ae830:	eef85ae5 	fsitos	s11, s11
  3ae834:	ee043a27 	fmacs	s6, s8, s15
  3ae838:	eeb04a48 	fcpys	s8, s16
  3ae83c:	ed8d3afa 	fsts	s6, [sp, #1000]
  3ae840:	ee725aa5 	fadds	s11, s5, s11
  3ae844:	ee054a07 	fmacs	s8, s10, s14
  3ae848:	eeb07a66 	fcpys	s14, s13
  3ae84c:	ed8d4afb 	fsts	s8, [sp, #1004]
  3ae850:	ed8d7afc 	fsts	s14, [sp, #1008]
  3ae854:	eef06a48 	fcpys	s13, s16
  3ae858:	eeb07a48 	fcpys	s14, s16
  3ae85c:	ee456aa7 	fmacs	s13, s11, s15
  3ae860:	ee067a27 	fmacs	s14, s12, s15
  3ae864:	edcd6af8 	fsts	s13, [sp, #992]
  3ae868:	ed8d7af9 	fsts	s14, [sp, #996]
  3ae86c:	eb0012e4 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3ae870:	e3570000 	cmp	r7, #0	; 0x0
  3ae874:	e59dc020 	ldr	ip, [sp, #32]
  3ae878:	1a0000bb 	bne	3aeb6c <_ZN9GS3DStuff4drawEv+0x13e4>
  3ae87c:	e59d004c 	ldr	r0, [sp, #76]
  3ae880:	e59d102c 	ldr	r1, [sp, #44]
  3ae884:	e7913000 	ldr	r3, [r1, r0]
  3ae888:	e593000c 	ldr	r0, [r3, #12]
  3ae88c:	eafffdf3 	b	3ae060 <_ZN9GS3DStuff4drawEv+0x8d8>
  3ae890:	e59d8058 	ldr	r8, [sp, #88]
  3ae894:	e283000c 	add	r0, r3, #12	; 0xc
  3ae898:	e1d3e0bc 	ldrh	lr, [r3, #12]
  3ae89c:	eef67a00 	fconsts	s15, #96
  3ae8a0:	e1d030b2 	ldrh	r3, [r0, #2]
  3ae8a4:	ed1f7aaf 	flds	s14, [pc, #-700]
  3ae8a8:	e0cc8198 	smull	r8, ip, r8, r1
  3ae8ac:	e0808081 	add	r8, r0, r1, lsl #1
  3ae8b0:	e08ee08e 	add	lr, lr, lr, lsl #1
  3ae8b4:	e5922014 	ldr	r2, [r2, #20]
  3ae8b8:	e15880b2 	ldrh	r8, [r8, #-2]
  3ae8bc:	e1a0e08e 	lsl	lr, lr, #1
  3ae8c0:	e59d5068 	ldr	r5, [sp, #104]
  3ae8c4:	e58d803c 	str	r8, [sp, #60]
  3ae8c8:	e0838083 	add	r8, r3, r3, lsl #1
  3ae8cc:	e1a0308c 	lsl	r3, ip, #1
  3ae8d0:	e38550ff 	orr	r5, r5, #255	; 0xff
  3ae8d4:	e083300c 	add	r3, r3, ip
  3ae8d8:	e1a0c088 	lsl	ip, r8, #1
  3ae8dc:	e0638001 	rsb	r8, r3, r1
  3ae8e0:	e082100e 	add	r1, r2, lr
  3ae8e4:	e192e0fe 	ldrsh	lr, [r2, lr]
  3ae8e8:	e082300c 	add	r3, r2, ip
  3ae8ec:	e7cf541f 	bfc	r5, #8, #8
  3ae8f0:	e58de050 	str	lr, [sp, #80]
  3ae8f4:	e1a0e088 	lsl	lr, r8, #1
  3ae8f8:	e192c0fc 	ldrsh	ip, [r2, ip]
  3ae8fc:	e59d803c 	ldr	r8, [sp, #60]
  3ae900:	e58dc048 	str	ip, [sp, #72]
  3ae904:	e0888088 	add	r8, r8, r8, lsl #1
  3ae908:	e58d803c 	str	r8, [sp, #60]
  3ae90c:	e1d1c0f2 	ldrsh	ip, [r1, #2]
  3ae910:	e58d5068 	str	r5, [sp, #104]
  3ae914:	e59d5050 	ldr	r5, [sp, #80]
  3ae918:	e1d380f2 	ldrsh	r8, [r3, #2]
  3ae91c:	e1a0c10c 	lsl	ip, ip, #2
  3ae920:	e190e0be 	ldrh	lr, [r0, lr]
  3ae924:	ee00ca10 	fmsr	s0, ip
  3ae928:	e1a05105 	lsl	r5, r5, #2
  3ae92c:	ee095a10 	fmsr	s18, r5
  3ae930:	e1a08108 	lsl	r8, r8, #2
  3ae934:	e59d5048 	ldr	r5, [sp, #72]
  3ae938:	ee018a90 	fmsr	s3, r8
  3ae93c:	e59d803c 	ldr	r8, [sp, #60]
  3ae940:	e1d330f4 	ldrsh	r3, [r3, #4]
  3ae944:	ee023a10 	fmsr	s4, r3
  3ae948:	e1d0c0b4 	ldrh	ip, [r0, #4]
  3ae94c:	e08e308e 	add	r3, lr, lr, lsl #1
  3ae950:	e1a05105 	lsl	r5, r5, #2
  3ae954:	e1a0e088 	lsl	lr, r8, #1
  3ae958:	ee015a10 	fmsr	s2, r5
  3ae95c:	e1a03083 	lsl	r3, r3, #1
  3ae960:	e59d5068 	ldr	r5, [sp, #104]
  3ae964:	e08cc08c 	add	ip, ip, ip, lsl #1
  3ae968:	e1d110f4 	ldrsh	r1, [r1, #4]
  3ae96c:	e082000e 	add	r0, r2, lr
  3ae970:	ee001a90 	fmsr	s1, r1
  3ae974:	e192e0fe 	ldrsh	lr, [r2, lr]
  3ae978:	e0821003 	add	r1, r2, r3
  3ae97c:	e7d7581f 	bfc	r5, #16, #8
  3ae980:	e58d5068 	str	r5, [sp, #104]
  3ae984:	e1a0c08c 	lsl	ip, ip, #1
  3ae988:	e19230f3 	ldrsh	r3, [r2, r3]
  3ae98c:	eeb89ac9 	fsitos	s18, s18
  3ae990:	e1a0e10e 	lsl	lr, lr, #2
  3ae994:	ee02ea90 	fmsr	s5, lr
  3ae998:	e58d3048 	str	r3, [sp, #72]
  3ae99c:	e082300c 	add	r3, r2, ip
  3ae9a0:	e19250fc 	ldrsh	r5, [r2, ip]
  3ae9a4:	e1d080f2 	ldrsh	r8, [r0, #2]
  3ae9a8:	e1d1c0f2 	ldrsh	ip, [r1, #2]
  3ae9ac:	e1d000f4 	ldrsh	r0, [r0, #4]
  3ae9b0:	ee040a10 	fmsr	s8, r0
  3ae9b4:	e1d110f4 	ldrsh	r1, [r1, #4]
  3ae9b8:	eeb84ac4 	fsitos	s8, s8
  3ae9bc:	ee061a90 	fmsr	s13, r1
  3ae9c0:	e1a08108 	lsl	r8, r8, #2
  3ae9c4:	e1a0c10c 	lsl	ip, ip, #2
  3ae9c8:	ee038a10 	fmsr	s6, r8
  3ae9cc:	ee06ca10 	fmsr	s12, ip
  3ae9d0:	e1a05105 	lsl	r5, r5, #2
  3ae9d4:	ee055a10 	fmsr	s10, r5
  3ae9d8:	e1d320f2 	ldrsh	r2, [r3, #2]
  3ae9dc:	e1d330f4 	ldrsh	r3, [r3, #4]
  3ae9e0:	ee033a90 	fmsr	s7, r3
  3ae9e4:	e59d8048 	ldr	r8, [sp, #72]
  3ae9e8:	e28d0b01 	add	r0, sp, #1024	; 0x400
  3ae9ec:	eef86ae6 	fsitos	s13, s13
  3ae9f0:	e1a02102 	lsl	r2, r2, #2
  3ae9f4:	ee042a90 	fmsr	s9, r2
  3ae9f8:	e59dc068 	ldr	ip, [sp, #104]
  3ae9fc:	e1a08108 	lsl	r8, r8, #2
  3aea00:	ee058a90 	fmsr	s11, r8
  3aea04:	e38cc4ff 	orr	ip, ip, #-16777216	; 0xff000000
  3aea08:	e58dc068 	str	ip, [sp, #104]
  3aea0c:	e2800004 	add	r0, r0, #4	; 0x4
  3aea10:	e28d1ffe 	add	r1, sp, #1016	; 0x3f8
  3aea14:	e1a0200c 	mov	r2, ip
  3aea18:	ee344a26 	fadds	s8, s8, s13
  3aea1c:	eef36a0e 	fconsts	s13, #62
  3aea20:	eeb83ac3 	fsitos	s6, s6
  3aea24:	eeb86ac6 	fsitos	s12, s12
  3aea28:	ee336a06 	fadds	s12, s6, s12
  3aea2c:	eeb03a66 	fcpys	s6, s13
  3aea30:	eeb81ac1 	fsitos	s2, s2
  3aea34:	ee043a27 	fmacs	s6, s8, s15
  3aea38:	ee391a01 	fadds	s2, s18, s2
  3aea3c:	ee133a10 	fmrs	r3, s6
  3aea40:	e58d3400 	str	r3, [sp, #1024]
  3aea44:	eeb85ac5 	fsitos	s10, s10
  3aea48:	ee315a05 	fadds	s10, s2, s10
  3aea4c:	eeb03a48 	fcpys	s6, s16
  3aea50:	eeb80ac0 	fsitos	s0, s0
  3aea54:	eef80ae0 	fsitos	s1, s1
  3aea58:	eef81ae1 	fsitos	s3, s3
  3aea5c:	eeb82ac2 	fsitos	s4, s4
  3aea60:	ee053a07 	fmacs	s6, s10, s14
  3aea64:	ee701a21 	fadds	s3, s0, s3
  3aea68:	ee302a82 	fadds	s4, s1, s4
  3aea6c:	eef84ae4 	fsitos	s9, s9
  3aea70:	eef83ae3 	fsitos	s7, s7
  3aea74:	ee714aa4 	fadds	s9, s3, s9
  3aea78:	ee723a23 	fadds	s7, s4, s7
  3aea7c:	eeb05a43 	fcpys	s10, s6
  3aea80:	eeb03a48 	fcpys	s6, s16
  3aea84:	ee436a87 	fmacs	s13, s7, s14
  3aea88:	ee043a87 	fmacs	s6, s9, s14
  3aea8c:	ee163a90 	fmrs	r3, s13
  3aea90:	e58d340c 	str	r3, [sp, #1036]
  3aea94:	ee153a10 	fmrs	r3, s10
  3aea98:	e58d3404 	str	r3, [sp, #1028]
  3aea9c:	eef82ae2 	fsitos	s5, s5
  3aeaa0:	ee135a10 	fmrs	r5, s6
  3aeaa4:	e58d5408 	str	r5, [sp, #1032]
  3aeaa8:	eef85ae5 	fsitos	s11, s11
  3aeaac:	ee725aa5 	fadds	s11, s5, s11
  3aeab0:	eef06a48 	fcpys	s13, s16
  3aeab4:	eeb03a48 	fcpys	s6, s16
  3aeab8:	ee456aa7 	fmacs	s13, s11, s15
  3aeabc:	ee063a27 	fmacs	s6, s12, s15
  3aeac0:	edcd6afe 	fsts	s13, [sp, #1016]
  3aeac4:	ed8d3aff 	fsts	s6, [sp, #1020]
  3aeac8:	eb00124d 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3aeacc:	e59d004c 	ldr	r0, [sp, #76]
  3aead0:	e59d102c 	ldr	r1, [sp, #44]
  3aead4:	e7913000 	ldr	r3, [r1, r0]
  3aead8:	e593000c 	ldr	r0, [r3, #12]
  3aeadc:	eafffd5d 	b	3ae058 <_ZN9GS3DStuff4drawEv+0x8d0>
  3aeae0:	e59d20b4 	ldr	r2, [sp, #180]
  3aeae4:	e59d8010 	ldr	r8, [sp, #16]
  3aeae8:	e59d500c 	ldr	r5, [sp, #12]
  3aeaec:	e5920008 	ldr	r0, [r2, #8]
  3aeaf0:	e592c00c 	ldr	ip, [r2, #12]
  3aeaf4:	e1a03000 	mov	r3, r0
  3aeaf8:	e063400c 	rsb	r4, r3, ip
  3aeafc:	e3062db7 	movw	r2, #28087	; 0x6db7
  3aeb00:	e34b26db 	movt	r2, #46811	; 0xb6db
  3aeb04:	e59d6030 	ldr	r6, [sp, #48]
  3aeb08:	e1a04144 	asr	r4, r4, #2
  3aeb0c:	e59d7078 	ldr	r7, [sp, #120]
  3aeb10:	e2866001 	add	r6, r6, #1	; 0x1
  3aeb14:	e58d6030 	str	r6, [sp, #48]
  3aeb18:	e0020492 	mul	r2, r2, r4
  3aeb1c:	e2871001 	add	r1, r7, #1	; 0x1
  3aeb20:	e2011007 	and	r1, r1, #7	; 0x7
  3aeb24:	e58d1078 	str	r1, [sp, #120]
  3aeb28:	e1a01006 	mov	r1, r6
  3aeb2c:	e1560002 	cmp	r6, r2
  3aeb30:	2a00009f 	bcs	3aedb4 <_ZN9GS3DStuff4drawEv+0x162c>
  3aeb34:	e1a02003 	mov	r2, r3
  3aeb38:	eafffd08 	b	3adf60 <_ZN9GS3DStuff4drawEv+0x7d8>
  3aeb3c:	e7d01101 	ldrb	r1, [r0, r1, lsl #2]
  3aeb40:	e1520001 	cmp	r2, r1
  3aeb44:	13a03000 	movne	r3, #0	; 0x0
  3aeb48:	13a0c004 	movne	ip, #4	; 0x4
  3aeb4c:	1afffd89 	bne	3ae178 <_ZN9GS3DStuff4drawEv+0x9f0>
  3aeb50:	eafffd61 	b	3ae0dc <_ZN9GS3DStuff4drawEv+0x954>
  3aeb54:	e7d01101 	ldrb	r1, [r0, r1, lsl #2]
  3aeb58:	e1520001 	cmp	r2, r1
  3aeb5c:	13a02000 	movne	r2, #0	; 0x0
  3aeb60:	13a03001 	movne	r3, #1	; 0x1
  3aeb64:	1afffd81 	bne	3ae170 <_ZN9GS3DStuff4drawEv+0x9e8>
  3aeb68:	eafffd6b 	b	3ae11c <_ZN9GS3DStuff4drawEv+0x994>
  3aeb6c:	e59d502c 	ldr	r5, [sp, #44]
  3aeb70:	e28cc001 	add	ip, ip, #1	; 0x1
  3aeb74:	e59d204c 	ldr	r2, [sp, #76]
  3aeb78:	e59d8058 	ldr	r8, [sp, #88]
  3aeb7c:	e59d9040 	ldr	r9, [sp, #64]
  3aeb80:	e7953002 	ldr	r3, [r5, r2]
  3aeb84:	e0c28c98 	smull	r8, r2, r8, ip
  3aeb88:	e593300c 	ldr	r3, [r3, #12]
  3aeb8c:	e59de038 	ldr	lr, [sp, #56]
  3aeb90:	e0833009 	add	r3, r3, r9
  3aeb94:	e59d0028 	ldr	r0, [sp, #40]
  3aeb98:	e59d5064 	ldr	r5, [sp, #100]
  3aeb9c:	e5931008 	ldr	r1, [r3, #8]
  3aeba0:	e0422fcc 	sub	r2, r2, ip, asr #31
  3aeba4:	e5933014 	ldr	r3, [r3, #20]
  3aeba8:	e791100e 	ldr	r1, [r1, lr]
  3aebac:	e0822082 	add	r2, r2, r2, lsl #1
  3aebb0:	e062c00c 	rsb	ip, r2, ip
  3aebb4:	e0812000 	add	r2, r1, r0
  3aebb8:	e282100c 	add	r1, r2, #12	; 0xc
  3aebbc:	e1a0208c 	lsl	r2, ip, #1
  3aebc0:	e19120b2 	ldrh	r2, [r1, r2]
  3aebc4:	e19110b5 	ldrh	r1, [r1, r5]
  3aebc8:	e0822082 	add	r2, r2, r2, lsl #1
  3aebcc:	e0811081 	add	r1, r1, r1, lsl #1
  3aebd0:	e1a02082 	lsl	r2, r2, #1
  3aebd4:	e1a01081 	lsl	r1, r1, #1
  3aebd8:	e083c002 	add	ip, r3, r2
  3aebdc:	e0830001 	add	r0, r3, r1
  3aebe0:	e19320f2 	ldrsh	r2, [r3, r2]
  3aebe4:	e1dce0f2 	ldrsh	lr, [ip, #2]
  3aebe8:	e1d090f2 	ldrsh	r9, [r0, #2]
  3aebec:	e19330f1 	ldrsh	r3, [r3, r1]
  3aebf0:	e1a02102 	lsl	r2, r2, #2
  3aebf4:	e1a0e10e 	lsl	lr, lr, #2
  3aebf8:	ee0aea10 	fmsr	s20, lr
  3aebfc:	e1a09109 	lsl	r9, r9, #2
  3aec00:	eeb8aaca 	fsitos	s20, s20
  3aec04:	ee0b9a90 	fmsr	s23, r9
  3aec08:	ee092a90 	fmsr	s19, r2
  3aec0c:	e1a03103 	lsl	r3, r3, #2
  3aec10:	ee0b3a10 	fmsr	s22, r3
  3aec14:	e1d000f4 	ldrsh	r0, [r0, #4]
  3aec18:	ee0c0a10 	fmsr	s24, r0
  3aec1c:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3aec20:	ee0aca90 	fmsr	s21, ip
  3aec24:	eef8baeb 	fsitos	s23, s23
  3aec28:	ee3aaa6b 	fsubs	s20, s20, s23
  3aec2c:	eef89ae9 	fsitos	s19, s19
  3aec30:	eeb8bacb 	fsitos	s22, s22
  3aec34:	ee6a7a0a 	fmuls	s15, s20, s20
  3aec38:	ee799acb 	fsubs	s19, s19, s22
  3aec3c:	ee497aa9 	fmacs	s15, s19, s19
  3aec40:	eeb8cacc 	fsitos	s24, s24
  3aec44:	eef8aaea 	fsitos	s21, s21
  3aec48:	ee7aaacc 	fsubs	s21, s21, s24
  3aec4c:	ee4a7aaa 	fmacs	s15, s21, s21
  3aec50:	eef57a40 	fcmpzs	s15
  3aec54:	eef1fa10 	fmstat
  3aec58:	1a000048 	bne	3aed80 <_ZN9GS3DStuff4drawEv+0x15f8>
  3aec5c:	eef3ca0e 	fconsts	s25, #62
  3aec60:	e3a09000 	mov	r9, #0	; 0x0
  3aec64:	e0670407 	rsb	r0, r7, r7, lsl #8
  3aec68:	e28d1ff5 	add	r1, sp, #980	; 0x3d4
  3aec6c:	e28d2ff2 	add	r2, sp, #968	; 0x3c8
  3aec70:	e58db048 	str	fp, [sp, #72]
  3aec74:	e59d500c 	ldr	r5, [sp, #12]
  3aec78:	e1a08001 	mov	r8, r1
  3aec7c:	e59db010 	ldr	fp, [sp, #16]
  3aec80:	ed9f9abf 	flds	s18, [pc, #764]
  3aec84:	e58d403c 	str	r4, [sp, #60]
  3aec88:	e1a04009 	mov	r4, r9
  3aec8c:	e58d6050 	str	r6, [sp, #80]
  3aec90:	e1a06000 	mov	r6, r0
  3aec94:	e58da064 	str	sl, [sp, #100]
  3aec98:	e1a0a002 	mov	sl, r2
  3aec9c:	ee296a2a 	fmuls	s12, s18, s21
  3aeca0:	e2844001 	add	r4, r4, #1	; 0x1
  3aeca4:	ee034a10 	fmsr	s6, r4
  3aeca8:	e1a00009 	mov	r0, r9
  3aecac:	e1a01007 	mov	r1, r7
  3aecb0:	e7c7501f 	bfc	r5, #0, #8
  3aecb4:	e28990ff 	add	r9, r9, #255	; 0xff
  3aecb8:	ee295a29 	fmuls	s10, s18, s19
  3aecbc:	ee695a0a 	fmuls	s11, s18, s20
  3aecc0:	eeb04a4b 	fcpys	s8, s22
  3aecc4:	eeb89ac3 	fsitos	s18, s6
  3aecc8:	eef04a6b 	fcpys	s9, s23
  3aeccc:	eeb03a4c 	fcpys	s6, s24
  3aecd0:	ee054a28 	fmacs	s8, s10, s17
  3aecd4:	ee454aa8 	fmacs	s9, s11, s17
  3aecd8:	ee063a28 	fmacs	s6, s12, s17
  3aecdc:	ee696a29 	fmuls	s13, s18, s19
  3aece0:	ee297a0a 	fmuls	s14, s18, s20
  3aece4:	ee697a2a 	fmuls	s15, s18, s21
  3aece8:	eeb05a44 	fcpys	s10, s8
  3aecec:	eef05a64 	fcpys	s11, s9
  3aecf0:	eeb06a43 	fcpys	s12, s6
  3aecf4:	eeb04a4b 	fcpys	s8, s22
  3aecf8:	eef04a6b 	fcpys	s9, s23
  3aecfc:	eeb03a4c 	fcpys	s6, s24
  3aed00:	ee064aa8 	fmacs	s8, s13, s17
  3aed04:	ee474a28 	fmacs	s9, s14, s17
  3aed08:	ee073aa8 	fmacs	s6, s15, s17
  3aed0c:	ee355a08 	fadds	s10, s10, s16
  3aed10:	ee755a88 	fadds	s11, s11, s16
  3aed14:	ed8d5af5 	fsts	s10, [sp, #980]
  3aed18:	ee366a2c 	fadds	s12, s12, s25
  3aed1c:	edcd5af6 	fsts	s11, [sp, #984]
  3aed20:	ee746a08 	fadds	s13, s8, s16
  3aed24:	ed8d6af7 	fsts	s12, [sp, #988]
  3aed28:	ee347a88 	fadds	s14, s9, s16
  3aed2c:	edcd6af2 	fsts	s13, [sp, #968]
  3aed30:	ee737a2c 	fadds	s15, s6, s25
  3aed34:	ed8d7af3 	fsts	s14, [sp, #972]
  3aed38:	edcd7af4 	fsts	s15, [sp, #976]
  3aed3c:	ebff49fb 	bl	381530 <__aeabi_idiv>
  3aed40:	e1a0100a 	mov	r1, sl
  3aed44:	e7cf5410 	bfi	r5, r0, #8, #8
  3aed48:	e1a00008 	mov	r0, r8
  3aed4c:	e7d7581f 	bfc	r5, #16, #8
  3aed50:	e38554ff 	orr	r5, r5, #-16777216	; 0xff000000
  3aed54:	e1a02005 	mov	r2, r5
  3aed58:	eb0011a9 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3aed5c:	e1590006 	cmp	r9, r6
  3aed60:	1affffcd 	bne	3aec9c <_ZN9GS3DStuff4drawEv+0x1514>
  3aed64:	e58db010 	str	fp, [sp, #16]
  3aed68:	e59d403c 	ldr	r4, [sp, #60]
  3aed6c:	e59d6050 	ldr	r6, [sp, #80]
  3aed70:	e59da064 	ldr	sl, [sp, #100]
  3aed74:	e59db048 	ldr	fp, [sp, #72]
  3aed78:	e58d500c 	str	r5, [sp, #12]
  3aed7c:	eafffebe 	b	3ae87c <_ZN9GS3DStuff4drawEv+0x10f4>
  3aed80:	eeb17ae7 	fsqrts	s14, s15
  3aed84:	eeb47a47 	fcmps	s14, s14
  3aed88:	eef1fa10 	fmstat
  3aed8c:	0a000002 	beq	3aed9c <_ZN9GS3DStuff4drawEv+0x1614>
  3aed90:	ee170a90 	fmrs	r0, s15
  3aed94:	ebff06a3 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3aed98:	ee070a10 	fmsr	s14, r0
  3aed9c:	eef77a00 	fconsts	s15, #112
  3aeda0:	eec77a87 	fdivs	s15, s15, s14
  3aeda4:	ee6aaaa7 	fmuls	s21, s21, s15
  3aeda8:	ee699aa7 	fmuls	s19, s19, s15
  3aedac:	ee2aaa27 	fmuls	s20, s20, s15
  3aedb0:	eaffffa9 	b	3aec5c <_ZN9GS3DStuff4drawEv+0x14d4>
  3aedb4:	e59d90ac 	ldr	r9, [sp, #172]
  3aedb8:	e59db0b8 	ldr	fp, [sp, #184]
  3aedbc:	e2893001 	add	r3, r9, #1	; 0x1
  3aedc0:	e59dc044 	ldr	ip, [sp, #68]
  3aedc4:	e28bb001 	add	fp, fp, #1	; 0x1
  3aedc8:	e58db0b8 	str	fp, [sp, #184]
  3aedcc:	e1a03983 	lsl	r3, r3, #19
  3aedd0:	e28cc024 	add	ip, ip, #36	; 0x24
  3aedd4:	e58dc044 	str	ip, [sp, #68]
  3aedd8:	e1a039a3 	lsr	r3, r3, #19
  3aeddc:	e58d30ac 	str	r3, [sp, #172]
  3aede0:	eafffc3c 	b	3aded8 <_ZN9GS3DStuff4drawEv+0x750>
  3aede4:	eeb17ae7 	fsqrts	s14, s15
  3aede8:	eeb47a47 	fcmps	s14, s14
  3aedec:	eef1fa10 	fmstat
  3aedf0:	0a000002 	beq	3aee00 <_ZN9GS3DStuff4drawEv+0x1678>
  3aedf4:	ee170a90 	fmrs	r0, s15
  3aedf8:	ebff068a 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3aedfc:	ee070a10 	fmsr	s14, r0
  3aee00:	eef77a00 	fconsts	s15, #112
  3aee04:	eec77a87 	fdivs	s15, s15, s14
  3aee08:	ee6aaaa7 	fmuls	s21, s21, s15
  3aee0c:	ee699aa7 	fmuls	s19, s19, s15
  3aee10:	ee2aaa27 	fmuls	s20, s20, s15
  3aee14:	eafffd07 	b	3ae238 <_ZN9GS3DStuff4drawEv+0xab0>
  3aee18:	e59f316c 	ldr	r3, [pc, #364]	; 3aef8c <_ZN9GS3DStuff4drawEv+0x1804>
  3aee1c:	e59d502c 	ldr	r5, [sp, #44]
  3aee20:	e7953003 	ldr	r3, [r5, r3]
  3aee24:	e5d33000 	ldrb	r3, [r3]
  3aee28:	e3530000 	cmp	r3, #0	; 0x0
  3aee2c:	1a00057f 	bne	3b0430 <_ZN9GS3DStuff4drawEv+0x2ca8>
  3aee30:	e59f3158 	ldr	r3, [pc, #344]	; 3aef90 <_ZN9GS3DStuff4drawEv+0x1808>
  3aee34:	e59d702c 	ldr	r7, [sp, #44]
  3aee38:	e7973003 	ldr	r3, [r7, r3]
  3aee3c:	e5d33000 	ldrb	r3, [r3]
  3aee40:	e3530000 	cmp	r3, #0	; 0x0
  3aee44:	0a000035 	beq	3aef20 <_ZN9GS3DStuff4drawEv+0x1798>
  3aee48:	e59f8144 	ldr	r8, [pc, #324]	; 3aef94 <_ZN9GS3DStuff4drawEv+0x180c>
  3aee4c:	e3a05000 	mov	r5, #0	; 0x0
  3aee50:	e59db02c 	ldr	fp, [sp, #44]
  3aee54:	e1a07005 	mov	r7, r5
  3aee58:	ed9f8a49 	flds	s16, [pc, #292]
  3aee5c:	eddf8a49 	flds	s17, [pc, #292]
  3aee60:	e58d804c 	str	r8, [sp, #76]
  3aee64:	e30a8aab 	movw	r8, #43691	; 0xaaab
  3aee68:	e59d904c 	ldr	r9, [sp, #76]
  3aee6c:	e34a8aaa 	movt	r8, #43690	; 0xaaaa
  3aee70:	e3e04000 	mvn	r4, #0	; 0x0
  3aee74:	e28dafdd 	add	sl, sp, #884	; 0x374
  3aee78:	e79b6009 	ldr	r6, [fp, r9]
  3aee7c:	e28d9e5a 	add	r9, sp, #1440	; 0x5a0
  3aee80:	e2899008 	add	r9, r9, #8	; 0x8
  3aee84:	ea00001b 	b	3aeef8 <_ZN9GS3DStuff4drawEv+0x1770>
  3aee88:	edd37a02 	flds	s15, [r3, #8]
  3aee8c:	edcd7add 	fsts	s15, [sp, #884]
  3aee90:	ee776a88 	fadds	s13, s15, s16
  3aee94:	edd37a03 	flds	s15, [r3, #12]
  3aee98:	edcd7ade 	fsts	s15, [sp, #888]
  3aee9c:	ed937a04 	flds	s14, [r3, #16]
  3aeea0:	ee777a88 	fadds	s15, s15, s16
  3aeea4:	edcd6add 	fsts	s13, [sp, #884]
  3aeea8:	ee377a28 	fadds	s14, s14, s17
  3aeeac:	edcd7ade 	fsts	s15, [sp, #888]
  3aeeb0:	ed8d7adf 	fsts	s14, [sp, #892]
  3aeeb4:	ed937a05 	flds	s14, [r3, #20]
  3aeeb8:	eef17ac7 	fsqrts	s15, s14
  3aeebc:	ee170a10 	fmrs	r0, s14
  3aeec0:	eef47a67 	fcmps	s15, s15
  3aeec4:	eef1fa10 	fmstat
  3aeec8:	0a000001 	beq	3aeed4 <_ZN9GS3DStuff4drawEv+0x174c>
  3aeecc:	ebff0655 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3aeed0:	ee070a90 	fmsr	s15, r0
  3aeed4:	ee171a90 	fmrs	r1, s15
  3aeed8:	e1a0000a 	mov	r0, sl
  3aeedc:	e3a02f5a 	mov	r2, #360	; 0x168
  3aeee0:	e1a03009 	mov	r3, r9
  3aeee4:	e5cd45a8 	strb	r4, [sp, #1448]
  3aeee8:	e5cd45a9 	strb	r4, [sp, #1449]
  3aeeec:	e5cd45aa 	strb	r4, [sp, #1450]
  3aeef0:	e5cd45ab 	strb	r4, [sp, #1451]
  3aeef4:	eb001010 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3aeef8:	e5962000 	ldr	r2, [r6]
  3aeefc:	e5961004 	ldr	r1, [r6, #4]
  3aef00:	e0823005 	add	r3, r2, r5
  3aef04:	e2855018 	add	r5, r5, #24	; 0x18
  3aef08:	e0622001 	rsb	r2, r2, r1
  3aef0c:	e1a021c2 	asr	r2, r2, #3
  3aef10:	e0020298 	mul	r2, r8, r2
  3aef14:	e1570002 	cmp	r7, r2
  3aef18:	e2877001 	add	r7, r7, #1	; 0x1
  3aef1c:	3affffd9 	bcc	3aee88 <_ZN9GS3DStuff4drawEv+0x1700>
  3aef20:	e59d002c 	ldr	r0, [sp, #44]
  3aef24:	e59dc0bc 	ldr	ip, [sp, #188]
  3aef28:	e790300c 	ldr	r3, [r0, ip]
  3aef2c:	e5d33000 	ldrb	r3, [r3]
  3aef30:	e3530000 	cmp	r3, #0	; 0x0
  3aef34:	1a000009 	bne	3aef60 <_ZN9GS3DStuff4drawEv+0x17d8>
  3aef38:	e59f3058 	ldr	r3, [pc, #88]	; 3aef98 <_ZN9GS3DStuff4drawEv+0x1810>
  3aef3c:	e7903003 	ldr	r3, [r0, r3]
  3aef40:	e5d33000 	ldrb	r3, [r3]
  3aef44:	e3530000 	cmp	r3, #0	; 0x0
  3aef48:	1a000004 	bne	3aef60 <_ZN9GS3DStuff4drawEv+0x17d8>
  3aef4c:	e59f3054 	ldr	r3, [pc, #84]	; 3aefa8 <_ZN9GS3DStuff4drawEv+0x1820>
  3aef50:	e7903003 	ldr	r3, [r0, r3]
  3aef54:	e5d33000 	ldrb	r3, [r3]
  3aef58:	e3530000 	cmp	r3, #0	; 0x0
  3aef5c:	0a000021 	beq	3aefe8 <_ZN9GS3DStuff4drawEv+0x1860>
  3aef60:	e59f2038 	ldr	r2, [pc, #56]	; 3aefa0 <_ZN9GS3DStuff4drawEv+0x1818>
  3aef64:	e3093228 	movw	r3, #37416	; 0x9228
  3aef68:	e59d102c 	ldr	r1, [sp, #44]
  3aef6c:	e3403001 	movt	r3, #1	; 0x1
  3aef70:	e59d50e8 	ldr	r5, [sp, #232]
  3aef74:	e7912002 	ldr	r2, [r1, r2]
  3aef78:	e5922000 	ldr	r2, [r2]
  3aef7c:	e7924003 	ldr	r4, [r2, r3]
  3aef80:	ea000011 	b	3aefcc <_ZN9GS3DStuff4drawEv+0x1844>
  3aef84:	00000000 	.word	0x00000000
  3aef88:	42480000 	.word	0x42480000
  3aef8c:	0000141c 	.word	0x0000141c
  3aef90:	000035d4 	.word	0x000035d4
  3aef94:	00004680 	.word	0x00004680
  3aef98:	00004768 	.word	0x00004768
  3aef9c:	00002090 	.word	0x00002090
  3aefa0:	0000192c 	.word	0x0000192c
  3aefa4:	0000444c 	.word	0x0000444c
  3aefa8:	00003e18 	.word	0x00003e18
  3aefac:	0000140c 	.word	0x0000140c
  3aefb0:	00004af8 	.word	0x00004af8
  3aefb4:	00000bf0 	.word	0x00000bf0
  3aefb8:	00003748 	.word	0x00003748
  3aefbc:	42c80000 	.word	0x42c80000
  3aefc0:	e1a01005 	mov	r1, r5
  3aefc4:	eb000cb6 	bl	3b22a4 <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE>
  3aefc8:	e5944074 	ldr	r4, [r4, #116]
  3aefcc:	e7c7501f 	bfc	r5, #0, #8
  3aefd0:	e3540000 	cmp	r4, #0	; 0x0
  3aefd4:	e7cf541f 	bfc	r5, #8, #8
  3aefd8:	e1a00004 	mov	r0, r4
  3aefdc:	e7d7581f 	bfc	r5, #16, #8
  3aefe0:	e38554ff 	orr	r5, r5, #-16777216	; 0xff000000
  3aefe4:	1afffff5 	bne	3aefc0 <_ZN9GS3DStuff4drawEv+0x1838>
  3aefe8:	e51f3054 	ldr	r3, [pc, #-84]	; 3aef9c <_ZN9GS3DStuff4drawEv+0x1814>
  3aefec:	e59d202c 	ldr	r2, [sp, #44]
  3aeff0:	e7923003 	ldr	r3, [r2, r3]
  3aeff4:	e5d33000 	ldrb	r3, [r3]
  3aeff8:	e3530000 	cmp	r3, #0	; 0x0
  3aeffc:	1a000490 	bne	3b0244 <_ZN9GS3DStuff4drawEv+0x2abc>
  3af000:	e59d502c 	ldr	r5, [sp, #44]
  3af004:	e59d40b0 	ldr	r4, [sp, #176]
  3af008:	e7953004 	ldr	r3, [r5, r4]
  3af00c:	e5d33000 	ldrb	r3, [r3]
  3af010:	e3530000 	cmp	r3, #0	; 0x0
  3af014:	0a0000de 	beq	3af394 <_ZN9GS3DStuff4drawEv+0x1c0c>
  3af018:	e51f2080 	ldr	r2, [pc, #-128]	; 3aefa0 <_ZN9GS3DStuff4drawEv+0x1818>
  3af01c:	eef68a00 	fconsts	s17, #96
  3af020:	e3093214 	movw	r3, #37396	; 0x9214
  3af024:	e28dae1b 	add	sl, sp, #432	; 0x1b0
  3af028:	e3403001 	movt	r3, #1	; 0x1
  3af02c:	e24aa004 	sub	sl, sl, #4	; 0x4
  3af030:	e7952002 	ldr	r2, [r5, r2]
  3af034:	e28d9c01 	add	r9, sp, #256	; 0x100
  3af038:	e28d6fcb 	add	r6, sp, #812	; 0x32c
  3af03c:	e28d7fce 	add	r7, sp, #824	; 0x338
  3af040:	e58d604c 	str	r6, [sp, #76]
  3af044:	ed1f8a24 	flds	s16, [pc, #-144]
  3af048:	e5922000 	ldr	r2, [r2]
  3af04c:	e58d705c 	str	r7, [sp, #92]
  3af050:	e59db0e4 	ldr	fp, [sp, #228]
  3af054:	e7928003 	ldr	r8, [r2, r3]
  3af058:	e58d9028 	str	r9, [sp, #40]
  3af05c:	e58da060 	str	sl, [sp, #96]
  3af060:	e59d90c8 	ldr	r9, [sp, #200]
  3af064:	e59da0fc 	ldr	sl, [sp, #252]
  3af068:	e3580000 	cmp	r8, #0	; 0x0
  3af06c:	0a0000c8 	beq	3af394 <_ZN9GS3DStuff4drawEv+0x1c0c>
  3af070:	e5985030 	ldr	r5, [r8, #48]
  3af074:	edd57a03 	flds	s15, [r5, #12]
  3af078:	edd55a05 	flds	s11, [r5, #20]
  3af07c:	ed956a00 	flds	s12, [r5]
  3af080:	edd56a01 	flds	s13, [r5, #4]
  3af084:	ed957a04 	flds	s14, [r5, #16]
  3af088:	ee766aa7 	fadds	s13, s13, s15
  3af08c:	edd57a02 	flds	s15, [r5, #8]
  3af090:	e5984034 	ldr	r4, [r8, #52]
  3af094:	e38bb0ff 	orr	fp, fp, #255	; 0xff
  3af098:	e7cfb41f 	bfc	fp, #8, #8
  3af09c:	e59d004c 	ldr	r0, [sp, #76]
  3af0a0:	e7d7b81f 	bfc	fp, #16, #8
  3af0a4:	e59d105c 	ldr	r1, [sp, #92]
  3af0a8:	e38bb4ff 	orr	fp, fp, #-16777216	; 0xff000000
  3af0ac:	e38aa0ff 	orr	sl, sl, #255	; 0xff
  3af0b0:	e1a0200b 	mov	r2, fp
  3af0b4:	e7cfa41f 	bfc	sl, #8, #8
  3af0b8:	e7d7a81f 	bfc	sl, #16, #8
  3af0bc:	e38aa4ff 	orr	sl, sl, #-16777216	; 0xff000000
  3af0c0:	ee357a87 	fadds	s14, s11, s14
  3af0c4:	ee767a27 	fadds	s15, s12, s15
  3af0c8:	ee666aa8 	fmuls	s13, s13, s17
  3af0cc:	ee277a08 	fmuls	s14, s14, s16
  3af0d0:	ee677aa8 	fmuls	s15, s15, s17
  3af0d4:	ee666a88 	fmuls	s13, s13, s16
  3af0d8:	ee277a28 	fmuls	s14, s14, s17
  3af0dc:	edcd6acc 	fsts	s13, [sp, #816]
  3af0e0:	ee677a88 	fmuls	s15, s15, s16
  3af0e4:	ed8d7acd 	fsts	s14, [sp, #820]
  3af0e8:	edcd7acb 	fsts	s15, [sp, #812]
  3af0ec:	edd47a03 	flds	s15, [r4, #12]
  3af0f0:	edd45a05 	flds	s11, [r4, #20]
  3af0f4:	ed946a00 	flds	s12, [r4]
  3af0f8:	edd46a01 	flds	s13, [r4, #4]
  3af0fc:	ed947a04 	flds	s14, [r4, #16]
  3af100:	ee766aa7 	fadds	s13, s13, s15
  3af104:	edd47a02 	flds	s15, [r4, #8]
  3af108:	ee357a87 	fadds	s14, s11, s14
  3af10c:	ee767a27 	fadds	s15, s12, s15
  3af110:	ee666aa8 	fmuls	s13, s13, s17
  3af114:	ee277a08 	fmuls	s14, s14, s16
  3af118:	ee677aa8 	fmuls	s15, s15, s17
  3af11c:	ee666a88 	fmuls	s13, s13, s16
  3af120:	ee277a28 	fmuls	s14, s14, s17
  3af124:	edcd6acf 	fsts	s13, [sp, #828]
  3af128:	ee677a88 	fmuls	s15, s15, s16
  3af12c:	ed8d7ad0 	fsts	s14, [sp, #832]
  3af130:	edcd7ace 	fsts	s15, [sp, #824]
  3af134:	eb0010b2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af138:	e5983030 	ldr	r3, [r8, #48]
  3af13c:	e2881038 	add	r1, r8, #56	; 0x38
  3af140:	e598e034 	ldr	lr, [r8, #52]
  3af144:	e59d0028 	ldr	r0, [sp, #40]
  3af148:	e5936024 	ldr	r6, [r3, #36]
  3af14c:	e5932020 	ldr	r2, [r3, #32]
  3af150:	e59e3020 	ldr	r3, [lr, #32]
  3af154:	e282200c 	add	r2, r2, #12	; 0xc
  3af158:	e283300c 	add	r3, r3, #12	; 0xc
  3af15c:	e58d3000 	str	r3, [sp]
  3af160:	e59e3024 	ldr	r3, [lr, #36]
  3af164:	edd37a02 	flds	s15, [r3, #8]
  3af168:	edcd7a01 	fsts	s15, [sp, #4]
  3af16c:	e5963008 	ldr	r3, [r6, #8]
  3af170:	eb16d842 	bl	965280 <_ZN15b2WorldManifold10InitializeEPK10b2ManifoldRK11b2TransformfS5_f>
  3af174:	e5983074 	ldr	r3, [r8, #116]
  3af178:	e3530000 	cmp	r3, #0	; 0x0
  3af17c:	da000082 	ble	3af38c <_ZN9GS3DStuff4drawEv+0x1c04>
  3af180:	e58db058 	str	fp, [sp, #88]
  3af184:	e1a0b004 	mov	fp, r4
  3af188:	e59d7028 	ldr	r7, [sp, #40]
  3af18c:	e3a03000 	mov	r3, #0	; 0x0
  3af190:	e59d40c4 	ldr	r4, [sp, #196]
  3af194:	e1a06005 	mov	r6, r5
  3af198:	e28dce2f 	add	ip, sp, #752	; 0x2f0
  3af19c:	e28defda 	add	lr, sp, #872	; 0x368
  3af1a0:	e28d0fd7 	add	r0, sp, #860	; 0x35c
  3af1a4:	e28d1e35 	add	r1, sp, #848	; 0x350
  3af1a8:	e28d2fd1 	add	r2, sp, #836	; 0x344
  3af1ac:	e58dc068 	str	ip, [sp, #104]
  3af1b0:	e58de044 	str	lr, [sp, #68]
  3af1b4:	e58d0040 	str	r0, [sp, #64]
  3af1b8:	e58d1038 	str	r1, [sp, #56]
  3af1bc:	e58d2034 	str	r2, [sp, #52]
  3af1c0:	e2833001 	add	r3, r3, #1	; 0x1
  3af1c4:	e59dc028 	ldr	ip, [sp, #40]
  3af1c8:	e58d3030 	str	r3, [sp, #48]
  3af1cc:	e08c5183 	add	r5, ip, r3, lsl #3
  3af1d0:	e59d0060 	ldr	r0, [sp, #96]
  3af1d4:	e5961020 	ldr	r1, [r6, #32]
  3af1d8:	e1a03005 	mov	r3, r5
  3af1dc:	e5962024 	ldr	r2, [r6, #36]
  3af1e0:	eb16ec33 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3af1e4:	e59d0068 	ldr	r0, [sp, #104]
  3af1e8:	e59b1020 	ldr	r1, [fp, #32]
  3af1ec:	e1a03005 	mov	r3, r5
  3af1f0:	e59b2024 	ldr	r2, [fp, #36]
  3af1f4:	ed9d9a6b 	flds	s18, [sp, #428]
  3af1f8:	eddd9a6c 	flds	s19, [sp, #432]
  3af1fc:	eb16ec2c 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3af200:	edddaabd 	flds	s21, [sp, #756]
  3af204:	eeb49aea 	fcmpes	s18, s21
  3af208:	e59d0044 	ldr	r0, [sp, #68]
  3af20c:	ed9daabc 	flds	s20, [sp, #752]
  3af210:	e59d1040 	ldr	r1, [sp, #64]
  3af214:	ee696a88 	fmuls	s13, s19, s16
  3af218:	eef1fa10 	fmstat
  3af21c:	ee296a08 	fmuls	s12, s18, s16
  3af220:	ca000002 	bgt	3af230 <_ZN9GS3DStuff4drawEv+0x1aa8>
  3af224:	eef49aca 	fcmpes	s19, s20
  3af228:	eef1fa10 	fmstat
  3af22c:	5a000004 	bpl	3af244 <_ZN9GS3DStuff4drawEv+0x1abc>
  3af230:	e7c7401f 	bfc	r4, #0, #8
  3af234:	e3844cff 	orr	r4, r4, #65280	; 0xff00
  3af238:	e7d7481f 	bfc	r4, #16, #8
  3af23c:	e38444ff 	orr	r4, r4, #-16777216	; 0xff000000
  3af240:	e1a0a004 	mov	sl, r4
  3af244:	edd77a02 	flds	s15, [r7, #8]
  3af248:	ee277a88 	fmuls	s14, s15, s16
  3af24c:	edd77a03 	flds	s15, [r7, #12]
  3af250:	ed8d6adc 	fsts	s12, [sp, #880]
  3af254:	e1a0200a 	mov	r2, sl
  3af258:	ee677a88 	fmuls	s15, s15, s16
  3af25c:	ed8d7ada 	fsts	s14, [sp, #872]
  3af260:	edcd7adb 	fsts	s15, [sp, #876]
  3af264:	edd77a02 	flds	s15, [r7, #8]
  3af268:	ee277a88 	fmuls	s14, s15, s16
  3af26c:	edd77a03 	flds	s15, [r7, #12]
  3af270:	edcd6ad9 	fsts	s13, [sp, #868]
  3af274:	ee677a88 	fmuls	s15, s15, s16
  3af278:	ed8d7ad7 	fsts	s14, [sp, #860]
  3af27c:	edcd7ad8 	fsts	s15, [sp, #864]
  3af280:	eb00105f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af284:	edd77a03 	flds	s15, [r7, #12]
  3af288:	ee677a88 	fmuls	s15, s15, s16
  3af28c:	ed976a02 	flds	s12, [r7, #8]
  3af290:	e6efe07a 	uxtb	lr, sl
  3af294:	ee05ea10 	fmsr	s10, lr
  3af298:	e7e7045a 	ubfx	r0, sl, #8, #8
  3af29c:	ee050a90 	fmsr	s11, r0
  3af2a0:	e1a01c2a 	lsr	r1, sl, #24
  3af2a4:	ee061a90 	fmsr	s13, r1
  3af2a8:	e7e7285a 	ubfx	r2, sl, #16, #8
  3af2ac:	ee072a10 	fmsr	s14, r2
  3af2b0:	e59d0038 	ldr	r0, [sp, #56]
  3af2b4:	e59d1034 	ldr	r1, [sp, #52]
  3af2b8:	edcd7ad5 	fsts	s15, [sp, #852]
  3af2bc:	ee266a08 	fmuls	s12, s12, s16
  3af2c0:	ee6a7a08 	fmuls	s15, s20, s16
  3af2c4:	ed8d6ad4 	fsts	s12, [sp, #848]
  3af2c8:	eeb85a45 	fuitos	s10, s10
  3af2cc:	edcd7ad6 	fsts	s15, [sp, #856]
  3af2d0:	edd77a03 	flds	s15, [r7, #12]
  3af2d4:	ed976a02 	flds	s12, [r7, #8]
  3af2d8:	e2877008 	add	r7, r7, #8	; 0x8
  3af2dc:	eef85a65 	fuitos	s11, s11
  3af2e0:	eef86a66 	fuitos	s13, s13
  3af2e4:	eeb87a47 	fuitos	s14, s14
  3af2e8:	ee255a28 	fmuls	s10, s10, s17
  3af2ec:	ee655aa8 	fmuls	s11, s11, s17
  3af2f0:	ee677a88 	fmuls	s15, s15, s16
  3af2f4:	ee666aa8 	fmuls	s13, s13, s17
  3af2f8:	edcd7ad2 	fsts	s15, [sp, #840]
  3af2fc:	ee277a28 	fmuls	s14, s14, s17
  3af300:	eebc5ac5 	ftouizs	s10, s10
  3af304:	eefc5ae5 	ftouizs	s11, s11
  3af308:	ee152a10 	fmrs	r2, s10
  3af30c:	e35200ff 	cmp	r2, #255	; 0xff
  3af310:	23a020ff 	movcs	r2, #255	; 0xff
  3af314:	e6ef2072 	uxtb	r2, r2
  3af318:	e7c79012 	bfi	r9, r2, #0, #8
  3af31c:	ee266a08 	fmuls	s12, s12, s16
  3af320:	ee153a90 	fmrs	r3, s11
  3af324:	e35300ff 	cmp	r3, #255	; 0xff
  3af328:	23a030ff 	movcs	r3, #255	; 0xff
  3af32c:	e6ef3073 	uxtb	r3, r3
  3af330:	e7cf9413 	bfi	r9, r3, #8, #8
  3af334:	eefc6ae6 	ftouizs	s13, s13
  3af338:	ed8d6ad1 	fsts	s12, [sp, #836]
  3af33c:	ee6a7a88 	fmuls	s15, s21, s16
  3af340:	ee162a90 	fmrs	r2, s13
  3af344:	e35200ff 	cmp	r2, #255	; 0xff
  3af348:	23a020ff 	movcs	r2, #255	; 0xff
  3af34c:	e6ef2072 	uxtb	r2, r2
  3af350:	eebc7ac7 	ftouizs	s14, s14
  3af354:	edcd7ad3 	fsts	s15, [sp, #844]
  3af358:	ee173a10 	fmrs	r3, s14
  3af35c:	e35300ff 	cmp	r3, #255	; 0xff
  3af360:	23a030ff 	movcs	r3, #255	; 0xff
  3af364:	e7d79813 	bfi	r9, r3, #16, #8
  3af368:	e7df9c12 	bfi	r9, r2, #24, #8
  3af36c:	e1a02009 	mov	r2, r9
  3af370:	eb001023 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af374:	e5982074 	ldr	r2, [r8, #116]
  3af378:	e59d3030 	ldr	r3, [sp, #48]
  3af37c:	e1520003 	cmp	r2, r3
  3af380:	caffff8e 	bgt	3af1c0 <_ZN9GS3DStuff4drawEv+0x1a38>
  3af384:	e59db058 	ldr	fp, [sp, #88]
  3af388:	e58d40c4 	str	r4, [sp, #196]
  3af38c:	e598800c 	ldr	r8, [r8, #12]
  3af390:	eaffff34 	b	3af068 <_ZN9GS3DStuff4drawEv+0x18e0>
  3af394:	e59d502c 	ldr	r5, [sp, #44]
  3af398:	e59d40bc 	ldr	r4, [sp, #188]
  3af39c:	e7953004 	ldr	r3, [r5, r4]
  3af3a0:	e5d33000 	ldrb	r3, [r3]
  3af3a4:	e3530000 	cmp	r3, #0	; 0x0
  3af3a8:	1a000027 	bne	3af44c <_ZN9GS3DStuff4drawEv+0x1cc4>
  3af3ac:	e51f3410 	ldr	r3, [pc, #-1040]	; 3aefa4 <_ZN9GS3DStuff4drawEv+0x181c>
  3af3b0:	e59d602c 	ldr	r6, [sp, #44]
  3af3b4:	e7963003 	ldr	r3, [r6, r3]
  3af3b8:	e5d33000 	ldrb	r3, [r3]
  3af3bc:	e3530000 	cmp	r3, #0	; 0x0
  3af3c0:	1a00008d 	bne	3af5fc <_ZN9GS3DStuff4drawEv+0x1e74>
  3af3c4:	e59d607c 	ldr	r6, [sp, #124]
  3af3c8:	e3560000 	cmp	r6, #0	; 0x0
  3af3cc:	0a000005 	beq	3af3e8 <_ZN9GS3DStuff4drawEv+0x1c60>
  3af3d0:	e1a00006 	mov	r0, r6
  3af3d4:	e5963000 	ldr	r3, [r6]
  3af3d8:	e3a01004 	mov	r1, #4	; 0x4
  3af3dc:	e3a02000 	mov	r2, #0	; 0x0
  3af3e0:	e1a0e00f 	mov	lr, pc
  3af3e4:	e593f084 	ldr	pc, [r3, #132]
  3af3e8:	e28ddf71 	add	sp, sp, #452	; 0x1c4
  3af3ec:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3af3f0:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  3af3f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3af3f8:	e59db02c 	ldr	fp, [sp, #44]
  3af3fc:	e59d904c 	ldr	r9, [sp, #76]
  3af400:	e79b3009 	ldr	r3, [fp, r9]
  3af404:	e593000c 	ldr	r0, [r3, #12]
  3af408:	eafffaf9 	b	3adff4 <_ZN9GS3DStuff4drawEv+0x86c>
  3af40c:	e51f2468 	ldr	r2, [pc, #-1128]	; 3aefac <_ZN9GS3DStuff4drawEv+0x1824>
  3af410:	e51f4468 	ldr	r4, [pc, #-1128]	; 3aefb0 <_ZN9GS3DStuff4drawEv+0x1828>
  3af414:	e51fa468 	ldr	sl, [pc, #-1128]	; 3aefb4 <_ZN9GS3DStuff4drawEv+0x182c>
  3af418:	e58d20b0 	str	r2, [sp, #176]
  3af41c:	eafff8f0 	b	3ad7e4 <_ZN9GS3DStuff4drawEv+0x5c>
  3af420:	e51f3480 	ldr	r3, [pc, #-1152]	; 3aefa8 <_ZN9GS3DStuff4drawEv+0x1820>
  3af424:	e59d602c 	ldr	r6, [sp, #44]
  3af428:	e7963003 	ldr	r3, [r6, r3]
  3af42c:	e5d33000 	ldrb	r3, [r3]
  3af430:	e3530000 	cmp	r3, #0	; 0x0
  3af434:	0a0003b8 	beq	3b031c <_ZN9GS3DStuff4drawEv+0x2b94>
  3af438:	e51f7494 	ldr	r7, [pc, #-1172]	; 3aefac <_ZN9GS3DStuff4drawEv+0x1824>
  3af43c:	e51f4494 	ldr	r4, [pc, #-1172]	; 3aefb0 <_ZN9GS3DStuff4drawEv+0x1828>
  3af440:	e51fa494 	ldr	sl, [pc, #-1172]	; 3aefb4 <_ZN9GS3DStuff4drawEv+0x182c>
  3af444:	e58d70b0 	str	r7, [sp, #176]
  3af448:	eafff8e5 	b	3ad7e4 <_ZN9GS3DStuff4drawEv+0x5c>
  3af44c:	e51f349c 	ldr	r3, [pc, #-1180]	; 3aefb8 <_ZN9GS3DStuff4drawEv+0x1830>
  3af450:	e28d0fce 	add	r0, sp, #824	; 0x338
  3af454:	e28d4e32 	add	r4, sp, #800	; 0x320
  3af458:	ed9f8a64 	flds	s16, [pc, #400]
  3af45c:	e7955003 	ldr	r5, [r5, r3]
  3af460:	e5953000 	ldr	r3, [r5]
  3af464:	e1a01003 	mov	r1, r3
  3af468:	e5933000 	ldr	r3, [r3]
  3af46c:	e1a0e00f 	mov	lr, pc
  3af470:	e593f078 	ldr	pc, [r3, #120]
  3af474:	e5953000 	ldr	r3, [r5]
  3af478:	e28d0fcb 	add	r0, sp, #812	; 0x32c
  3af47c:	e1a01003 	mov	r1, r3
  3af480:	e5933000 	ldr	r3, [r3]
  3af484:	e1a0e00f 	mov	lr, pc
  3af488:	e593f074 	ldr	pc, [r3, #116]
  3af48c:	e5953000 	ldr	r3, [r5]
  3af490:	e1a00004 	mov	r0, r4
  3af494:	e1a01003 	mov	r1, r3
  3af498:	e5933000 	ldr	r3, [r3]
  3af49c:	e1a0e00f 	mov	lr, pc
  3af4a0:	e593f06c 	ldr	pc, [r3, #108]
  3af4a4:	eddd7ac9 	flds	s15, [sp, #804]
  3af4a8:	ed9d7ac8 	flds	s14, [sp, #800]
  3af4ac:	ee775a88 	fadds	s11, s15, s16
  3af4b0:	ed8d7abf 	fsts	s14, [sp, #764]
  3af4b4:	edcd7a41 	fsts	s15, [sp, #260]
  3af4b8:	edcd7a6c 	fsts	s15, [sp, #432]
  3af4bc:	ed8d7abc 	fsts	s14, [sp, #752]
  3af4c0:	e3a02000 	mov	r2, #0	; 0x0
  3af4c4:	e28d1e1b 	add	r1, sp, #432	; 0x1b0
  3af4c8:	e7c7201f 	bfc	r2, #0, #8
  3af4cc:	e28d0c01 	add	r0, sp, #256	; 0x100
  3af4d0:	e7cf241f 	bfc	r2, #8, #8
  3af4d4:	e2411004 	sub	r1, r1, #4	; 0x4
  3af4d8:	e7d7281f 	bfc	r2, #16, #8
  3af4dc:	eddd6aca 	flds	s13, [sp, #808]
  3af4e0:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3af4e4:	edcd6ac1 	fsts	s13, [sp, #772]
  3af4e8:	edcd6a42 	fsts	s13, [sp, #264]
  3af4ec:	edcd6a6d 	fsts	s13, [sp, #436]
  3af4f0:	edcd6abe 	fsts	s13, [sp, #760]
  3af4f4:	ee376a48 	fsubs	s12, s14, s16
  3af4f8:	edcd5ac0 	fsts	s11, [sp, #768]
  3af4fc:	ee377a08 	fadds	s14, s14, s16
  3af500:	ed8d6a40 	fsts	s12, [sp, #256]
  3af504:	ee777ac8 	fsubs	s15, s15, s16
  3af508:	ed8d7a6b 	fsts	s14, [sp, #428]
  3af50c:	edcd7abd 	fsts	s15, [sp, #756]
  3af510:	eb000fbb 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af514:	e3a02000 	mov	r2, #0	; 0x0
  3af518:	e28d0e2f 	add	r0, sp, #752	; 0x2f0
  3af51c:	e7c7201f 	bfc	r2, #0, #8
  3af520:	e28d1fbf 	add	r1, sp, #764	; 0x2fc
  3af524:	e7cf241f 	bfc	r2, #8, #8
  3af528:	e7d7281f 	bfc	r2, #16, #8
  3af52c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3af530:	eb000fb3 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af534:	ed9d6ace 	flds	s12, [sp, #824]
  3af538:	ed9d7ac8 	flds	s14, [sp, #800]
  3af53c:	ee067a08 	fmacs	s14, s12, s16
  3af540:	eddd6aca 	flds	s13, [sp, #808]
  3af544:	eddf7a25 	flds	s15, [pc, #148]
  3af548:	ed9d6acf 	flds	s12, [sp, #828]
  3af54c:	e3a020ff 	mov	r2, #255	; 0xff
  3af550:	e7cf241f 	bfc	r2, #8, #8
  3af554:	e1a00004 	mov	r0, r4
  3af558:	e7d7281f 	bfc	r2, #16, #8
  3af55c:	e28d1fc5 	add	r1, sp, #788	; 0x314
  3af560:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3af564:	ee766aa7 	fadds	s13, s13, s15
  3af568:	ed8d7ac5 	fsts	s14, [sp, #788]
  3af56c:	eddd7ac9 	flds	s15, [sp, #804]
  3af570:	ed9d7ad0 	flds	s14, [sp, #832]
  3af574:	ee467a08 	fmacs	s15, s12, s16
  3af578:	edcd6aca 	fsts	s13, [sp, #808]
  3af57c:	ee476a08 	fmacs	s13, s14, s16
  3af580:	edcd7ac6 	fsts	s15, [sp, #792]
  3af584:	edcd6ac7 	fsts	s13, [sp, #796]
  3af588:	eb000f9d 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af58c:	ed9d6acb 	flds	s12, [sp, #812]
  3af590:	eddd6ac8 	flds	s13, [sp, #800]
  3af594:	ee466a08 	fmacs	s13, s12, s16
  3af598:	eddd7ac9 	flds	s15, [sp, #804]
  3af59c:	ed9d7aca 	flds	s14, [sp, #808]
  3af5a0:	ed9d6acd 	flds	s12, [sp, #820]
  3af5a4:	e3a02000 	mov	r2, #0	; 0x0
  3af5a8:	e1a00004 	mov	r0, r4
  3af5ac:	e7c7201f 	bfc	r2, #0, #8
  3af5b0:	e28d1fc2 	add	r1, sp, #776	; 0x308
  3af5b4:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  3af5b8:	e7d7281f 	bfc	r2, #16, #8
  3af5bc:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3af5c0:	ee067a08 	fmacs	s14, s12, s16
  3af5c4:	edcd6ac2 	fsts	s13, [sp, #776]
  3af5c8:	eddd6acc 	flds	s13, [sp, #816]
  3af5cc:	ee467a88 	fmacs	s15, s13, s16
  3af5d0:	ed8d7ac4 	fsts	s14, [sp, #784]
  3af5d4:	edcd7ac3 	fsts	s15, [sp, #780]
  3af5d8:	eb000f89 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af5dc:	eaffff72 	b	3af3ac <_ZN9GS3DStuff4drawEv+0x1c24>
  3af5e0:	43480000 	.word	0x43480000
  3af5e4:	00002574 	.word	0x00002574
  3af5e8:	00003748 	.word	0x00003748
  3af5ec:	00004680 	.word	0x00004680
  3af5f0:	42c80000 	.word	0x42c80000
  3af5f4:	00000000 	.word	0x00000000
  3af5f8:	42480000 	.word	0x42480000
  3af5fc:	e51f3020 	ldr	r3, [pc, #-32]	; 3af5e4 <_ZN9GS3DStuff4drawEv+0x1e5c>
  3af600:	e3a01000 	mov	r1, #0	; 0x0
  3af604:	e51fa024 	ldr	sl, [pc, #-36]	; 3af5e8 <_ZN9GS3DStuff4drawEv+0x1e60>
  3af608:	e28d9e1b 	add	r9, sp, #432	; 0x1b0
  3af60c:	e51f7028 	ldr	r7, [pc, #-40]	; 3af5ec <_ZN9GS3DStuff4drawEv+0x1e64>
  3af610:	e2499004 	sub	r9, r9, #4	; 0x4
  3af614:	e7963003 	ldr	r3, [r6, r3]
  3af618:	e1a08009 	mov	r8, r9
  3af61c:	ed1f9a0d 	flds	s18, [pc, #-52]
  3af620:	ed1f8a0d 	flds	s16, [pc, #-52]
  3af624:	ed5f8a0d 	flds	s17, [pc, #-52]
  3af628:	e5930000 	ldr	r0, [r3]
  3af62c:	eb08b9ab 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3af630:	e58d7048 	str	r7, [sp, #72]
  3af634:	e58d9050 	str	r9, [sp, #80]
  3af638:	e58da030 	str	sl, [sp, #48]
  3af63c:	e58d8044 	str	r8, [sp, #68]
  3af640:	e59db0cc 	ldr	fp, [sp, #204]
  3af644:	e59d60dc 	ldr	r6, [sp, #220]
  3af648:	e59d70e0 	ldr	r7, [sp, #224]
  3af64c:	e59d90d0 	ldr	r9, [sp, #208]
  3af650:	e59da0d4 	ldr	sl, [sp, #212]
  3af654:	e59d80d8 	ldr	r8, [sp, #216]
  3af658:	e1a04000 	mov	r4, r0
  3af65c:	e3540000 	cmp	r4, #0	; 0x0
  3af660:	0affff57 	beq	3af3c4 <_ZN9GS3DStuff4drawEv+0x1c3c>
  3af664:	e594302c 	ldr	r3, [r4, #44]
  3af668:	e3530000 	cmp	r3, #0	; 0x0
  3af66c:	0a000110 	beq	3afab4 <_ZN9GS3DStuff4drawEv+0x232c>
  3af670:	e5931034 	ldr	r1, [r3, #52]
  3af674:	e5932030 	ldr	r2, [r3, #48]
  3af678:	e0622001 	rsb	r2, r2, r1
  3af67c:	e1b02122 	lsrs	r2, r2, #2
  3af680:	1a00016d 	bne	3afc3c <_ZN9GS3DStuff4drawEv+0x24b4>
  3af684:	e594304c 	ldr	r3, [r4, #76]
  3af688:	e1c301d8 	ldrd	r0, [r3, #24]
  3af68c:	e1a02000 	mov	r2, r0
  3af690:	e1a03001 	mov	r3, r1
  3af694:	e3a00002 	mov	r0, #2	; 0x2
  3af698:	e3a01000 	mov	r1, #0	; 0x0
  3af69c:	e0022000 	and	r2, r2, r0
  3af6a0:	e0033001 	and	r3, r3, r1
  3af6a4:	e1921003 	orrs	r1, r2, r3
  3af6a8:	0a000101 	beq	3afab4 <_ZN9GS3DStuff4drawEv+0x232c>
  3af6ac:	e2842e85 	add	r2, r4, #2128	; 0x850
  3af6b0:	e2843e86 	add	r3, r4, #2144	; 0x860
  3af6b4:	e282200c 	add	r2, r2, #12	; 0xc
  3af6b8:	ed927a00 	flds	s14, [r2]
  3af6bc:	eeb03a47 	fcpys	s6, s14
  3af6c0:	edd37a00 	flds	s15, [r3]
  3af6c4:	e2840e86 	add	r0, r4, #2144	; 0x860
  3af6c8:	e594302c 	ldr	r3, [r4, #44]
  3af6cc:	edd34a1b 	flds	s9, [r3, #108]
  3af6d0:	ed935a1a 	flds	s10, [r3, #104]
  3af6d4:	e2800004 	add	r0, r0, #4	; 0x4
  3af6d8:	edd06a00 	flds	s13, [r0]
  3af6dc:	ee547a89 	fmscs	s15, s9, s18
  3af6e0:	ed8d7aa7 	fsts	s14, [sp, #668]
  3af6e4:	e2843e86 	add	r3, r4, #2144	; 0x860
  3af6e8:	e2841e86 	add	r1, r4, #2144	; 0x860
  3af6ec:	e2833004 	add	r3, r3, #4	; 0x4
  3af6f0:	ed916a00 	flds	s12, [r1]
  3af6f4:	ed8d6aa8 	fsts	s12, [sp, #672]
  3af6f8:	edd35a00 	flds	s11, [r3]
  3af6fc:	e59d508c 	ldr	r5, [sp, #140]
  3af700:	e284ee85 	add	lr, r4, #2128	; 0x850
  3af704:	e59dc088 	ldr	ip, [sp, #136]
  3af708:	e28ee00c 	add	lr, lr, #12	; 0xc
  3af70c:	e7c7501f 	bfc	r5, #0, #8
  3af710:	e2843e86 	add	r3, r4, #2144	; 0x860
  3af714:	e7c7c01f 	bfc	ip, #0, #8
  3af718:	e7cf541f 	bfc	r5, #8, #8
  3af71c:	e7cfc41f 	bfc	ip, #8, #8
  3af720:	e7c7a01f 	bfc	sl, #0, #8
  3af724:	e1e05805 	mvn	r5, r5, lsl #16
  3af728:	e38aacff 	orr	sl, sl, #65280	; 0xff00
  3af72c:	e1e0c80c 	mvn	ip, ip, lsl #16
  3af730:	e7d7a81f 	bfc	sl, #16, #8
  3af734:	e1e05825 	mvn	r5, r5, lsr #16
  3af738:	e58d508c 	str	r5, [sp, #140]
  3af73c:	e2845e86 	add	r5, r4, #2144	; 0x860
  3af740:	e1e0c82c 	mvn	ip, ip, lsr #16
  3af744:	e2855004 	add	r5, r5, #4	; 0x4
  3af748:	e58dc088 	str	ip, [sp, #136]
  3af74c:	e38aa4ff 	orr	sl, sl, #-16777216	; 0xff000000
  3af750:	e28d0fa7 	add	r0, sp, #668	; 0x29c
  3af754:	e28d1e29 	add	r1, sp, #656	; 0x290
  3af758:	e1a0200a 	mov	r2, sl
  3af75c:	e7c7901f 	bfc	r9, #0, #8
  3af760:	e7c7b01f 	bfc	fp, #0, #8
  3af764:	e3899cff 	orr	r9, r9, #65280	; 0xff00
  3af768:	e7cfb41f 	bfc	fp, #8, #8
  3af76c:	e7d7981f 	bfc	r9, #16, #8
  3af770:	e38994ff 	orr	r9, r9, #-16777216	; 0xff000000
  3af774:	e1e0b80b 	mvn	fp, fp, lsl #16
  3af778:	ee153a09 	fmscs	s6, s10, s18
  3af77c:	e1e0b82b 	mvn	fp, fp, lsr #16
  3af780:	ee377a08 	fadds	s14, s14, s16
  3af784:	ee366a08 	fadds	s12, s12, s16
  3af788:	ed8d7aa7 	fsts	s14, [sp, #668]
  3af78c:	ee766ae6 	fsubs	s13, s13, s13
  3af790:	ed8d6aa8 	fsts	s12, [sp, #672]
  3af794:	ee357aa8 	fadds	s14, s11, s17
  3af798:	ed8d7aa9 	fsts	s14, [sp, #676]
  3af79c:	edd55a00 	flds	s11, [r5]
  3af7a0:	ed9e6a00 	flds	s12, [lr]
  3af7a4:	ed937a00 	flds	s14, [r3]
  3af7a8:	ee336a06 	fadds	s12, s6, s12
  3af7ac:	ee377a87 	fadds	s14, s15, s14
  3af7b0:	ee767aa5 	fadds	s15, s13, s11
  3af7b4:	ee377a08 	fadds	s14, s14, s16
  3af7b8:	ee766a08 	fadds	s13, s12, s16
  3af7bc:	ed8d7aa5 	fsts	s14, [sp, #660]
  3af7c0:	ee777aa8 	fadds	s15, s15, s17
  3af7c4:	edcd6aa4 	fsts	s13, [sp, #656]
  3af7c8:	edcd7aa6 	fsts	s15, [sp, #664]
  3af7cc:	eb000f0c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af7d0:	e594302c 	ldr	r3, [r4, #44]
  3af7d4:	edd37a1a 	flds	s15, [r3, #104]
  3af7d8:	ee277a89 	fmuls	s14, s15, s18
  3af7dc:	edd37a1b 	flds	s15, [r3, #108]
  3af7e0:	e3002000 	movw	r2, #0	; 0x0
  3af7e4:	e1a03009 	mov	r3, r9
  3af7e8:	e3442120 	movt	r2, #16672	; 0x4120
  3af7ec:	e28d0fa1 	add	r0, sp, #644	; 0x284
  3af7f0:	e3a01000 	mov	r1, #0	; 0x0
  3af7f4:	edd56a00 	flds	s13, [r5]
  3af7f8:	edcd6aa3 	fsts	s13, [sp, #652]
  3af7fc:	e2845c0b 	add	r5, r4, #2816	; 0xb00
  3af800:	e2855004 	add	r5, r5, #4	; 0x4
  3af804:	ee677a89 	fmuls	s15, s15, s18
  3af808:	ed8d7aa1 	fsts	s14, [sp, #644]
  3af80c:	edcd7aa2 	fsts	s15, [sp, #648]
  3af810:	eb000ee0 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3af814:	e28d0f9e 	add	r0, sp, #632	; 0x278
  3af818:	e1a01004 	mov	r1, r4
  3af81c:	e5943000 	ldr	r3, [r4]
  3af820:	e1a0e00f 	mov	lr, pc
  3af824:	e593f06c 	ldr	pc, [r3, #108]
  3af828:	eddd7a9e 	flds	s15, [sp, #632]
  3af82c:	ee777a88 	fadds	s15, s15, s16
  3af830:	ed9d7a9f 	flds	s14, [sp, #636]
  3af834:	e284eeaf 	add	lr, r4, #2800	; 0xaf0
  3af838:	e2843c0b 	add	r3, r4, #2816	; 0xb00
  3af83c:	e28ee00c 	add	lr, lr, #12	; 0xc
  3af840:	e1a0200b 	mov	r2, fp
  3af844:	e28d0f9b 	add	r0, sp, #620	; 0x26c
  3af848:	e28d1e26 	add	r1, sp, #608	; 0x260
  3af84c:	edcd7a9b 	fsts	s15, [sp, #620]
  3af850:	ee377a08 	fadds	s14, s14, s16
  3af854:	eddd7aa0 	flds	s15, [sp, #640]
  3af858:	ee777aa8 	fadds	s15, s15, s17
  3af85c:	ed8d7a9c 	fsts	s14, [sp, #624]
  3af860:	edcd7a9d 	fsts	s15, [sp, #628]
  3af864:	edde6a00 	flds	s13, [lr]
  3af868:	ed937a00 	flds	s14, [r3]
  3af86c:	edd57a00 	flds	s15, [r5]
  3af870:	ee766a88 	fadds	s13, s13, s16
  3af874:	e2845e85 	add	r5, r4, #2128	; 0x850
  3af878:	e285500c 	add	r5, r5, #12	; 0xc
  3af87c:	ee377a08 	fadds	s14, s14, s16
  3af880:	edcd6a98 	fsts	s13, [sp, #608]
  3af884:	ee777aa8 	fadds	s15, s15, s17
  3af888:	ed8d7a99 	fsts	s14, [sp, #612]
  3af88c:	edcd7a9a 	fsts	s15, [sp, #616]
  3af890:	eb000edb 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af894:	e28d0f95 	add	r0, sp, #596	; 0x254
  3af898:	e1a01004 	mov	r1, r4
  3af89c:	e5943000 	ldr	r3, [r4]
  3af8a0:	e1a0e00f 	mov	lr, pc
  3af8a4:	e593f06c 	ldr	pc, [r3, #108]
  3af8a8:	eddd7a95 	flds	s15, [sp, #596]
  3af8ac:	ee777a88 	fadds	s15, s15, s16
  3af8b0:	ed9d7a96 	flds	s14, [sp, #600]
  3af8b4:	e284ce85 	add	ip, r4, #2128	; 0x850
  3af8b8:	e2843e86 	add	r3, r4, #2144	; 0x860
  3af8bc:	e28cc00c 	add	ip, ip, #12	; 0xc
  3af8c0:	e284ee86 	add	lr, r4, #2144	; 0x860
  3af8c4:	e2833004 	add	r3, r3, #4	; 0x4
  3af8c8:	e28d0f92 	add	r0, sp, #584	; 0x248
  3af8cc:	e28d1f8f 	add	r1, sp, #572	; 0x23c
  3af8d0:	e59d208c 	ldr	r2, [sp, #140]
  3af8d4:	edcd7a92 	fsts	s15, [sp, #584]
  3af8d8:	ee377a08 	fadds	s14, s14, s16
  3af8dc:	eddd7a97 	flds	s15, [sp, #604]
  3af8e0:	ee777aa8 	fadds	s15, s15, s17
  3af8e4:	ed8d7a93 	fsts	s14, [sp, #588]
  3af8e8:	edcd7a94 	fsts	s15, [sp, #592]
  3af8ec:	eddc7a00 	flds	s15, [ip]
  3af8f0:	edcd7a8f 	fsts	s15, [sp, #572]
  3af8f4:	ee776a88 	fadds	s13, s15, s16
  3af8f8:	edde7a00 	flds	s15, [lr]
  3af8fc:	edcd7a90 	fsts	s15, [sp, #576]
  3af900:	ed937a00 	flds	s14, [r3]
  3af904:	ee777a88 	fadds	s15, s15, s16
  3af908:	edcd6a8f 	fsts	s13, [sp, #572]
  3af90c:	ee377a28 	fadds	s14, s14, s17
  3af910:	edcd7a90 	fsts	s15, [sp, #576]
  3af914:	ed8d7a91 	fsts	s14, [sp, #580]
  3af918:	eb000eb9 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3af91c:	e3002000 	movw	r2, #0	; 0x0
  3af920:	e59d3088 	ldr	r3, [sp, #136]
  3af924:	e28d0e23 	add	r0, sp, #560	; 0x230
  3af928:	e3a01000 	mov	r1, #0	; 0x0
  3af92c:	e3442120 	movt	r2, #16672	; 0x4120
  3af930:	e284ee86 	add	lr, r4, #2144	; 0x860
  3af934:	edd57a00 	flds	s15, [r5]
  3af938:	e284ce86 	add	ip, r4, #2144	; 0x860
  3af93c:	edcd7a8c 	fsts	s15, [sp, #560]
  3af940:	e28ee004 	add	lr, lr, #4	; 0x4
  3af944:	eddc7a00 	flds	s15, [ip]
  3af948:	edcd7a8d 	fsts	s15, [sp, #564]
  3af94c:	edde7a00 	flds	s15, [lr]
  3af950:	edcd7a8e 	fsts	s15, [sp, #568]
  3af954:	eb000e8f 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3af958:	ed8d8a40 	fsts	s16, [sp, #256]
  3af95c:	ed8d8a41 	fsts	s16, [sp, #260]
  3af960:	ed8d8a42 	fsts	s16, [sp, #264]
  3af964:	ed8d8a6b 	fsts	s16, [sp, #428]
  3af968:	ed8d8a6c 	fsts	s16, [sp, #432]
  3af96c:	ed8d8a6d 	fsts	s16, [sp, #436]
  3af970:	e594502c 	ldr	r5, [r4, #44]
  3af974:	e5953058 	ldr	r3, [r5, #88]
  3af978:	e3530000 	cmp	r3, #0	; 0x0
  3af97c:	da000077 	ble	3afb60 <_ZN9GS3DStuff4drawEv+0x23d8>
  3af980:	e595205c 	ldr	r2, [r5, #92]
  3af984:	e3520000 	cmp	r2, #0	; 0x0
  3af988:	1a000056 	bne	3afae8 <_ZN9GS3DStuff4drawEv+0x2360>
  3af98c:	e5943000 	ldr	r3, [r4]
  3af990:	e28d0f89 	add	r0, sp, #548	; 0x224
  3af994:	e1a01004 	mov	r1, r4
  3af998:	e1a0e00f 	mov	lr, pc
  3af99c:	e593f06c 	ldr	pc, [r3, #108]
  3af9a0:	eddd7a89 	flds	s15, [sp, #548]
  3af9a4:	ee777a88 	fadds	s15, s15, s16
  3af9a8:	ed9d7a8a 	flds	s14, [sp, #552]
  3af9ac:	edcd7a40 	fsts	s15, [sp, #256]
  3af9b0:	ee377a08 	fadds	s14, s14, s16
  3af9b4:	eddd7a8b 	flds	s15, [sp, #556]
  3af9b8:	ee777aa8 	fadds	s15, s15, s17
  3af9bc:	ed8d7a41 	fsts	s14, [sp, #260]
  3af9c0:	edcd7a42 	fsts	s15, [sp, #264]
  3af9c4:	e594502c 	ldr	r5, [r4, #44]
  3af9c8:	e28d3c02 	add	r3, sp, #512	; 0x200
  3af9cc:	e594c000 	ldr	ip, [r4]
  3af9d0:	e1a00003 	mov	r0, r3
  3af9d4:	e1a01004 	mov	r1, r4
  3af9d8:	e595205c 	ldr	r2, [r5, #92]
  3af9dc:	e58d3020 	str	r3, [sp, #32]
  3af9e0:	e58d201c 	str	r2, [sp, #28]
  3af9e4:	e1a0e00f 	mov	lr, pc
  3af9e8:	e59cf06c 	ldr	pc, [ip, #108]
  3af9ec:	e59d002c 	ldr	r0, [sp, #44]
  3af9f0:	e59de030 	ldr	lr, [sp, #48]
  3af9f4:	e1a01005 	mov	r1, r5
  3af9f8:	e59d201c 	ldr	r2, [sp, #28]
  3af9fc:	e59d3020 	ldr	r3, [sp, #32]
  3afa00:	e790c00e 	ldr	ip, [r0, lr]
  3afa04:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  3afa08:	e59cc000 	ldr	ip, [ip]
  3afa0c:	e05cc004 	subs	ip, ip, r4
  3afa10:	13a0c001 	movne	ip, #1	; 0x1
  3afa14:	e58dc000 	str	ip, [sp]
  3afa18:	eb00bb86 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  3afa1c:	eddd7a7d 	flds	s15, [sp, #500]
  3afa20:	ee777a88 	fadds	s15, s15, s16
  3afa24:	ed9d7a7e 	flds	s14, [sp, #504]
  3afa28:	edcd7a6b 	fsts	s15, [sp, #428]
  3afa2c:	ee377a08 	fadds	s14, s14, s16
  3afa30:	eddd7a7f 	flds	s15, [sp, #508]
  3afa34:	ee777aa8 	fadds	s15, s15, s17
  3afa38:	ed8d7a6c 	fsts	s14, [sp, #432]
  3afa3c:	edcd7a6d 	fsts	s15, [sp, #436]
  3afa40:	e594502c 	ldr	r5, [r4, #44]
  3afa44:	eddd6a40 	flds	s13, [sp, #256]
  3afa48:	ed9d7a41 	flds	s14, [sp, #260]
  3afa4c:	ed9d6a42 	flds	s12, [sp, #264]
  3afa50:	ed9d5a6b 	flds	s10, [sp, #428]
  3afa54:	eddd5a6c 	flds	s11, [sp, #432]
  3afa58:	ee355a66 	fsubs	s10, s10, s13
  3afa5c:	eddd4a6d 	flds	s9, [sp, #436]
  3afa60:	edd57a18 	flds	s15, [r5, #96]
  3afa64:	e59d1080 	ldr	r1, [sp, #128]
  3afa68:	e3002000 	movw	r2, #0	; 0x0
  3afa6c:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  3afa70:	e3442120 	movt	r2, #16672	; 0x4120
  3afa74:	e38110ff 	orr	r1, r1, #255	; 0xff
  3afa78:	e3811cff 	orr	r1, r1, #65280	; 0xff00
  3afa7c:	e7d7181f 	bfc	r1, #16, #8
  3afa80:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3afa84:	e58d1080 	str	r1, [sp, #128]
  3afa88:	e59d3080 	ldr	r3, [sp, #128]
  3afa8c:	e3a01000 	mov	r1, #0	; 0x0
  3afa90:	ee755ac7 	fsubs	s11, s11, s14
  3afa94:	ee744ac6 	fsubs	s9, s9, s12
  3afa98:	ee476a85 	fmacs	s13, s15, s10
  3afa9c:	ee076aa4 	fmacs	s12, s15, s9
  3afaa0:	edcd6a71 	fsts	s13, [sp, #452]
  3afaa4:	ee077aa5 	fmacs	s14, s15, s11
  3afaa8:	ed8d6a73 	fsts	s12, [sp, #460]
  3afaac:	ed8d7a72 	fsts	s14, [sp, #456]
  3afab0:	eb000e38 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3afab4:	e59d502c 	ldr	r5, [sp, #44]
  3afab8:	e59d2030 	ldr	r2, [sp, #48]
  3afabc:	e7953002 	ldr	r3, [r5, r2]
  3afac0:	e5933000 	ldr	r3, [r3]
  3afac4:	e1540003 	cmp	r4, r3
  3afac8:	03a03000 	moveq	r3, #0	; 0x0
  3afacc:	01a04003 	moveq	r4, r3
  3afad0:	0afffee1 	beq	3af65c <_ZN9GS3DStuff4drawEv+0x1ed4>
  3afad4:	e5942014 	ldr	r2, [r4, #20]
  3afad8:	e3520000 	cmp	r2, #0	; 0x0
  3afadc:	11a03002 	movne	r3, r2
  3afae0:	e1a04003 	mov	r4, r3
  3afae4:	eafffedc 	b	3af65c <_ZN9GS3DStuff4drawEv+0x1ed4>
  3afae8:	e28d0f86 	add	r0, sp, #536	; 0x218
  3afaec:	e1a01004 	mov	r1, r4
  3afaf0:	e58d0028 	str	r0, [sp, #40]
  3afaf4:	e5943000 	ldr	r3, [r4]
  3afaf8:	e58d201c 	str	r2, [sp, #28]
  3afafc:	e1a0e00f 	mov	lr, pc
  3afb00:	e593f06c 	ldr	pc, [r3, #108]
  3afb04:	e59d302c 	ldr	r3, [sp, #44]
  3afb08:	e59d1030 	ldr	r1, [sp, #48]
  3afb0c:	e28d0f83 	add	r0, sp, #524	; 0x20c
  3afb10:	e59d201c 	ldr	r2, [sp, #28]
  3afb14:	e793c001 	ldr	ip, [r3, r1]
  3afb18:	e2422001 	sub	r2, r2, #1	; 0x1
  3afb1c:	e1a01005 	mov	r1, r5
  3afb20:	e59d3028 	ldr	r3, [sp, #40]
  3afb24:	e59cc000 	ldr	ip, [ip]
  3afb28:	e05cc004 	subs	ip, ip, r4
  3afb2c:	13a0c001 	movne	ip, #1	; 0x1
  3afb30:	e58dc000 	str	ip, [sp]
  3afb34:	eb00bb3f 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  3afb38:	eddd7a83 	flds	s15, [sp, #524]
  3afb3c:	ee777a88 	fadds	s15, s15, s16
  3afb40:	ed9d7a84 	flds	s14, [sp, #528]
  3afb44:	edcd7a40 	fsts	s15, [sp, #256]
  3afb48:	ee377a08 	fadds	s14, s14, s16
  3afb4c:	eddd7a85 	flds	s15, [sp, #532]
  3afb50:	ee777aa8 	fadds	s15, s15, s17
  3afb54:	ed8d7a41 	fsts	s14, [sp, #260]
  3afb58:	edcd7a42 	fsts	s15, [sp, #264]
  3afb5c:	eaffff98 	b	3af9c4 <_ZN9GS3DStuff4drawEv+0x223c>
  3afb60:	e5940914 	ldr	r0, [r4, #2324]
  3afb64:	e3500000 	cmp	r0, #0	; 0x0
  3afb68:	0affffb5 	beq	3afa44 <_ZN9GS3DStuff4drawEv+0x22bc>
  3afb6c:	e59020a8 	ldr	r2, [r0, #168]
  3afb70:	e59030a4 	ldr	r3, [r0, #164]
  3afb74:	e0633002 	rsb	r3, r3, r2
  3afb78:	e353000b 	cmp	r3, #11	; 0xb
  3afb7c:	daffffb0 	ble	3afa44 <_ZN9GS3DStuff4drawEv+0x22bc>
  3afb80:	e595105c 	ldr	r1, [r5, #92]
  3afb84:	e3510000 	cmp	r1, #0	; 0x0
  3afb88:	1a0004d1 	bne	3b0ed4 <_ZN9GS3DStuff4drawEv+0x374c>
  3afb8c:	e28d5f7a 	add	r5, sp, #488	; 0x1e8
  3afb90:	e1a01004 	mov	r1, r4
  3afb94:	e1a00005 	mov	r0, r5
  3afb98:	e5943000 	ldr	r3, [r4]
  3afb9c:	e1a0e00f 	mov	lr, pc
  3afba0:	e593f06c 	ldr	pc, [r3, #108]
  3afba4:	e1a01005 	mov	r1, r5
  3afba8:	e28d0e1d 	add	r0, sp, #464	; 0x1d0
  3afbac:	e28d2f77 	add	r2, sp, #476	; 0x1dc
  3afbb0:	ed8d8a77 	fsts	s16, [sp, #476]
  3afbb4:	ed8d8a78 	fsts	s16, [sp, #480]
  3afbb8:	edcd8a79 	fsts	s17, [sp, #484]
  3afbbc:	eb0112f5 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3afbc0:	eddd7a74 	flds	s15, [sp, #464]
  3afbc4:	edcd7a40 	fsts	s15, [sp, #256]
  3afbc8:	eddd7a75 	flds	s15, [sp, #468]
  3afbcc:	edcd7a41 	fsts	s15, [sp, #260]
  3afbd0:	eddd7a76 	flds	s15, [sp, #472]
  3afbd4:	edcd7a42 	fsts	s15, [sp, #264]
  3afbd8:	e594302c 	ldr	r3, [r4, #44]
  3afbdc:	e59d2050 	ldr	r2, [sp, #80]
  3afbe0:	e5940914 	ldr	r0, [r4, #2324]
  3afbe4:	e593105c 	ldr	r1, [r3, #92]
  3afbe8:	eb03fcaf 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  3afbec:	ed9d7a40 	flds	s14, [sp, #256]
  3afbf0:	eddd7a41 	flds	s15, [sp, #260]
  3afbf4:	ee377a08 	fadds	s14, s14, s16
  3afbf8:	ee777a88 	fadds	s15, s15, s16
  3afbfc:	ed8d7a40 	fsts	s14, [sp, #256]
  3afc00:	ed9d7a42 	flds	s14, [sp, #264]
  3afc04:	edcd7a41 	fsts	s15, [sp, #260]
  3afc08:	ee377a28 	fadds	s14, s14, s17
  3afc0c:	eddd7a6b 	flds	s15, [sp, #428]
  3afc10:	ee777a88 	fadds	s15, s15, s16
  3afc14:	ed8d7a42 	fsts	s14, [sp, #264]
  3afc18:	ed9d7a6c 	flds	s14, [sp, #432]
  3afc1c:	edcd7a6b 	fsts	s15, [sp, #428]
  3afc20:	ee377a08 	fadds	s14, s14, s16
  3afc24:	eddd7a6d 	flds	s15, [sp, #436]
  3afc28:	ee777aa8 	fadds	s15, s15, s17
  3afc2c:	ed8d7a6c 	fsts	s14, [sp, #432]
  3afc30:	edcd7a6d 	fsts	s15, [sp, #436]
  3afc34:	e594502c 	ldr	r5, [r4, #44]
  3afc38:	eaffff81 	b	3afa44 <_ZN9GS3DStuff4drawEv+0x22bc>
  3afc3c:	e593305c 	ldr	r3, [r3, #92]
  3afc40:	e28d0fbf 	add	r0, sp, #764	; 0x2fc
  3afc44:	e5942000 	ldr	r2, [r4]
  3afc48:	e1a01004 	mov	r1, r4
  3afc4c:	e58d3028 	str	r3, [sp, #40]
  3afc50:	e1a0e00f 	mov	lr, pc
  3afc54:	e592f06c 	ldr	pc, [r2, #108]
  3afc58:	e594302c 	ldr	r3, [r4, #44]
  3afc5c:	e59dc028 	ldr	ip, [sp, #40]
  3afc60:	e5932058 	ldr	r2, [r3, #88]
  3afc64:	e15c0002 	cmp	ip, r2
  3afc68:	aa0000e4 	bge	3b0000 <_ZN9GS3DStuff4drawEv+0x2878>
  3afc6c:	e59d002c 	ldr	r0, [sp, #44]
  3afc70:	e28d1e2f 	add	r1, sp, #752	; 0x2f0
  3afc74:	e59de048 	ldr	lr, [sp, #72]
  3afc78:	e1a0510c 	lsl	r5, ip, #2
  3afc7c:	e58d105c 	str	r1, [sp, #92]
  3afc80:	e28d2c01 	add	r2, sp, #256	; 0x100
  3afc84:	e28dcfb9 	add	ip, sp, #740	; 0x2e4
  3afc88:	e28d1d0b 	add	r1, sp, #704	; 0x2c0
  3afc8c:	e790e00e 	ldr	lr, [r0, lr]
  3afc90:	e28d0fb3 	add	r0, sp, #716	; 0x2cc
  3afc94:	e58da034 	str	sl, [sp, #52]
  3afc98:	e58d204c 	str	r2, [sp, #76]
  3afc9c:	e58de03c 	str	lr, [sp, #60]
  3afca0:	e28defb6 	add	lr, sp, #728	; 0x2d8
  3afca4:	e58dc040 	str	ip, [sp, #64]
  3afca8:	e58de06c 	str	lr, [sp, #108]
  3afcac:	e58d0058 	str	r0, [sp, #88]
  3afcb0:	e58d1068 	str	r1, [sp, #104]
  3afcb4:	e58db064 	str	fp, [sp, #100]
  3afcb8:	e58d9054 	str	r9, [sp, #84]
  3afcbc:	e59da0c0 	ldr	sl, [sp, #192]
  3afcc0:	ea000000 	b	3afcc8 <_ZN9GS3DStuff4drawEv+0x2540>
  3afcc4:	e58d0028 	str	r0, [sp, #40]
  3afcc8:	e5932030 	ldr	r2, [r3, #48]
  3afccc:	e7c7701f 	bfc	r7, #0, #8
  3afcd0:	e59d303c 	ldr	r3, [sp, #60]
  3afcd4:	e7cf741f 	bfc	r7, #8, #8
  3afcd8:	e59d005c 	ldr	r0, [sp, #92]
  3afcdc:	e7c7601f 	bfc	r6, #0, #8
  3afce0:	e59d1044 	ldr	r1, [sp, #68]
  3afce4:	e38778ff 	orr	r7, r7, #16711680	; 0xff0000
  3afce8:	e593300c 	ldr	r3, [r3, #12]
  3afcec:	e7cf641f 	bfc	r6, #8, #8
  3afcf0:	e7c7801f 	bfc	r8, #0, #8
  3afcf4:	e38774ff 	orr	r7, r7, #-16777216	; 0xff000000
  3afcf8:	e38668ff 	orr	r6, r6, #16711680	; 0xff0000
  3afcfc:	e7cf841f 	bfc	r8, #8, #8
  3afd00:	e58d3024 	str	r3, [sp, #36]
  3afd04:	e0823005 	add	r3, r2, r5
  3afd08:	e59db024 	ldr	fp, [sp, #36]
  3afd0c:	e38664ff 	orr	r6, r6, #-16777216	; 0xff000000
  3afd10:	e1d3c0b2 	ldrh	ip, [r3, #2]
  3afd14:	e38888ff 	orr	r8, r8, #16711680	; 0xff0000
  3afd18:	e5d33002 	ldrb	r3, [r3, #2]
  3afd1c:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  3afd20:	e19290b5 	ldrh	r9, [r2, r5]
  3afd24:	e1a02007 	mov	r2, r7
  3afd28:	e1a0c1ac 	lsr	ip, ip, #3
  3afd2c:	e2033007 	and	r3, r3, #7	; 0x7
  3afd30:	e1e0a82a 	mvn	sl, sl, lsr #16
  3afd34:	e08cc18c 	add	ip, ip, ip, lsl #3
  3afd38:	e1a0e283 	lsl	lr, r3, #5
  3afd3c:	e1a090a9 	lsr	r9, r9, #1
  3afd40:	e1e0a80a 	mvn	sl, sl, lsl #16
  3afd44:	e08bc10c 	add	ip, fp, ip, lsl #2
  3afd48:	e04ee103 	sub	lr, lr, r3, lsl #2
  3afd4c:	e59db028 	ldr	fp, [sp, #40]
  3afd50:	e7d7a81f 	bfc	sl, #16, #8
  3afd54:	e59c3008 	ldr	r3, [ip, #8]
  3afd58:	e38aa4ff 	orr	sl, sl, #-16777216	; 0xff000000
  3afd5c:	e59cc014 	ldr	ip, [ip, #20]
  3afd60:	e28bb001 	add	fp, fp, #1	; 0x1
  3afd64:	e58db038 	str	fp, [sp, #56]
  3afd68:	e793300e 	ldr	r3, [r3, lr]
  3afd6c:	e59db024 	ldr	fp, [sp, #36]
  3afd70:	e0833289 	add	r3, r3, r9, lsl #5
  3afd74:	e1d330bc 	ldrh	r3, [r3, #12]
  3afd78:	e0833083 	add	r3, r3, r3, lsl #1
  3afd7c:	e1a03083 	lsl	r3, r3, #1
  3afd80:	e08ce003 	add	lr, ip, r3
  3afd84:	e19cc0f3 	ldrsh	ip, [ip, r3]
  3afd88:	e1de30f2 	ldrsh	r3, [lr, #2]
  3afd8c:	e1dee0f4 	ldrsh	lr, [lr, #4]
  3afd90:	ee07ea90 	fmsr	s15, lr
  3afd94:	e1a0c10c 	lsl	ip, ip, #2
  3afd98:	eef87ae7 	fsitos	s15, s15
  3afd9c:	ee06ca90 	fmsr	s13, ip
  3afda0:	e1a03103 	lsl	r3, r3, #2
  3afda4:	ee073a10 	fmsr	s14, r3
  3afda8:	eef86ae6 	fsitos	s13, s13
  3afdac:	eeb87ac7 	fsitos	s14, s14
  3afdb0:	ee766a88 	fadds	s13, s13, s16
  3afdb4:	ee377a08 	fadds	s14, s14, s16
  3afdb8:	edcd6abc 	fsts	s13, [sp, #752]
  3afdbc:	ee777aa8 	fadds	s15, s15, s17
  3afdc0:	ed8d7abd 	fsts	s14, [sp, #756]
  3afdc4:	edcd7abe 	fsts	s15, [sp, #760]
  3afdc8:	e594302c 	ldr	r3, [r4, #44]
  3afdcc:	e593c030 	ldr	ip, [r3, #48]
  3afdd0:	e08c3005 	add	r3, ip, r5
  3afdd4:	e19cc0b5 	ldrh	ip, [ip, r5]
  3afdd8:	e1d3e0b2 	ldrh	lr, [r3, #2]
  3afddc:	e5d33002 	ldrb	r3, [r3, #2]
  3afde0:	e1a0c0ac 	lsr	ip, ip, #1
  3afde4:	e58dc060 	str	ip, [sp, #96]
  3afde8:	e1a0e1ae 	lsr	lr, lr, #3
  3afdec:	e2033007 	and	r3, r3, #7	; 0x7
  3afdf0:	e08ee18e 	add	lr, lr, lr, lsl #3
  3afdf4:	e1a09283 	lsl	r9, r3, #5
  3afdf8:	e08bc10e 	add	ip, fp, lr, lsl #2
  3afdfc:	e0499103 	sub	r9, r9, r3, lsl #2
  3afe00:	e59de060 	ldr	lr, [sp, #96]
  3afe04:	e59c3008 	ldr	r3, [ip, #8]
  3afe08:	e59cc014 	ldr	ip, [ip, #20]
  3afe0c:	e7933009 	ldr	r3, [r3, r9]
  3afe10:	e083328e 	add	r3, r3, lr, lsl #5
  3afe14:	e1d330be 	ldrh	r3, [r3, #14]
  3afe18:	e0833083 	add	r3, r3, r3, lsl #1
  3afe1c:	e1a03083 	lsl	r3, r3, #1
  3afe20:	e08ce003 	add	lr, ip, r3
  3afe24:	e19cc0f3 	ldrsh	ip, [ip, r3]
  3afe28:	e1de30f2 	ldrsh	r3, [lr, #2]
  3afe2c:	e1dee0f4 	ldrsh	lr, [lr, #4]
  3afe30:	ee07ea90 	fmsr	s15, lr
  3afe34:	e1a0c10c 	lsl	ip, ip, #2
  3afe38:	eef87ae7 	fsitos	s15, s15
  3afe3c:	ee06ca90 	fmsr	s13, ip
  3afe40:	e1a03103 	lsl	r3, r3, #2
  3afe44:	ee073a10 	fmsr	s14, r3
  3afe48:	eef86ae6 	fsitos	s13, s13
  3afe4c:	eeb87ac7 	fsitos	s14, s14
  3afe50:	ee766a88 	fadds	s13, s13, s16
  3afe54:	ee377a08 	fadds	s14, s14, s16
  3afe58:	edcd6a6b 	fsts	s13, [sp, #428]
  3afe5c:	ee777aa8 	fadds	s15, s15, s17
  3afe60:	ed8d7a6c 	fsts	s14, [sp, #432]
  3afe64:	edcd7a6d 	fsts	s15, [sp, #436]
  3afe68:	e594302c 	ldr	r3, [r4, #44]
  3afe6c:	e593c030 	ldr	ip, [r3, #48]
  3afe70:	e08c3005 	add	r3, ip, r5
  3afe74:	e19cc0b5 	ldrh	ip, [ip, r5]
  3afe78:	e2855004 	add	r5, r5, #4	; 0x4
  3afe7c:	e1d3e0b2 	ldrh	lr, [r3, #2]
  3afe80:	e5d33002 	ldrb	r3, [r3, #2]
  3afe84:	e1a0c0ac 	lsr	ip, ip, #1
  3afe88:	e58dc060 	str	ip, [sp, #96]
  3afe8c:	e1a0e1ae 	lsr	lr, lr, #3
  3afe90:	e2033007 	and	r3, r3, #7	; 0x7
  3afe94:	e08ee18e 	add	lr, lr, lr, lsl #3
  3afe98:	e1a09283 	lsl	r9, r3, #5
  3afe9c:	e08bc10e 	add	ip, fp, lr, lsl #2
  3afea0:	e0499103 	sub	r9, r9, r3, lsl #2
  3afea4:	e59c3008 	ldr	r3, [ip, #8]
  3afea8:	e59cc014 	ldr	ip, [ip, #20]
  3afeac:	e7933009 	ldr	r3, [r3, r9]
  3afeb0:	e59d9060 	ldr	r9, [sp, #96]
  3afeb4:	e0833289 	add	r3, r3, r9, lsl #5
  3afeb8:	e1d331b0 	ldrh	r3, [r3, #16]
  3afebc:	e0833083 	add	r3, r3, r3, lsl #1
  3afec0:	e1a03083 	lsl	r3, r3, #1
  3afec4:	e08ce003 	add	lr, ip, r3
  3afec8:	e19cc0f3 	ldrsh	ip, [ip, r3]
  3afecc:	e1de30f2 	ldrsh	r3, [lr, #2]
  3afed0:	e1dee0f4 	ldrsh	lr, [lr, #4]
  3afed4:	ee07ea90 	fmsr	s15, lr
  3afed8:	e1a0c10c 	lsl	ip, ip, #2
  3afedc:	eef87ae7 	fsitos	s15, s15
  3afee0:	ee06ca90 	fmsr	s13, ip
  3afee4:	e1a03103 	lsl	r3, r3, #2
  3afee8:	ee073a10 	fmsr	s14, r3
  3afeec:	eef86ae6 	fsitos	s13, s13
  3afef0:	eeb87ac7 	fsitos	s14, s14
  3afef4:	ee766a88 	fadds	s13, s13, s16
  3afef8:	ee377a08 	fadds	s14, s14, s16
  3afefc:	edcd6a40 	fsts	s13, [sp, #256]
  3aff00:	ee777aa8 	fadds	s15, s15, s17
  3aff04:	ed8d7a41 	fsts	s14, [sp, #260]
  3aff08:	edcd7a42 	fsts	s15, [sp, #264]
  3aff0c:	eb000d3c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3aff10:	e59d0044 	ldr	r0, [sp, #68]
  3aff14:	e1a02006 	mov	r2, r6
  3aff18:	e59d104c 	ldr	r1, [sp, #76]
  3aff1c:	eb000d38 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3aff20:	e1a02008 	mov	r2, r8
  3aff24:	e59d004c 	ldr	r0, [sp, #76]
  3aff28:	e59d105c 	ldr	r1, [sp, #92]
  3aff2c:	eb000d34 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3aff30:	e59d0040 	ldr	r0, [sp, #64]
  3aff34:	e1a01004 	mov	r1, r4
  3aff38:	e5943000 	ldr	r3, [r4]
  3aff3c:	e594902c 	ldr	r9, [r4, #44]
  3aff40:	e1a0e00f 	mov	lr, pc
  3aff44:	e593f06c 	ldr	pc, [r3, #108]
  3aff48:	e59de02c 	ldr	lr, [sp, #44]
  3aff4c:	e59db030 	ldr	fp, [sp, #48]
  3aff50:	e1a01009 	mov	r1, r9
  3aff54:	e59d3040 	ldr	r3, [sp, #64]
  3aff58:	e59d2028 	ldr	r2, [sp, #40]
  3aff5c:	e79ec00b 	ldr	ip, [lr, fp]
  3aff60:	e59d006c 	ldr	r0, [sp, #108]
  3aff64:	e59cc000 	ldr	ip, [ip]
  3aff68:	e05cc004 	subs	ip, ip, r4
  3aff6c:	13a0c001 	movne	ip, #1	; 0x1
  3aff70:	e58dc000 	str	ip, [sp]
  3aff74:	eb00ba2f 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  3aff78:	eddd9ab6 	flds	s19, [sp, #728]
  3aff7c:	eddd7abf 	flds	s15, [sp, #764]
  3aff80:	ee397a88 	fadds	s14, s19, s16
  3aff84:	ed9daab7 	flds	s20, [sp, #732]
  3aff88:	edddaab8 	flds	s21, [sp, #736]
  3aff8c:	e59d0058 	ldr	r0, [sp, #88]
  3aff90:	e1a0200a 	mov	r2, sl
  3aff94:	e59d1068 	ldr	r1, [sp, #104]
  3aff98:	ee777a88 	fadds	s15, s15, s16
  3aff9c:	ed8d7ab0 	fsts	s14, [sp, #704]
  3affa0:	ed9d7ac0 	flds	s14, [sp, #768]
  3affa4:	edcd7ab3 	fsts	s15, [sp, #716]
  3affa8:	ee377a08 	fadds	s14, s14, s16
  3affac:	eddd7ac1 	flds	s15, [sp, #772]
  3affb0:	ee777aa8 	fadds	s15, s15, s17
  3affb4:	ed8d7ab4 	fsts	s14, [sp, #720]
  3affb8:	edcd7ab5 	fsts	s15, [sp, #724]
  3affbc:	ee3a7a08 	fadds	s14, s20, s16
  3affc0:	ee7a7aa8 	fadds	s15, s21, s17
  3affc4:	ed8d7ab1 	fsts	s14, [sp, #708]
  3affc8:	edcd7ab2 	fsts	s15, [sp, #712]
  3affcc:	eb000d0c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3affd0:	edcd9abf 	fsts	s19, [sp, #764]
  3affd4:	ed8daac0 	fsts	s20, [sp, #768]
  3affd8:	edcdaac1 	fsts	s21, [sp, #772]
  3affdc:	e594302c 	ldr	r3, [r4, #44]
  3affe0:	e59d0038 	ldr	r0, [sp, #56]
  3affe4:	e5932058 	ldr	r2, [r3, #88]
  3affe8:	e1500002 	cmp	r0, r2
  3affec:	baffff34 	blt	3afcc4 <_ZN9GS3DStuff4drawEv+0x253c>
  3afff0:	e58da0c0 	str	sl, [sp, #192]
  3afff4:	e59d9054 	ldr	r9, [sp, #84]
  3afff8:	e59da034 	ldr	sl, [sp, #52]
  3afffc:	e59db064 	ldr	fp, [sp, #100]
  3b0000:	eddd7abf 	flds	s15, [sp, #764]
  3b0004:	ee777a88 	fadds	s15, s15, s16
  3b0008:	ed9d7ac0 	flds	s14, [sp, #768]
  3b000c:	e59d1084 	ldr	r1, [sp, #132]
  3b0010:	e28d0fad 	add	r0, sp, #692	; 0x2b4
  3b0014:	e38110ff 	orr	r1, r1, #255	; 0xff
  3b0018:	e3811cff 	orr	r1, r1, #65280	; 0xff00
  3b001c:	e7d7181f 	bfc	r1, #16, #8
  3b0020:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3b0024:	e58d1084 	str	r1, [sp, #132]
  3b0028:	e59d2084 	ldr	r2, [sp, #132]
  3b002c:	e28d1faa 	add	r1, sp, #680	; 0x2a8
  3b0030:	edcd7aad 	fsts	s15, [sp, #692]
  3b0034:	ee377a08 	fadds	s14, s14, s16
  3b0038:	eddd7ac1 	flds	s15, [sp, #772]
  3b003c:	ee777aa8 	fadds	s15, s15, s17
  3b0040:	ed8d7aae 	fsts	s14, [sp, #696]
  3b0044:	edcd7aaf 	fsts	s15, [sp, #700]
  3b0048:	e594302c 	ldr	r3, [r4, #44]
  3b004c:	edd37a12 	flds	s15, [r3, #72]
  3b0050:	edcd7aaa 	fsts	s15, [sp, #680]
  3b0054:	ee776a88 	fadds	s13, s15, s16
  3b0058:	edd37a13 	flds	s15, [r3, #76]
  3b005c:	edcd7aab 	fsts	s15, [sp, #684]
  3b0060:	ed937a14 	flds	s14, [r3, #80]
  3b0064:	ee777a88 	fadds	s15, s15, s16
  3b0068:	edcd6aaa 	fsts	s13, [sp, #680]
  3b006c:	ee377a28 	fadds	s14, s14, s17
  3b0070:	edcd7aab 	fsts	s15, [sp, #684]
  3b0074:	ed8d7aac 	fsts	s14, [sp, #688]
  3b0078:	eb000ce1 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b007c:	eafffd80 	b	3af684 <_ZN9GS3DStuff4drawEv+0x1efc>
  3b0080:	eb054547 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3b0084:	e28d4e2f 	add	r4, sp, #752	; 0x2f0
  3b0088:	e28d7c01 	add	r7, sp, #256	; 0x100
  3b008c:	ed9f8ade 	flds	s16, [pc, #888]
  3b0090:	e3a05000 	mov	r5, #0	; 0x0
  3b0094:	e1a06000 	mov	r6, r0
  3b0098:	e1a00004 	mov	r0, r4
  3b009c:	e2861030 	add	r1, r6, #48	; 0x30
  3b00a0:	ebff8143 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  3b00a4:	e5963030 	ldr	r3, [r6, #48]
  3b00a8:	e1a00003 	mov	r0, r3
  3b00ac:	e5933000 	ldr	r3, [r3]
  3b00b0:	e1a0e00f 	mov	lr, pc
  3b00b4:	e593f050 	ldr	pc, [r3, #80]
  3b00b8:	e1a01000 	mov	r1, r0
  3b00bc:	e1a00007 	mov	r0, r7
  3b00c0:	eb01a826 	bl	41a160 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1948>
  3b00c4:	ed9d6a44 	flds	s12, [sp, #272]
  3b00c8:	eddd6abc 	flds	s13, [sp, #752]
  3b00cc:	ee466a48 	fnmacs	s13, s12, s16
  3b00d0:	ed9d7abd 	flds	s14, [sp, #756]
  3b00d4:	ed9d6a45 	flds	s12, [sp, #276]
  3b00d8:	eddd7abe 	flds	s15, [sp, #760]
  3b00dc:	e3a020ff 	mov	r2, #255	; 0xff
  3b00e0:	e7cf2415 	bfi	r2, r5, #8, #8
  3b00e4:	e28d1e42 	add	r1, sp, #1056	; 0x420
  3b00e8:	e7d72815 	bfi	r2, r5, #16, #8
  3b00ec:	e1a00004 	mov	r0, r4
  3b00f0:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3b00f4:	e2811008 	add	r1, r1, #8	; 0x8
  3b00f8:	e5cd5140 	strb	r5, [sp, #320]
  3b00fc:	ee067a48 	fnmacs	s14, s12, s16
  3b0100:	ee168a90 	fmrs	r8, s13
  3b0104:	eddd6a46 	flds	s13, [sp, #280]
  3b0108:	e58d8428 	str	r8, [sp, #1064]
  3b010c:	ee467ac8 	fnmacs	s15, s13, s16
  3b0110:	ee179a10 	fmrs	r9, s14
  3b0114:	e58d942c 	str	r9, [sp, #1068]
  3b0118:	ee17ba90 	fmrs	fp, s15
  3b011c:	e58db430 	str	fp, [sp, #1072]
  3b0120:	eb000cb7 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0124:	e5963030 	ldr	r3, [r6, #48]
  3b0128:	e1a00003 	mov	r0, r3
  3b012c:	e5933000 	ldr	r3, [r3]
  3b0130:	e1a0e00f 	mov	lr, pc
  3b0134:	e593f050 	ldr	pc, [r3, #80]
  3b0138:	e1a01000 	mov	r1, r0
  3b013c:	e1a00007 	mov	r0, r7
  3b0140:	eb01a806 	bl	41a160 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1948>
  3b0144:	ed9d6a40 	flds	s12, [sp, #256]
  3b0148:	eddd6abc 	flds	s13, [sp, #752]
  3b014c:	ee466a08 	fmacs	s13, s12, s16
  3b0150:	ed9d7abd 	flds	s14, [sp, #756]
  3b0154:	ed9d6a41 	flds	s12, [sp, #260]
  3b0158:	eddd7abe 	flds	s15, [sp, #760]
  3b015c:	e1a02005 	mov	r2, r5
  3b0160:	e7c72015 	bfi	r2, r5, #0, #8
  3b0164:	e28d1e41 	add	r1, sp, #1040	; 0x410
  3b0168:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  3b016c:	e1a00004 	mov	r0, r4
  3b0170:	e7d72815 	bfi	r2, r5, #16, #8
  3b0174:	e281100c 	add	r1, r1, #12	; 0xc
  3b0178:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  3b017c:	e5cd5140 	strb	r5, [sp, #320]
  3b0180:	ee067a08 	fmacs	s14, s12, s16
  3b0184:	ee16ca90 	fmrs	ip, s13
  3b0188:	eddd6a42 	flds	s13, [sp, #264]
  3b018c:	e58dc41c 	str	ip, [sp, #1052]
  3b0190:	ee467a88 	fmacs	s15, s13, s16
  3b0194:	ee17ea10 	fmrs	lr, s14
  3b0198:	e58de420 	str	lr, [sp, #1056]
  3b019c:	ee173a90 	fmrs	r3, s15
  3b01a0:	e58d3424 	str	r3, [sp, #1060]
  3b01a4:	eb000c96 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b01a8:	e5963030 	ldr	r3, [r6, #48]
  3b01ac:	e1a00003 	mov	r0, r3
  3b01b0:	e5933000 	ldr	r3, [r3]
  3b01b4:	e1a0e00f 	mov	lr, pc
  3b01b8:	e593f050 	ldr	pc, [r3, #80]
  3b01bc:	e1a01000 	mov	r1, r0
  3b01c0:	e1a00007 	mov	r0, r7
  3b01c4:	eb01a7e5 	bl	41a160 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1948>
  3b01c8:	ed9d6a48 	flds	s12, [sp, #288]
  3b01cc:	eddd6abc 	flds	s13, [sp, #752]
  3b01d0:	ee466a08 	fmacs	s13, s12, s16
  3b01d4:	eddd7abd 	flds	s15, [sp, #756]
  3b01d8:	e1a00004 	mov	r0, r4
  3b01dc:	ed9d7abe 	flds	s14, [sp, #760]
  3b01e0:	ed9d6a4a 	flds	s12, [sp, #296]
  3b01e4:	e1a02005 	mov	r2, r5
  3b01e8:	e28d1e41 	add	r1, sp, #1040	; 0x410
  3b01ec:	e7c72015 	bfi	r2, r5, #0, #8
  3b01f0:	e5cd5140 	strb	r5, [sp, #320]
  3b01f4:	e7cf2415 	bfi	r2, r5, #8, #8
  3b01f8:	e1e02802 	mvn	r2, r2, lsl #16
  3b01fc:	e1e02822 	mvn	r2, r2, lsr #16
  3b0200:	ee164a90 	fmrs	r4, s13
  3b0204:	ee067a08 	fmacs	s14, s12, s16
  3b0208:	eddd6a49 	flds	s13, [sp, #292]
  3b020c:	e58d4410 	str	r4, [sp, #1040]
  3b0210:	ee467a88 	fmacs	s15, s13, s16
  3b0214:	ee175a10 	fmrs	r5, s14
  3b0218:	e58d5418 	str	r5, [sp, #1048]
  3b021c:	ee176a90 	fmrs	r6, s15
  3b0220:	e58d6414 	str	r6, [sp, #1044]
  3b0224:	eb000c76 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0228:	eafff5ad 	b	3ad8e4 <_ZN9GS3DStuff4drawEv+0x15c>
  3b022c:	e3a01000 	mov	r1, #0	; 0x0
  3b0230:	e1a00006 	mov	r0, r6
  3b0234:	e1a02001 	mov	r2, r1
  3b0238:	eb0e8e7b 	bl	753c2c <_ZN6glitch5video24CMaterialRendererManager22createMaterialRendererENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  3b023c:	e1a02000 	mov	r2, r0
  3b0240:	eafff56e 	b	3ad800 <_ZN9GS3DStuff4drawEv+0x78>
  3b0244:	e59f71c4 	ldr	r7, [pc, #452]	; 3b0410 <_ZN9GS3DStuff4drawEv+0x2c88>
  3b0248:	e3a01000 	mov	r1, #0	; 0x0
  3b024c:	e59fa1c0 	ldr	sl, [pc, #448]	; 3b0414 <_ZN9GS3DStuff4drawEv+0x2c8c>
  3b0250:	e3a08038 	mov	r8, #56	; 0x38
  3b0254:	e1a09007 	mov	r9, r7
  3b0258:	e28d5fce 	add	r5, sp, #824	; 0x338
  3b025c:	e7920007 	ldr	r0, [r2, r7]
  3b0260:	e28d6fcb 	add	r6, sp, #812	; 0x32c
  3b0264:	eb08b69d 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b0268:	e59db02c 	ldr	fp, [sp, #44]
  3b026c:	e59d70f8 	ldr	r7, [sp, #248]
  3b0270:	ed9f8a65 	flds	s16, [pc, #404]
  3b0274:	e1a04000 	mov	r4, r0
  3b0278:	e3540000 	cmp	r4, #0	; 0x0
  3b027c:	e1a00005 	mov	r0, r5
  3b0280:	0afffb5e 	beq	3af000 <_ZN9GS3DStuff4drawEv+0x1878>
  3b0284:	e79b3009 	ldr	r3, [fp, r9]
  3b0288:	e5942050 	ldr	r2, [r4, #80]
  3b028c:	e5933010 	ldr	r3, [r3, #16]
  3b0290:	e0233298 	mla	r3, r8, r2, r3
  3b0294:	e5932028 	ldr	r2, [r3, #40]
  3b0298:	e5933024 	ldr	r3, [r3, #36]
  3b029c:	e1530002 	cmp	r3, r2
  3b02a0:	0a00001b 	beq	3b0314 <_ZN9GS3DStuff4drawEv+0x2b8c>
  3b02a4:	e5933000 	ldr	r3, [r3]
  3b02a8:	e3530000 	cmp	r3, #0	; 0x0
  3b02ac:	ba000018 	blt	3b0314 <_ZN9GS3DStuff4drawEv+0x2b8c>
  3b02b0:	e79b300a 	ldr	r3, [fp, sl]
  3b02b4:	e7c7701f 	bfc	r7, #0, #8
  3b02b8:	e7cf741f 	bfc	r7, #8, #8
  3b02bc:	e7d7781f 	bfc	r7, #16, #8
  3b02c0:	e5933000 	ldr	r3, [r3]
  3b02c4:	e38774ff 	orr	r7, r7, #-16777216	; 0xff000000
  3b02c8:	e1a01003 	mov	r1, r3
  3b02cc:	e5933000 	ldr	r3, [r3]
  3b02d0:	e1a0e00f 	mov	lr, pc
  3b02d4:	e593f06c 	ldr	pc, [r3, #108]
  3b02d8:	e1a01004 	mov	r1, r4
  3b02dc:	e1a00006 	mov	r0, r6
  3b02e0:	e5943000 	ldr	r3, [r4]
  3b02e4:	e1a0e00f 	mov	lr, pc
  3b02e8:	e593f06c 	ldr	pc, [r3, #108]
  3b02ec:	ed9d7ad0 	flds	s14, [sp, #832]
  3b02f0:	eddd7acd 	flds	s15, [sp, #820]
  3b02f4:	ee377a08 	fadds	s14, s14, s16
  3b02f8:	e1a00005 	mov	r0, r5
  3b02fc:	e1a01006 	mov	r1, r6
  3b0300:	e1a02007 	mov	r2, r7
  3b0304:	ee777a88 	fadds	s15, s15, s16
  3b0308:	ed8d7ad0 	fsts	s14, [sp, #832]
  3b030c:	edcd7acd 	fsts	s15, [sp, #820]
  3b0310:	eb000c3b 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0314:	e5944014 	ldr	r4, [r4, #20]
  3b0318:	eaffffd6 	b	3b0278 <_ZN9GS3DStuff4drawEv+0x2af0>
  3b031c:	e59f80f4 	ldr	r8, [pc, #244]	; 3b0418 <_ZN9GS3DStuff4drawEv+0x2c90>
  3b0320:	e59d902c 	ldr	r9, [sp, #44]
  3b0324:	e58d80b0 	str	r8, [sp, #176]
  3b0328:	e7993008 	ldr	r3, [r9, r8]
  3b032c:	e5d33000 	ldrb	r3, [r3]
  3b0330:	e3530000 	cmp	r3, #0	; 0x0
  3b0334:	0a000499 	beq	3b15a0 <_ZN9GS3DStuff4drawEv+0x3e18>
  3b0338:	e59f40dc 	ldr	r4, [pc, #220]	; 3b041c <_ZN9GS3DStuff4drawEv+0x2c94>
  3b033c:	e59fa0dc 	ldr	sl, [pc, #220]	; 3b0420 <_ZN9GS3DStuff4drawEv+0x2c98>
  3b0340:	eafff527 	b	3ad7e4 <_ZN9GS3DStuff4drawEv+0x5c>
  3b0344:	e59f30c4 	ldr	r3, [pc, #196]	; 3b0410 <_ZN9GS3DStuff4drawEv+0x2c88>
  3b0348:	e3a01000 	mov	r1, #0	; 0x0
  3b034c:	e1a06001 	mov	r6, r1
  3b0350:	e28d8e5b 	add	r8, sp, #1456	; 0x5b0
  3b0354:	e28dbe5a 	add	fp, sp, #1440	; 0x5a0
  3b0358:	e3007123 	movw	r7, #291	; 0x123
  3b035c:	e7920003 	ldr	r0, [r2, r3]
  3b0360:	e3e05000 	mvn	r5, #0	; 0x0
  3b0364:	eb08b65d 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b0368:	e2888004 	add	r8, r8, #4	; 0x4
  3b036c:	e28d9e5b 	add	r9, sp, #1456	; 0x5b0
  3b0370:	e28bb00c 	add	fp, fp, #12	; 0xc
  3b0374:	e1a04000 	mov	r4, r0
  3b0378:	e3540000 	cmp	r4, #0	; 0x0
  3b037c:	0afff553 	beq	3ad8d0 <_ZN9GS3DStuff4drawEv+0x148>
  3b0380:	e5943050 	ldr	r3, [r4, #80]
  3b0384:	e1530007 	cmp	r3, r7
  3b0388:	0a000001 	beq	3b0394 <_ZN9GS3DStuff4drawEv+0x2c0c>
  3b038c:	e5944014 	ldr	r4, [r4, #20]
  3b0390:	eafffff8 	b	3b0378 <_ZN9GS3DStuff4drawEv+0x2bf0>
  3b0394:	e5943098 	ldr	r3, [r4, #152]
  3b0398:	e284009c 	add	r0, r4, #156	; 0x9c
  3b039c:	e1a01008 	mov	r1, r8
  3b03a0:	e3530000 	cmp	r3, #0	; 0x0
  3b03a4:	dafffff8 	ble	3b038c <_ZN9GS3DStuff4drawEv+0x2c04>
  3b03a8:	e5cd65b4 	strb	r6, [sp, #1460]
  3b03ac:	e5cd65b5 	strb	r6, [sp, #1461]
  3b03b0:	e5cd55b6 	strb	r5, [sp, #1462]
  3b03b4:	e5cd55b7 	strb	r5, [sp, #1463]
  3b03b8:	ebfff3f3 	bl	3ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>
  3b03bc:	e5943094 	ldr	r3, [r4, #148]
  3b03c0:	e1a01009 	mov	r1, r9
  3b03c4:	e5930020 	ldr	r0, [r3, #32]
  3b03c8:	e5cd65b0 	strb	r6, [sp, #1456]
  3b03cc:	e280009c 	add	r0, r0, #156	; 0x9c
  3b03d0:	e5cd65b1 	strb	r6, [sp, #1457]
  3b03d4:	e5cd55b2 	strb	r5, [sp, #1458]
  3b03d8:	e5cd55b3 	strb	r5, [sp, #1459]
  3b03dc:	ebfff3ea 	bl	3ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>
  3b03e0:	e5943094 	ldr	r3, [r4, #148]
  3b03e4:	e1a0100b 	mov	r1, fp
  3b03e8:	e5930040 	ldr	r0, [r3, #64]
  3b03ec:	e5cd65ac 	strb	r6, [sp, #1452]
  3b03f0:	e280009c 	add	r0, r0, #156	; 0x9c
  3b03f4:	e5cd65ad 	strb	r6, [sp, #1453]
  3b03f8:	e5cd55ae 	strb	r5, [sp, #1454]
  3b03fc:	e5cd55af 	strb	r5, [sp, #1455]
  3b0400:	ebfff3e1 	bl	3ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>
  3b0404:	e5944014 	ldr	r4, [r4, #20]
  3b0408:	eaffffda 	b	3b0378 <_ZN9GS3DStuff4drawEv+0x2bf0>
  3b040c:	42c80000 	.word	0x42c80000
  3b0410:	00003600 	.word	0x00003600
  3b0414:	00003748 	.word	0x00003748
  3b0418:	0000140c 	.word	0x0000140c
  3b041c:	00004af8 	.word	0x00004af8
  3b0420:	00000bf0 	.word	0x00000bf0
  3b0424:	00002574 	.word	0x00002574
  3b0428:	00004680 	.word	0x00004680
  3b042c:	00000000 	.word	0x00000000
  3b0430:	e59d602c 	ldr	r6, [sp, #44]
  3b0434:	e3a01000 	mov	r1, #0	; 0x0
  3b0438:	e51f301c 	ldr	r3, [pc, #-28]	; 3b0424 <_ZN9GS3DStuff4drawEv+0x2c9c>
  3b043c:	eef08a08 	fconsts	s17, #8
  3b0440:	e28dbe1b 	add	fp, sp, #432	; 0x1b0
  3b0444:	e3a05024 	mov	r5, #36	; 0x24
  3b0448:	e24bb004 	sub	fp, fp, #4	; 0x4
  3b044c:	ed1f8a0a 	flds	s16, [pc, #-40]
  3b0450:	e7963003 	ldr	r3, [r6, r3]
  3b0454:	e5930000 	ldr	r0, [r3]
  3b0458:	eb08b620 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b045c:	e58db040 	str	fp, [sp, #64]
  3b0460:	e59d90f0 	ldr	r9, [sp, #240]
  3b0464:	e59da0f4 	ldr	sl, [sp, #244]
  3b0468:	e59db0ec 	ldr	fp, [sp, #236]
  3b046c:	e1a08000 	mov	r8, r0
  3b0470:	e3580000 	cmp	r8, #0	; 0x0
  3b0474:	0afffa6d 	beq	3aee30 <_ZN9GS3DStuff4drawEv+0x16a8>
  3b0478:	e598302c 	ldr	r3, [r8, #44]
  3b047c:	e3530000 	cmp	r3, #0	; 0x0
  3b0480:	0a0001c1 	beq	3b0b8c <_ZN9GS3DStuff4drawEv+0x3404>
  3b0484:	e51f7064 	ldr	r7, [pc, #-100]	; 3b0428 <_ZN9GS3DStuff4drawEv+0x2ca0>
  3b0488:	e3e0c00b 	mvn	ip, #11	; 0xb
  3b048c:	e59d002c 	ldr	r0, [sp, #44]
  3b0490:	e3a0e000 	mov	lr, #0	; 0x0
  3b0494:	e28d1e2f 	add	r1, sp, #752	; 0x2f0
  3b0498:	e3a0201c 	mov	r2, #28	; 0x1c
  3b049c:	e58d7030 	str	r7, [sp, #48]
  3b04a0:	e1a06002 	mov	r6, r2
  3b04a4:	e5934094 	ldr	r4, [r3, #148]
  3b04a8:	e58de028 	str	lr, [sp, #40]
  3b04ac:	e58dc03c 	str	ip, [sp, #60]
  3b04b0:	e7903007 	ldr	r3, [r0, r7]
  3b04b4:	e28d7c01 	add	r7, sp, #256	; 0x100
  3b04b8:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3b04bc:	e58d1034 	str	r1, [sp, #52]
  3b04c0:	e5d40002 	ldrb	r0, [r4, #2]
  3b04c4:	e58d7038 	str	r7, [sp, #56]
  3b04c8:	e1a0e1ac 	lsr	lr, ip, #3
  3b04cc:	e2001007 	and	r1, r0, #7	; 0x7
  3b04d0:	e58d1044 	str	r1, [sp, #68]
  3b04d4:	e59d7044 	ldr	r7, [sp, #68]
  3b04d8:	e593300c 	ldr	r3, [r3, #12]
  3b04dc:	e1d410b0 	ldrh	r1, [r4]
  3b04e0:	e0020792 	mul	r2, r2, r7
  3b04e4:	e02e3e95 	mla	lr, r5, lr, r3
  3b04e8:	e1a070a1 	lsr	r7, r1, #1
  3b04ec:	e58d2044 	str	r2, [sp, #68]
  3b04f0:	e59e2008 	ldr	r2, [lr, #8]
  3b04f4:	e59de044 	ldr	lr, [sp, #68]
  3b04f8:	e792200e 	ldr	r2, [r2, lr]
  3b04fc:	e58d8060 	str	r8, [sp, #96]
  3b0500:	e59d8028 	ldr	r8, [sp, #40]
  3b0504:	e0822287 	add	r2, r2, r7, lsl #5
  3b0508:	e3e0700b 	mvn	r7, #11	; 0xb
  3b050c:	e3580002 	cmp	r8, #2	; 0x2
  3b0510:	ca0001aa 	bgt	3b0bc0 <_ZN9GS3DStuff4drawEv+0x3438>
  3b0514:	e792e108 	ldr	lr, [r2, r8, lsl #2]
  3b0518:	e37e0001 	cmn	lr, #1	; 0x1
  3b051c:	0a0000cf 	beq	3b0860 <_ZN9GS3DStuff4drawEv+0x30d8>
  3b0520:	e1a0e108 	lsl	lr, r8, #2
  3b0524:	e38aa0ff 	orr	sl, sl, #255	; 0xff
  3b0528:	e082100e 	add	r1, r2, lr
  3b052c:	e7cfa41f 	bfc	sl, #8, #8
  3b0530:	e192c0be 	ldrh	ip, [r2, lr]
  3b0534:	e38990ff 	orr	r9, r9, #255	; 0xff
  3b0538:	e1d100b2 	ldrh	r0, [r1, #2]
  3b053c:	e7d7a81f 	bfc	sl, #16, #8
  3b0540:	e5d12002 	ldrb	r2, [r1, #2]
  3b0544:	e7cf941f 	bfc	r9, #8, #8
  3b0548:	e1a0c0ac 	lsr	ip, ip, #1
  3b054c:	e58dc05c 	str	ip, [sp, #92]
  3b0550:	e1a001a0 	lsr	r0, r0, #3
  3b0554:	e2022007 	and	r2, r2, #7	; 0x7
  3b0558:	e59d1040 	ldr	r1, [sp, #64]
  3b055c:	e38bb0ff 	orr	fp, fp, #255	; 0xff
  3b0560:	e02c3095 	mla	ip, r5, r0, r3
  3b0564:	e59d0038 	ldr	r0, [sp, #56]
  3b0568:	e0020296 	mul	r2, r6, r2
  3b056c:	e38aa4ff 	orr	sl, sl, #-16777216	; 0xff000000
  3b0570:	e7d7981f 	bfc	r9, #16, #8
  3b0574:	e7cfb41f 	bfc	fp, #8, #8
  3b0578:	e38994ff 	orr	r9, r9, #-16777216	; 0xff000000
  3b057c:	e7d7b81f 	bfc	fp, #16, #8
  3b0580:	e38bb4ff 	orr	fp, fp, #-16777216	; 0xff000000
  3b0584:	e58d204c 	str	r2, [sp, #76]
  3b0588:	e1a0200a 	mov	r2, sl
  3b058c:	e59c8008 	ldr	r8, [ip, #8]
  3b0590:	e59cc014 	ldr	ip, [ip, #20]
  3b0594:	e58dc048 	str	ip, [sp, #72]
  3b0598:	e59dc04c 	ldr	ip, [sp, #76]
  3b059c:	e798c00c 	ldr	ip, [r8, ip]
  3b05a0:	e59d805c 	ldr	r8, [sp, #92]
  3b05a4:	e08c8288 	add	r8, ip, r8, lsl #5
  3b05a8:	e58d803c 	str	r8, [sp, #60]
  3b05ac:	e1d8c0bc 	ldrh	ip, [r8, #12]
  3b05b0:	e3a08006 	mov	r8, #6	; 0x6
  3b05b4:	e00c0c98 	mul	ip, r8, ip
  3b05b8:	e59d8048 	ldr	r8, [sp, #72]
  3b05bc:	e088800c 	add	r8, r8, ip
  3b05c0:	e58d8044 	str	r8, [sp, #68]
  3b05c4:	e59d8048 	ldr	r8, [sp, #72]
  3b05c8:	e198c0fc 	ldrsh	ip, [r8, ip]
  3b05cc:	e58dc048 	str	ip, [sp, #72]
  3b05d0:	e59dc044 	ldr	ip, [sp, #68]
  3b05d4:	e1dc80f2 	ldrsh	r8, [ip, #2]
  3b05d8:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3b05dc:	ee07ca90 	fmsr	s15, ip
  3b05e0:	e59dc048 	ldr	ip, [sp, #72]
  3b05e4:	eef87ae7 	fsitos	s15, s15
  3b05e8:	e1a08108 	lsl	r8, r8, #2
  3b05ec:	ee068a90 	fmsr	s13, r8
  3b05f0:	e1a0c10c 	lsl	ip, ip, #2
  3b05f4:	ee07ca10 	fmsr	s14, ip
  3b05f8:	eef86ae6 	fsitos	s13, s13
  3b05fc:	eeb87ac7 	fsitos	s14, s14
  3b0600:	ee766a88 	fadds	s13, s13, s16
  3b0604:	ee377a08 	fadds	s14, s14, s16
  3b0608:	edcd6a41 	fsts	s13, [sp, #260]
  3b060c:	ee777aa8 	fadds	s15, s15, s17
  3b0610:	ed8d7a40 	fsts	s14, [sp, #256]
  3b0614:	edcd7a42 	fsts	s15, [sp, #264]
  3b0618:	e1d480b2 	ldrh	r8, [r4, #2]
  3b061c:	e58d803c 	str	r8, [sp, #60]
  3b0620:	e5d4c002 	ldrb	ip, [r4, #2]
  3b0624:	e58dc048 	str	ip, [sp, #72]
  3b0628:	e1d480b0 	ldrh	r8, [r4]
  3b062c:	e58d8044 	str	r8, [sp, #68]
  3b0630:	e59d803c 	ldr	r8, [sp, #60]
  3b0634:	e1a0c1a8 	lsr	ip, r8, #3
  3b0638:	e59d8048 	ldr	r8, [sp, #72]
  3b063c:	e2088007 	and	r8, r8, #7	; 0x7
  3b0640:	e02c3c95 	mla	ip, r5, ip, r3
  3b0644:	e0080896 	mul	r8, r6, r8
  3b0648:	e58dc03c 	str	ip, [sp, #60]
  3b064c:	e59dc044 	ldr	ip, [sp, #68]
  3b0650:	e58d8048 	str	r8, [sp, #72]
  3b0654:	e59d803c 	ldr	r8, [sp, #60]
  3b0658:	e1a0c0ac 	lsr	ip, ip, #1
  3b065c:	e58dc044 	str	ip, [sp, #68]
  3b0660:	e598c008 	ldr	ip, [r8, #8]
  3b0664:	e59d8048 	ldr	r8, [sp, #72]
  3b0668:	e79cc008 	ldr	ip, [ip, r8]
  3b066c:	e59d8044 	ldr	r8, [sp, #68]
  3b0670:	e08cc288 	add	ip, ip, r8, lsl #5
  3b0674:	e08c800e 	add	r8, ip, lr
  3b0678:	e19cc0be 	ldrh	ip, [ip, lr]
  3b067c:	e58dc048 	str	ip, [sp, #72]
  3b0680:	e1d8c0b2 	ldrh	ip, [r8, #2]
  3b0684:	e5d88002 	ldrb	r8, [r8, #2]
  3b0688:	e1a0c1ac 	lsr	ip, ip, #3
  3b068c:	e58dc044 	str	ip, [sp, #68]
  3b0690:	e58d803c 	str	r8, [sp, #60]
  3b0694:	e59d8048 	ldr	r8, [sp, #72]
  3b0698:	e02c3c95 	mla	ip, r5, ip, r3
  3b069c:	e1a080a8 	lsr	r8, r8, #1
  3b06a0:	e58d805c 	str	r8, [sp, #92]
  3b06a4:	e59d803c 	ldr	r8, [sp, #60]
  3b06a8:	e2088007 	and	r8, r8, #7	; 0x7
  3b06ac:	e58d803c 	str	r8, [sp, #60]
  3b06b0:	e0080896 	mul	r8, r6, r8
  3b06b4:	e58d804c 	str	r8, [sp, #76]
  3b06b8:	e59c8008 	ldr	r8, [ip, #8]
  3b06bc:	e59cc014 	ldr	ip, [ip, #20]
  3b06c0:	e58dc048 	str	ip, [sp, #72]
  3b06c4:	e59dc04c 	ldr	ip, [sp, #76]
  3b06c8:	e798c00c 	ldr	ip, [r8, ip]
  3b06cc:	e59d805c 	ldr	r8, [sp, #92]
  3b06d0:	e08c8288 	add	r8, ip, r8, lsl #5
  3b06d4:	e58d803c 	str	r8, [sp, #60]
  3b06d8:	e1d8c0be 	ldrh	ip, [r8, #14]
  3b06dc:	e3a08006 	mov	r8, #6	; 0x6
  3b06e0:	e00c0c98 	mul	ip, r8, ip
  3b06e4:	e59d8048 	ldr	r8, [sp, #72]
  3b06e8:	e088800c 	add	r8, r8, ip
  3b06ec:	e58d8044 	str	r8, [sp, #68]
  3b06f0:	e59d8048 	ldr	r8, [sp, #72]
  3b06f4:	e198c0fc 	ldrsh	ip, [r8, ip]
  3b06f8:	e58dc048 	str	ip, [sp, #72]
  3b06fc:	e59dc044 	ldr	ip, [sp, #68]
  3b0700:	e1dc80f2 	ldrsh	r8, [ip, #2]
  3b0704:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3b0708:	ee07ca90 	fmsr	s15, ip
  3b070c:	e59dc048 	ldr	ip, [sp, #72]
  3b0710:	eef87ae7 	fsitos	s15, s15
  3b0714:	e1a08108 	lsl	r8, r8, #2
  3b0718:	ee068a90 	fmsr	s13, r8
  3b071c:	e1a0c10c 	lsl	ip, ip, #2
  3b0720:	ee07ca10 	fmsr	s14, ip
  3b0724:	eef86ae6 	fsitos	s13, s13
  3b0728:	eeb87ac7 	fsitos	s14, s14
  3b072c:	ee766a88 	fadds	s13, s13, s16
  3b0730:	ee377a08 	fadds	s14, s14, s16
  3b0734:	edcd6a6c 	fsts	s13, [sp, #432]
  3b0738:	ee777aa8 	fadds	s15, s15, s17
  3b073c:	ed8d7a6b 	fsts	s14, [sp, #428]
  3b0740:	edcd7a6d 	fsts	s15, [sp, #436]
  3b0744:	e1d480b2 	ldrh	r8, [r4, #2]
  3b0748:	e58d803c 	str	r8, [sp, #60]
  3b074c:	e5d4c002 	ldrb	ip, [r4, #2]
  3b0750:	e58dc048 	str	ip, [sp, #72]
  3b0754:	e1d480b0 	ldrh	r8, [r4]
  3b0758:	e58d8044 	str	r8, [sp, #68]
  3b075c:	e59d803c 	ldr	r8, [sp, #60]
  3b0760:	e1a0c1a8 	lsr	ip, r8, #3
  3b0764:	e59d8048 	ldr	r8, [sp, #72]
  3b0768:	e2088007 	and	r8, r8, #7	; 0x7
  3b076c:	e02c3c95 	mla	ip, r5, ip, r3
  3b0770:	e0080896 	mul	r8, r6, r8
  3b0774:	e58dc03c 	str	ip, [sp, #60]
  3b0778:	e59dc044 	ldr	ip, [sp, #68]
  3b077c:	e58d8048 	str	r8, [sp, #72]
  3b0780:	e59d803c 	ldr	r8, [sp, #60]
  3b0784:	e1a0c0ac 	lsr	ip, ip, #1
  3b0788:	e58dc044 	str	ip, [sp, #68]
  3b078c:	e598c008 	ldr	ip, [r8, #8]
  3b0790:	e59d8048 	ldr	r8, [sp, #72]
  3b0794:	e79cc008 	ldr	ip, [ip, r8]
  3b0798:	e59d8044 	ldr	r8, [sp, #68]
  3b079c:	e08cc288 	add	ip, ip, r8, lsl #5
  3b07a0:	e08c800e 	add	r8, ip, lr
  3b07a4:	e19cc0be 	ldrh	ip, [ip, lr]
  3b07a8:	e1d8e0b2 	ldrh	lr, [r8, #2]
  3b07ac:	e5d88002 	ldrb	r8, [r8, #2]
  3b07b0:	e1a0c0ac 	lsr	ip, ip, #1
  3b07b4:	e58dc044 	str	ip, [sp, #68]
  3b07b8:	e1a0e1ae 	lsr	lr, lr, #3
  3b07bc:	e2088007 	and	r8, r8, #7	; 0x7
  3b07c0:	e0233e95 	mla	r3, r5, lr, r3
  3b07c4:	e0080896 	mul	r8, r6, r8
  3b07c8:	e593c008 	ldr	ip, [r3, #8]
  3b07cc:	e593e014 	ldr	lr, [r3, #20]
  3b07d0:	e79c3008 	ldr	r3, [ip, r8]
  3b07d4:	e3a08006 	mov	r8, #6	; 0x6
  3b07d8:	e59dc044 	ldr	ip, [sp, #68]
  3b07dc:	e083328c 	add	r3, r3, ip, lsl #5
  3b07e0:	e1d331b0 	ldrh	r3, [r3, #16]
  3b07e4:	e0030398 	mul	r3, r8, r3
  3b07e8:	e08ec003 	add	ip, lr, r3
  3b07ec:	e19ee0f3 	ldrsh	lr, [lr, r3]
  3b07f0:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3b07f4:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3b07f8:	ee07ca90 	fmsr	s15, ip
  3b07fc:	e1a0e10e 	lsl	lr, lr, #2
  3b0800:	eef87ae7 	fsitos	s15, s15
  3b0804:	ee06ea90 	fmsr	s13, lr
  3b0808:	e1a03103 	lsl	r3, r3, #2
  3b080c:	ee073a10 	fmsr	s14, r3
  3b0810:	eef86ae6 	fsitos	s13, s13
  3b0814:	eeb87ac7 	fsitos	s14, s14
  3b0818:	ee766a88 	fadds	s13, s13, s16
  3b081c:	ee377a08 	fadds	s14, s14, s16
  3b0820:	edcd6abc 	fsts	s13, [sp, #752]
  3b0824:	ee777aa8 	fadds	s15, s15, s17
  3b0828:	ed8d7abd 	fsts	s14, [sp, #756]
  3b082c:	edcd7abe 	fsts	s15, [sp, #760]
  3b0830:	eb000af3 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0834:	e59d0040 	ldr	r0, [sp, #64]
  3b0838:	e1a02009 	mov	r2, r9
  3b083c:	e59d1034 	ldr	r1, [sp, #52]
  3b0840:	eb000aef 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0844:	e59d0034 	ldr	r0, [sp, #52]
  3b0848:	e59d1038 	ldr	r1, [sp, #56]
  3b084c:	e1a0200b 	mov	r2, fp
  3b0850:	eb000aeb 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0854:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3b0858:	e5d40002 	ldrb	r0, [r4, #2]
  3b085c:	e1d410b0 	ldrh	r1, [r4]
  3b0860:	e59d202c 	ldr	r2, [sp, #44]
  3b0864:	e1a080a1 	lsr	r8, r1, #1
  3b0868:	e59de030 	ldr	lr, [sp, #48]
  3b086c:	e2877004 	add	r7, r7, #4	; 0x4
  3b0870:	e58d804c 	str	r8, [sp, #76]
  3b0874:	e59d8028 	ldr	r8, [sp, #40]
  3b0878:	e792300e 	ldr	r3, [r2, lr]
  3b087c:	e1a0e1ac 	lsr	lr, ip, #3
  3b0880:	e2002007 	and	r2, r0, #7	; 0x7
  3b0884:	e2888001 	add	r8, r8, #1	; 0x1
  3b0888:	e08ee18e 	add	lr, lr, lr, lsl #3
  3b088c:	e58d8028 	str	r8, [sp, #40]
  3b0890:	e593300c 	ldr	r3, [r3, #12]
  3b0894:	e1a08282 	lsl	r8, r2, #5
  3b0898:	e083e10e 	add	lr, r3, lr, lsl #2
  3b089c:	e58de044 	str	lr, [sp, #68]
  3b08a0:	e0482102 	sub	r2, r8, r2, lsl #2
  3b08a4:	e59d8028 	ldr	r8, [sp, #40]
  3b08a8:	e59ee008 	ldr	lr, [lr, #8]
  3b08ac:	e79e2002 	ldr	r2, [lr, r2]
  3b08b0:	e59de04c 	ldr	lr, [sp, #76]
  3b08b4:	e082228e 	add	r2, r2, lr, lsl #5
  3b08b8:	e1d2e1bc 	ldrh	lr, [r2, #28]
  3b08bc:	e28ee002 	add	lr, lr, #2	; 0x2
  3b08c0:	e15e0008 	cmp	lr, r8
  3b08c4:	aaffff10 	bge	3b050c <_ZN9GS3DStuff4drawEv+0x2d84>
  3b08c8:	e1d210bc 	ldrh	r1, [r2, #12]
  3b08cc:	e3a0e006 	mov	lr, #6	; 0x6
  3b08d0:	e59d209c 	ldr	r2, [sp, #156]
  3b08d4:	e59dc044 	ldr	ip, [sp, #68]
  3b08d8:	e7c7201f 	bfc	r2, #0, #8
  3b08dc:	e59d6098 	ldr	r6, [sp, #152]
  3b08e0:	e001019e 	mul	r1, lr, r1
  3b08e4:	e7cf241f 	bfc	r2, #8, #8
  3b08e8:	e59d7094 	ldr	r7, [sp, #148]
  3b08ec:	e7c7601f 	bfc	r6, #0, #8
  3b08f0:	e59c0014 	ldr	r0, [ip, #20]
  3b08f4:	e1e02802 	mvn	r2, r2, lsl #16
  3b08f8:	e58d209c 	str	r2, [sp, #156]
  3b08fc:	e7c7701f 	bfc	r7, #0, #8
  3b0900:	e59dc09c 	ldr	ip, [sp, #156]
  3b0904:	e0802001 	add	r2, r0, r1
  3b0908:	e7cf641f 	bfc	r6, #8, #8
  3b090c:	e7cf741f 	bfc	r7, #8, #8
  3b0910:	e59d8060 	ldr	r8, [sp, #96]
  3b0914:	e1e06806 	mvn	r6, r6, lsl #16
  3b0918:	e1e0c82c 	mvn	ip, ip, lsr #16
  3b091c:	e58d6098 	str	r6, [sp, #152]
  3b0920:	e1e07807 	mvn	r7, r7, lsl #16
  3b0924:	e58dc09c 	str	ip, [sp, #156]
  3b0928:	e28d6fcb 	add	r6, sp, #812	; 0x32c
  3b092c:	e58d7094 	str	r7, [sp, #148]
  3b0930:	e19010f1 	ldrsh	r1, [r0, r1]
  3b0934:	e28d0e32 	add	r0, sp, #800	; 0x320
  3b0938:	e58d0028 	str	r0, [sp, #40]
  3b093c:	e1d2c0f2 	ldrsh	ip, [r2, #2]
  3b0940:	e1a01101 	lsl	r1, r1, #2
  3b0944:	e58d6030 	str	r6, [sp, #48]
  3b0948:	ee061a90 	fmsr	s13, r1
  3b094c:	e1d220f4 	ldrsh	r2, [r2, #4]
  3b0950:	e1a0c10c 	lsl	ip, ip, #2
  3b0954:	ee072a90 	fmsr	s15, r2
  3b0958:	ee07ca10 	fmsr	s14, ip
  3b095c:	eef86ae6 	fsitos	s13, s13
  3b0960:	e28dcfce 	add	ip, sp, #824	; 0x338
  3b0964:	e58dc034 	str	ip, [sp, #52]
  3b0968:	e59dc090 	ldr	ip, [sp, #144]
  3b096c:	e1a01006 	mov	r1, r6
  3b0970:	e59d7098 	ldr	r7, [sp, #152]
  3b0974:	e7c7c01f 	bfc	ip, #0, #8
  3b0978:	e59d6094 	ldr	r6, [sp, #148]
  3b097c:	e7cfc41f 	bfc	ip, #8, #8
  3b0980:	e59d209c 	ldr	r2, [sp, #156]
  3b0984:	e1e07827 	mvn	r7, r7, lsr #16
  3b0988:	e58d7098 	str	r7, [sp, #152]
  3b098c:	eeb87ac7 	fsitos	s14, s14
  3b0990:	e1e0c80c 	mvn	ip, ip, lsl #16
  3b0994:	e1e06826 	mvn	r6, r6, lsr #16
  3b0998:	e28d7fe3 	add	r7, sp, #908	; 0x38c
  3b099c:	e58d6094 	str	r6, [sp, #148]
  3b09a0:	e1e0c82c 	mvn	ip, ip, lsr #16
  3b09a4:	e58d7038 	str	r7, [sp, #56]
  3b09a8:	e58dc090 	str	ip, [sp, #144]
  3b09ac:	eef87ae7 	fsitos	s15, s15
  3b09b0:	ee766a88 	fadds	s13, s13, s16
  3b09b4:	ee377a08 	fadds	s14, s14, s16
  3b09b8:	edcd6ac8 	fsts	s13, [sp, #800]
  3b09bc:	ee777aa8 	fadds	s15, s15, s17
  3b09c0:	ed8d7ac9 	fsts	s14, [sp, #804]
  3b09c4:	edcd7aca 	fsts	s15, [sp, #808]
  3b09c8:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3b09cc:	e1d470b0 	ldrh	r7, [r4]
  3b09d0:	e5d46002 	ldrb	r6, [r4, #2]
  3b09d4:	e1a0c1ac 	lsr	ip, ip, #3
  3b09d8:	e1a070a7 	lsr	r7, r7, #1
  3b09dc:	e2066007 	and	r6, r6, #7	; 0x7
  3b09e0:	e58d704c 	str	r7, [sp, #76]
  3b09e4:	e3a0701c 	mov	r7, #28	; 0x1c
  3b09e8:	e02c3c95 	mla	ip, r5, ip, r3
  3b09ec:	e0060697 	mul	r6, r7, r6
  3b09f0:	e58d6044 	str	r6, [sp, #68]
  3b09f4:	e59c6008 	ldr	r6, [ip, #8]
  3b09f8:	e59d7044 	ldr	r7, [sp, #68]
  3b09fc:	e58d603c 	str	r6, [sp, #60]
  3b0a00:	e59c6014 	ldr	r6, [ip, #20]
  3b0a04:	e59dc03c 	ldr	ip, [sp, #60]
  3b0a08:	e79c7007 	ldr	r7, [ip, r7]
  3b0a0c:	e59dc04c 	ldr	ip, [sp, #76]
  3b0a10:	e087728c 	add	r7, r7, ip, lsl #5
  3b0a14:	e58d703c 	str	r7, [sp, #60]
  3b0a18:	e1d7c0be 	ldrh	ip, [r7, #14]
  3b0a1c:	e00c0c9e 	mul	ip, lr, ip
  3b0a20:	e086700c 	add	r7, r6, ip
  3b0a24:	e19660fc 	ldrsh	r6, [r6, ip]
  3b0a28:	e1d7c0f2 	ldrsh	ip, [r7, #2]
  3b0a2c:	e1d770f4 	ldrsh	r7, [r7, #4]
  3b0a30:	ee077a90 	fmsr	s15, r7
  3b0a34:	e1a06106 	lsl	r6, r6, #2
  3b0a38:	eef87ae7 	fsitos	s15, s15
  3b0a3c:	ee066a90 	fmsr	s13, r6
  3b0a40:	e1a0c10c 	lsl	ip, ip, #2
  3b0a44:	ee07ca10 	fmsr	s14, ip
  3b0a48:	eef86ae6 	fsitos	s13, s13
  3b0a4c:	eeb87ac7 	fsitos	s14, s14
  3b0a50:	ee766a88 	fadds	s13, s13, s16
  3b0a54:	ee377a08 	fadds	s14, s14, s16
  3b0a58:	edcd6acb 	fsts	s13, [sp, #812]
  3b0a5c:	ee777aa8 	fadds	s15, s15, s17
  3b0a60:	ed8d7acc 	fsts	s14, [sp, #816]
  3b0a64:	edcd7acd 	fsts	s15, [sp, #820]
  3b0a68:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3b0a6c:	e5d46002 	ldrb	r6, [r4, #2]
  3b0a70:	e1d440b0 	ldrh	r4, [r4]
  3b0a74:	e1a0c1ac 	lsr	ip, ip, #3
  3b0a78:	e2066007 	and	r6, r6, #7	; 0x7
  3b0a7c:	e0233c95 	mla	r3, r5, ip, r3
  3b0a80:	e1a070a4 	lsr	r7, r4, #1
  3b0a84:	e3a0401c 	mov	r4, #28	; 0x1c
  3b0a88:	e0060694 	mul	r6, r4, r6
  3b0a8c:	e593c008 	ldr	ip, [r3, #8]
  3b0a90:	e5934014 	ldr	r4, [r3, #20]
  3b0a94:	e79c3006 	ldr	r3, [ip, r6]
  3b0a98:	e0833287 	add	r3, r3, r7, lsl #5
  3b0a9c:	e1d3c1b0 	ldrh	ip, [r3, #16]
  3b0aa0:	e00c0c9e 	mul	ip, lr, ip
  3b0aa4:	e084300c 	add	r3, r4, ip
  3b0aa8:	e194e0fc 	ldrsh	lr, [r4, ip]
  3b0aac:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3b0ab0:	e1d330f4 	ldrsh	r3, [r3, #4]
  3b0ab4:	ee073a90 	fmsr	s15, r3
  3b0ab8:	e1a0e10e 	lsl	lr, lr, #2
  3b0abc:	eef87ae7 	fsitos	s15, s15
  3b0ac0:	ee06ea90 	fmsr	s13, lr
  3b0ac4:	e1a0c10c 	lsl	ip, ip, #2
  3b0ac8:	ee07ca10 	fmsr	s14, ip
  3b0acc:	eef86ae6 	fsitos	s13, s13
  3b0ad0:	eeb87ac7 	fsitos	s14, s14
  3b0ad4:	ee766a88 	fadds	s13, s13, s16
  3b0ad8:	ee377a08 	fadds	s14, s14, s16
  3b0adc:	edcd6ace 	fsts	s13, [sp, #824]
  3b0ae0:	ee777aa8 	fadds	s15, s15, s17
  3b0ae4:	ed8d7acf 	fsts	s14, [sp, #828]
  3b0ae8:	edcd7ad0 	fsts	s15, [sp, #832]
  3b0aec:	eb000a44 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0af0:	e59d0030 	ldr	r0, [sp, #48]
  3b0af4:	e59d1034 	ldr	r1, [sp, #52]
  3b0af8:	e59d2098 	ldr	r2, [sp, #152]
  3b0afc:	eb000a40 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0b00:	e59d2094 	ldr	r2, [sp, #148]
  3b0b04:	e59d0034 	ldr	r0, [sp, #52]
  3b0b08:	e59d1028 	ldr	r1, [sp, #40]
  3b0b0c:	eb000a3c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0b10:	e59d0038 	ldr	r0, [sp, #56]
  3b0b14:	e1a01008 	mov	r1, r8
  3b0b18:	e5983000 	ldr	r3, [r8]
  3b0b1c:	e1a0e00f 	mov	lr, pc
  3b0b20:	e593f06c 	ldr	pc, [r3, #108]
  3b0b24:	ed9d7acb 	flds	s14, [sp, #812]
  3b0b28:	eddd6ac8 	flds	s13, [sp, #800]
  3b0b2c:	ed9d6ac9 	flds	s12, [sp, #804]
  3b0b30:	ee766a87 	fadds	s13, s13, s14
  3b0b34:	eddd5aca 	flds	s11, [sp, #808]
  3b0b38:	ed9d7acc 	flds	s14, [sp, #816]
  3b0b3c:	eddf7ae8 	flds	s15, [pc, #928]
  3b0b40:	e59d0038 	ldr	r0, [sp, #56]
  3b0b44:	e28d1d0e 	add	r1, sp, #896	; 0x380
  3b0b48:	e59d2090 	ldr	r2, [sp, #144]
  3b0b4c:	ee366a07 	fadds	s12, s12, s14
  3b0b50:	ed9d7acd 	flds	s14, [sp, #820]
  3b0b54:	ee755a87 	fadds	s11, s11, s14
  3b0b58:	ed9d7ace 	flds	s14, [sp, #824]
  3b0b5c:	ee367a87 	fadds	s14, s13, s14
  3b0b60:	eddd6acf 	flds	s13, [sp, #828]
  3b0b64:	ee766a26 	fadds	s13, s12, s13
  3b0b68:	ed9d6ad0 	flds	s12, [sp, #832]
  3b0b6c:	ee356a86 	fadds	s12, s11, s12
  3b0b70:	ee277a27 	fmuls	s14, s14, s15
  3b0b74:	ee266a27 	fmuls	s12, s12, s15
  3b0b78:	ed8d7ae0 	fsts	s14, [sp, #896]
  3b0b7c:	ee667aa7 	fmuls	s15, s13, s15
  3b0b80:	ed8d6ae2 	fsts	s12, [sp, #904]
  3b0b84:	edcd7ae1 	fsts	s15, [sp, #900]
  3b0b88:	eb000a1d 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0b8c:	e59f3358 	ldr	r3, [pc, #856]	; 3b0eec <_ZN9GS3DStuff4drawEv+0x3764>
  3b0b90:	e59d602c 	ldr	r6, [sp, #44]
  3b0b94:	e7963003 	ldr	r3, [r6, r3]
  3b0b98:	e5933000 	ldr	r3, [r3]
  3b0b9c:	e1580003 	cmp	r8, r3
  3b0ba0:	03a03000 	moveq	r3, #0	; 0x0
  3b0ba4:	01a08003 	moveq	r8, r3
  3b0ba8:	0afffe30 	beq	3b0470 <_ZN9GS3DStuff4drawEv+0x2ce8>
  3b0bac:	e5982014 	ldr	r2, [r8, #20]
  3b0bb0:	e3520000 	cmp	r2, #0	; 0x0
  3b0bb4:	11a03002 	movne	r3, r2
  3b0bb8:	e1a08003 	mov	r8, r3
  3b0bbc:	eafffe2b 	b	3b0470 <_ZN9GS3DStuff4drawEv+0x2ce8>
  3b0bc0:	e1a0c1ac 	lsr	ip, ip, #3
  3b0bc4:	e2000007 	and	r0, r0, #7	; 0x7
  3b0bc8:	e1a010a1 	lsr	r1, r1, #1
  3b0bcc:	e02c3c95 	mla	ip, r5, ip, r3
  3b0bd0:	e0000096 	mul	r0, r6, r0
  3b0bd4:	e59c2008 	ldr	r2, [ip, #8]
  3b0bd8:	e7922000 	ldr	r2, [r2, r0]
  3b0bdc:	e0822281 	add	r2, r2, r1, lsl #5
  3b0be0:	e1d211bc 	ldrh	r1, [r2, #28]
  3b0be4:	e3510000 	cmp	r1, #0	; 0x0
  3b0be8:	0a000005 	beq	3b0c04 <_ZN9GS3DStuff4drawEv+0x347c>
  3b0bec:	e59de02c 	ldr	lr, [sp, #44]
  3b0bf0:	e59dc030 	ldr	ip, [sp, #48]
  3b0bf4:	e5922018 	ldr	r2, [r2, #24]
  3b0bf8:	e79e000c 	ldr	r0, [lr, ip]
  3b0bfc:	e5901020 	ldr	r1, [r0, #32]
  3b0c00:	e0811102 	add	r1, r1, r2, lsl #2
  3b0c04:	e0812007 	add	r2, r1, r7
  3b0c08:	e19100b7 	ldrh	r0, [r1, r7]
  3b0c0c:	e1d210b2 	ldrh	r1, [r2, #2]
  3b0c10:	e5d22002 	ldrb	r2, [r2, #2]
  3b0c14:	e1a0c0a0 	lsr	ip, r0, #1
  3b0c18:	e1a011a1 	lsr	r1, r1, #3
  3b0c1c:	e2022007 	and	r2, r2, #7	; 0x7
  3b0c20:	e0203195 	mla	r0, r5, r1, r3
  3b0c24:	e0020296 	mul	r2, r6, r2
  3b0c28:	e5901008 	ldr	r1, [r0, #8]
  3b0c2c:	e5900014 	ldr	r0, [r0, #20]
  3b0c30:	e7912002 	ldr	r2, [r1, r2]
  3b0c34:	e082228c 	add	r2, r2, ip, lsl #5
  3b0c38:	e1d210bc 	ldrh	r1, [r2, #12]
  3b0c3c:	e3a02006 	mov	r2, #6	; 0x6
  3b0c40:	e0010192 	mul	r1, r2, r1
  3b0c44:	e0802001 	add	r2, r0, r1
  3b0c48:	e19000f1 	ldrsh	r0, [r0, r1]
  3b0c4c:	e1d210f2 	ldrsh	r1, [r2, #2]
  3b0c50:	e1d220f4 	ldrsh	r2, [r2, #4]
  3b0c54:	ee072a90 	fmsr	s15, r2
  3b0c58:	e1a00100 	lsl	r0, r0, #2
  3b0c5c:	eef87ae7 	fsitos	s15, s15
  3b0c60:	ee070a10 	fmsr	s14, r0
  3b0c64:	e1a01101 	lsl	r1, r1, #2
  3b0c68:	ee061a90 	fmsr	s13, r1
  3b0c6c:	eeb87ac7 	fsitos	s14, s14
  3b0c70:	eef86ae6 	fsitos	s13, s13
  3b0c74:	ee377a08 	fadds	s14, s14, s16
  3b0c78:	ee766a88 	fadds	s13, s13, s16
  3b0c7c:	ed8d7abc 	fsts	s14, [sp, #752]
  3b0c80:	ee777aa8 	fadds	s15, s15, s17
  3b0c84:	edcd6abd 	fsts	s13, [sp, #756]
  3b0c88:	edcd7abe 	fsts	s15, [sp, #760]
  3b0c8c:	e1d400b2 	ldrh	r0, [r4, #2]
  3b0c90:	e5d41002 	ldrb	r1, [r4, #2]
  3b0c94:	e1d420b0 	ldrh	r2, [r4]
  3b0c98:	e1a001a0 	lsr	r0, r0, #3
  3b0c9c:	e2011007 	and	r1, r1, #7	; 0x7
  3b0ca0:	e0203095 	mla	r0, r5, r0, r3
  3b0ca4:	e1a020a2 	lsr	r2, r2, #1
  3b0ca8:	e0010196 	mul	r1, r6, r1
  3b0cac:	e5900008 	ldr	r0, [r0, #8]
  3b0cb0:	e7901001 	ldr	r1, [r0, r1]
  3b0cb4:	e0812282 	add	r2, r1, r2, lsl #5
  3b0cb8:	e1d211bc 	ldrh	r1, [r2, #28]
  3b0cbc:	e3510000 	cmp	r1, #0	; 0x0
  3b0cc0:	0a000005 	beq	3b0cdc <_ZN9GS3DStuff4drawEv+0x3554>
  3b0cc4:	e59dc02c 	ldr	ip, [sp, #44]
  3b0cc8:	e59d8030 	ldr	r8, [sp, #48]
  3b0ccc:	e5922018 	ldr	r2, [r2, #24]
  3b0cd0:	e79c0008 	ldr	r0, [ip, r8]
  3b0cd4:	e5901020 	ldr	r1, [r0, #32]
  3b0cd8:	e0811102 	add	r1, r1, r2, lsl #2
  3b0cdc:	e0812007 	add	r2, r1, r7
  3b0ce0:	e19100b7 	ldrh	r0, [r1, r7]
  3b0ce4:	e3a0e006 	mov	lr, #6	; 0x6
  3b0ce8:	e1d210b2 	ldrh	r1, [r2, #2]
  3b0cec:	e5d22002 	ldrb	r2, [r2, #2]
  3b0cf0:	e1a0c0a0 	lsr	ip, r0, #1
  3b0cf4:	e1a011a1 	lsr	r1, r1, #3
  3b0cf8:	e2022007 	and	r2, r2, #7	; 0x7
  3b0cfc:	e0203195 	mla	r0, r5, r1, r3
  3b0d00:	e0020296 	mul	r2, r6, r2
  3b0d04:	e5901008 	ldr	r1, [r0, #8]
  3b0d08:	e5900014 	ldr	r0, [r0, #20]
  3b0d0c:	e7912002 	ldr	r2, [r1, r2]
  3b0d10:	e082228c 	add	r2, r2, ip, lsl #5
  3b0d14:	e1d210be 	ldrh	r1, [r2, #14]
  3b0d18:	e001019e 	mul	r1, lr, r1
  3b0d1c:	e0802001 	add	r2, r0, r1
  3b0d20:	e19000f1 	ldrsh	r0, [r0, r1]
  3b0d24:	e1d210f2 	ldrsh	r1, [r2, #2]
  3b0d28:	e1d220f4 	ldrsh	r2, [r2, #4]
  3b0d2c:	ee072a90 	fmsr	s15, r2
  3b0d30:	e1a00100 	lsl	r0, r0, #2
  3b0d34:	eef87ae7 	fsitos	s15, s15
  3b0d38:	ee070a10 	fmsr	s14, r0
  3b0d3c:	e1a01101 	lsl	r1, r1, #2
  3b0d40:	ee061a90 	fmsr	s13, r1
  3b0d44:	eeb87ac7 	fsitos	s14, s14
  3b0d48:	eef86ae6 	fsitos	s13, s13
  3b0d4c:	ee377a08 	fadds	s14, s14, s16
  3b0d50:	ee766a88 	fadds	s13, s13, s16
  3b0d54:	ed8d7a6b 	fsts	s14, [sp, #428]
  3b0d58:	ee777aa8 	fadds	s15, s15, s17
  3b0d5c:	edcd6a6c 	fsts	s13, [sp, #432]
  3b0d60:	edcd7a6d 	fsts	s15, [sp, #436]
  3b0d64:	e1d400b2 	ldrh	r0, [r4, #2]
  3b0d68:	e5d41002 	ldrb	r1, [r4, #2]
  3b0d6c:	e1d420b0 	ldrh	r2, [r4]
  3b0d70:	e1a001a0 	lsr	r0, r0, #3
  3b0d74:	e2011007 	and	r1, r1, #7	; 0x7
  3b0d78:	e0203095 	mla	r0, r5, r0, r3
  3b0d7c:	e1a020a2 	lsr	r2, r2, #1
  3b0d80:	e0010196 	mul	r1, r6, r1
  3b0d84:	e5900008 	ldr	r0, [r0, #8]
  3b0d88:	e7901001 	ldr	r1, [r0, r1]
  3b0d8c:	e0812282 	add	r2, r1, r2, lsl #5
  3b0d90:	e1d211bc 	ldrh	r1, [r2, #28]
  3b0d94:	e3510000 	cmp	r1, #0	; 0x0
  3b0d98:	0a000005 	beq	3b0db4 <_ZN9GS3DStuff4drawEv+0x362c>
  3b0d9c:	e59d1030 	ldr	r1, [sp, #48]
  3b0da0:	e59d802c 	ldr	r8, [sp, #44]
  3b0da4:	e5922018 	ldr	r2, [r2, #24]
  3b0da8:	e7980001 	ldr	r0, [r8, r1]
  3b0dac:	e5901020 	ldr	r1, [r0, #32]
  3b0db0:	e0811102 	add	r1, r1, r2, lsl #2
  3b0db4:	e0812007 	add	r2, r1, r7
  3b0db8:	e19100b7 	ldrh	r0, [r1, r7]
  3b0dbc:	e59dc0a8 	ldr	ip, [sp, #168]
  3b0dc0:	e1d210b2 	ldrh	r1, [r2, #2]
  3b0dc4:	e5d28002 	ldrb	r8, [r2, #2]
  3b0dc8:	e1a000a0 	lsr	r0, r0, #1
  3b0dcc:	e59de0a4 	ldr	lr, [sp, #164]
  3b0dd0:	e38cc0ff 	orr	ip, ip, #255	; 0xff
  3b0dd4:	e1a011a1 	lsr	r1, r1, #3
  3b0dd8:	e2088007 	and	r8, r8, #7	; 0x7
  3b0ddc:	e58d0044 	str	r0, [sp, #68]
  3b0de0:	e38ee0ff 	orr	lr, lr, #255	; 0xff
  3b0de4:	e0233195 	mla	r3, r5, r1, r3
  3b0de8:	e59d00a0 	ldr	r0, [sp, #160]
  3b0dec:	e0080896 	mul	r8, r6, r8
  3b0df0:	e7cfc41f 	bfc	ip, #8, #8
  3b0df4:	e7cfe41f 	bfc	lr, #8, #8
  3b0df8:	e38000ff 	orr	r0, r0, #255	; 0xff
  3b0dfc:	e7d7c81f 	bfc	ip, #16, #8
  3b0e00:	e7d7e81f 	bfc	lr, #16, #8
  3b0e04:	e7cf041f 	bfc	r0, #8, #8
  3b0e08:	e38cc4ff 	orr	ip, ip, #-16777216	; 0xff000000
  3b0e0c:	e38ee4ff 	orr	lr, lr, #-16777216	; 0xff000000
  3b0e10:	e58dc0a8 	str	ip, [sp, #168]
  3b0e14:	e58de0a4 	str	lr, [sp, #164]
  3b0e18:	e7d7081f 	bfc	r0, #16, #8
  3b0e1c:	e58d00a0 	str	r0, [sp, #160]
  3b0e20:	e593c008 	ldr	ip, [r3, #8]
  3b0e24:	e593e014 	ldr	lr, [r3, #20]
  3b0e28:	e59d30a0 	ldr	r3, [sp, #160]
  3b0e2c:	e59d0034 	ldr	r0, [sp, #52]
  3b0e30:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  3b0e34:	e58d30a0 	str	r3, [sp, #160]
  3b0e38:	e79c3008 	ldr	r3, [ip, r8]
  3b0e3c:	e3a0c006 	mov	ip, #6	; 0x6
  3b0e40:	e59d8044 	ldr	r8, [sp, #68]
  3b0e44:	e59d1040 	ldr	r1, [sp, #64]
  3b0e48:	e59d20a8 	ldr	r2, [sp, #168]
  3b0e4c:	e0833288 	add	r3, r3, r8, lsl #5
  3b0e50:	e1d331b0 	ldrh	r3, [r3, #16]
  3b0e54:	e003039c 	mul	r3, ip, r3
  3b0e58:	e08ec003 	add	ip, lr, r3
  3b0e5c:	e19ee0f3 	ldrsh	lr, [lr, r3]
  3b0e60:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3b0e64:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3b0e68:	ee07ca90 	fmsr	s15, ip
  3b0e6c:	e1a0e10e 	lsl	lr, lr, #2
  3b0e70:	eef87ae7 	fsitos	s15, s15
  3b0e74:	ee07ea10 	fmsr	s14, lr
  3b0e78:	e1a03103 	lsl	r3, r3, #2
  3b0e7c:	ee063a90 	fmsr	s13, r3
  3b0e80:	eeb87ac7 	fsitos	s14, s14
  3b0e84:	eef86ae6 	fsitos	s13, s13
  3b0e88:	ee377a08 	fadds	s14, s14, s16
  3b0e8c:	ee766a88 	fadds	s13, s13, s16
  3b0e90:	ed8d7a40 	fsts	s14, [sp, #256]
  3b0e94:	ee777aa8 	fadds	s15, s15, s17
  3b0e98:	edcd6a41 	fsts	s13, [sp, #260]
  3b0e9c:	edcd7a42 	fsts	s15, [sp, #264]
  3b0ea0:	eb000957 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0ea4:	e59d0040 	ldr	r0, [sp, #64]
  3b0ea8:	e59d1038 	ldr	r1, [sp, #56]
  3b0eac:	e59d20a4 	ldr	r2, [sp, #164]
  3b0eb0:	eb000953 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0eb4:	e59d0038 	ldr	r0, [sp, #56]
  3b0eb8:	e59d1034 	ldr	r1, [sp, #52]
  3b0ebc:	e59d20a0 	ldr	r2, [sp, #160]
  3b0ec0:	eb00094f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b0ec4:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3b0ec8:	e5d40002 	ldrb	r0, [r4, #2]
  3b0ecc:	e1d410b0 	ldrh	r1, [r4]
  3b0ed0:	eafffe62 	b	3b0860 <_ZN9GS3DStuff4drawEv+0x30d8>
  3b0ed4:	e2411001 	sub	r1, r1, #1	; 0x1
  3b0ed8:	e28d2c01 	add	r2, sp, #256	; 0x100
  3b0edc:	eb03f7f2 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  3b0ee0:	eafffb3c 	b	3afbd8 <_ZN9GS3DStuff4drawEv+0x2450>
  3b0ee4:	3eaaaaab 	.word	0x3eaaaaab
  3b0ee8:	00003600 	.word	0x00003600
  3b0eec:	00003748 	.word	0x00003748
  3b0ef0:	00003d60 	.word	0x00003d60
  3b0ef4:	000012e4 	.word	0x000012e4
  3b0ef8:	00000000 	.word	0x00000000
  3b0efc:	e51f301c 	ldr	r3, [pc, #-28]	; 3b0ee8 <_ZN9GS3DStuff4drawEv+0x3760>
  3b0f00:	e3a01000 	mov	r1, #0	; 0x0
  3b0f04:	e7920003 	ldr	r0, [r2, r3]
  3b0f08:	eb08b374 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3b0f0c:	e51f3028 	ldr	r3, [pc, #-40]	; 3b0eec <_ZN9GS3DStuff4drawEv+0x3764>
  3b0f10:	e59d402c 	ldr	r4, [sp, #44]
  3b0f14:	e7946003 	ldr	r6, [r4, r3]
  3b0f18:	e5963000 	ldr	r3, [r6]
  3b0f1c:	e1a05000 	mov	r5, r0
  3b0f20:	e1a00003 	mov	r0, r3
  3b0f24:	e5933000 	ldr	r3, [r3]
  3b0f28:	e1a0e00f 	mov	lr, pc
  3b0f2c:	e593f068 	ldr	pc, [r3, #104]
  3b0f30:	e3500000 	cmp	r0, #0	; 0x0
  3b0f34:	0a00014d 	beq	3b1470 <_ZN9GS3DStuff4drawEv+0x3ce8>
  3b0f38:	e5963000 	ldr	r3, [r6]
  3b0f3c:	e28d8e59 	add	r8, sp, #1424	; 0x590
  3b0f40:	e288800c 	add	r8, r8, #12	; 0xc
  3b0f44:	e28d7e59 	add	r7, sp, #1424	; 0x590
  3b0f48:	e1a00008 	mov	r0, r8
  3b0f4c:	e1a01003 	mov	r1, r3
  3b0f50:	e5933000 	ldr	r3, [r3]
  3b0f54:	eeb28a04 	fconsts	s16, #36
  3b0f58:	e1a0e00f 	mov	lr, pc
  3b0f5c:	e593f06c 	ldr	pc, [r3, #108]
  3b0f60:	e5963000 	ldr	r3, [r6]
  3b0f64:	e1a00007 	mov	r0, r7
  3b0f68:	e28d9d16 	add	r9, sp, #1408	; 0x580
  3b0f6c:	e1a01003 	mov	r1, r3
  3b0f70:	e2899004 	add	r9, r9, #4	; 0x4
  3b0f74:	e5933000 	ldr	r3, [r3]
  3b0f78:	e28dbe57 	add	fp, sp, #1392	; 0x570
  3b0f7c:	e1a0e00f 	mov	lr, pc
  3b0f80:	e593f078 	ldr	pc, [r3, #120]
  3b0f84:	e59de02c 	ldr	lr, [sp, #44]
  3b0f88:	e51f30a0 	ldr	r3, [pc, #-160]	; 3b0ef0 <_ZN9GS3DStuff4drawEv+0x3768>
  3b0f8c:	e28d2e51 	add	r2, sp, #1296	; 0x510
  3b0f90:	e2822008 	add	r2, r2, #8	; 0x8
  3b0f94:	e58d2030 	str	r2, [sp, #48]
  3b0f98:	e28d2e47 	add	r2, sp, #1136	; 0x470
  3b0f9c:	e28bb008 	add	fp, fp, #8	; 0x8
  3b0fa0:	e79e3003 	ldr	r3, [lr, r3]
  3b0fa4:	e1a01007 	mov	r1, r7
  3b0fa8:	e1a00009 	mov	r0, r9
  3b0fac:	e28dce53 	add	ip, sp, #1328	; 0x530
  3b0fb0:	e282200c 	add	r2, r2, #12	; 0xc
  3b0fb4:	e58dc028 	str	ip, [sp, #40]
  3b0fb8:	e58d2040 	str	r2, [sp, #64]
  3b0fbc:	e28dcc05 	add	ip, sp, #1280	; 0x500
  3b0fc0:	e5932000 	ldr	r2, [r3]
  3b0fc4:	e28dec05 	add	lr, sp, #1280	; 0x500
  3b0fc8:	e28cc00c 	add	ip, ip, #12	; 0xc
  3b0fcc:	e58de038 	str	lr, [sp, #56]
  3b0fd0:	e58dc034 	str	ip, [sp, #52]
  3b0fd4:	eb010e18 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3b0fd8:	e1a01008 	mov	r1, r8
  3b0fdc:	e1a02009 	mov	r2, r9
  3b0fe0:	e1a0000b 	mov	r0, fp
  3b0fe4:	ed5f8a3d 	flds	s17, [pc, #-244]
  3b0fe8:	eb010dea 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b0fec:	e59d902c 	ldr	r9, [sp, #44]
  3b0ff0:	ee183a90 	fmrs	r3, s17
  3b0ff4:	e58d356c 	str	r3, [sp, #1388]
  3b0ff8:	e51f310c 	ldr	r3, [pc, #-268]	; 3b0ef4 <_ZN9GS3DStuff4drawEv+0x376c>
  3b0ffc:	e28d4e2f 	add	r4, sp, #752	; 0x2f0
  3b1000:	e28d2e56 	add	r2, sp, #1376	; 0x560
  3b1004:	e1a0100b 	mov	r1, fp
  3b1008:	e1a00004 	mov	r0, r4
  3b100c:	e282200c 	add	r2, r2, #12	; 0xc
  3b1010:	e7998003 	ldr	r8, [r9, r3]
  3b1014:	ee18ca90 	fmrs	ip, s17
  3b1018:	edd87a00 	flds	s15, [r8]
  3b101c:	e58dc570 	str	ip, [sp, #1392]
  3b1020:	ee17ba90 	fmrs	fp, s15
  3b1024:	e58db574 	str	fp, [sp, #1396]
  3b1028:	eb010dda 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b102c:	e28d0e55 	add	r0, sp, #1360	; 0x550
  3b1030:	e2800004 	add	r0, r0, #4	; 0x4
  3b1034:	e1a01004 	mov	r1, r4
  3b1038:	e28d2e56 	add	r2, sp, #1376	; 0x560
  3b103c:	ee18ea10 	fmrs	lr, s16
  3b1040:	e28d7e1b 	add	r7, sp, #432	; 0x1b0
  3b1044:	e58de560 	str	lr, [sp, #1376]
  3b1048:	e58de564 	str	lr, [sp, #1380]
  3b104c:	e2477004 	sub	r7, r7, #4	; 0x4
  3b1050:	e58de568 	str	lr, [sp, #1384]
  3b1054:	eb010e05 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b1058:	e28d2d15 	add	r2, sp, #1344	; 0x540
  3b105c:	e28d0e53 	add	r0, sp, #1328	; 0x530
  3b1060:	e2822008 	add	r2, r2, #8	; 0x8
  3b1064:	e1a01004 	mov	r1, r4
  3b1068:	e280000c 	add	r0, r0, #12	; 0xc
  3b106c:	e28d9e55 	add	r9, sp, #1360	; 0x550
  3b1070:	ee183a10 	fmrs	r3, s16
  3b1074:	e2899004 	add	r9, r9, #4	; 0x4
  3b1078:	e58d3548 	str	r3, [sp, #1352]
  3b107c:	e28dbe55 	add	fp, sp, #1360	; 0x550
  3b1080:	e58d354c 	str	r3, [sp, #1356]
  3b1084:	e28bb008 	add	fp, fp, #8	; 0x8
  3b1088:	e58d3550 	str	r3, [sp, #1360]
  3b108c:	eb010dc1 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b1090:	edd97a00 	flds	s15, [r9]
  3b1094:	e1a00007 	mov	r0, r7
  3b1098:	edcd7a6b 	fsts	s15, [sp, #428]
  3b109c:	e28dce55 	add	ip, sp, #1360	; 0x550
  3b10a0:	e28dee53 	add	lr, sp, #1328	; 0x530
  3b10a4:	e28d2d15 	add	r2, sp, #1344	; 0x540
  3b10a8:	eddb7a00 	flds	s15, [fp]
  3b10ac:	e28cc00c 	add	ip, ip, #12	; 0xc
  3b10b0:	e28ee00c 	add	lr, lr, #12	; 0xc
  3b10b4:	edcd7a6c 	fsts	s15, [sp, #432]
  3b10b8:	e2822004 	add	r2, r2, #4	; 0x4
  3b10bc:	eddc7a00 	flds	s15, [ip]
  3b10c0:	e28d1d15 	add	r1, sp, #1344	; 0x540
  3b10c4:	edcd7a6d 	fsts	s15, [sp, #436]
  3b10c8:	edde7a00 	flds	s15, [lr]
  3b10cc:	edcd7a6e 	fsts	s15, [sp, #440]
  3b10d0:	edd17a00 	flds	s15, [r1]
  3b10d4:	edcd7a6f 	fsts	s15, [sp, #444]
  3b10d8:	edd27a00 	flds	s15, [r2]
  3b10dc:	edcd7a70 	fsts	s15, [sp, #448]
  3b10e0:	ebfff11c 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b10e4:	e5963000 	ldr	r3, [r6]
  3b10e8:	e59d0028 	ldr	r0, [sp, #40]
  3b10ec:	e28d9e4f 	add	r9, sp, #1264	; 0x4f0
  3b10f0:	e1a01003 	mov	r1, r3
  3b10f4:	e2899004 	add	r9, r9, #4	; 0x4
  3b10f8:	e5933000 	ldr	r3, [r3]
  3b10fc:	e28dbe4f 	add	fp, sp, #1264	; 0x4f0
  3b1100:	e1a0e00f 	mov	lr, pc
  3b1104:	e593f06c 	ldr	pc, [r3, #108]
  3b1108:	e28d2e52 	add	r2, sp, #1312	; 0x520
  3b110c:	e2822004 	add	r2, r2, #4	; 0x4
  3b1110:	e59d1028 	ldr	r1, [sp, #40]
  3b1114:	e59d0030 	ldr	r0, [sp, #48]
  3b1118:	edd87a00 	flds	s15, [r8]
  3b111c:	ee188a90 	fmrs	r8, s17
  3b1120:	ee173a90 	fmrs	r3, s15
  3b1124:	e58d8524 	str	r8, [sp, #1316]
  3b1128:	e28bb008 	add	fp, fp, #8	; 0x8
  3b112c:	e58d352c 	str	r3, [sp, #1324]
  3b1130:	e58d8528 	str	r8, [sp, #1320]
  3b1134:	eb010d97 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b1138:	e5963000 	ldr	r3, [r6]
  3b113c:	e28d8e4d 	add	r8, sp, #1232	; 0x4d0
  3b1140:	e59d0034 	ldr	r0, [sp, #52]
  3b1144:	e288800c 	add	r8, r8, #12	; 0xc
  3b1148:	e1a01003 	mov	r1, r3
  3b114c:	e5933000 	ldr	r3, [r3]
  3b1150:	e1a0e00f 	mov	lr, pc
  3b1154:	e593f078 	ldr	pc, [r3, #120]
  3b1158:	e3002000 	movw	r2, #0	; 0x0
  3b115c:	e59d1034 	ldr	r1, [sp, #52]
  3b1160:	e34421f0 	movt	r2, #16880	; 0x41f0
  3b1164:	e59d0038 	ldr	r0, [sp, #56]
  3b1168:	eb010db3 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3b116c:	e28d0e4f 	add	r0, sp, #1264	; 0x4f0
  3b1170:	e59d1030 	ldr	r1, [sp, #48]
  3b1174:	e2800004 	add	r0, r0, #4	; 0x4
  3b1178:	e59d2038 	ldr	r2, [sp, #56]
  3b117c:	eb010dbb 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b1180:	e28d0e4d 	add	r0, sp, #1232	; 0x4d0
  3b1184:	e28d2e4e 	add	r2, sp, #1248	; 0x4e0
  3b1188:	edd97a00 	flds	s15, [r9]
  3b118c:	e280000c 	add	r0, r0, #12	; 0xc
  3b1190:	edcd7abc 	fsts	s15, [sp, #752]
  3b1194:	e1a01004 	mov	r1, r4
  3b1198:	e2822008 	add	r2, r2, #8	; 0x8
  3b119c:	e28dce4f 	add	ip, sp, #1264	; 0x4f0
  3b11a0:	ee18ea10 	fmrs	lr, s16
  3b11a4:	eddb7a00 	flds	s15, [fp]
  3b11a8:	e28cc00c 	add	ip, ip, #12	; 0xc
  3b11ac:	e58de4e8 	str	lr, [sp, #1256]
  3b11b0:	edcd7abd 	fsts	s15, [sp, #756]
  3b11b4:	e58de4ec 	str	lr, [sp, #1260]
  3b11b8:	eddc7a00 	flds	s15, [ip]
  3b11bc:	e58de4f0 	str	lr, [sp, #1264]
  3b11c0:	edcd7abe 	fsts	s15, [sp, #760]
  3b11c4:	eb010da9 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b11c8:	e28d0d13 	add	r0, sp, #1216	; 0x4c0
  3b11cc:	e28d2e4d 	add	r2, sp, #1232	; 0x4d0
  3b11d0:	e1a01004 	mov	r1, r4
  3b11d4:	e2800004 	add	r0, r0, #4	; 0x4
  3b11d8:	ee183a10 	fmrs	r3, s16
  3b11dc:	e28d9e4e 	add	r9, sp, #1248	; 0x4e0
  3b11e0:	e58d34d0 	str	r3, [sp, #1232]
  3b11e4:	e58d34d4 	str	r3, [sp, #1236]
  3b11e8:	e28dbe4e 	add	fp, sp, #1248	; 0x4e0
  3b11ec:	e58d34d8 	str	r3, [sp, #1240]
  3b11f0:	eb010d68 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b11f4:	edd87a00 	flds	s15, [r8]
  3b11f8:	e1a00007 	mov	r0, r7
  3b11fc:	edcd7a6b 	fsts	s15, [sp, #428]
  3b1200:	e28dcd13 	add	ip, sp, #1216	; 0x4c0
  3b1204:	edd97a00 	flds	s15, [r9]
  3b1208:	e28ded13 	add	lr, sp, #1216	; 0x4c0
  3b120c:	edcd7a6c 	fsts	s15, [sp, #432]
  3b1210:	e28d1d13 	add	r1, sp, #1216	; 0x4c0
  3b1214:	e28cc004 	add	ip, ip, #4	; 0x4
  3b1218:	e28ee008 	add	lr, lr, #8	; 0x8
  3b121c:	e281100c 	add	r1, r1, #12	; 0xc
  3b1220:	e28bb004 	add	fp, fp, #4	; 0x4
  3b1224:	eddb7a00 	flds	s15, [fp]
  3b1228:	edcd7a6d 	fsts	s15, [sp, #436]
  3b122c:	eddc7a00 	flds	s15, [ip]
  3b1230:	edcd7a6e 	fsts	s15, [sp, #440]
  3b1234:	edde7a00 	flds	s15, [lr]
  3b1238:	edcd7a6f 	fsts	s15, [sp, #444]
  3b123c:	edd17a00 	flds	s15, [r1]
  3b1240:	edcd7a70 	fsts	s15, [sp, #448]
  3b1244:	ebfff0c3 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b1248:	e5963000 	ldr	r3, [r6]
  3b124c:	e28d0e4b 	add	r0, sp, #1200	; 0x4b0
  3b1250:	e28d8e4b 	add	r8, sp, #1200	; 0x4b0
  3b1254:	e1a01003 	mov	r1, r3
  3b1258:	e2800008 	add	r0, r0, #8	; 0x8
  3b125c:	e5933000 	ldr	r3, [r3]
  3b1260:	ee18ba10 	fmrs	fp, s16
  3b1264:	e1a0e00f 	mov	lr, pc
  3b1268:	e593f06c 	ldr	pc, [r3, #108]
  3b126c:	e28d2e4a 	add	r2, sp, #1184	; 0x4a0
  3b1270:	e28d0e4a 	add	r0, sp, #1184	; 0x4a0
  3b1274:	e1a01004 	mov	r1, r4
  3b1278:	e282200c 	add	r2, r2, #12	; 0xc
  3b127c:	e28d3e4b 	add	r3, sp, #1200	; 0x4b0
  3b1280:	e2833008 	add	r3, r3, #8	; 0x8
  3b1284:	e288800c 	add	r8, r8, #12	; 0xc
  3b1288:	edd37a00 	flds	s15, [r3]
  3b128c:	e28d9d13 	add	r9, sp, #1216	; 0x4c0
  3b1290:	edcd7abc 	fsts	s15, [sp, #752]
  3b1294:	e58db4ac 	str	fp, [sp, #1196]
  3b1298:	edd87a00 	flds	s15, [r8]
  3b129c:	e58db4b0 	str	fp, [sp, #1200]
  3b12a0:	edcd7abd 	fsts	s15, [sp, #756]
  3b12a4:	e58db4b4 	str	fp, [sp, #1204]
  3b12a8:	edd97a00 	flds	s15, [r9]
  3b12ac:	edcd7abe 	fsts	s15, [sp, #760]
  3b12b0:	eb010d6e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b12b4:	e28d2e49 	add	r2, sp, #1168	; 0x490
  3b12b8:	e28d0d12 	add	r0, sp, #1152	; 0x480
  3b12bc:	e2822004 	add	r2, r2, #4	; 0x4
  3b12c0:	e1a01004 	mov	r1, r4
  3b12c4:	e2800008 	add	r0, r0, #8	; 0x8
  3b12c8:	e58db494 	str	fp, [sp, #1172]
  3b12cc:	e28d8e49 	add	r8, sp, #1168	; 0x490
  3b12d0:	e58db498 	str	fp, [sp, #1176]
  3b12d4:	ee189a90 	fmrs	r9, s17
  3b12d8:	e58db49c 	str	fp, [sp, #1180]
  3b12dc:	eb010d2d 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b12e0:	e1a00007 	mov	r0, r7
  3b12e4:	e28dee4a 	add	lr, sp, #1184	; 0x4a0
  3b12e8:	e28d1e4a 	add	r1, sp, #1184	; 0x4a0
  3b12ec:	e28d2d12 	add	r2, sp, #1152	; 0x480
  3b12f0:	e28d3d12 	add	r3, sp, #1152	; 0x480
  3b12f4:	e28dce4a 	add	ip, sp, #1184	; 0x4a0
  3b12f8:	e28ee004 	add	lr, lr, #4	; 0x4
  3b12fc:	eddc7a00 	flds	s15, [ip]
  3b1300:	e2822008 	add	r2, r2, #8	; 0x8
  3b1304:	edcd7a6b 	fsts	s15, [sp, #428]
  3b1308:	e2811008 	add	r1, r1, #8	; 0x8
  3b130c:	edde7a00 	flds	s15, [lr]
  3b1310:	e283300c 	add	r3, r3, #12	; 0xc
  3b1314:	edcd7a6c 	fsts	s15, [sp, #432]
  3b1318:	edd17a00 	flds	s15, [r1]
  3b131c:	edcd7a6d 	fsts	s15, [sp, #436]
  3b1320:	edd27a00 	flds	s15, [r2]
  3b1324:	edcd7a6e 	fsts	s15, [sp, #440]
  3b1328:	edd37a00 	flds	s15, [r3]
  3b132c:	edcd7a6f 	fsts	s15, [sp, #444]
  3b1330:	edd87a00 	flds	s15, [r8]
  3b1334:	edcd7a70 	fsts	s15, [sp, #448]
  3b1338:	ebfff086 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b133c:	e5963000 	ldr	r3, [r6]
  3b1340:	e59d0040 	ldr	r0, [sp, #64]
  3b1344:	ee188a10 	fmrs	r8, s16
  3b1348:	e1a01003 	mov	r1, r3
  3b134c:	e5933000 	ldr	r3, [r3]
  3b1350:	e1a0e00f 	mov	lr, pc
  3b1354:	e593f06c 	ldr	pc, [r3, #108]
  3b1358:	e28d0e46 	add	r0, sp, #1120	; 0x460
  3b135c:	e59d1040 	ldr	r1, [sp, #64]
  3b1360:	e2800004 	add	r0, r0, #4	; 0x4
  3b1364:	e28d2e47 	add	r2, sp, #1136	; 0x470
  3b1368:	eddf7aa7 	flds	s15, [pc, #668]
  3b136c:	e58d9474 	str	r9, [sp, #1140]
  3b1370:	ee17ba90 	fmrs	fp, s15
  3b1374:	e58d9470 	str	r9, [sp, #1136]
  3b1378:	e28d9d11 	add	r9, sp, #1088	; 0x440
  3b137c:	e58db478 	str	fp, [sp, #1144]
  3b1380:	eb010d04 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b1384:	e28d0d11 	add	r0, sp, #1088	; 0x440
  3b1388:	e28d2e45 	add	r2, sp, #1104	; 0x450
  3b138c:	e280000c 	add	r0, r0, #12	; 0xc
  3b1390:	e1a01004 	mov	r1, r4
  3b1394:	e2822008 	add	r2, r2, #8	; 0x8
  3b1398:	e28dce46 	add	ip, sp, #1120	; 0x460
  3b139c:	e28dee46 	add	lr, sp, #1120	; 0x460
  3b13a0:	e28d3e46 	add	r3, sp, #1120	; 0x460
  3b13a4:	e283300c 	add	r3, r3, #12	; 0xc
  3b13a8:	e28cc004 	add	ip, ip, #4	; 0x4
  3b13ac:	e28ee008 	add	lr, lr, #8	; 0x8
  3b13b0:	eddc7a00 	flds	s15, [ip]
  3b13b4:	e58d8458 	str	r8, [sp, #1112]
  3b13b8:	edcd7abc 	fsts	s15, [sp, #752]
  3b13bc:	e58d845c 	str	r8, [sp, #1116]
  3b13c0:	edde7a00 	flds	s15, [lr]
  3b13c4:	e58d8460 	str	r8, [sp, #1120]
  3b13c8:	edcd7abd 	fsts	s15, [sp, #756]
  3b13cc:	edd37a00 	flds	s15, [r3]
  3b13d0:	edcd7abe 	fsts	s15, [sp, #760]
  3b13d4:	eb010d25 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b13d8:	e28d0e43 	add	r0, sp, #1072	; 0x430
  3b13dc:	e1a01004 	mov	r1, r4
  3b13e0:	e28d2d11 	add	r2, sp, #1088	; 0x440
  3b13e4:	e2800004 	add	r0, r0, #4	; 0x4
  3b13e8:	e58d8448 	str	r8, [sp, #1096]
  3b13ec:	e58d8440 	str	r8, [sp, #1088]
  3b13f0:	e289900c 	add	r9, r9, #12	; 0xc
  3b13f4:	e58d8444 	str	r8, [sp, #1092]
  3b13f8:	eb010ce6 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3b13fc:	edd97a00 	flds	s15, [r9]
  3b1400:	e1a00007 	mov	r0, r7
  3b1404:	edcd7a6b 	fsts	s15, [sp, #428]
  3b1408:	e28dce45 	add	ip, sp, #1104	; 0x450
  3b140c:	e28dee43 	add	lr, sp, #1072	; 0x430
  3b1410:	e28d1e43 	add	r1, sp, #1072	; 0x430
  3b1414:	e28d2e43 	add	r2, sp, #1072	; 0x430
  3b1418:	e28cc004 	add	ip, ip, #4	; 0x4
  3b141c:	e28ee004 	add	lr, lr, #4	; 0x4
  3b1420:	e2811008 	add	r1, r1, #8	; 0x8
  3b1424:	e282200c 	add	r2, r2, #12	; 0xc
  3b1428:	e28dbe45 	add	fp, sp, #1104	; 0x450
  3b142c:	eddb7a00 	flds	s15, [fp]
  3b1430:	edcd7a6c 	fsts	s15, [sp, #432]
  3b1434:	eddc7a00 	flds	s15, [ip]
  3b1438:	edcd7a6d 	fsts	s15, [sp, #436]
  3b143c:	edde7a00 	flds	s15, [lr]
  3b1440:	edcd7a6e 	fsts	s15, [sp, #440]
  3b1444:	edd17a00 	flds	s15, [r1]
  3b1448:	edcd7a6f 	fsts	s15, [sp, #444]
  3b144c:	edd27a00 	flds	s15, [r2]
  3b1450:	edcd7a70 	fsts	s15, [sp, #448]
  3b1454:	ebfff03f 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b1458:	e5963000 	ldr	r3, [r6]
  3b145c:	e1a00003 	mov	r0, r3
  3b1460:	e5933000 	ldr	r3, [r3]
  3b1464:	e1a0e00f 	mov	lr, pc
  3b1468:	e593f0bc 	ldr	pc, [r3, #188]
  3b146c:	ebfff039 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b1470:	e28d4e1b 	add	r4, sp, #432	; 0x1b0
  3b1474:	e28dbe5b 	add	fp, sp, #1456	; 0x5b0
  3b1478:	e2444004 	sub	r4, r4, #4	; 0x4
  3b147c:	e3e08000 	mvn	r8, #0	; 0x0
  3b1480:	e1a06004 	mov	r6, r4
  3b1484:	e3a09000 	mov	r9, #0	; 0x0
  3b1488:	e28bb008 	add	fp, fp, #8	; 0x8
  3b148c:	ed9f8a5f 	flds	s16, [pc, #380]
  3b1490:	eddf8a5f 	flds	s17, [pc, #380]
  3b1494:	ea00000b 	b	3b14c8 <_ZN9GS3DStuff4drawEv+0x3d40>
  3b1498:	e1c301d8 	ldrd	r0, [r3, #24]
  3b149c:	e1a02000 	mov	r2, r0
  3b14a0:	e1a03001 	mov	r3, r1
  3b14a4:	e3a00002 	mov	r0, #2	; 0x2
  3b14a8:	e3a01000 	mov	r1, #0	; 0x0
  3b14ac:	e0022000 	and	r2, r2, r0
  3b14b0:	e0033001 	and	r3, r3, r1
  3b14b4:	e1921003 	orrs	r1, r2, r3
  3b14b8:	1a000047 	bne	3b15dc <_ZN9GS3DStuff4drawEv+0x3e54>
  3b14bc:	e1a00007 	mov	r0, r7
  3b14c0:	ebfff024 	bl	3ad558 <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEE>
  3b14c4:	e5955014 	ldr	r5, [r5, #20]
  3b14c8:	e3550000 	cmp	r5, #0	; 0x0
  3b14cc:	e1a07004 	mov	r7, r4
  3b14d0:	0afff0f8 	beq	3ad8b8 <_ZN9GS3DStuff4drawEv+0x130>
  3b14d4:	ed8d8a6b 	fsts	s16, [sp, #428]
  3b14d8:	ed8d8a6c 	fsts	s16, [sp, #432]
  3b14dc:	ed8d8a6d 	fsts	s16, [sp, #436]
  3b14e0:	edcd8a6e 	fsts	s17, [sp, #440]
  3b14e4:	edcd8a6f 	fsts	s17, [sp, #444]
  3b14e8:	edcd8a70 	fsts	s17, [sp, #448]
  3b14ec:	e595304c 	ldr	r3, [r5, #76]
  3b14f0:	e5d32020 	ldrb	r2, [r3, #32]
  3b14f4:	e3520000 	cmp	r2, #0	; 0x0
  3b14f8:	0affffe6 	beq	3b1498 <_ZN9GS3DStuff4drawEv+0x3d10>
  3b14fc:	e28500a0 	add	r0, r5, #160	; 0xa0
  3b1500:	e1a07006 	mov	r7, r6
  3b1504:	eb00cc7e 	bl	3e4704 <_ZNK13CollisionMesh7getAABBEv>
  3b1508:	e1a0100b 	mov	r1, fp
  3b150c:	e1a03000 	mov	r3, r0
  3b1510:	e1a00006 	mov	r0, r6
  3b1514:	edd37a00 	flds	s15, [r3]
  3b1518:	edcd7a6b 	fsts	s15, [sp, #428]
  3b151c:	edd37a01 	flds	s15, [r3, #4]
  3b1520:	edcd7a6c 	fsts	s15, [sp, #432]
  3b1524:	edd37a02 	flds	s15, [r3, #8]
  3b1528:	edcd7a6d 	fsts	s15, [sp, #436]
  3b152c:	edd37a03 	flds	s15, [r3, #12]
  3b1530:	edcd7a6e 	fsts	s15, [sp, #440]
  3b1534:	edd37a04 	flds	s15, [r3, #16]
  3b1538:	edcd7a6f 	fsts	s15, [sp, #444]
  3b153c:	edd37a05 	flds	s15, [r3, #20]
  3b1540:	e5cd85b8 	strb	r8, [sp, #1464]
  3b1544:	edcd7a70 	fsts	s15, [sp, #448]
  3b1548:	e5cd95b9 	strb	r9, [sp, #1465]
  3b154c:	e5cd95ba 	strb	r9, [sp, #1466]
  3b1550:	e5cd85bb 	strb	r8, [sp, #1467]
  3b1554:	ebffef8c 	bl	3ad38c <_ZN9GS3DStuff7drawBoxERKN6glitch4core8aabbox3dIfEERKNS0_5video6SColorE>
  3b1558:	e1a00005 	mov	r0, r5
  3b155c:	eb09a65e 	bl	61aedc <_ZN7Vehicle7getMeshEv>
  3b1560:	e5903000 	ldr	r3, [r0]
  3b1564:	e1a0e00f 	mov	lr, pc
  3b1568:	e593f048 	ldr	pc, [r3, #72]
  3b156c:	edd07a00 	flds	s15, [r0]
  3b1570:	edcd7a6b 	fsts	s15, [sp, #428]
  3b1574:	edd07a01 	flds	s15, [r0, #4]
  3b1578:	edcd7a6c 	fsts	s15, [sp, #432]
  3b157c:	edd07a02 	flds	s15, [r0, #8]
  3b1580:	edcd7a6d 	fsts	s15, [sp, #436]
  3b1584:	edd07a03 	flds	s15, [r0, #12]
  3b1588:	edcd7a6e 	fsts	s15, [sp, #440]
  3b158c:	edd07a04 	flds	s15, [r0, #16]
  3b1590:	edcd7a6f 	fsts	s15, [sp, #444]
  3b1594:	edd07a05 	flds	s15, [r0, #20]
  3b1598:	edcd7a70 	fsts	s15, [sp, #448]
  3b159c:	eaffffc6 	b	3b14bc <_ZN9GS3DStuff4drawEv+0x3d34>
  3b15a0:	e59f4070 	ldr	r4, [pc, #112]	; 3b1618 <_ZN9GS3DStuff4drawEv+0x3e90>
  3b15a4:	e59db02c 	ldr	fp, [sp, #44]
  3b15a8:	e59fa06c 	ldr	sl, [pc, #108]	; 3b161c <_ZN9GS3DStuff4drawEv+0x3e94>
  3b15ac:	e79b3004 	ldr	r3, [fp, r4]
  3b15b0:	e5d33000 	ldrb	r3, [r3]
  3b15b4:	e3530000 	cmp	r3, #0	; 0x0
  3b15b8:	1afff089 	bne	3ad7e4 <_ZN9GS3DStuff4drawEv+0x5c>
  3b15bc:	e59fa058 	ldr	sl, [pc, #88]	; 3b161c <_ZN9GS3DStuff4drawEv+0x3e94>
  3b15c0:	e59dc02c 	ldr	ip, [sp, #44]
  3b15c4:	e79c300a 	ldr	r3, [ip, sl]
  3b15c8:	e5d33000 	ldrb	r3, [r3]
  3b15cc:	e3530000 	cmp	r3, #0	; 0x0
  3b15d0:	058d307c 	streq	r3, [sp, #124]
  3b15d4:	0afff0ae 	beq	3ad894 <_ZN9GS3DStuff4drawEv+0x10c>
  3b15d8:	eafff081 	b	3ad7e4 <_ZN9GS3DStuff4drawEv+0x5c>
  3b15dc:	e5953000 	ldr	r3, [r5]
  3b15e0:	e1a00005 	mov	r0, r5
  3b15e4:	e1a0e00f 	mov	lr, pc
  3b15e8:	e593f08c 	ldr	pc, [r3, #140]
  3b15ec:	e1a07004 	mov	r7, r4
  3b15f0:	e59030a4 	ldr	r3, [r0, #164]
  3b15f4:	e5933000 	ldr	r3, [r3]
  3b15f8:	e1a00003 	mov	r0, r3
  3b15fc:	e5933000 	ldr	r3, [r3]
  3b1600:	e1a0e00f 	mov	lr, pc
  3b1604:	e593f0bc 	ldr	pc, [r3, #188]
  3b1608:	eaffffd7 	b	3b156c <_ZN9GS3DStuff4drawEv+0x3de4>
  3b160c:	c2c80000 	.word	0xc2c80000
  3b1610:	7f7fffff 	.word	0x7f7fffff
  3b1614:	ff7fffff 	.word	0xff7fffff
  3b1618:	00004af8 	.word	0x00004af8
  3b161c:	00000bf0 	.word	0x00000bf0
