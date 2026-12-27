/* _ZN11SSegmentExt8LoadBodyEv
 * SSegmentExt::LoadBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22215
 * Address: 0x0052dcfc  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22215
 * Status: analysis listing
 */

0052dcfc <_ZN11SSegmentExt8LoadBodyEv>:
  52dcfc:	e59f30fc 	ldr	r3, [pc, #252]	; 52de00 <_ZN11SSegmentExt8LoadBodyEv+0x104>
  52dd00:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  52dd04:	e79f3003 	ldr	r3, [pc, r3]
  52dd08:	e1a08000 	mov	r8, r0
  52dd0c:	e590101c 	ldr	r1, [r0, #28]
  52dd10:	e5930000 	ldr	r0, [r3]
  52dd14:	eb10f7f8 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  52dd18:	e598501c 	ldr	r5, [r8, #28]
  52dd1c:	e285703c 	add	r7, r5, #60	; 0x3c
  52dd20:	e5880018 	str	r0, [r8, #24]
  52dd24:	e595303c 	ldr	r3, [r5, #60]
  52dd28:	e5952040 	ldr	r2, [r5, #64]
  52dd2c:	e0632002 	rsb	r2, r3, r2
  52dd30:	e1b02122 	lsrs	r2, r2, #2
  52dd34:	0a000025 	beq	52ddd0 <_ZN11SSegmentExt8LoadBodyEv+0xd4>
  52dd38:	e3a04000 	mov	r4, #0	; 0x0
  52dd3c:	e1a06004 	mov	r6, r4
  52dd40:	e1a0a004 	mov	sl, r4
  52dd44:	ea000001 	b	52dd50 <_ZN11SSegmentExt8LoadBodyEv+0x54>
  52dd48:	e5980018 	ldr	r0, [r8, #24]
  52dd4c:	e595303c 	ldr	r3, [r5, #60]
  52dd50:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  52dd54:	e1a09104 	lsl	r9, r4, #2
  52dd58:	eb10eee1 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  52dd5c:	e595303c 	ldr	r3, [r5, #60]
  52dd60:	e2866001 	add	r6, r6, #1	; 0x1
  52dd64:	e0831009 	add	r1, r3, r9
  52dd68:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  52dd6c:	e5932004 	ldr	r2, [r3, #4]
  52dd70:	e2520000 	subs	r0, r2, #0	; 0x0
  52dd74:	0a000005 	beq	52dd90 <_ZN11SSegmentExt8LoadBodyEv+0x94>
  52dd78:	e5923000 	ldr	r3, [r2]
  52dd7c:	e1a0e00f 	mov	lr, pc
  52dd80:	e593f004 	ldr	pc, [r3, #4]
  52dd84:	e595303c 	ldr	r3, [r5, #60]
  52dd88:	e0831009 	add	r1, r3, r9
  52dd8c:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  52dd90:	e2530000 	subs	r0, r3, #0	; 0x0
  52dd94:	e1a04006 	mov	r4, r6
  52dd98:	0a000004 	beq	52ddb0 <_ZN11SSegmentExt8LoadBodyEv+0xb4>
  52dd9c:	e5933000 	ldr	r3, [r3]
  52dda0:	e1a0e00f 	mov	lr, pc
  52dda4:	e593f004 	ldr	pc, [r3, #4]
  52dda8:	e595103c 	ldr	r1, [r5, #60]
  52ddac:	e0811009 	add	r1, r1, r9
  52ddb0:	e581a000 	str	sl, [r1]
  52ddb4:	e5972004 	ldr	r2, [r7, #4]
  52ddb8:	e5973000 	ldr	r3, [r7]
  52ddbc:	e0633002 	rsb	r3, r3, r2
  52ddc0:	e1560143 	cmp	r6, r3, asr #2
  52ddc4:	3affffdf 	bcc	52dd48 <_ZN11SSegmentExt8LoadBodyEv+0x4c>
  52ddc8:	e598501c 	ldr	r5, [r8, #28]
  52ddcc:	e595303c 	ldr	r3, [r5, #60]
  52ddd0:	e3530000 	cmp	r3, #0	; 0x0
  52ddd4:	e3a01000 	mov	r1, #0	; 0x0
  52ddd8:	e5851044 	str	r1, [r5, #68]
  52dddc:	e585103c 	str	r1, [r5, #60]
  52dde0:	e5851040 	str	r1, [r5, #64]
  52dde4:	0a000001 	beq	52ddf0 <_ZN11SSegmentExt8LoadBodyEv+0xf4>
  52dde8:	e1a00003 	mov	r0, r3
  52ddec:	ebf97963 	bl	38c380 <_Z10CustomFreePvi>
  52ddf0:	e1d830b2 	ldrh	r3, [r8, #2]
  52ddf4:	e3833080 	orr	r3, r3, #128	; 0x80
  52ddf8:	e1c830b2 	strh	r3, [r8, #2]
  52ddfc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  52de00:	009590cc 	.word	0x009590cc
