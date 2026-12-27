/* _ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE
 * GS3DStuff::drawAABB(b2AABB const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4252
 * Address: 0x003b2a3c  Size: 0x388
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 4252
 * Status: analysis listing
 */

003b2a3c <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>:
  3b2a3c:	e92d4030 	push	{r4, r5, lr}
  3b2a40:	ed2d8b02 	vstmdb	sp!, {d8}
  3b2a44:	ed9f8add 	flds	s16, [pc, #884]
  3b2a48:	ed907a05 	flds	s14, [r0, #20]
  3b2a4c:	ee277a08 	fmuls	s14, s14, s16
  3b2a50:	e24ddf49 	sub	sp, sp, #292	; 0x124
  3b2a54:	edd07a01 	flds	s15, [r0, #4]
  3b2a58:	edd06a03 	flds	s13, [r0, #12]
  3b2a5c:	e1a05001 	mov	r5, r1
  3b2a60:	e1a04000 	mov	r4, r0
  3b2a64:	e28d1f42 	add	r1, sp, #264	; 0x108
  3b2a68:	e1a02005 	mov	r2, r5
  3b2a6c:	ee276a88 	fmuls	s12, s15, s16
  3b2a70:	edd07a00 	flds	s15, [r0]
  3b2a74:	ed8d7a44 	fsts	s14, [sp, #272]
  3b2a78:	ed8d7a47 	fsts	s14, [sp, #284]
  3b2a7c:	e28d0f45 	add	r0, sp, #276	; 0x114
  3b2a80:	ee677a88 	fmuls	s15, s15, s16
  3b2a84:	ed8d6a46 	fsts	s12, [sp, #280]
  3b2a88:	ee267a88 	fmuls	s14, s13, s16
  3b2a8c:	edcd7a42 	fsts	s15, [sp, #264]
  3b2a90:	edcd7a45 	fsts	s15, [sp, #276]
  3b2a94:	ed8d7a43 	fsts	s14, [sp, #268]
  3b2a98:	eb000259 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2a9c:	edd47a01 	flds	s15, [r4, #4]
  3b2aa0:	ee277a88 	fmuls	s14, s15, s16
  3b2aa4:	edd47a05 	flds	s15, [r4, #20]
  3b2aa8:	ed946a00 	flds	s12, [r4]
  3b2aac:	edd46a02 	flds	s13, [r4, #8]
  3b2ab0:	e28d00fc 	add	r0, sp, #252	; 0xfc
  3b2ab4:	e28d10f0 	add	r1, sp, #240	; 0xf0
  3b2ab8:	e1a02005 	mov	r2, r5
  3b2abc:	ee677a88 	fmuls	s15, s15, s16
  3b2ac0:	ed8d7a3d 	fsts	s14, [sp, #244]
  3b2ac4:	ed8d7a40 	fsts	s14, [sp, #256]
  3b2ac8:	edcd7a3e 	fsts	s15, [sp, #248]
  3b2acc:	ee267a08 	fmuls	s14, s12, s16
  3b2ad0:	edcd7a41 	fsts	s15, [sp, #260]
  3b2ad4:	ee667a88 	fmuls	s15, s13, s16
  3b2ad8:	ed8d7a3f 	fsts	s14, [sp, #252]
  3b2adc:	edcd7a3c 	fsts	s15, [sp, #240]
  3b2ae0:	eb000247 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2ae4:	ed947a05 	flds	s14, [r4, #20]
  3b2ae8:	ee277a08 	fmuls	s14, s14, s16
  3b2aec:	edd47a03 	flds	s15, [r4, #12]
  3b2af0:	edd46a01 	flds	s13, [r4, #4]
  3b2af4:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3b2af8:	e28d10d8 	add	r1, sp, #216	; 0xd8
  3b2afc:	e1a02005 	mov	r2, r5
  3b2b00:	ee276a88 	fmuls	s12, s15, s16
  3b2b04:	edd47a02 	flds	s15, [r4, #8]
  3b2b08:	ed8d7a38 	fsts	s14, [sp, #224]
  3b2b0c:	ed8d7a3b 	fsts	s14, [sp, #236]
  3b2b10:	ee677a88 	fmuls	s15, s15, s16
  3b2b14:	ed8d6a3a 	fsts	s12, [sp, #232]
  3b2b18:	ee267a88 	fmuls	s14, s13, s16
  3b2b1c:	edcd7a36 	fsts	s15, [sp, #216]
  3b2b20:	edcd7a39 	fsts	s15, [sp, #228]
  3b2b24:	ed8d7a37 	fsts	s14, [sp, #220]
  3b2b28:	eb000235 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2b2c:	edd47a03 	flds	s15, [r4, #12]
  3b2b30:	ee277a88 	fmuls	s14, s15, s16
  3b2b34:	edd47a05 	flds	s15, [r4, #20]
  3b2b38:	ed946a02 	flds	s12, [r4, #8]
  3b2b3c:	edd46a00 	flds	s13, [r4]
  3b2b40:	e28d00cc 	add	r0, sp, #204	; 0xcc
  3b2b44:	e28d10c0 	add	r1, sp, #192	; 0xc0
  3b2b48:	e1a02005 	mov	r2, r5
  3b2b4c:	ee677a88 	fmuls	s15, s15, s16
  3b2b50:	ed8d7a31 	fsts	s14, [sp, #196]
  3b2b54:	ed8d7a34 	fsts	s14, [sp, #208]
  3b2b58:	edcd7a32 	fsts	s15, [sp, #200]
  3b2b5c:	ee267a08 	fmuls	s14, s12, s16
  3b2b60:	edcd7a35 	fsts	s15, [sp, #212]
  3b2b64:	ee667a88 	fmuls	s15, s13, s16
  3b2b68:	ed8d7a33 	fsts	s14, [sp, #204]
  3b2b6c:	edcd7a30 	fsts	s15, [sp, #192]
  3b2b70:	eb000223 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2b74:	ed947a04 	flds	s14, [r4, #16]
  3b2b78:	ee277a08 	fmuls	s14, s14, s16
  3b2b7c:	edd47a01 	flds	s15, [r4, #4]
  3b2b80:	edd46a03 	flds	s13, [r4, #12]
  3b2b84:	e28d00b4 	add	r0, sp, #180	; 0xb4
  3b2b88:	e28d10a8 	add	r1, sp, #168	; 0xa8
  3b2b8c:	e1a02005 	mov	r2, r5
  3b2b90:	ee276a88 	fmuls	s12, s15, s16
  3b2b94:	edd47a00 	flds	s15, [r4]
  3b2b98:	ed8d7a2c 	fsts	s14, [sp, #176]
  3b2b9c:	ed8d7a2f 	fsts	s14, [sp, #188]
  3b2ba0:	ee677a88 	fmuls	s15, s15, s16
  3b2ba4:	ed8d6a2e 	fsts	s12, [sp, #184]
  3b2ba8:	ee267a88 	fmuls	s14, s13, s16
  3b2bac:	edcd7a2a 	fsts	s15, [sp, #168]
  3b2bb0:	edcd7a2d 	fsts	s15, [sp, #180]
  3b2bb4:	ed8d7a2b 	fsts	s14, [sp, #172]
  3b2bb8:	eb000211 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2bbc:	edd47a01 	flds	s15, [r4, #4]
  3b2bc0:	ee277a88 	fmuls	s14, s15, s16
  3b2bc4:	edd47a04 	flds	s15, [r4, #16]
  3b2bc8:	ed946a00 	flds	s12, [r4]
  3b2bcc:	edd46a02 	flds	s13, [r4, #8]
  3b2bd0:	e28d009c 	add	r0, sp, #156	; 0x9c
  3b2bd4:	e28d1090 	add	r1, sp, #144	; 0x90
  3b2bd8:	e1a02005 	mov	r2, r5
  3b2bdc:	ee677a88 	fmuls	s15, s15, s16
  3b2be0:	ed8d7a25 	fsts	s14, [sp, #148]
  3b2be4:	ed8d7a28 	fsts	s14, [sp, #160]
  3b2be8:	edcd7a26 	fsts	s15, [sp, #152]
  3b2bec:	ee267a08 	fmuls	s14, s12, s16
  3b2bf0:	edcd7a29 	fsts	s15, [sp, #164]
  3b2bf4:	ee667a88 	fmuls	s15, s13, s16
  3b2bf8:	ed8d7a27 	fsts	s14, [sp, #156]
  3b2bfc:	edcd7a24 	fsts	s15, [sp, #144]
  3b2c00:	eb0001ff 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2c04:	ed947a04 	flds	s14, [r4, #16]
  3b2c08:	ee277a08 	fmuls	s14, s14, s16
  3b2c0c:	edd47a03 	flds	s15, [r4, #12]
  3b2c10:	edd46a01 	flds	s13, [r4, #4]
  3b2c14:	e28d0084 	add	r0, sp, #132	; 0x84
  3b2c18:	e28d1078 	add	r1, sp, #120	; 0x78
  3b2c1c:	e1a02005 	mov	r2, r5
  3b2c20:	ee276a88 	fmuls	s12, s15, s16
  3b2c24:	edd47a02 	flds	s15, [r4, #8]
  3b2c28:	ed8d7a20 	fsts	s14, [sp, #128]
  3b2c2c:	ed8d7a23 	fsts	s14, [sp, #140]
  3b2c30:	ee677a88 	fmuls	s15, s15, s16
  3b2c34:	ed8d6a22 	fsts	s12, [sp, #136]
  3b2c38:	ee267a88 	fmuls	s14, s13, s16
  3b2c3c:	edcd7a1e 	fsts	s15, [sp, #120]
  3b2c40:	edcd7a21 	fsts	s15, [sp, #132]
  3b2c44:	ed8d7a1f 	fsts	s14, [sp, #124]
  3b2c48:	eb0001ed 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2c4c:	edd47a03 	flds	s15, [r4, #12]
  3b2c50:	ee277a88 	fmuls	s14, s15, s16
  3b2c54:	edd47a04 	flds	s15, [r4, #16]
  3b2c58:	ed946a02 	flds	s12, [r4, #8]
  3b2c5c:	edd46a00 	flds	s13, [r4]
  3b2c60:	e28d006c 	add	r0, sp, #108	; 0x6c
  3b2c64:	e28d1060 	add	r1, sp, #96	; 0x60
  3b2c68:	e1a02005 	mov	r2, r5
  3b2c6c:	ee677a88 	fmuls	s15, s15, s16
  3b2c70:	ed8d7a19 	fsts	s14, [sp, #100]
  3b2c74:	ed8d7a1c 	fsts	s14, [sp, #112]
  3b2c78:	edcd7a1a 	fsts	s15, [sp, #104]
  3b2c7c:	ee267a08 	fmuls	s14, s12, s16
  3b2c80:	edcd7a1d 	fsts	s15, [sp, #116]
  3b2c84:	ee667a88 	fmuls	s15, s13, s16
  3b2c88:	ed8d7a1b 	fsts	s14, [sp, #108]
  3b2c8c:	edcd7a18 	fsts	s15, [sp, #96]
  3b2c90:	eb0001db 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2c94:	edd47a01 	flds	s15, [r4, #4]
  3b2c98:	ee277a88 	fmuls	s14, s15, s16
  3b2c9c:	edd47a00 	flds	s15, [r4]
  3b2ca0:	ed946a04 	flds	s12, [r4, #16]
  3b2ca4:	edd46a05 	flds	s13, [r4, #20]
  3b2ca8:	e28d0054 	add	r0, sp, #84	; 0x54
  3b2cac:	e28d1048 	add	r1, sp, #72	; 0x48
  3b2cb0:	e1a02005 	mov	r2, r5
  3b2cb4:	ee677a88 	fmuls	s15, s15, s16
  3b2cb8:	ed8d7a13 	fsts	s14, [sp, #76]
  3b2cbc:	ed8d7a16 	fsts	s14, [sp, #88]
  3b2cc0:	edcd7a12 	fsts	s15, [sp, #72]
  3b2cc4:	ee267a08 	fmuls	s14, s12, s16
  3b2cc8:	edcd7a15 	fsts	s15, [sp, #84]
  3b2ccc:	ee667a88 	fmuls	s15, s13, s16
  3b2cd0:	ed8d7a17 	fsts	s14, [sp, #92]
  3b2cd4:	edcd7a14 	fsts	s15, [sp, #80]
  3b2cd8:	eb0001c9 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2cdc:	edd47a03 	flds	s15, [r4, #12]
  3b2ce0:	ee277a88 	fmuls	s14, s15, s16
  3b2ce4:	edd47a02 	flds	s15, [r4, #8]
  3b2ce8:	ed946a04 	flds	s12, [r4, #16]
  3b2cec:	edd46a05 	flds	s13, [r4, #20]
  3b2cf0:	e28d003c 	add	r0, sp, #60	; 0x3c
  3b2cf4:	e28d1030 	add	r1, sp, #48	; 0x30
  3b2cf8:	e1a02005 	mov	r2, r5
  3b2cfc:	ee677a88 	fmuls	s15, s15, s16
  3b2d00:	ed8d7a0d 	fsts	s14, [sp, #52]
  3b2d04:	ed8d7a10 	fsts	s14, [sp, #64]
  3b2d08:	edcd7a0c 	fsts	s15, [sp, #48]
  3b2d0c:	ee267a08 	fmuls	s14, s12, s16
  3b2d10:	edcd7a0f 	fsts	s15, [sp, #60]
  3b2d14:	ee667a88 	fmuls	s15, s13, s16
  3b2d18:	ed8d7a11 	fsts	s14, [sp, #68]
  3b2d1c:	edcd7a0e 	fsts	s15, [sp, #56]
  3b2d20:	eb0001b7 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2d24:	edd47a03 	flds	s15, [r4, #12]
  3b2d28:	ee277a88 	fmuls	s14, s15, s16
  3b2d2c:	edd47a00 	flds	s15, [r4]
  3b2d30:	ed946a04 	flds	s12, [r4, #16]
  3b2d34:	edd46a05 	flds	s13, [r4, #20]
  3b2d38:	e28d0024 	add	r0, sp, #36	; 0x24
  3b2d3c:	e28d1018 	add	r1, sp, #24	; 0x18
  3b2d40:	e1a02005 	mov	r2, r5
  3b2d44:	ee677a88 	fmuls	s15, s15, s16
  3b2d48:	ed8d7a07 	fsts	s14, [sp, #28]
  3b2d4c:	ed8d7a0a 	fsts	s14, [sp, #40]
  3b2d50:	edcd7a06 	fsts	s15, [sp, #24]
  3b2d54:	ee267a08 	fmuls	s14, s12, s16
  3b2d58:	edcd7a09 	fsts	s15, [sp, #36]
  3b2d5c:	ee667a88 	fmuls	s15, s13, s16
  3b2d60:	ed8d7a0b 	fsts	s14, [sp, #44]
  3b2d64:	edcd7a08 	fsts	s15, [sp, #32]
  3b2d68:	eb0001a5 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2d6c:	ed947a01 	flds	s14, [r4, #4]
  3b2d70:	ee277a08 	fmuls	s14, s14, s16
  3b2d74:	edd47a05 	flds	s15, [r4, #20]
  3b2d78:	edd46a04 	flds	s13, [r4, #16]
  3b2d7c:	e1a02005 	mov	r2, r5
  3b2d80:	e28d000c 	add	r0, sp, #12	; 0xc
  3b2d84:	e1a0100d 	mov	r1, sp
  3b2d88:	ee276a88 	fmuls	s12, s15, s16
  3b2d8c:	edd47a02 	flds	s15, [r4, #8]
  3b2d90:	ed8d7a01 	fsts	s14, [sp, #4]
  3b2d94:	ed8d7a04 	fsts	s14, [sp, #16]
  3b2d98:	ee677a88 	fmuls	s15, s15, s16
  3b2d9c:	ed8d6a02 	fsts	s12, [sp, #8]
  3b2da0:	ee267a88 	fmuls	s14, s13, s16
  3b2da4:	edcd7a00 	fsts	s15, [sp]
  3b2da8:	edcd7a03 	fsts	s15, [sp, #12]
  3b2dac:	ed8d7a05 	fsts	s14, [sp, #20]
  3b2db0:	eb000193 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2db4:	e28ddf49 	add	sp, sp, #292	; 0x124
  3b2db8:	ecbd8b02 	vldmia	sp!, {d8}
  3b2dbc:	e8bd8030 	pop	{r4, r5, pc}
  3b2dc0:	42c80000 	.word	0x42c80000
