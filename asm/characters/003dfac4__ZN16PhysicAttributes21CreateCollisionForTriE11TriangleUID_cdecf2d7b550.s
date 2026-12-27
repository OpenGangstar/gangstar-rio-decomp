/* _ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID
 * PhysicAttributes::CreateCollisionForTri(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2936
 * Address: 0x003dfac4  Size: 0xba4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 2936
 * Status: analysis listing
 */

003dfac4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID>:
  3dfac4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3dfac8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3dfacc:	e59f43a8 	ldr	r4, [pc, #936]	; 3dfe7c <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3b8>
  3dfad0:	eddf7ae8 	flds	s15, [pc, #928]
  3dfad4:	e59f33a4 	ldr	r3, [pc, #932]	; 3dfe80 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3bc>
  3dfad8:	e24ddf5f 	sub	sp, sp, #380	; 0x17c
  3dfadc:	e1d010b2 	ldrh	r1, [r0, #2]
  3dfae0:	e08f4004 	add	r4, pc, r4
  3dfae4:	e5d02002 	ldrb	r2, [r0, #2]
  3dfae8:	e1a05000 	mov	r5, r0
  3dfaec:	e7943003 	ldr	r3, [r4, r3]
  3dfaf0:	e3a00000 	mov	r0, #0	; 0x0
  3dfaf4:	e1a0c1a1 	lsr	ip, r1, #3
  3dfaf8:	e2026007 	and	r6, r2, #7	; 0x7
  3dfafc:	e58d0160 	str	r0, [sp, #352]
  3dfb00:	e593300c 	ldr	r3, [r3, #12]
  3dfb04:	e08cc18c 	add	ip, ip, ip, lsl #3
  3dfb08:	e1a08286 	lsl	r8, r6, #5
  3dfb0c:	edcd7a06 	fsts	s15, [sp, #24]
  3dfb10:	e083c10c 	add	ip, r3, ip, lsl #2
  3dfb14:	edcd7a07 	fsts	s15, [sp, #28]
  3dfb18:	edcd7a08 	fsts	s15, [sp, #32]
  3dfb1c:	e58d0158 	str	r0, [sp, #344]
  3dfb20:	e58d015c 	str	r0, [sp, #348]
  3dfb24:	edcd7a09 	fsts	s15, [sp, #36]
  3dfb28:	edcd7a0a 	fsts	s15, [sp, #40]
  3dfb2c:	edcd7a0b 	fsts	s15, [sp, #44]
  3dfb30:	edcd7a0c 	fsts	s15, [sp, #48]
  3dfb34:	edcd7a0d 	fsts	s15, [sp, #52]
  3dfb38:	edcd7a0e 	fsts	s15, [sp, #56]
  3dfb3c:	e0486106 	sub	r6, r8, r6, lsl #2
  3dfb40:	e1d530b0 	ldrh	r3, [r5]
  3dfb44:	e1a07006 	mov	r7, r6
  3dfb48:	e59c8008 	ldr	r8, [ip, #8]
  3dfb4c:	e1a0000c 	mov	r0, ip
  3dfb50:	e1a0100c 	mov	r1, ip
  3dfb54:	e59cc014 	ldr	ip, [ip, #20]
  3dfb58:	e1a0a0a3 	lsr	sl, r3, #1
  3dfb5c:	e7986006 	ldr	r6, [r8, r6]
  3dfb60:	e1a0300a 	mov	r3, sl
  3dfb64:	e1a0800a 	mov	r8, sl
  3dfb68:	e086628a 	add	r6, r6, sl, lsl #5
  3dfb6c:	e1d6a0bc 	ldrh	sl, [r6, #12]
  3dfb70:	e08aa08a 	add	sl, sl, sl, lsl #1
  3dfb74:	e1a0a08a 	lsl	sl, sl, #1
  3dfb78:	e08c600a 	add	r6, ip, sl
  3dfb7c:	e19ca0fa 	ldrsh	sl, [ip, sl]
  3dfb80:	e1d6c0f2 	ldrsh	ip, [r6, #2]
  3dfb84:	e1d660f4 	ldrsh	r6, [r6, #4]
  3dfb88:	ee076a10 	fmsr	s14, r6
  3dfb8c:	e1a0a10a 	lsl	sl, sl, #2
  3dfb90:	eeb87ac7 	fsitos	s14, s14
  3dfb94:	e1a0c10c 	lsl	ip, ip, #2
  3dfb98:	ee05aa10 	fmsr	s10, sl
  3dfb9c:	ee05ca90 	fmsr	s11, ip
  3dfba0:	eeb85ac5 	fsitos	s10, s10
  3dfba4:	ed8d7a08 	fsts	s14, [sp, #32]
  3dfba8:	eef85ae5 	fsitos	s11, s11
  3dfbac:	ed8d5a06 	fsts	s10, [sp, #24]
  3dfbb0:	edcd5a07 	fsts	s11, [sp, #28]
  3dfbb4:	e590c008 	ldr	ip, [r0, #8]
  3dfbb8:	e5906014 	ldr	r6, [r0, #20]
  3dfbbc:	e79c0007 	ldr	r0, [ip, r7]
  3dfbc0:	e0808288 	add	r8, r0, r8, lsl #5
  3dfbc4:	e1d8c0be 	ldrh	ip, [r8, #14]
  3dfbc8:	e08cc08c 	add	ip, ip, ip, lsl #1
  3dfbcc:	e1a0c08c 	lsl	ip, ip, #1
  3dfbd0:	e086000c 	add	r0, r6, ip
  3dfbd4:	e19660fc 	ldrsh	r6, [r6, ip]
  3dfbd8:	e1d0c0f2 	ldrsh	ip, [r0, #2]
  3dfbdc:	e1d000f4 	ldrsh	r0, [r0, #4]
  3dfbe0:	ee070a10 	fmsr	s14, r0
  3dfbe4:	e1a06106 	lsl	r6, r6, #2
  3dfbe8:	eeb87ac7 	fsitos	s14, s14
  3dfbec:	ee046a90 	fmsr	s9, r6
  3dfbf0:	e1a0c10c 	lsl	ip, ip, #2
  3dfbf4:	ee04ca10 	fmsr	s8, ip
  3dfbf8:	eef84ae4 	fsitos	s9, s9
  3dfbfc:	eeb84ac4 	fsitos	s8, s8
  3dfc00:	edcd4a09 	fsts	s9, [sp, #36]
  3dfc04:	ed8d7a0b 	fsts	s14, [sp, #44]
  3dfc08:	ed8d4a0a 	fsts	s8, [sp, #40]
  3dfc0c:	e5910008 	ldr	r0, [r1, #8]
  3dfc10:	ee357ac4 	fsubs	s14, s11, s8
  3dfc14:	e5911014 	ldr	r1, [r1, #20]
  3dfc18:	e7902007 	ldr	r2, [r0, r7]
  3dfc1c:	e0823283 	add	r3, r2, r3, lsl #5
  3dfc20:	e1d321b0 	ldrh	r2, [r3, #16]
  3dfc24:	e0822082 	add	r2, r2, r2, lsl #1
  3dfc28:	ee276a07 	fmuls	s12, s14, s14
  3dfc2c:	e1a02082 	lsl	r2, r2, #1
  3dfc30:	e0813002 	add	r3, r1, r2
  3dfc34:	e19110f2 	ldrsh	r1, [r1, r2]
  3dfc38:	e1d320f2 	ldrsh	r2, [r3, #2]
  3dfc3c:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dfc40:	ee003a90 	fmsr	s1, r3
  3dfc44:	e1a01101 	lsl	r1, r1, #2
  3dfc48:	ee061a90 	fmsr	s13, r1
  3dfc4c:	e1a02102 	lsl	r2, r2, #2
  3dfc50:	ee072a10 	fmsr	s14, r2
  3dfc54:	eeb87ac7 	fsitos	s14, s14
  3dfc58:	ee773a65 	fsubs	s7, s14, s11
  3dfc5c:	ed8d7a0d 	fsts	s14, [sp, #52]
  3dfc60:	ee343a47 	fsubs	s6, s8, s14
  3dfc64:	eef86ae6 	fsitos	s13, s13
  3dfc68:	ee351a64 	fsubs	s2, s10, s9
  3dfc6c:	edcd6a0c 	fsts	s13, [sp, #48]
  3dfc70:	ee232aa3 	fmuls	s4, s7, s7
  3dfc74:	ee632a03 	fmuls	s5, s6, s6
  3dfc78:	ee743ae6 	fsubs	s7, s9, s13
  3dfc7c:	ee761ac5 	fsubs	s3, s13, s10
  3dfc80:	ee016a01 	fmacs	s12, s2, s2
  3dfc84:	ee432aa3 	fmacs	s5, s7, s7
  3dfc88:	ee012aa1 	fmacs	s4, s3, s3
  3dfc8c:	ee366a27 	fadds	s12, s12, s15
  3dfc90:	ee322a27 	fadds	s4, s4, s15
  3dfc94:	ed8d6a53 	fsts	s12, [sp, #332]
  3dfc98:	ee727aa7 	fadds	s15, s5, s15
  3dfc9c:	ed8d2a55 	fsts	s4, [sp, #340]
  3dfca0:	eef82ae0 	fsitos	s5, s1
  3dfca4:	edcd7a54 	fsts	s15, [sp, #336]
  3dfca8:	eeb56a40 	fcmpzs	s12
  3dfcac:	edcd2a0e 	fsts	s5, [sp, #56]
  3dfcb0:	eef1fa10 	fmstat
  3dfcb4:	1a000002 	bne	3dfcc4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x200>
  3dfcb8:	eef57a40 	fcmpzs	s15
  3dfcbc:	eef1fa10 	fmstat
  3dfcc0:	0a000067 	beq	3dfe64 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3a0>
  3dfcc4:	eef32a09 	fconsts	s5, #57
  3dfcc8:	eddf7a6a 	flds	s15, [pc, #424]
  3dfccc:	edcd7a49 	fsts	s15, [sp, #292]
  3dfcd0:	edcd7a50 	fsts	s15, [sp, #320]
  3dfcd4:	edcd7a51 	fsts	s15, [sp, #324]
  3dfcd8:	edcd7a52 	fsts	s15, [sp, #328]
  3dfcdc:	edcd7a4d 	fsts	s15, [sp, #308]
  3dfce0:	edcd7a4e 	fsts	s15, [sp, #312]
  3dfce4:	edcd7a4f 	fsts	s15, [sp, #316]
  3dfce8:	edcd7a4a 	fsts	s15, [sp, #296]
  3dfcec:	edcd7a4b 	fsts	s15, [sp, #300]
  3dfcf0:	edcd7a4c 	fsts	s15, [sp, #304]
  3dfcf4:	edcd7a47 	fsts	s15, [sp, #284]
  3dfcf8:	edcd7a48 	fsts	s15, [sp, #288]
  3dfcfc:	eeb46ae2 	fcmpes	s12, s5
  3dfd00:	eef1fa10 	fmstat
  3dfd04:	43a01000 	movmi	r1, #0	; 0x0
  3dfd08:	4a00014a 	bmi	3e0238 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x774>
  3dfd0c:	eddd7a54 	flds	s15, [sp, #336]
  3dfd10:	eef47ae2 	fcmpes	s15, s5
  3dfd14:	eef1fa10 	fmstat
  3dfd18:	43a01001 	movmi	r1, #1	; 0x1
  3dfd1c:	4a000145 	bmi	3e0238 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x774>
  3dfd20:	eeb42ae2 	fcmpes	s4, s5
  3dfd24:	eef1fa10 	fmstat
  3dfd28:	4a000141 	bmi	3e0234 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x770>
  3dfd2c:	eeb46ae7 	fcmpes	s12, s15
  3dfd30:	eef1fa10 	fmstat
  3dfd34:	ca000036 	bgt	3dfe14 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x350>
  3dfd38:	eef47ac2 	fcmpes	s15, s4
  3dfd3c:	e3056556 	movw	r6, #21846	; 0x5556
  3dfd40:	e3456555 	movt	r6, #21845	; 0x5555
  3dfd44:	eef1fa10 	fmstat
  3dfd48:	c3a08000 	movgt	r8, #0	; 0x0
  3dfd4c:	d3a08001 	movle	r8, #1	; 0x1
  3dfd50:	e2881002 	add	r1, r8, #2	; 0x2
  3dfd54:	e2883001 	add	r3, r8, #1	; 0x1
  3dfd58:	e1a00088 	lsl	r0, r8, #1
  3dfd5c:	e0c7a196 	smull	sl, r7, r6, r1
  3dfd60:	e0802008 	add	r2, r0, r8
  3dfd64:	e0c6c396 	smull	ip, r6, r6, r3
  3dfd68:	e28daf5e 	add	sl, sp, #376	; 0x178
  3dfd6c:	e08a0102 	add	r0, sl, r2, lsl #2
  3dfd70:	ed107a57 	flds	s14, [r0, #-348]
  3dfd74:	e0877087 	add	r7, r7, r7, lsl #1
  3dfd78:	ed506a58 	flds	s13, [r0, #-352]
  3dfd7c:	e0677001 	rsb	r7, r7, r1
  3dfd80:	e0872087 	add	r2, r7, r7, lsl #1
  3dfd84:	e1a01086 	lsl	r1, r6, #1
  3dfd88:	e0816006 	add	r6, r1, r6
  3dfd8c:	e08a1102 	add	r1, sl, r2, lsl #2
  3dfd90:	ed114a57 	flds	s8, [r1, #-348]
  3dfd94:	ed514a58 	flds	s9, [r1, #-352]
  3dfd98:	ee343a47 	fsubs	s6, s8, s14
  3dfd9c:	e0666003 	rsb	r6, r6, r3
  3dfda0:	e0863086 	add	r3, r6, r6, lsl #1
  3dfda4:	e08a2103 	add	r2, sl, r3, lsl #2
  3dfda8:	ed525a57 	flds	s11, [r2, #-348]
  3dfdac:	ed125a58 	flds	s10, [r2, #-352]
  3dfdb0:	ee743ae6 	fsubs	s7, s9, s13
  3dfdb4:	ee236a03 	fmuls	s12, s6, s6
  3dfdb8:	eddf7a2e 	flds	s15, [pc, #184]
  3dfdbc:	edcd7a46 	fsts	s15, [sp, #280]
  3dfdc0:	edcd7a43 	fsts	s15, [sp, #268]
  3dfdc4:	ed9f8a2f 	flds	s16, [pc, #188]
  3dfdc8:	edcd6a44 	fsts	s13, [sp, #272]
  3dfdcc:	ed8d7a45 	fsts	s14, [sp, #276]
  3dfdd0:	ed8d5a41 	fsts	s10, [sp, #260]
  3dfdd4:	edcd5a42 	fsts	s11, [sp, #264]
  3dfdd8:	ee036aa3 	fmacs	s12, s7, s7
  3dfddc:	ee767a27 	fadds	s15, s12, s15
  3dfde0:	eef47ac8 	fcmpes	s15, s16
  3dfde4:	eef1fa10 	fmstat
  3dfde8:	5a000027 	bpl	3dfe8c <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3c8>
  3dfdec:	e59d0158 	ldr	r0, [sp, #344]
  3dfdf0:	e3a04000 	mov	r4, #0	; 0x0
  3dfdf4:	e3500000 	cmp	r0, #0	; 0x0
  3dfdf8:	0a000001 	beq	3dfe04 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x340>
  3dfdfc:	e3a01000 	mov	r1, #0	; 0x0
  3dfe00:	ebfeb15e 	bl	38c380 <_Z10CustomFreePvi>
  3dfe04:	e1a00004 	mov	r0, r4
  3dfe08:	e28ddf5f 	add	sp, sp, #380	; 0x17c
  3dfe0c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3dfe10:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3dfe14:	eeb46ac2 	fcmpes	s12, s4
  3dfe18:	eef1fa10 	fmstat
  3dfe1c:	c3a07001 	movgt	r7, #1	; 0x1
  3dfe20:	c3a06000 	movgt	r6, #0	; 0x0
  3dfe24:	c3a08002 	movgt	r8, #2	; 0x2
  3dfe28:	caffffe1 	bgt	3dfdb4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x2f0>
  3dfe2c:	eeb06a47 	fcpys	s12, s14
  3dfe30:	e3a07000 	mov	r7, #0	; 0x0
  3dfe34:	e3a06002 	mov	r6, #2	; 0x2
  3dfe38:	e3a08001 	mov	r8, #1	; 0x1
  3dfe3c:	eef07a66 	fcpys	s15, s13
  3dfe40:	eeb07a44 	fcpys	s14, s8
  3dfe44:	eef06a64 	fcpys	s13, s9
  3dfe48:	eeb04a65 	fcpys	s8, s11
  3dfe4c:	eef04a45 	fcpys	s9, s10
  3dfe50:	eef05a46 	fcpys	s11, s12
  3dfe54:	eeb05a67 	fcpys	s10, s15
  3dfe58:	ee743ae6 	fsubs	s7, s9, s13
  3dfe5c:	ee343a47 	fsubs	s6, s8, s14
  3dfe60:	eaffffd3 	b	3dfdb4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x2f0>
  3dfe64:	eeb52a40 	fcmpzs	s4
  3dfe68:	eef1fa10 	fmstat
  3dfe6c:	1affff94 	bne	3dfcc4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x200>
  3dfe70:	e3a04000 	mov	r4, #0	; 0x0
  3dfe74:	eaffffe2 	b	3dfe04 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x340>
  3dfe78:	00000000 	.word	0x00000000
  3dfe7c:	00aa59c4 	.word	0x00aa59c4
  3dfe80:	00004680 	.word	0x00004680
  3dfe84:	00002440 	.word	0x00002440
  3dfe88:	28800000 	.word	0x28800000
  3dfe8c:	e28d00f8 	add	r0, sp, #248	; 0xf8
  3dfe90:	e28d1f41 	add	r1, sp, #260	; 0x104
  3dfe94:	e28d2e11 	add	r2, sp, #272	; 0x110
  3dfe98:	eb005274 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dfe9c:	eddd7a3f 	flds	s15, [sp, #252]
  3dfea0:	ee677aa7 	fmuls	s15, s15, s15
  3dfea4:	eddd6a3e 	flds	s13, [sp, #248]
  3dfea8:	ed9d7a40 	flds	s14, [sp, #256]
  3dfeac:	ee467aa6 	fmacs	s15, s13, s13
  3dfeb0:	ee477a07 	fmacs	s15, s14, s14
  3dfeb4:	eef47ac8 	fcmpes	s15, s16
  3dfeb8:	eef1fa10 	fmstat
  3dfebc:	4affffca 	bmi	3dfdec <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x328>
  3dfec0:	e1a0a086 	lsl	sl, r6, #1
  3dfec4:	e1a0c087 	lsl	ip, r7, #1
  3dfec8:	e58dc014 	str	ip, [sp, #20]
  3dfecc:	e08ac006 	add	ip, sl, r6
  3dfed0:	e59de014 	ldr	lr, [sp, #20]
  3dfed4:	e28d1018 	add	r1, sp, #24	; 0x18
  3dfed8:	e1a0310c 	lsl	r3, ip, #2
  3dfedc:	e58da010 	str	sl, [sp, #16]
  3dfee0:	e08e2007 	add	r2, lr, r7
  3dfee4:	e081b003 	add	fp, r1, r3
  3dfee8:	e28da0ec 	add	sl, sp, #236	; 0xec
  3dfeec:	e58d3004 	str	r3, [sp, #4]
  3dfef0:	e0811102 	add	r1, r1, r2, lsl #2
  3dfef4:	e1a0000a 	mov	r0, sl
  3dfef8:	e1a0200b 	mov	r2, fp
  3dfefc:	e58dc008 	str	ip, [sp, #8]
  3dff00:	eb00525a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dff04:	ed9d7a3b 	flds	s14, [sp, #236]
  3dff08:	eddd7a3c 	flds	s15, [sp, #240]
  3dff0c:	eeb06ac7 	fabss	s12, s14
  3dff10:	e99d1008 	ldmib	sp, {r3, ip}
  3dff14:	eef06ae7 	fabss	s13, s15
  3dff18:	eeb46ae6 	fcmpes	s12, s13
  3dff1c:	eef1fa10 	fmstat
  3dff20:	ca0000a6 	bgt	3e01c0 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6fc>
  3dff24:	e1a09088 	lsl	r9, r8, #1
  3dff28:	e28d0f5e 	add	r0, sp, #376	; 0x178
  3dff2c:	e0892008 	add	r2, r9, r8
  3dff30:	e080c10c 	add	ip, r0, ip, lsl #2
  3dff34:	ed1c7a57 	flds	s14, [ip, #-348]
  3dff38:	e28d30c8 	add	r3, sp, #200	; 0xc8
  3dff3c:	e0802102 	add	r2, r0, r2, lsl #2
  3dff40:	ed526a57 	flds	s13, [r2, #-348]
  3dff44:	ee367ac7 	fsubs	s14, s13, s14
  3dff48:	e1a00003 	mov	r0, r3
  3dff4c:	e1a0100a 	mov	r1, sl
  3dff50:	e58d3004 	str	r3, [sp, #4]
  3dff54:	eec76a27 	fdivs	s13, s14, s15
  3dff58:	ee162a90 	fmrs	r2, s13
  3dff5c:	eb005236 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3dff60:	e59d3004 	ldr	r3, [sp, #4]
  3dff64:	e1a0100b 	mov	r1, fp
  3dff68:	e28d00bc 	add	r0, sp, #188	; 0xbc
  3dff6c:	e1a02003 	mov	r2, r3
  3dff70:	eb005208 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3dff74:	eddd8a2f 	flds	s17, [sp, #188]
  3dff78:	ed9d9a30 	flds	s18, [sp, #192]
  3dff7c:	ed9d8a31 	flds	s16, [sp, #196]
  3dff80:	e089c008 	add	ip, r9, r8
  3dff84:	e28d0f5e 	add	r0, sp, #376	; 0x178
  3dff88:	e080310c 	add	r3, r0, ip, lsl #2
  3dff8c:	ed537a56 	flds	s15, [r3, #-344]
  3dff90:	eef47ac8 	fcmpes	s15, s16
  3dff94:	eef1fa10 	fmstat
  3dff98:	5a0000e5 	bpl	3e0334 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x870>
  3dff9c:	e59d1014 	ldr	r1, [sp, #20]
  3dffa0:	e28daf5e 	add	sl, sp, #376	; 0x178
  3dffa4:	e28d2d05 	add	r2, sp, #320	; 0x140
  3dffa8:	e28dbf4d 	add	fp, sp, #308	; 0x134
  3dffac:	e0817007 	add	r7, r1, r7
  3dffb0:	e58d200c 	str	r2, [sp, #12]
  3dffb4:	e1a01002 	mov	r1, r2
  3dffb8:	e28d00b0 	add	r0, sp, #176	; 0xb0
  3dffbc:	e08aa107 	add	sl, sl, r7, lsl #2
  3dffc0:	e58da014 	str	sl, [sp, #20]
  3dffc4:	e28daf5e 	add	sl, sp, #376	; 0x178
  3dffc8:	e1a0200b 	mov	r2, fp
  3dffcc:	e08ac107 	add	ip, sl, r7, lsl #2
  3dffd0:	ed1c5a58 	flds	s10, [ip, #-352]
  3dffd4:	e1a0700c 	mov	r7, ip
  3dffd8:	ed8d5a50 	fsts	s10, [sp, #320]
  3dffdc:	ed5c5a57 	flds	s11, [ip, #-348]
  3dffe0:	edcd5a51 	fsts	s11, [sp, #324]
  3dffe4:	ed1c6a56 	flds	s12, [ip, #-344]
  3dffe8:	ed8d6a52 	fsts	s12, [sp, #328]
  3dffec:	ed536a58 	flds	s13, [r3, #-352]
  3dfff0:	edcd6a4d 	fsts	s13, [sp, #308]
  3dfff4:	ed137a57 	flds	s14, [r3, #-348]
  3dfff8:	edcd6a47 	fsts	s13, [sp, #284]
  3dfffc:	ed8d7a48 	fsts	s14, [sp, #288]
  3e0000:	edcd7a49 	fsts	s15, [sp, #292]
  3e0004:	ed8d7a4e 	fsts	s14, [sp, #312]
  3e0008:	ed8d5a4a 	fsts	s10, [sp, #296]
  3e000c:	edcd5a4b 	fsts	s11, [sp, #300]
  3e0010:	ed8d6a4c 	fsts	s12, [sp, #304]
  3e0014:	ed8d8a4f 	fsts	s16, [sp, #316]
  3e0018:	eb005214 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e001c:	eddd7a2d 	flds	s15, [sp, #180]
  3e0020:	ee677aa7 	fmuls	s15, s15, s15
  3e0024:	eddd6a2c 	flds	s13, [sp, #176]
  3e0028:	ed9d7a2e 	flds	s14, [sp, #184]
  3e002c:	ed5f8a6b 	flds	s17, [pc, #-428]
  3e0030:	ee467aa6 	fmacs	s15, s13, s13
  3e0034:	ee477a07 	fmacs	s15, s14, s14
  3e0038:	eef47ae8 	fcmpes	s15, s17
  3e003c:	eef1fa10 	fmstat
  3e0040:	ca000154 	bgt	3e0598 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0xad4>
  3e0044:	e28daf56 	add	sl, sp, #344	; 0x158
  3e0048:	e59dc010 	ldr	ip, [sp, #16]
  3e004c:	e0898008 	add	r8, r9, r8
  3e0050:	e28def5e 	add	lr, sp, #376	; 0x178
  3e0054:	e28d0098 	add	r0, sp, #152	; 0x98
  3e0058:	e08c6006 	add	r6, ip, r6
  3e005c:	e08e3108 	add	r3, lr, r8, lsl #2
  3e0060:	e59d100c 	ldr	r1, [sp, #12]
  3e0064:	e1a0200b 	mov	r2, fp
  3e0068:	ed535a58 	flds	s11, [r3, #-352]
  3e006c:	e08ec106 	add	ip, lr, r6, lsl #2
  3e0070:	edcd5a50 	fsts	s11, [sp, #320]
  3e0074:	e1a08003 	mov	r8, r3
  3e0078:	ed136a57 	flds	s12, [r3, #-348]
  3e007c:	ed8d6a51 	fsts	s12, [sp, #324]
  3e0080:	ed135a56 	flds	s10, [r3, #-344]
  3e0084:	ed8d8a52 	fsts	s16, [sp, #328]
  3e0088:	ed5c6a58 	flds	s13, [ip, #-352]
  3e008c:	edcd6a4d 	fsts	s13, [sp, #308]
  3e0090:	ed1c7a57 	flds	s14, [ip, #-348]
  3e0094:	ed8d7a4e 	fsts	s14, [sp, #312]
  3e0098:	ed5c7a56 	flds	s15, [ip, #-344]
  3e009c:	edcd6a47 	fsts	s13, [sp, #284]
  3e00a0:	ed8d7a48 	fsts	s14, [sp, #288]
  3e00a4:	edcd7a49 	fsts	s15, [sp, #292]
  3e00a8:	edcd7a4f 	fsts	s15, [sp, #316]
  3e00ac:	edcd5a4a 	fsts	s11, [sp, #296]
  3e00b0:	ed8d6a4b 	fsts	s12, [sp, #300]
  3e00b4:	ed8d5a4c 	fsts	s10, [sp, #304]
  3e00b8:	eb0051ec 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e00bc:	eddd7a27 	flds	s15, [sp, #156]
  3e00c0:	ee677aa7 	fmuls	s15, s15, s15
  3e00c4:	eddd6a26 	flds	s13, [sp, #152]
  3e00c8:	ed9d7a28 	flds	s14, [sp, #160]
  3e00cc:	ed1f8a93 	flds	s16, [pc, #-588]
  3e00d0:	ee467aa6 	fmacs	s15, s13, s13
  3e00d4:	ee477a07 	fmacs	s15, s14, s14
  3e00d8:	eef47ac8 	fcmpes	s15, s16
  3e00dc:	eef1fa10 	fmstat
  3e00e0:	ca000146 	bgt	3e0600 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0xb3c>
  3e00e4:	e5953000 	ldr	r3, [r5]
  3e00e8:	e28d6f5e 	add	r6, sp, #376	; 0x178
  3e00ec:	e1a05006 	mov	r5, r6
  3e00f0:	e1a0100a 	mov	r1, sl
  3e00f4:	e526312c 	str	r3, [r6, #-300]!
  3e00f8:	e2866004 	add	r6, r6, #4	; 0x4
  3e00fc:	e1a00006 	mov	r0, r6
  3e0100:	eb0097f9 	bl	4060ec <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1ERKS4_>
  3e0104:	e59d304c 	ldr	r3, [sp, #76]
  3e0108:	e1a01006 	mov	r1, r6
  3e010c:	e525313c 	str	r3, [r5, #-316]!
  3e0110:	e2850004 	add	r0, r5, #4	; 0x4
  3e0114:	eb0097f4 	bl	4060ec <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1ERKS4_>
  3e0118:	e51fc29c 	ldr	ip, [pc, #-668]	; 3dfe84 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3c0>
  3e011c:	e794600c 	ldr	r6, [r4, ip]
  3e0120:	e5963008 	ldr	r3, [r6, #8]
  3e0124:	e3530000 	cmp	r3, #0	; 0x0
  3e0128:	02866004 	addeq	r6, r6, #4	; 0x4
  3e012c:	0a00000c 	beq	3e0164 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6a0>
  3e0130:	e59d003c 	ldr	r0, [sp, #60]
  3e0134:	e5932010 	ldr	r2, [r3, #16]
  3e0138:	e1a06003 	mov	r6, r3
  3e013c:	e3a01001 	mov	r1, #1	; 0x1
  3e0140:	e1520000 	cmp	r2, r0
  3e0144:	d3a01000 	movle	r1, #0	; 0x0
  3e0148:	c5933008 	ldrgt	r3, [r3, #8]
  3e014c:	d593300c 	ldrle	r3, [r3, #12]
  3e0150:	e3530000 	cmp	r3, #0	; 0x0
  3e0154:	1afffff6 	bne	3e0134 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x670>
  3e0158:	e3510000 	cmp	r1, #0	; 0x0
  3e015c:	01a00006 	moveq	r0, r6
  3e0160:	0a000005 	beq	3e017c <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6b8>
  3e0164:	e794300c 	ldr	r3, [r4, ip]
  3e0168:	e593300c 	ldr	r3, [r3, #12]
  3e016c:	e1530006 	cmp	r3, r6
  3e0170:	0a00002a 	beq	3e0220 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x75c>
  3e0174:	e1a00006 	mov	r0, r6
  3e0178:	eb217c52 	bl	c3f2c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x718c>
  3e017c:	e5902010 	ldr	r2, [r0, #16]
  3e0180:	e59d303c 	ldr	r3, [sp, #60]
  3e0184:	e1520003 	cmp	r2, r3
  3e0188:	ba000024 	blt	3e0220 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x75c>
  3e018c:	e59d0040 	ldr	r0, [sp, #64]
  3e0190:	e3500000 	cmp	r0, #0	; 0x0
  3e0194:	0a000001 	beq	3e01a0 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6dc>
  3e0198:	e3a01000 	mov	r1, #0	; 0x0
  3e019c:	ebfeb077 	bl	38c380 <_Z10CustomFreePvi>
  3e01a0:	e59d0050 	ldr	r0, [sp, #80]
  3e01a4:	e3500000 	cmp	r0, #0	; 0x0
  3e01a8:	0a000001 	beq	3e01b4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6f0>
  3e01ac:	e3a01000 	mov	r1, #0	; 0x0
  3e01b0:	ebfeb072 	bl	38c380 <_Z10CustomFreePvi>
  3e01b4:	e59d0158 	ldr	r0, [sp, #344]
  3e01b8:	e3a04001 	mov	r4, #1	; 0x1
  3e01bc:	eaffff0c 	b	3dfdf4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x330>
  3e01c0:	e1a09088 	lsl	r9, r8, #1
  3e01c4:	e28dcf5e 	add	ip, sp, #376	; 0x178
  3e01c8:	e0892008 	add	r2, r9, r8
  3e01cc:	e08c3003 	add	r3, ip, r3
  3e01d0:	ed537a58 	flds	s15, [r3, #-352]
  3e01d4:	e28d30e0 	add	r3, sp, #224	; 0xe0
  3e01d8:	e08c2102 	add	r2, ip, r2, lsl #2
  3e01dc:	ed526a58 	flds	s13, [r2, #-352]
  3e01e0:	ee767ae7 	fsubs	s15, s13, s15
  3e01e4:	e1a00003 	mov	r0, r3
  3e01e8:	e1a0100a 	mov	r1, sl
  3e01ec:	e58d3004 	str	r3, [sp, #4]
  3e01f0:	eec76a87 	fdivs	s13, s15, s14
  3e01f4:	ee162a90 	fmrs	r2, s13
  3e01f8:	eb00518f 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3e01fc:	e59d3004 	ldr	r3, [sp, #4]
  3e0200:	e1a0100b 	mov	r1, fp
  3e0204:	e28d00d4 	add	r0, sp, #212	; 0xd4
  3e0208:	e1a02003 	mov	r2, r3
  3e020c:	eb005161 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3e0210:	eddd8a35 	flds	s17, [sp, #212]
  3e0214:	ed9d9a36 	flds	s18, [sp, #216]
  3e0218:	ed9d8a37 	flds	s16, [sp, #220]
  3e021c:	eaffff57 	b	3dff80 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x4bc>
  3e0220:	e1a01006 	mov	r1, r6
  3e0224:	e1a02005 	mov	r2, r5
  3e0228:	e3a00000 	mov	r0, #0	; 0x0
  3e022c:	eb00fa54 	bl	41eb84 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x636c>
  3e0230:	eaffffd5 	b	3e018c <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x6c8>
  3e0234:	e3a01002 	mov	r1, #2	; 0x2
  3e0238:	e3052556 	movw	r2, #21846	; 0x5556
  3e023c:	e2810001 	add	r0, r1, #1	; 0x1
  3e0240:	e3452555 	movt	r2, #21845	; 0x5555
  3e0244:	e0816081 	add	r6, r1, r1, lsl #1
  3e0248:	e28daf5e 	add	sl, sp, #376	; 0x178
  3e024c:	e0c37092 	smull	r7, r3, r2, r0
  3e0250:	e08ac106 	add	ip, sl, r6, lsl #2
  3e0254:	ed5c7a56 	flds	s15, [ip, #-344]
  3e0258:	e0433fc0 	sub	r3, r3, r0, asr #31
  3e025c:	e0833083 	add	r3, r3, r3, lsl #1
  3e0260:	e0633000 	rsb	r3, r3, r0
  3e0264:	e0833083 	add	r3, r3, r3, lsl #1
  3e0268:	e08a0103 	add	r0, sl, r3, lsl #2
  3e026c:	ed107a56 	flds	s14, [r0, #-344]
  3e0270:	eef47ac7 	fcmpes	s15, s14
  3e0274:	eef1fa10 	fmstat
  3e0278:	da00008e 	ble	3e04b8 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x9f4>
  3e027c:	e2811002 	add	r1, r1, #2	; 0x2
  3e0280:	ed1c6a58 	flds	s12, [ip, #-352]
  3e0284:	e08a6106 	add	r6, sl, r6, lsl #2
  3e0288:	ed8d6a50 	fsts	s12, [sp, #320]
  3e028c:	e0c27192 	smull	r7, r2, r2, r1
  3e0290:	ed165a57 	flds	s10, [r6, #-348]
  3e0294:	edcd7a52 	fsts	s15, [sp, #328]
  3e0298:	ed8d5a51 	fsts	s10, [sp, #324]
  3e029c:	e0422fc1 	sub	r2, r2, r1, asr #31
  3e02a0:	e0822082 	add	r2, r2, r2, lsl #1
  3e02a4:	e0622001 	rsb	r2, r2, r1
  3e02a8:	e0822082 	add	r2, r2, r2, lsl #1
  3e02ac:	e08a1102 	add	r1, sl, r2, lsl #2
  3e02b0:	ed516a58 	flds	s13, [r1, #-352]
  3e02b4:	edcd6a4d 	fsts	s13, [sp, #308]
  3e02b8:	ed515a57 	flds	s11, [r1, #-348]
  3e02bc:	edcd5a4e 	fsts	s11, [sp, #312]
  3e02c0:	ed517a56 	flds	s15, [r1, #-344]
  3e02c4:	edcd7a4f 	fsts	s15, [sp, #316]
  3e02c8:	ed504a58 	flds	s9, [r0, #-352]
  3e02cc:	edcd4a4a 	fsts	s9, [sp, #296]
  3e02d0:	ed504a57 	flds	s9, [r0, #-348]
  3e02d4:	ed8d7a4c 	fsts	s14, [sp, #304]
  3e02d8:	edcd4a4b 	fsts	s9, [sp, #300]
  3e02dc:	edcd7a49 	fsts	s15, [sp, #292]
  3e02e0:	edcd6a47 	fsts	s13, [sp, #284]
  3e02e4:	edcd5a48 	fsts	s11, [sp, #288]
  3e02e8:	ee755a65 	fsubs	s11, s10, s11
  3e02ec:	ed9f7adc 	flds	s14, [pc, #880]
  3e02f0:	ee657aa5 	fmuls	s15, s11, s11
  3e02f4:	ee766a66 	fsubs	s13, s12, s13
  3e02f8:	ee467aa6 	fmacs	s15, s13, s13
  3e02fc:	eef47ac7 	fcmpes	s15, s14
  3e0300:	eef1fa10 	fmstat
  3e0304:	dafffed9 	ble	3dfe70 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x3ac>
  3e0308:	e28d1f4d 	add	r1, sp, #308	; 0x134
  3e030c:	e28d0d05 	add	r0, sp, #320	; 0x140
  3e0310:	e28d2f4a 	add	r2, sp, #296	; 0x128
  3e0314:	e28d3f47 	add	r3, sp, #284	; 0x11c
  3e0318:	ebfffd5b 	bl	3df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>
  3e031c:	e28daf56 	add	sl, sp, #344	; 0x158
  3e0320:	e28d1f5d 	add	r1, sp, #372	; 0x174
  3e0324:	e58d0174 	str	r0, [sp, #372]
  3e0328:	e1a0000a 	mov	r0, sl
  3e032c:	eb005e32 	bl	3f7bfc <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE9push_backERKS1_>
  3e0330:	eaffff6b 	b	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e0334:	e59d0010 	ldr	r0, [sp, #16]
  3e0338:	e28dbf4d 	add	fp, sp, #308	; 0x134
  3e033c:	e28d1d05 	add	r1, sp, #320	; 0x140
  3e0340:	e1a0200b 	mov	r2, fp
  3e0344:	e0803006 	add	r3, r0, r6
  3e0348:	e28d0080 	add	r0, sp, #128	; 0x80
  3e034c:	e28d6f5e 	add	r6, sp, #376	; 0x178
  3e0350:	e58d100c 	str	r1, [sp, #12]
  3e0354:	e086c103 	add	ip, r6, r3, lsl #2
  3e0358:	ed1c6a58 	flds	s12, [ip, #-352]
  3e035c:	ed8d6a50 	fsts	s12, [sp, #320]
  3e0360:	ed5c6a57 	flds	s13, [ip, #-348]
  3e0364:	edcd6a51 	fsts	s13, [sp, #324]
  3e0368:	ed1c7a56 	flds	s14, [ip, #-344]
  3e036c:	edcd7a4f 	fsts	s15, [sp, #316]
  3e0370:	edcd6a4b 	fsts	s13, [sp, #300]
  3e0374:	ed8d7a4c 	fsts	s14, [sp, #304]
  3e0378:	ed8d7a52 	fsts	s14, [sp, #328]
  3e037c:	ed8d6a4a 	fsts	s12, [sp, #296]
  3e0380:	edcd8a4d 	fsts	s17, [sp, #308]
  3e0384:	ed8d9a4e 	fsts	s18, [sp, #312]
  3e0388:	edcd8a47 	fsts	s17, [sp, #284]
  3e038c:	ed8d9a48 	fsts	s18, [sp, #288]
  3e0390:	ed8d8a49 	fsts	s16, [sp, #292]
  3e0394:	eb005135 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e0398:	eddd7a21 	flds	s15, [sp, #132]
  3e039c:	ee677aa7 	fmuls	s15, s15, s15
  3e03a0:	eddd6a20 	flds	s13, [sp, #128]
  3e03a4:	ed9d7a22 	flds	s14, [sp, #136]
  3e03a8:	eddf9aad 	flds	s19, [pc, #692]
  3e03ac:	ee467aa6 	fmacs	s15, s13, s13
  3e03b0:	ee477a07 	fmacs	s15, s14, s14
  3e03b4:	eef47ae9 	fcmpes	s15, s19
  3e03b8:	eef1fa10 	fmstat
  3e03bc:	ca00005b 	bgt	3e0530 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0xa6c>
  3e03c0:	e28daf56 	add	sl, sp, #344	; 0x158
  3e03c4:	e59dc014 	ldr	ip, [sp, #20]
  3e03c8:	e089e008 	add	lr, r9, r8
  3e03cc:	e28d6f5e 	add	r6, sp, #376	; 0x178
  3e03d0:	e28d0068 	add	r0, sp, #104	; 0x68
  3e03d4:	e08c3007 	add	r3, ip, r7
  3e03d8:	e59d100c 	ldr	r1, [sp, #12]
  3e03dc:	e1a0200b 	mov	r2, fp
  3e03e0:	edcd8a50 	fsts	s17, [sp, #320]
  3e03e4:	ed8d9a51 	fsts	s18, [sp, #324]
  3e03e8:	e086c103 	add	ip, r6, r3, lsl #2
  3e03ec:	e086e10e 	add	lr, r6, lr, lsl #2
  3e03f0:	ed5e7a56 	flds	s15, [lr, #-344]
  3e03f4:	edcd7a52 	fsts	s15, [sp, #328]
  3e03f8:	ed5c6a58 	flds	s13, [ip, #-352]
  3e03fc:	edcd6a4d 	fsts	s13, [sp, #308]
  3e0400:	ed1c7a57 	flds	s14, [ip, #-348]
  3e0404:	ed8d7a4e 	fsts	s14, [sp, #312]
  3e0408:	ed5c7a56 	flds	s15, [ip, #-344]
  3e040c:	edcd8a4a 	fsts	s17, [sp, #296]
  3e0410:	edcd6a47 	fsts	s13, [sp, #284]
  3e0414:	ed8d7a48 	fsts	s14, [sp, #288]
  3e0418:	edcd7a49 	fsts	s15, [sp, #292]
  3e041c:	edcd7a4f 	fsts	s15, [sp, #316]
  3e0420:	ed8d9a4b 	fsts	s18, [sp, #300]
  3e0424:	ed8d8a4c 	fsts	s16, [sp, #304]
  3e0428:	eb005110 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e042c:	eddd7a1b 	flds	s15, [sp, #108]
  3e0430:	ee677aa7 	fmuls	s15, s15, s15
  3e0434:	eddd6a1a 	flds	s13, [sp, #104]
  3e0438:	ed9d7a1c 	flds	s14, [sp, #112]
  3e043c:	eddf8a88 	flds	s17, [pc, #544]
  3e0440:	ee467aa6 	fmacs	s15, s13, s13
  3e0444:	ee477a07 	fmacs	s15, s14, s14
  3e0448:	eef47ae8 	fcmpes	s15, s17
  3e044c:	eef1fa10 	fmstat
  3e0450:	daffff23 	ble	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e0454:	e28d7f4a 	add	r7, sp, #296	; 0x128
  3e0458:	e28d6f47 	add	r6, sp, #284	; 0x11c
  3e045c:	e28d005c 	add	r0, sp, #92	; 0x5c
  3e0460:	e1a01007 	mov	r1, r7
  3e0464:	e1a02006 	mov	r2, r6
  3e0468:	eb005100 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e046c:	eddd7a18 	flds	s15, [sp, #96]
  3e0470:	ee677aa7 	fmuls	s15, s15, s15
  3e0474:	eddd6a17 	flds	s13, [sp, #92]
  3e0478:	ed9d7a19 	flds	s14, [sp, #100]
  3e047c:	ee467aa6 	fmacs	s15, s13, s13
  3e0480:	ee477a07 	fmacs	s15, s14, s14
  3e0484:	eef47ae8 	fcmpes	s15, s17
  3e0488:	eef1fa10 	fmstat
  3e048c:	daffff14 	ble	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e0490:	e1a0100b 	mov	r1, fp
  3e0494:	e59d000c 	ldr	r0, [sp, #12]
  3e0498:	e1a02007 	mov	r2, r7
  3e049c:	e1a03006 	mov	r3, r6
  3e04a0:	ebfffcf9 	bl	3df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>
  3e04a4:	e28d1f5e 	add	r1, sp, #376	; 0x178
  3e04a8:	e5210014 	str	r0, [r1, #-20]!
  3e04ac:	e1a0000a 	mov	r0, sl
  3e04b0:	eb005dd1 	bl	3f7bfc <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE9push_backERKS1_>
  3e04b4:	eaffff0a 	b	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e04b8:	e2811002 	add	r1, r1, #2	; 0x2
  3e04bc:	e28daf5e 	add	sl, sp, #376	; 0x178
  3e04c0:	e08a3103 	add	r3, sl, r3, lsl #2
  3e04c4:	e08a6106 	add	r6, sl, r6, lsl #2
  3e04c8:	e0c27192 	smull	r7, r2, r2, r1
  3e04cc:	e0422fc1 	sub	r2, r2, r1, asr #31
  3e04d0:	e0822082 	add	r2, r2, r2, lsl #1
  3e04d4:	e0622001 	rsb	r2, r2, r1
  3e04d8:	e0822082 	add	r2, r2, r2, lsl #1
  3e04dc:	e08a1102 	add	r1, sl, r2, lsl #2
  3e04e0:	ed116a58 	flds	s12, [r1, #-352]
  3e04e4:	ed8d6a50 	fsts	s12, [sp, #320]
  3e04e8:	ed115a57 	flds	s10, [r1, #-348]
  3e04ec:	ed8d5a51 	fsts	s10, [sp, #324]
  3e04f0:	ed514a56 	flds	s9, [r1, #-344]
  3e04f4:	edcd4a52 	fsts	s9, [sp, #328]
  3e04f8:	ed506a58 	flds	s13, [r0, #-352]
  3e04fc:	edcd6a4d 	fsts	s13, [sp, #308]
  3e0500:	ed535a57 	flds	s11, [r3, #-348]
  3e0504:	ed8d7a4f 	fsts	s14, [sp, #316]
  3e0508:	edcd4a4c 	fsts	s9, [sp, #304]
  3e050c:	edcd5a4e 	fsts	s11, [sp, #312]
  3e0510:	ed8d6a4a 	fsts	s12, [sp, #296]
  3e0514:	ed8d5a4b 	fsts	s10, [sp, #300]
  3e0518:	ed1c7a58 	flds	s14, [ip, #-352]
  3e051c:	ed8d7a47 	fsts	s14, [sp, #284]
  3e0520:	ed167a57 	flds	s14, [r6, #-348]
  3e0524:	edcd7a49 	fsts	s15, [sp, #292]
  3e0528:	ed8d7a48 	fsts	s14, [sp, #288]
  3e052c:	eaffff6d 	b	3e02e8 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x824>
  3e0530:	e28daf4a 	add	sl, sp, #296	; 0x128
  3e0534:	e28d6f47 	add	r6, sp, #284	; 0x11c
  3e0538:	e28d0074 	add	r0, sp, #116	; 0x74
  3e053c:	e1a0100a 	mov	r1, sl
  3e0540:	e1a02006 	mov	r2, r6
  3e0544:	eb0050c9 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e0548:	eddd7a1e 	flds	s15, [sp, #120]
  3e054c:	ee677aa7 	fmuls	s15, s15, s15
  3e0550:	eddd6a1d 	flds	s13, [sp, #116]
  3e0554:	ed9d7a1f 	flds	s14, [sp, #124]
  3e0558:	ee467aa6 	fmacs	s15, s13, s13
  3e055c:	ee477a07 	fmacs	s15, s14, s14
  3e0560:	eef47ae9 	fcmpes	s15, s19
  3e0564:	eef1fa10 	fmstat
  3e0568:	daffff94 	ble	3e03c0 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x8fc>
  3e056c:	e1a0200a 	mov	r2, sl
  3e0570:	e1a0100b 	mov	r1, fp
  3e0574:	e1a03006 	mov	r3, r6
  3e0578:	e59d000c 	ldr	r0, [sp, #12]
  3e057c:	ebfffcc2 	bl	3df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>
  3e0580:	e28daf56 	add	sl, sp, #344	; 0x158
  3e0584:	e28d1f5a 	add	r1, sp, #360	; 0x168
  3e0588:	e58d0168 	str	r0, [sp, #360]
  3e058c:	e1a0000a 	mov	r0, sl
  3e0590:	eb005d99 	bl	3f7bfc <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE9push_backERKS1_>
  3e0594:	eaffff8a 	b	3e03c4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x900>
  3e0598:	e28daf4a 	add	sl, sp, #296	; 0x128
  3e059c:	e28d7f47 	add	r7, sp, #284	; 0x11c
  3e05a0:	e28d00a4 	add	r0, sp, #164	; 0xa4
  3e05a4:	e1a0100a 	mov	r1, sl
  3e05a8:	e1a02007 	mov	r2, r7
  3e05ac:	eb0050af 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e05b0:	eddd7a2a 	flds	s15, [sp, #168]
  3e05b4:	ee677aa7 	fmuls	s15, s15, s15
  3e05b8:	eddd6a29 	flds	s13, [sp, #164]
  3e05bc:	ed9d7a2b 	flds	s14, [sp, #172]
  3e05c0:	ee467aa6 	fmacs	s15, s13, s13
  3e05c4:	ee477a07 	fmacs	s15, s14, s14
  3e05c8:	eef47ae8 	fcmpes	s15, s17
  3e05cc:	eef1fa10 	fmstat
  3e05d0:	dafffe9b 	ble	3e0044 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x580>
  3e05d4:	e1a0200a 	mov	r2, sl
  3e05d8:	e1a0100b 	mov	r1, fp
  3e05dc:	e1a03007 	mov	r3, r7
  3e05e0:	e59d000c 	ldr	r0, [sp, #12]
  3e05e4:	ebfffca8 	bl	3df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>
  3e05e8:	e28daf56 	add	sl, sp, #344	; 0x158
  3e05ec:	e28d1e17 	add	r1, sp, #368	; 0x170
  3e05f0:	e58d0170 	str	r0, [sp, #368]
  3e05f4:	e1a0000a 	mov	r0, sl
  3e05f8:	eb005d7f 	bl	3f7bfc <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE9push_backERKS1_>
  3e05fc:	eafffe91 	b	3e0048 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x584>
  3e0600:	e28d7f4a 	add	r7, sp, #296	; 0x128
  3e0604:	e28d6f47 	add	r6, sp, #284	; 0x11c
  3e0608:	e28d008c 	add	r0, sp, #140	; 0x8c
  3e060c:	e1a01007 	mov	r1, r7
  3e0610:	e1a02006 	mov	r2, r6
  3e0614:	eb005095 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3e0618:	eddd7a24 	flds	s15, [sp, #144]
  3e061c:	ee677aa7 	fmuls	s15, s15, s15
  3e0620:	eddd6a23 	flds	s13, [sp, #140]
  3e0624:	ed9d7a25 	flds	s14, [sp, #148]
  3e0628:	ee467aa6 	fmacs	s15, s13, s13
  3e062c:	ee477a07 	fmacs	s15, s14, s14
  3e0630:	eef47ac8 	fcmpes	s15, s16
  3e0634:	eef1fa10 	fmstat
  3e0638:	dafffea9 	ble	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e063c:	e1a0100b 	mov	r1, fp
  3e0640:	e59d000c 	ldr	r0, [sp, #12]
  3e0644:	e1a02007 	mov	r2, r7
  3e0648:	e1a03006 	mov	r3, r6
  3e064c:	ebfffc8e 	bl	3df88c <_ZN16PhysicAttributes19CreateFixtureForTriERN6glitch4core8vector3dIfEES4_S4_S4_>
  3e0650:	e28d1f5e 	add	r1, sp, #376	; 0x178
  3e0654:	e521000c 	str	r0, [r1, #-12]!
  3e0658:	e1a0000a 	mov	r0, sl
  3e065c:	eb005d66 	bl	3f7bfc <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE9push_backERKS1_>
  3e0660:	eafffe9f 	b	3e00e4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID+0x620>
  3e0664:	28800000 	.word	0x28800000
