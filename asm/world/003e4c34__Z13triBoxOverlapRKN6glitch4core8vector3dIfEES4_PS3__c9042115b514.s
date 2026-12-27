/* _Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_
 * triBoxOverlap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15308
 * Address: 0x003e4c34  Size: 0x4b8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:triBoxOverlap
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15308
 * Status: analysis listing
 */

003e4c34 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_>:
  3e4c34:	e92d4070 	push	{r4, r5, r6, lr}
  3e4c38:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3e4c3c:	e282c00c 	add	ip, r2, #12	; 0xc
  3e4c40:	edd06a01 	flds	s13, [r0, #4]
  3e4c44:	edd24a01 	flds	s9, [r2, #4]
  3e4c48:	ed9c9a01 	flds	s18, [ip, #4]
  3e4c4c:	ee744ae6 	fsubs	s9, s9, s13
  3e4c50:	edd07a02 	flds	s15, [r0, #8]
  3e4c54:	ed925a02 	flds	s10, [r2, #8]
  3e4c58:	e2823018 	add	r3, r2, #24	; 0x18
  3e4c5c:	ed938a02 	flds	s16, [r3, #8]
  3e4c60:	eddc9a02 	flds	s19, [ip, #8]
  3e4c64:	edd05a00 	flds	s11, [r0]
  3e4c68:	edd38a01 	flds	s17, [r3, #4]
  3e4c6c:	edd22a06 	flds	s5, [r2, #24]
  3e4c70:	ed924a00 	flds	s8, [r2]
  3e4c74:	ed923a03 	flds	s6, [r2, #12]
  3e4c78:	e24dd050 	sub	sp, sp, #80	; 0x50
  3e4c7c:	ed9f7af6 	flds	s14, [pc, #984]
  3e4c80:	ed8d7a0e 	fsts	s14, [sp, #56]
  3e4c84:	ed8d7a0c 	fsts	s14, [sp, #48]
  3e4c88:	ed8d7a0d 	fsts	s14, [sp, #52]
  3e4c8c:	e1a04001 	mov	r4, r1
  3e4c90:	ee399a66 	fsubs	s18, s18, s13
  3e4c94:	edcd4a10 	fsts	s9, [sp, #64]
  3e4c98:	ee355a67 	fsubs	s10, s10, s15
  3e4c9c:	ee396a64 	fsubs	s12, s18, s9
  3e4ca0:	ed8d5a11 	fsts	s10, [sp, #68]
  3e4ca4:	ee388a67 	fsubs	s16, s16, s15
  3e4ca8:	ed8d6a0a 	fsts	s12, [sp, #40]
  3e4cac:	ee799ae7 	fsubs	s19, s19, s15
  3e4cb0:	ee257a06 	fmuls	s14, s10, s12
  3e4cb4:	ee687a06 	fmuls	s15, s16, s12
  3e4cb8:	ee788ae6 	fsubs	s17, s17, s13
  3e4cbc:	ee796ac5 	fsubs	s13, s19, s10
  3e4cc0:	ee587aa6 	fmscs	s15, s17, s13
  3e4cc4:	edcd6a0b 	fsts	s13, [sp, #44]
  3e4cc8:	ee147aa6 	fmscs	s14, s9, s13
  3e4ccc:	ee344a65 	fsubs	s8, s8, s11
  3e4cd0:	ee333a65 	fsubs	s6, s6, s11
  3e4cd4:	ed8d4a0f 	fsts	s8, [sp, #60]
  3e4cd8:	ee722ae5 	fsubs	s5, s5, s11
  3e4cdc:	ee733a44 	fsubs	s7, s6, s8
  3e4ce0:	ee72aac3 	fsubs	s21, s5, s6
  3e4ce4:	edcd3a09 	fsts	s7, [sp, #36]
  3e4ce8:	ee380ac9 	fsubs	s0, s17, s18
  3e4cec:	edcdaa06 	fsts	s21, [sp, #24]
  3e4cf0:	ee780a69 	fsubs	s1, s16, s19
  3e4cf4:	ed8d0a07 	fsts	s0, [sp, #28]
  3e4cf8:	eeb47ae7 	fcmpes	s14, s15
  3e4cfc:	edcd0a08 	fsts	s1, [sp, #32]
  3e4d00:	ed912a02 	flds	s4, [r1, #8]
  3e4d04:	ed911a01 	flds	s2, [r1, #4]
  3e4d08:	eef1fa10 	fmstat
  3e4d0c:	eeb0aac6 	fabss	s20, s12
  3e4d10:	4ef05a67 	fcpysmi	s11, s15
  3e4d14:	4ef07a47 	fcpysmi	s15, s14
  3e4d18:	4eb07a65 	fcpysmi	s14, s11
  3e4d1c:	ee6a5a02 	fmuls	s11, s20, s4
  3e4d20:	eef01ae6 	fabss	s3, s13
  3e4d24:	ee415a81 	fmacs	s11, s3, s2
  3e4d28:	eef45ae7 	fcmpes	s11, s15
  3e4d2c:	eef1fa10 	fmstat
  3e4d30:	4a0000e9 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4d34:	eef15a65 	fnegs	s11, s11
  3e4d38:	eef45ac7 	fcmpes	s11, s14
  3e4d3c:	eef1fa10 	fmstat
  3e4d40:	ca0000e5 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4d44:	ee257a23 	fmuls	s14, s10, s7
  3e4d48:	edd15a00 	flds	s11, [r1]
  3e4d4c:	ee687a23 	fmuls	s15, s16, s7
  3e4d50:	eef16a66 	fnegs	s13, s13
  3e4d54:	ee467aa2 	fmacs	s15, s13, s5
  3e4d58:	ee067a84 	fmacs	s14, s13, s8
  3e4d5c:	eeb47ae7 	fcmpes	s14, s15
  3e4d60:	eeb0bae3 	fabss	s22, s7
  3e4d64:	eef1fa10 	fmstat
  3e4d68:	4ef06a67 	fcpysmi	s13, s15
  3e4d6c:	4ef07a47 	fcpysmi	s15, s14
  3e4d70:	4eb07a66 	fcpysmi	s14, s13
  3e4d74:	ee6b6a02 	fmuls	s13, s22, s4
  3e4d78:	ee416aa5 	fmacs	s13, s3, s11
  3e4d7c:	eef46ae7 	fcmpes	s13, s15
  3e4d80:	eef1fa10 	fmstat
  3e4d84:	4a0000d4 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4d88:	eef16a66 	fnegs	s13, s13
  3e4d8c:	eef46ac7 	fcmpes	s13, s14
  3e4d90:	eef1fa10 	fmstat
  3e4d94:	ca0000d0 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4d98:	ee287aa3 	fmuls	s14, s17, s7
  3e4d9c:	ee697a23 	fmuls	s15, s18, s7
  3e4da0:	ee127a86 	fmscs	s14, s5, s12
  3e4da4:	ee537a06 	fmscs	s15, s6, s12
  3e4da8:	eeb47ae7 	fcmpes	s14, s15
  3e4dac:	eef1fa10 	fmstat
  3e4db0:	4ef06a67 	fcpysmi	s13, s15
  3e4db4:	4ef07a47 	fcpysmi	s15, s14
  3e4db8:	4eb07a66 	fcpysmi	s14, s13
  3e4dbc:	ee6b6a01 	fmuls	s13, s22, s2
  3e4dc0:	ee4a6a25 	fmacs	s13, s20, s11
  3e4dc4:	eef46ae7 	fcmpes	s13, s15
  3e4dc8:	eef1fa10 	fmstat
  3e4dcc:	4a0000c2 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4dd0:	eef16a66 	fnegs	s13, s13
  3e4dd4:	eef46ac7 	fcmpes	s13, s14
  3e4dd8:	eef1fa10 	fmstat
  3e4ddc:	ca0000be 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4de0:	ee257a00 	fmuls	s14, s10, s0
  3e4de4:	ee687a00 	fmuls	s15, s16, s0
  3e4de8:	ee147aa0 	fmscs	s14, s9, s1
  3e4dec:	ee587aa0 	fmscs	s15, s17, s1
  3e4df0:	eeb47ae7 	fcmpes	s14, s15
  3e4df4:	eef03ac0 	fabss	s7, s0
  3e4df8:	eef1fa10 	fmstat
  3e4dfc:	4ef06a67 	fcpysmi	s13, s15
  3e4e00:	4ef07a47 	fcpysmi	s15, s14
  3e4e04:	4eb07a66 	fcpysmi	s14, s13
  3e4e08:	ee636a82 	fmuls	s13, s7, s4
  3e4e0c:	eeb06ae0 	fabss	s12, s1
  3e4e10:	ee466a01 	fmacs	s13, s12, s2
  3e4e14:	eef47ae6 	fcmpes	s15, s13
  3e4e18:	eef1fa10 	fmstat
  3e4e1c:	ca0000ae 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4e20:	eef16a66 	fnegs	s13, s13
  3e4e24:	eeb47ae6 	fcmpes	s14, s13
  3e4e28:	eef1fa10 	fmstat
  3e4e2c:	4a0000aa 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4e30:	ee257a2a 	fmuls	s14, s10, s21
  3e4e34:	ee687a2a 	fmuls	s15, s16, s21
  3e4e38:	eef10a60 	fnegs	s1, s1
  3e4e3c:	ee407aa2 	fmacs	s15, s1, s5
  3e4e40:	ee007a84 	fmacs	s14, s1, s8
  3e4e44:	eeb47ae7 	fcmpes	s14, s15
  3e4e48:	eef01aea 	fabss	s3, s21
  3e4e4c:	eef1fa10 	fmstat
  3e4e50:	4ef06a67 	fcpysmi	s13, s15
  3e4e54:	4ef07a47 	fcpysmi	s15, s14
  3e4e58:	4eb07a66 	fcpysmi	s14, s13
  3e4e5c:	ee616a82 	fmuls	s13, s3, s4
  3e4e60:	ee466a25 	fmacs	s13, s12, s11
  3e4e64:	eef47ae6 	fcmpes	s15, s13
  3e4e68:	eef1fa10 	fmstat
  3e4e6c:	ca00009a 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4e70:	eef16a66 	fnegs	s13, s13
  3e4e74:	eeb47ae6 	fcmpes	s14, s13
  3e4e78:	eef1fa10 	fmstat
  3e4e7c:	4a000096 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4e80:	ee697a2a 	fmuls	s15, s18, s21
  3e4e84:	ee247aaa 	fmuls	s14, s9, s21
  3e4e88:	ee537a00 	fmscs	s15, s6, s0
  3e4e8c:	ee147a00 	fmscs	s14, s8, s0
  3e4e90:	eeb47ae7 	fcmpes	s14, s15
  3e4e94:	eef1fa10 	fmstat
  3e4e98:	4ef06a67 	fcpysmi	s13, s15
  3e4e9c:	4ef07a47 	fcpysmi	s15, s14
  3e4ea0:	4eb07a66 	fcpysmi	s14, s13
  3e4ea4:	ee616a81 	fmuls	s13, s3, s2
  3e4ea8:	ee436aa5 	fmacs	s13, s7, s11
  3e4eac:	eef47ae6 	fcmpes	s15, s13
  3e4eb0:	eef1fa10 	fmstat
  3e4eb4:	ca000088 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4eb8:	eef16a66 	fnegs	s13, s13
  3e4ebc:	eeb47ae6 	fcmpes	s14, s13
  3e4ec0:	eef1fa10 	fmstat
  3e4ec4:	4a000084 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4ec8:	ee746ae8 	fsubs	s13, s9, s17
  3e4ecc:	ee257a26 	fmuls	s14, s10, s13
  3e4ed0:	ee697aa6 	fmuls	s15, s19, s13
  3e4ed4:	ee356a48 	fsubs	s12, s10, s16
  3e4ed8:	ee147a86 	fmscs	s14, s9, s12
  3e4edc:	ee597a06 	fmscs	s15, s18, s12
  3e4ee0:	eeb47ae7 	fcmpes	s14, s15
  3e4ee4:	eef03ae6 	fabss	s7, s13
  3e4ee8:	eef1fa10 	fmstat
  3e4eec:	4ef04a67 	fcpysmi	s9, s15
  3e4ef0:	4ef07a47 	fcpysmi	s15, s14
  3e4ef4:	4eb07a64 	fcpysmi	s14, s9
  3e4ef8:	ee634a82 	fmuls	s9, s7, s4
  3e4efc:	eef01ac6 	fabss	s3, s12
  3e4f00:	ee414a81 	fmacs	s9, s3, s2
  3e4f04:	eef47ae4 	fcmpes	s15, s9
  3e4f08:	eef1fa10 	fmstat
  3e4f0c:	ca000072 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4f10:	eef14a64 	fnegs	s9, s9
  3e4f14:	eeb47ae4 	fcmpes	s14, s9
  3e4f18:	eef1fa10 	fmstat
  3e4f1c:	4a00006e 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4f20:	ee347a62 	fsubs	s14, s8, s5
  3e4f24:	ee657a07 	fmuls	s15, s10, s14
  3e4f28:	ee295a87 	fmuls	s10, s19, s14
  3e4f2c:	eeb16a46 	fnegs	s12, s12
  3e4f30:	ee065a03 	fmacs	s10, s12, s6
  3e4f34:	ee467a04 	fmacs	s15, s12, s8
  3e4f38:	eef47ac5 	fcmpes	s15, s10
  3e4f3c:	eef1fa10 	fmstat
  3e4f40:	4dcd7a13 	fstsmi	s15, [sp, #76]
  3e4f44:	5ef04a45 	fcpyspl	s9, s10
  3e4f48:	5d8d5a13 	fstspl	s10, [sp, #76]
  3e4f4c:	4ddd4a13 	fldsmi	s9, [sp, #76]
  3e4f50:	4ef07a45 	fcpysmi	s15, s10
  3e4f54:	eeb05ac7 	fabss	s10, s14
  3e4f58:	ee256a02 	fmuls	s12, s10, s4
  3e4f5c:	ee016aa5 	fmacs	s12, s3, s11
  3e4f60:	eef44ac6 	fcmpes	s9, s12
  3e4f64:	eef1fa10 	fmstat
  3e4f68:	ca00005b 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4f6c:	eeb16a46 	fnegs	s12, s12
  3e4f70:	eef47ac6 	fcmpes	s15, s12
  3e4f74:	eef1fa10 	fmstat
  3e4f78:	4a000057 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4f7c:	ee687a87 	fmuls	s15, s17, s14
  3e4f80:	ee297a07 	fmuls	s14, s18, s14
  3e4f84:	ee527aa6 	fmscs	s15, s5, s13
  3e4f88:	ee137a26 	fmscs	s14, s6, s13
  3e4f8c:	eef47ac7 	fcmpes	s15, s14
  3e4f90:	eef1fa10 	fmstat
  3e4f94:	4dcd7a13 	fstsmi	s15, [sp, #76]
  3e4f98:	5d8d7a13 	fstspl	s14, [sp, #76]
  3e4f9c:	4ef07a47 	fcpysmi	s15, s14
  3e4fa0:	4d8d7a12 	fstsmi	s14, [sp, #72]
  3e4fa4:	eddd6a13 	flds	s13, [sp, #76]
  3e4fa8:	5dcd7a12 	fstspl	s15, [sp, #72]
  3e4fac:	ee257a01 	fmuls	s14, s10, s2
  3e4fb0:	ee037aa5 	fmacs	s14, s7, s11
  3e4fb4:	eef46ac7 	fcmpes	s13, s14
  3e4fb8:	eef1fa10 	fmstat
  3e4fbc:	ca000046 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4fc0:	eeb17a47 	fnegs	s14, s14
  3e4fc4:	eef47ac7 	fcmpes	s15, s14
  3e4fc8:	eef1fa10 	fmstat
  3e4fcc:	4a000042 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e4fd0:	e28d604c 	add	r6, sp, #76	; 0x4c
  3e4fd4:	ee140a10 	fmrs	r0, s8
  3e4fd8:	ee131a10 	fmrs	r1, s6
  3e4fdc:	ee122a90 	fmrs	r2, s5
  3e4fe0:	e1a03006 	mov	r3, r6
  3e4fe4:	e28d5048 	add	r5, sp, #72	; 0x48
  3e4fe8:	e58d5000 	str	r5, [sp]
  3e4fec:	eb004b6f 	bl	3f7db0 <_Z11find_minmaxIfEvT_S0_S0_RS0_S1_>
  3e4ff0:	edd47a00 	flds	s15, [r4]
  3e4ff4:	ed9d7a13 	flds	s14, [sp, #76]
  3e4ff8:	eef47ac7 	fcmpes	s15, s14
  3e4ffc:	eef1fa10 	fmstat
  3e5000:	4a000035 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e5004:	eef17a67 	fnegs	s15, s15
  3e5008:	ed9d7a12 	flds	s14, [sp, #72]
  3e500c:	eef47ac7 	fcmpes	s15, s14
  3e5010:	eef1fa10 	fmstat
  3e5014:	ca000030 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e5018:	ee191a10 	fmrs	r1, s18
  3e501c:	ee182a90 	fmrs	r2, s17
  3e5020:	e59d0040 	ldr	r0, [sp, #64]
  3e5024:	e1a03006 	mov	r3, r6
  3e5028:	e58d5000 	str	r5, [sp]
  3e502c:	eb004b5f 	bl	3f7db0 <_Z11find_minmaxIfEvT_S0_S0_RS0_S1_>
  3e5030:	edd47a01 	flds	s15, [r4, #4]
  3e5034:	ed9d7a13 	flds	s14, [sp, #76]
  3e5038:	eef47ac7 	fcmpes	s15, s14
  3e503c:	eef1fa10 	fmstat
  3e5040:	4a000025 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e5044:	eef17a67 	fnegs	s15, s15
  3e5048:	ed9d7a12 	flds	s14, [sp, #72]
  3e504c:	eef47ac7 	fcmpes	s15, s14
  3e5050:	eef1fa10 	fmstat
  3e5054:	ca000020 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e5058:	ea000000 	b	3e5060 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x42c>
  3e505c:	00000000 	.word	0x00000000
  3e5060:	ee191a90 	fmrs	r1, s19
  3e5064:	ee182a10 	fmrs	r2, s16
  3e5068:	e1a03006 	mov	r3, r6
  3e506c:	e59d0044 	ldr	r0, [sp, #68]
  3e5070:	e58d5000 	str	r5, [sp]
  3e5074:	eb004b4d 	bl	3f7db0 <_Z11find_minmaxIfEvT_S0_S0_RS0_S1_>
  3e5078:	edd47a02 	flds	s15, [r4, #8]
  3e507c:	ed9d7a13 	flds	s14, [sp, #76]
  3e5080:	eef47ac7 	fcmpes	s15, s14
  3e5084:	eef1fa10 	fmstat
  3e5088:	4a000013 	bmi	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e508c:	eef17a67 	fnegs	s15, s15
  3e5090:	ed9d7a12 	flds	s14, [sp, #72]
  3e5094:	eef47ac7 	fcmpes	s15, s14
  3e5098:	eef1fa10 	fmstat
  3e509c:	ca00000e 	bgt	3e50dc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4a8>
  3e50a0:	e28d000c 	add	r0, sp, #12	; 0xc
  3e50a4:	e28d1024 	add	r1, sp, #36	; 0x24
  3e50a8:	e28d2018 	add	r2, sp, #24	; 0x18
  3e50ac:	eb003da9 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e50b0:	e1a02004 	mov	r2, r4
  3e50b4:	e28d0030 	add	r0, sp, #48	; 0x30
  3e50b8:	e28d103c 	add	r1, sp, #60	; 0x3c
  3e50bc:	eddd7a03 	flds	s15, [sp, #12]
  3e50c0:	edcd7a0c 	fsts	s15, [sp, #48]
  3e50c4:	eddd7a04 	flds	s15, [sp, #16]
  3e50c8:	edcd7a0d 	fsts	s15, [sp, #52]
  3e50cc:	eddd7a05 	flds	s15, [sp, #20]
  3e50d0:	edcd7a0e 	fsts	s15, [sp, #56]
  3e50d4:	ebfffe98 	bl	3e4b3c <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_>
  3e50d8:	ea000000 	b	3e50e0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4ac>
  3e50dc:	e3a00000 	mov	r0, #0	; 0x0
  3e50e0:	e28dd050 	add	sp, sp, #80	; 0x50
  3e50e4:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3e50e8:	e8bd8070 	pop	{r4, r5, r6, pc}
