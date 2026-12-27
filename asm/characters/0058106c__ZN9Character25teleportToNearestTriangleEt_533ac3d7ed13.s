/* _ZN9Character25teleportToNearestTriangleEt
 * Character::teleportToNearestTriangle(unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26692
 * Address: 0x0058106c  Size: 0x2ac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26692
 * Status: analysis listing
 */

0058106c <_ZN9Character25teleportToNearestTriangleEt>:
  58106c:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  581070:	ed2d8b02 	vstmdb	sp!, {d8}
  581074:	e3e03000 	mvn	r3, #0	; 0x0
  581078:	e5803000 	str	r3, [r0]
  58107c:	e24dd070 	sub	sp, sp, #112	; 0x70
  581080:	e5913884 	ldr	r3, [r1, #2180]
  581084:	e1a06000 	mov	r6, r0
  581088:	e1a04001 	mov	r4, r1
  58108c:	e1a08002 	mov	r8, r2
  581090:	e3530000 	cmp	r3, #0	; 0x0
  581094:	0a000007 	beq	5810b8 <_ZN9Character25teleportToNearestTriangleEt+0x4c>
  581098:	e30038b8 	movw	r3, #2232	; 0x8b8
  58109c:	e3a00c01 	mov	r0, #256	; 0x100
  5810a0:	e181a0d3 	ldrd	sl, [r1, r3]
  5810a4:	e3a01000 	mov	r1, #0	; 0x0
  5810a8:	e00a2000 	and	r2, sl, r0
  5810ac:	e00b3001 	and	r3, fp, r1
  5810b0:	e3520c01 	cmp	r2, #256	; 0x100
  5810b4:	0a000082 	beq	5812c4 <_ZN9Character25teleportToNearestTriangleEt+0x258>
  5810b8:	e28d7058 	add	r7, sp, #88	; 0x58
  5810bc:	e1a01004 	mov	r1, r4
  5810c0:	e1a00007 	mov	r0, r7
  5810c4:	e28d5064 	add	r5, sp, #100	; 0x64
  5810c8:	e5943000 	ldr	r3, [r4]
  5810cc:	ed9f8a8d 	flds	s16, [pc, #564]
  5810d0:	e1a0e00f 	mov	lr, pc
  5810d4:	e593f06c 	ldr	pc, [r3, #108]
  5810d8:	e1a01008 	mov	r1, r8
  5810dc:	e1a03007 	mov	r3, r7
  5810e0:	e1a00005 	mov	r0, r5
  5810e4:	e1a02006 	mov	r2, r6
  5810e8:	e3a0c000 	mov	ip, #0	; 0x0
  5810ec:	ed8d8a00 	fsts	s16, [sp]
  5810f0:	e58dc008 	str	ip, [sp, #8]
  5810f4:	ed8d8a01 	fsts	s16, [sp, #4]
  5810f8:	ebf97718 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  5810fc:	e5943000 	ldr	r3, [r4]
  581100:	e1a00004 	mov	r0, r4
  581104:	e1a01005 	mov	r1, r5
  581108:	e1a0e00f 	mov	lr, pc
  58110c:	e593f07c 	ldr	pc, [r3, #124]
  581110:	eef77a00 	fconsts	s15, #112
  581114:	e5943024 	ldr	r3, [r4, #36]
  581118:	ed8d8a14 	fsts	s16, [sp, #80]
  58111c:	ed8d8a09 	fsts	s16, [sp, #36]
  581120:	ed8d8a0a 	fsts	s16, [sp, #40]
  581124:	e3530000 	cmp	r3, #0	; 0x0
  581128:	ed8d8a0b 	fsts	s16, [sp, #44]
  58112c:	ed8d8a13 	fsts	s16, [sp, #76]
  581130:	edcd7a15 	fsts	s15, [sp, #84]
  581134:	edcd7a0c 	fsts	s15, [sp, #48]
  581138:	0a000068 	beq	5812e0 <_ZN9Character25teleportToNearestTriangleEt+0x274>
  58113c:	e1a00003 	mov	r0, r3
  581140:	e5933000 	ldr	r3, [r3]
  581144:	e1a0e00f 	mov	lr, pc
  581148:	e593f050 	ldr	pc, [r3, #80]
  58114c:	e28d2040 	add	r2, sp, #64	; 0x40
  581150:	e28d104c 	add	r1, sp, #76	; 0x4c
  581154:	e28d7034 	add	r7, sp, #52	; 0x34
  581158:	e1a03000 	mov	r3, r0
  58115c:	e28d0024 	add	r0, sp, #36	; 0x24
  581160:	edd36a08 	flds	s13, [r3, #32]
  581164:	ed937a09 	flds	s14, [r3, #36]
  581168:	edd37a0a 	flds	s15, [r3, #40]
  58116c:	edcd6a10 	fsts	s13, [sp, #64]
  581170:	ed8d7a11 	fsts	s14, [sp, #68]
  581174:	edcd7a12 	fsts	s15, [sp, #72]
  581178:	ebf82073 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  58117c:	e5943000 	ldr	r3, [r4]
  581180:	e1a00004 	mov	r0, r4
  581184:	e5938084 	ldr	r8, [r3, #132]
  581188:	e1a0e00f 	mov	lr, pc
  58118c:	e593f070 	ldr	pc, [r3, #112]
  581190:	ed9d4a09 	flds	s8, [sp, #36]
  581194:	eddd5a0a 	flds	s11, [sp, #40]
  581198:	ed9d3a0b 	flds	s6, [sp, #44]
  58119c:	eddd2a0c 	flds	s5, [sp, #48]
  5811a0:	e28d1014 	add	r1, sp, #20	; 0x14
  5811a4:	ed905a00 	flds	s10, [r0]
  5811a8:	ed902a03 	flds	s4, [r0, #12]
  5811ac:	ee256a04 	fmuls	s12, s10, s8
  5811b0:	edd03a01 	flds	s7, [r0, #4]
  5811b4:	edd04a02 	flds	s9, [r0, #8]
  5811b8:	e1a00004 	mov	r0, r4
  5811bc:	ee646a02 	fmuls	s13, s8, s4
  5811c0:	ee227a25 	fmuls	s14, s4, s11
  5811c4:	ee627a03 	fmuls	s15, s4, s6
  5811c8:	ee126a82 	fmscs	s12, s5, s4
  5811cc:	ee426a85 	fmacs	s13, s5, s10
  5811d0:	ee027aa3 	fmacs	s14, s5, s7
  5811d4:	ee427aa4 	fmacs	s15, s5, s9
  5811d8:	ee056ae3 	fnmacs	s12, s11, s7
  5811dc:	ee456aa4 	fmacs	s13, s11, s9
  5811e0:	ee057a03 	fmacs	s14, s10, s6
  5811e4:	ee447a23 	fmacs	s15, s8, s7
  5811e8:	ee436a63 	fnmacs	s13, s6, s7
  5811ec:	ee047a64 	fnmacs	s14, s8, s9
  5811f0:	edcd6a05 	fsts	s13, [sp, #20]
  5811f4:	ee457a65 	fnmacs	s15, s10, s11
  5811f8:	ed8d7a06 	fsts	s14, [sp, #24]
  5811fc:	ee046ac3 	fnmacs	s12, s9, s6
  581200:	edcd7a07 	fsts	s15, [sp, #28]
  581204:	ed8d6a08 	fsts	s12, [sp, #32]
  581208:	e12fff38 	blx	r8
  58120c:	e1a01004 	mov	r1, r4
  581210:	e1a00007 	mov	r0, r7
  581214:	e5943000 	ldr	r3, [r4]
  581218:	e594802c 	ldr	r8, [r4, #44]
  58121c:	e1a0e00f 	mov	lr, pc
  581220:	e593f06c 	ldr	pc, [r3, #108]
  581224:	e5943000 	ldr	r3, [r4]
  581228:	e1a00004 	mov	r0, r4
  58122c:	e1a0e00f 	mov	lr, pc
  581230:	e593f0bc 	ldr	pc, [r3, #188]
  581234:	e1a01007 	mov	r1, r7
  581238:	e1a03000 	mov	r3, r0
  58123c:	edd07a02 	flds	s15, [r0, #8]
  581240:	ed937a05 	flds	s14, [r3, #20]
  581244:	ee777a67 	fsubs	s15, s14, s15
  581248:	e1a00008 	mov	r0, r8
  58124c:	ee172a90 	fmrs	r2, s15
  581250:	ebf9574e 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  581254:	e5943000 	ldr	r3, [r4]
  581258:	e1a00004 	mov	r0, r4
  58125c:	e594702c 	ldr	r7, [r4, #44]
  581260:	e1a0e00f 	mov	lr, pc
  581264:	e593f0bc 	ldr	pc, [r3, #188]
  581268:	e1a01005 	mov	r1, r5
  58126c:	eddf6a25 	flds	s13, [pc, #148]
  581270:	e1a03000 	mov	r3, r0
  581274:	ed937a05 	flds	s14, [r3, #20]
  581278:	edd37a02 	flds	s15, [r3, #8]
  58127c:	ee777a67 	fsubs	s15, s14, s15
  581280:	e1a00007 	mov	r0, r7
  581284:	e3a03000 	mov	r3, #0	; 0x0
  581288:	edcd6a00 	fsts	s13, [sp]
  58128c:	ee172a90 	fmrs	r2, s15
  581290:	ebf95762 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  581294:	e5943000 	ldr	r3, [r4]
  581298:	e1a01005 	mov	r1, r5
  58129c:	e58d006c 	str	r0, [sp, #108]
  5812a0:	e1a00004 	mov	r0, r4
  5812a4:	e1a0e00f 	mov	lr, pc
  5812a8:	e593f07c 	ldr	pc, [r3, #124]
  5812ac:	e1a00004 	mov	r0, r4
  5812b0:	ebffb716 	bl	56ef10 <_ZN9Character8goToIdleEv>
  5812b4:	e1a00006 	mov	r0, r6
  5812b8:	e28dd070 	add	sp, sp, #112	; 0x70
  5812bc:	ecbd8b02 	vldmia	sp!, {d8}
  5812c0:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  5812c4:	e3530000 	cmp	r3, #0	; 0x0
  5812c8:	1affff7a 	bne	5810b8 <_ZN9Character25teleportToNearestTriangleEt+0x4c>
  5812cc:	e5943000 	ldr	r3, [r4]
  5812d0:	e1a00004 	mov	r0, r4
  5812d4:	e1a0e00f 	mov	lr, pc
  5812d8:	e593f1e0 	ldr	pc, [r3, #480]
  5812dc:	eaffff75 	b	5810b8 <_ZN9Character25teleportToNearestTriangleEt+0x4c>
  5812e0:	e59f0024 	ldr	r0, [pc, #36]	; 58130c <_ZN9Character25teleportToNearestTriangleEt+0x2a0>
  5812e4:	e3a010a6 	mov	r1, #166	; 0xa6
  5812e8:	e59f2020 	ldr	r2, [pc, #32]	; 581310 <_ZN9Character25teleportToNearestTriangleEt+0x2a4>
  5812ec:	e59f3020 	ldr	r3, [pc, #32]	; 581314 <_ZN9Character25teleportToNearestTriangleEt+0x2a8>
  5812f0:	e08f0000 	add	r0, pc, r0
  5812f4:	e08f2002 	add	r2, pc, r2
  5812f8:	e08f3003 	add	r3, pc, r3
  5812fc:	ebf7c01f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  581300:	e5943024 	ldr	r3, [r4, #36]
  581304:	eaffff8c 	b	58113c <_ZN9Character25teleportToNearestTriangleEt+0xd0>
  581308:	00000000 	.word	0x00000000
  58130c:	007a8aa4 	.word	0x007a8aa4
  581310:	007ce68c 	.word	0x007ce68c
  581314:	007a8ad8 	.word	0x007a8ad8
