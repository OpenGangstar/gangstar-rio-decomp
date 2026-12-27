/* _ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi
 * PhysicAttributes::RunAStar(std::list<AStarNode, GameAllocator<AStarNode> >&, std::list<AStarNode, GameAllocator<AStarNode> >&, TriangleUID&, TriangleUID&, glitch::core::vector3d<float>, int, bool, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26730
 * Address: 0x003dbfbc  Size: 0xa54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 26730
 * Status: analysis listing
 */

003dbfbc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi>:
  3dbfbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3dbfc0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3dbfc4:	e24ddf49 	sub	sp, sp, #292	; 0x124
  3dbfc8:	e1a04002 	mov	r4, r2
  3dbfcc:	e3a02000 	mov	r2, #0	; 0x0
  3dbfd0:	e58d301c 	str	r3, [sp, #28]
  3dbfd4:	e58d1010 	str	r1, [sp, #16]
  3dbfd8:	e58d0050 	str	r0, [sp, #80]
  3dbfdc:	e5d13085 	ldrb	r3, [r1, #133]
  3dbfe0:	e5dd0168 	ldrb	r0, [sp, #360]
  3dbfe4:	e3530000 	cmp	r3, #0	; 0x0
  3dbfe8:	e58d211c 	str	r2, [sp, #284]
  3dbfec:	11a0a000 	movne	sl, r0
  3dbff0:	e5dd116c 	ldrb	r1, [sp, #364]
  3dbff4:	e59d201c 	ldr	r2, [sp, #28]
  3dbff8:	122a3001 	eorne	r3, sl, #1	; 0x1
  3dbffc:	e59dc164 	ldr	ip, [sp, #356]
  3dc000:	e58d0054 	str	r0, [sp, #84]
  3dc004:	11a03083 	lslne	r3, r3, #1
  3dc008:	e58d1040 	str	r1, [sp, #64]
  3dc00c:	e083300c 	add	r3, r3, ip
  3dc010:	e5922000 	ldr	r2, [r2]
  3dc014:	e3a01000 	mov	r1, #0	; 0x0
  3dc018:	e0833183 	add	r3, r3, r3, lsl #3
  3dc01c:	e59d001c 	ldr	r0, [sp, #28]
  3dc020:	e58d3048 	str	r3, [sp, #72]
  3dc024:	e08ca18c 	add	sl, ip, ip, lsl #3
  3dc028:	e58d205c 	str	r2, [sp, #92]
  3dc02c:	e59f35c4 	ldr	r3, [pc, #1476]	; 3dc5f8 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x63c>
  3dc030:	e59f25c4 	ldr	r2, [pc, #1476]	; 3dc5fc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x640>
  3dc034:	e59f65c4 	ldr	r6, [pc, #1476]	; 3dc600 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x644>
  3dc038:	e59f55c4 	ldr	r5, [pc, #1476]	; 3dc604 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x648>
  3dc03c:	e58d0058 	str	r0, [sp, #88]
  3dc040:	e08f5005 	add	r5, pc, r5
  3dc044:	e58d100c 	str	r1, [sp, #12]
  3dc048:	e58d2018 	str	r2, [sp, #24]
  3dc04c:	e58d3038 	str	r3, [sp, #56]
  3dc050:	e58da04c 	str	sl, [sp, #76]
  3dc054:	e5943000 	ldr	r3, [r4]
  3dc058:	e1530004 	cmp	r3, r4
  3dc05c:	0a000267 	beq	3dca00 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0xa44>
  3dc060:	e5933000 	ldr	r3, [r3]
  3dc064:	e1540003 	cmp	r4, r3
  3dc068:	1afffffc 	bne	3dc060 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0xa4>
  3dc06c:	e59d100c 	ldr	r1, [sp, #12]
  3dc070:	e59d2170 	ldr	r2, [sp, #368]
  3dc074:	e2811001 	add	r1, r1, #1	; 0x1
  3dc078:	e58d100c 	str	r1, [sp, #12]
  3dc07c:	e1510002 	cmp	r1, r2
  3dc080:	c3520000 	cmpgt	r2, #0	; 0x0
  3dc084:	ca00025d 	bgt	3dca00 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0xa44>
  3dc088:	e28dc078 	add	ip, sp, #120	; 0x78
  3dc08c:	e59d1010 	ldr	r1, [sp, #16]
  3dc090:	e1a0000c 	mov	r0, ip
  3dc094:	e1a02004 	mov	r2, r4
  3dc098:	e28d3f47 	add	r3, sp, #284	; 0x11c
  3dc09c:	e58dc014 	str	ip, [sp, #20]
  3dc0a0:	ebffff94 	bl	3dbef8 <_ZN16PhysicAttributes17FindLowerCostNodeERSt4listI9AStarNode13GameAllocatorIS1_EEPSt14_List_iteratorIS1_E>
  3dc0a4:	e1dd77ba 	ldrh	r7, [sp, #122]
  3dc0a8:	e7953006 	ldr	r3, [r5, r6]
  3dc0ac:	e3a00020 	mov	r0, #32	; 0x20
  3dc0b0:	e5ddc07a 	ldrb	ip, [sp, #122]
  3dc0b4:	e1a071a7 	lsr	r7, r7, #3
  3dc0b8:	e1dde7b8 	ldrh	lr, [sp, #120]
  3dc0bc:	e593100c 	ldr	r1, [r3, #12]
  3dc0c0:	e20cc007 	and	ip, ip, #7	; 0x7
  3dc0c4:	e0877187 	add	r7, r7, r7, lsl #3
  3dc0c8:	e593202c 	ldr	r2, [r3, #44]
  3dc0cc:	e1a0828c 	lsl	r8, ip, #5
  3dc0d0:	e1a0e0ae 	lsr	lr, lr, #1
  3dc0d4:	e0817107 	add	r7, r1, r7, lsl #2
  3dc0d8:	e59da018 	ldr	sl, [sp, #24]
  3dc0dc:	e048c10c 	sub	ip, r8, ip, lsl #2
  3dc0e0:	e5977008 	ldr	r7, [r7, #8]
  3dc0e4:	e795100a 	ldr	r1, [r5, sl]
  3dc0e8:	e797c00c 	ldr	ip, [r7, ip]
  3dc0ec:	e3a07002 	mov	r7, #2	; 0x2
  3dc0f0:	e02ec09e 	mla	lr, lr, r0, ip
  3dc0f4:	e59ec014 	ldr	ip, [lr, #20]
  3dc0f8:	e1a0c08c 	lsl	ip, ip, #1
  3dc0fc:	e192e0bc 	ldrh	lr, [r2, ip]
  3dc100:	e7c4e197 	bfi	lr, r7, #3, #2
  3dc104:	e182e0bc 	strh	lr, [r2, ip]
  3dc108:	e1dd87ba 	ldrh	r8, [sp, #122]
  3dc10c:	e5dd207a 	ldrb	r2, [sp, #122]
  3dc110:	e593700c 	ldr	r7, [r3, #12]
  3dc114:	e1a081a8 	lsr	r8, r8, #3
  3dc118:	e2022007 	and	r2, r2, #7	; 0x7
  3dc11c:	e1ddc7b8 	ldrh	ip, [sp, #120]
  3dc120:	e0888188 	add	r8, r8, r8, lsl #3
  3dc124:	e1a0e282 	lsl	lr, r2, #5
  3dc128:	e593302c 	ldr	r3, [r3, #44]
  3dc12c:	e0877108 	add	r7, r7, r8, lsl #2
  3dc130:	e04e2102 	sub	r2, lr, r2, lsl #2
  3dc134:	e1a0c0ac 	lsr	ip, ip, #1
  3dc138:	e1d110b0 	ldrh	r1, [r1]
  3dc13c:	e597e008 	ldr	lr, [r7, #8]
  3dc140:	e79e2002 	ldr	r2, [lr, r2]
  3dc144:	e02c209c 	mla	ip, ip, r0, r2
  3dc148:	e59c2014 	ldr	r2, [ip, #20]
  3dc14c:	e1a02082 	lsl	r2, r2, #1
  3dc150:	e193c0b2 	ldrh	ip, [r3, r2]
  3dc154:	e7cfc311 	bfi	ip, r1, #6, #10
  3dc158:	e183c0b2 	strh	ip, [r3, r2]
  3dc15c:	ebfec081 	bl	38c368 <_Z11CustomAllocj>
  3dc160:	e3700008 	cmn	r0, #8	; 0x8
  3dc164:	0a00000d 	beq	3dc1a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x1e4>
  3dc168:	e59d3078 	ldr	r3, [sp, #120]
  3dc16c:	e5803008 	str	r3, [r0, #8]
  3dc170:	e59d307c 	ldr	r3, [sp, #124]
  3dc174:	e580300c 	str	r3, [r0, #12]
  3dc178:	eddd7a20 	flds	s15, [sp, #128]
  3dc17c:	edc07a04 	fsts	s15, [r0, #16]
  3dc180:	eddd7a21 	flds	s15, [sp, #132]
  3dc184:	edc07a05 	fsts	s15, [r0, #20]
  3dc188:	e1ddc8b8 	ldrh	ip, [sp, #136]
  3dc18c:	e1c0c1b8 	strh	ip, [r0, #24]
  3dc190:	e1dd18ba 	ldrh	r1, [sp, #138]
  3dc194:	e1c011ba 	strh	r1, [r0, #26]
  3dc198:	e1dd28bc 	ldrh	r2, [sp, #140]
  3dc19c:	e1c021bc 	strh	r2, [r0, #28]
  3dc1a0:	e59d101c 	ldr	r1, [sp, #28]
  3dc1a4:	eb217c9d 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3dc1a8:	e59d3040 	ldr	r3, [sp, #64]
  3dc1ac:	e3530000 	cmp	r3, #0	; 0x0
  3dc1b0:	1a000116 	bne	3dc610 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x654>
  3dc1b4:	e59da15c 	ldr	sl, [sp, #348]
  3dc1b8:	e30f3ff8 	movw	r3, #65528	; 0xfff8
  3dc1bc:	e1dd27ba 	ldrh	r2, [sp, #122]
  3dc1c0:	e3403000 	movt	r3, #0	; 0x0
  3dc1c4:	e1da10b2 	ldrh	r1, [sl, #2]
  3dc1c8:	e0212002 	eor	r2, r1, r2
  3dc1cc:	e0023003 	and	r3, r2, r3
  3dc1d0:	e3530000 	cmp	r3, #0	; 0x0
  3dc1d4:	1a00000c 	bne	3dc20c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x250>
  3dc1d8:	e5da2002 	ldrb	r2, [sl, #2]
  3dc1dc:	e5dd307a 	ldrb	r3, [sp, #122]
  3dc1e0:	e0223003 	eor	r3, r2, r3
  3dc1e4:	e3130007 	tst	r3, #7	; 0x7
  3dc1e8:	1a000007 	bne	3dc20c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x250>
  3dc1ec:	e1da10b0 	ldrh	r1, [sl]
  3dc1f0:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  3dc1f4:	e1dd27b8 	ldrh	r2, [sp, #120]
  3dc1f8:	e3403000 	movt	r3, #0	; 0x0
  3dc1fc:	e0212002 	eor	r2, r1, r2
  3dc200:	e0023003 	and	r3, r2, r3
  3dc204:	e3530000 	cmp	r3, #0	; 0x0
  3dc208:	0a000124 	beq	3dc6a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e4>
  3dc20c:	e59da010 	ldr	sl, [sp, #16]
  3dc210:	e5da3085 	ldrb	r3, [sl, #133]
  3dc214:	e3530000 	cmp	r3, #0	; 0x0
  3dc218:	1a000007 	bne	3dc23c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x280>
  3dc21c:	ed9d7a21 	flds	s14, [sp, #132]
  3dc220:	eddf7af3 	flds	s15, [pc, #972]
  3dc224:	eeb47ae7 	fcmpes	s14, s15
  3dc228:	eef1fa10 	fmstat
  3dc22c:	da000002 	ble	3dc23c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x280>
  3dc230:	e1dd38ba 	ldrh	r3, [sp, #138]
  3dc234:	e3530032 	cmp	r3, #50	; 0x32
  3dc238:	8a0001d3 	bhi	3dc98c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x9d0>
  3dc23c:	e59da11c 	ldr	sl, [sp, #284]
  3dc240:	e3a07000 	mov	r7, #0	; 0x0
  3dc244:	e28d20fc 	add	r2, sp, #252	; 0xfc
  3dc248:	e28d1e11 	add	r1, sp, #272	; 0x110
  3dc24c:	e1a0000a 	mov	r0, sl
  3dc250:	e58d2024 	str	r2, [sp, #36]
  3dc254:	e58d1020 	str	r1, [sp, #32]
  3dc258:	eb217c76 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  3dc25c:	e1a0000a 	mov	r0, sl
  3dc260:	e1a01007 	mov	r1, r7
  3dc264:	e28d3f43 	add	r3, sp, #268	; 0x10c
  3dc268:	e58d3028 	str	r3, [sp, #40]
  3dc26c:	ebfec043 	bl	38c380 <_Z10CustomFreePvi>
  3dc270:	e1dd37ba 	ldrh	r3, [sp, #122]
  3dc274:	e7952006 	ldr	r2, [r5, r6]
  3dc278:	e28da0f0 	add	sl, sp, #240	; 0xf0
  3dc27c:	e58da02c 	str	sl, [sp, #44]
  3dc280:	e28dcf42 	add	ip, sp, #264	; 0x108
  3dc284:	e1a031a3 	lsr	r3, r3, #3
  3dc288:	e5dd007a 	ldrb	r0, [sp, #122]
  3dc28c:	e592200c 	ldr	r2, [r2, #12]
  3dc290:	e3a08001 	mov	r8, #1	; 0x1
  3dc294:	e1a0a183 	lsl	sl, r3, #3
  3dc298:	e2000007 	and	r0, r0, #7	; 0x7
  3dc29c:	e08a9003 	add	r9, sl, r3
  3dc2a0:	e1dd17b8 	ldrh	r1, [sp, #120]
  3dc2a4:	e58dc030 	str	ip, [sp, #48]
  3dc2a8:	e28dc0e4 	add	ip, sp, #228	; 0xe4
  3dc2ac:	e0829109 	add	r9, r2, r9, lsl #2
  3dc2b0:	e58dc034 	str	ip, [sp, #52]
  3dc2b4:	e1a0c280 	lsl	ip, r0, #5
  3dc2b8:	e1a00100 	lsl	r0, r0, #2
  3dc2bc:	e5999008 	ldr	r9, [r9, #8]
  3dc2c0:	e060b00c 	rsb	fp, r0, ip
  3dc2c4:	e1a01831 	lsr	r1, r1, r8
  3dc2c8:	e3570002 	cmp	r7, #2	; 0x2
  3dc2cc:	e799900b 	ldr	r9, [r9, fp]
  3dc2d0:	e1a01281 	lsl	r1, r1, #5
  3dc2d4:	e0899001 	add	r9, r9, r1
  3dc2d8:	e1d9b1bc 	ldrh	fp, [r9, #28]
  3dc2dc:	e3e09000 	mvn	r9, #0	; 0x0
  3dc2e0:	e58d9114 	str	r9, [sp, #276]
  3dc2e4:	e28bb003 	add	fp, fp, #3	; 0x3
  3dc2e8:	ca0000a4 	bgt	3dc580 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x5c4>
  3dc2ec:	e08a3003 	add	r3, sl, r3
  3dc2f0:	e060000c 	rsb	r0, r0, ip
  3dc2f4:	e0823103 	add	r3, r2, r3, lsl #2
  3dc2f8:	e5933008 	ldr	r3, [r3, #8]
  3dc2fc:	e7933000 	ldr	r3, [r3, r0]
  3dc300:	e0831001 	add	r1, r3, r1
  3dc304:	e7913107 	ldr	r3, [r1, r7, lsl #2]
  3dc308:	e58d3114 	str	r3, [sp, #276]
  3dc30c:	e3730001 	cmn	r3, #1	; 0x1
  3dc310:	0a0000b5 	beq	3dc5ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x630>
  3dc314:	e28d1c01 	add	r1, sp, #256	; 0x100
  3dc318:	e28dcc01 	add	ip, sp, #256	; 0x100
  3dc31c:	e7959006 	ldr	r9, [r5, r6]
  3dc320:	e1d1a1b6 	ldrh	sl, [r1, #22]
  3dc324:	e5dd1116 	ldrb	r1, [sp, #278]
  3dc328:	e1dc01b4 	ldrh	r0, [ip, #20]
  3dc32c:	e1a0a1aa 	lsr	sl, sl, #3
  3dc330:	e2011007 	and	r1, r1, #7	; 0x7
  3dc334:	e08aa18a 	add	sl, sl, sl, lsl #3
  3dc338:	e1a0c281 	lsl	ip, r1, #5
  3dc33c:	e1a000a0 	lsr	r0, r0, #1
  3dc340:	e082210a 	add	r2, r2, sl, lsl #2
  3dc344:	e04c1101 	sub	r1, ip, r1, lsl #2
  3dc348:	e599c02c 	ldr	ip, [r9, #44]
  3dc34c:	e5922008 	ldr	r2, [r2, #8]
  3dc350:	e7922001 	ldr	r2, [r2, r1]
  3dc354:	e0820280 	add	r0, r2, r0, lsl #5
  3dc358:	e5902014 	ldr	r2, [r0, #20]
  3dc35c:	e7dc1082 	ldrb	r1, [ip, r2, lsl #1]
  3dc360:	e1a02082 	lsl	r2, r2, #1
  3dc364:	e3110006 	tst	r1, #6	; 0x6
  3dc368:	1a00009f 	bne	3dc5ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x630>
  3dc36c:	e19c90b2 	ldrh	r9, [ip, r2]
  3dc370:	e7e1a1d9 	ubfx	sl, r9, #3, #2
  3dc374:	e35a0002 	cmp	sl, #2	; 0x2
  3dc378:	e1a09329 	lsr	r9, r9, #6
  3dc37c:	0a0000d7 	beq	3dc6e0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x724>
  3dc380:	e59d0020 	ldr	r0, [sp, #32]
  3dc384:	e58d3110 	str	r3, [sp, #272]
  3dc388:	ebffebf3 	bl	3d735c <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID>
  3dc38c:	e59d1038 	ldr	r1, [sp, #56]
  3dc390:	e59d2164 	ldr	r2, [sp, #356]
  3dc394:	e59dc048 	ldr	ip, [sp, #72]
  3dc398:	e7953001 	ldr	r3, [r5, r1]
  3dc39c:	e3520001 	cmp	r2, #1	; 0x1
  3dc3a0:	e6ec0070 	uxtab	r0, ip, r0
  3dc3a4:	e0830100 	add	r0, r3, r0, lsl #2
  3dc3a8:	ed908a00 	flds	s16, [r0]
  3dc3ac:	eebd8ac8 	ftosizs	s16, s16
  3dc3b0:	0a0000d0 	beq	3dc6f8 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x73c>
  3dc3b4:	e3a03000 	mov	r3, #0	; 0x0
  3dc3b8:	e58d303c 	str	r3, [sp, #60]
  3dc3bc:	e59d3078 	ldr	r3, [sp, #120]
  3dc3c0:	e59d0024 	ldr	r0, [sp, #36]
  3dc3c4:	e59d1028 	ldr	r1, [sp, #40]
  3dc3c8:	e58d310c 	str	r3, [sp, #268]
  3dc3cc:	ebffec6d 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3dc3d0:	e59d3114 	ldr	r3, [sp, #276]
  3dc3d4:	e59d002c 	ldr	r0, [sp, #44]
  3dc3d8:	e59d1030 	ldr	r1, [sp, #48]
  3dc3dc:	e58d3108 	str	r3, [sp, #264]
  3dc3e0:	ebffec68 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3dc3e4:	e35a0001 	cmp	sl, #1	; 0x1
  3dc3e8:	0a00010c 	beq	3dc820 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x864>
  3dc3ec:	e59d1034 	ldr	r1, [sp, #52]
  3dc3f0:	e28d20d8 	add	r2, sp, #216	; 0xd8
  3dc3f4:	e59d0010 	ldr	r0, [sp, #16]
  3dc3f8:	eddd7a3c 	flds	s15, [sp, #240]
  3dc3fc:	edcd7a39 	fsts	s15, [sp, #228]
  3dc400:	eddd7a3d 	flds	s15, [sp, #244]
  3dc404:	edcd7a3a 	fsts	s15, [sp, #232]
  3dc408:	eddd7a3e 	flds	s15, [sp, #248]
  3dc40c:	edcd7a3b 	fsts	s15, [sp, #236]
  3dc410:	eddd7a3f 	flds	s15, [sp, #252]
  3dc414:	edcd7a36 	fsts	s15, [sp, #216]
  3dc418:	eddd7a40 	flds	s15, [sp, #256]
  3dc41c:	edcd7a37 	fsts	s15, [sp, #220]
  3dc420:	eddd7a41 	flds	s15, [sp, #260]
  3dc424:	edcd7a38 	fsts	s15, [sp, #224]
  3dc428:	ebfffed1 	bl	3dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>
  3dc42c:	e28d10cc 	add	r1, sp, #204	; 0xcc
  3dc430:	e28d20c0 	add	r2, sp, #192	; 0xc0
  3dc434:	e59dc160 	ldr	ip, [sp, #352]
  3dc438:	eddd7a3c 	flds	s15, [sp, #240]
  3dc43c:	ed9d7a3e 	flds	s14, [sp, #248]
  3dc440:	edcd7a33 	fsts	s15, [sp, #204]
  3dc444:	eddd7a3d 	flds	s15, [sp, #244]
  3dc448:	edcd7a34 	fsts	s15, [sp, #208]
  3dc44c:	eddc7a00 	flds	s15, [ip]
  3dc450:	ed8d7a35 	fsts	s14, [sp, #212]
  3dc454:	ed9c7a01 	flds	s14, [ip, #4]
  3dc458:	edcd7a30 	fsts	s15, [sp, #192]
  3dc45c:	eddc7a02 	flds	s15, [ip, #8]
  3dc460:	ed8d7a31 	fsts	s14, [sp, #196]
  3dc464:	edcd7a32 	fsts	s15, [sp, #200]
  3dc468:	ee080a90 	fmsr	s17, r0
  3dc46c:	e59d0010 	ldr	r0, [sp, #16]
  3dc470:	ebfffebf 	bl	3dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>
  3dc474:	e28d1c01 	add	r1, sp, #256	; 0x100
  3dc478:	e59d301c 	ldr	r3, [sp, #28]
  3dc47c:	ed9d9a21 	flds	s18, [sp, #132]
  3dc480:	e1d121b4 	ldrh	r2, [r1, #20]
  3dc484:	e1ddc8ba 	ldrh	ip, [sp, #138]
  3dc488:	e5939004 	ldr	r9, [r3, #4]
  3dc48c:	e1a020a2 	lsr	r2, r2, #1
  3dc490:	e59da114 	ldr	sl, [sp, #276]
  3dc494:	ee090a90 	fmsr	s19, r0
  3dc498:	e1d101b6 	ldrh	r0, [r1, #22]
  3dc49c:	e5dd1116 	ldrb	r1, [sp, #278]
  3dc4a0:	e58dc044 	str	ip, [sp, #68]
  3dc4a4:	e2011007 	and	r1, r1, #7	; 0x7
  3dc4a8:	e1a001a0 	lsr	r0, r0, #3
  3dc4ac:	eb00082d 	bl	3de568 <_ZN16PhysicAttributes16GetNeighborsFlagEiii>
  3dc4b0:	e3a0c001 	mov	ip, #1	; 0x1
  3dc4b4:	e1a03000 	mov	r3, r0
  3dc4b8:	e59d0018 	ldr	r0, [sp, #24]
  3dc4bc:	e1d320b0 	ldrh	r2, [r3]
  3dc4c0:	e7951000 	ldr	r1, [r5, r0]
  3dc4c4:	e3a00020 	mov	r0, #32	; 0x20
  3dc4c8:	e7c4219c 	bfi	r2, ip, #3, #2
  3dc4cc:	e1c320b0 	strh	r2, [r3]
  3dc4d0:	e1d110b0 	ldrh	r1, [r1]
  3dc4d4:	e7cf2311 	bfi	r2, r1, #6, #10
  3dc4d8:	e1c320b0 	strh	r2, [r3]
  3dc4dc:	ebfebfa1 	bl	38c368 <_Z11CustomAllocj>
  3dc4e0:	e3700008 	cmn	r0, #8	; 0x8
  3dc4e4:	0a00000e 	beq	3dc524 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x568>
  3dc4e8:	eeb88ac8 	fsitos	s16, s16
  3dc4ec:	e580a008 	str	sl, [r0, #8]
  3dc4f0:	e59d103c 	ldr	r1, [sp, #60]
  3dc4f4:	e2899008 	add	r9, r9, #8	; 0x8
  3dc4f8:	e580900c 	str	r9, [r0, #12]
  3dc4fc:	e1c011bc 	strh	r1, [r0, #28]
  3dc500:	e59d2044 	ldr	r2, [sp, #68]
  3dc504:	e1c071b8 	strh	r7, [r0, #24]
  3dc508:	ee089a88 	fmacs	s18, s17, s16
  3dc50c:	e2823001 	add	r3, r2, #1	; 0x1
  3dc510:	e1c031ba 	strh	r3, [r0, #26]
  3dc514:	eef27a04 	fconsts	s15, #36
  3dc518:	ed809a05 	fsts	s18, [r0, #20]
  3dc51c:	ee099aa7 	fmacs	s18, s19, s15
  3dc520:	ed809a04 	fsts	s18, [r0, #16]
  3dc524:	e1a01004 	mov	r1, r4
  3dc528:	eb217bbc 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3dc52c:	e1a03008 	mov	r3, r8
  3dc530:	e15b0003 	cmp	fp, r3
  3dc534:	e2877001 	add	r7, r7, #1	; 0x1
  3dc538:	e2888001 	add	r8, r8, #1	; 0x1
  3dc53c:	dafffec4 	ble	3dc054 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x98>
  3dc540:	e1dd37ba 	ldrh	r3, [sp, #122]
  3dc544:	e3570002 	cmp	r7, #2	; 0x2
  3dc548:	e1dd17b8 	ldrh	r1, [sp, #120]
  3dc54c:	e3e09000 	mvn	r9, #0	; 0x0
  3dc550:	e5dd007a 	ldrb	r0, [sp, #122]
  3dc554:	e7952006 	ldr	r2, [r5, r6]
  3dc558:	e1a031a3 	lsr	r3, r3, #3
  3dc55c:	e2000007 	and	r0, r0, #7	; 0x7
  3dc560:	e1a010a1 	lsr	r1, r1, #1
  3dc564:	e1a0a183 	lsl	sl, r3, #3
  3dc568:	e58d9114 	str	r9, [sp, #276]
  3dc56c:	e1a0c280 	lsl	ip, r0, #5
  3dc570:	e592200c 	ldr	r2, [r2, #12]
  3dc574:	e1a01281 	lsl	r1, r1, #5
  3dc578:	e1a00100 	lsl	r0, r0, #2
  3dc57c:	daffff5a 	ble	3dc2ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x330>
  3dc580:	e08a3003 	add	r3, sl, r3
  3dc584:	e060000c 	rsb	r0, r0, ip
  3dc588:	e0823103 	add	r3, r2, r3, lsl #2
  3dc58c:	e5933008 	ldr	r3, [r3, #8]
  3dc590:	e7933000 	ldr	r3, [r3, r0]
  3dc594:	e0831001 	add	r1, r3, r1
  3dc598:	e1d131bc 	ldrh	r3, [r1, #28]
  3dc59c:	e3530000 	cmp	r3, #0	; 0x0
  3dc5a0:	17950006 	ldrne	r0, [r5, r6]
  3dc5a4:	15913018 	ldrne	r3, [r1, #24]
  3dc5a8:	15901020 	ldrne	r1, [r0, #32]
  3dc5ac:	10813103 	addne	r3, r1, r3, lsl #2
  3dc5b0:	e247110f 	sub	r1, r7, #-1073741821	; 0xc0000003
  3dc5b4:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  3dc5b8:	e3130001 	tst	r3, #1	; 0x1
  3dc5bc:	e58d3114 	str	r3, [sp, #276]
  3dc5c0:	0affff51 	beq	3dc30c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x350>
  3dc5c4:	e28d0c01 	add	r0, sp, #256	; 0x100
  3dc5c8:	e1d011b6 	ldrh	r1, [r0, #22]
  3dc5cc:	e5dd0116 	ldrb	r0, [sp, #278]
  3dc5d0:	e1a011a1 	lsr	r1, r1, #3
  3dc5d4:	e2000007 	and	r0, r0, #7	; 0x7
  3dc5d8:	e0811181 	add	r1, r1, r1, lsl #3
  3dc5dc:	e0821101 	add	r1, r2, r1, lsl #2
  3dc5e0:	e5d11006 	ldrb	r1, [r1, #6]
  3dc5e4:	e1500001 	cmp	r0, r1
  3dc5e8:	0affff47 	beq	3dc30c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x350>
  3dc5ec:	e1a03008 	mov	r3, r8
  3dc5f0:	eaffffce 	b	3dc530 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x574>
  3dc5f4:	453b8000 	.word	0x453b8000
  3dc5f8:	00001370 	.word	0x00001370
  3dc5fc:	000037ec 	.word	0x000037ec
  3dc600:	00004680 	.word	0x00004680
  3dc604:	00aa9464 	.word	0x00aa9464
  3dc608:	009512bc 	.word	0x009512bc
  3dc60c:	43fa0000 	.word	0x43fa0000
  3dc610:	e59d015c 	ldr	r0, [sp, #348]
  3dc614:	e30f3ff8 	movw	r3, #65528	; 0xfff8
  3dc618:	e1dd27ba 	ldrh	r2, [sp, #122]
  3dc61c:	e3403000 	movt	r3, #0	; 0x0
  3dc620:	e1d010b2 	ldrh	r1, [r0, #2]
  3dc624:	e0212002 	eor	r2, r1, r2
  3dc628:	e0023003 	and	r3, r2, r3
  3dc62c:	e3530000 	cmp	r3, #0	; 0x0
  3dc630:	1a00000c 	bne	3dc668 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6ac>
  3dc634:	e5d02002 	ldrb	r2, [r0, #2]
  3dc638:	e5dd307a 	ldrb	r3, [sp, #122]
  3dc63c:	e0223003 	eor	r3, r2, r3
  3dc640:	e3130007 	tst	r3, #7	; 0x7
  3dc644:	1a000007 	bne	3dc668 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6ac>
  3dc648:	e1d010b0 	ldrh	r1, [r0]
  3dc64c:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  3dc650:	e1dd27b8 	ldrh	r2, [sp, #120]
  3dc654:	e3403000 	movt	r3, #0	; 0x0
  3dc658:	e0212002 	eor	r2, r1, r2
  3dc65c:	e0023003 	and	r3, r2, r3
  3dc660:	e3530000 	cmp	r3, #0	; 0x0
  3dc664:	0a00000d 	beq	3dc6a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e4>
  3dc668:	e59d3078 	ldr	r3, [sp, #120]
  3dc66c:	e28d0e12 	add	r0, sp, #288	; 0x120
  3dc670:	e5203008 	str	r3, [r0, #-8]!
  3dc674:	ebffeb38 	bl	3d735c <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID>
  3dc678:	e59dc038 	ldr	ip, [sp, #56]
  3dc67c:	e59d104c 	ldr	r1, [sp, #76]
  3dc680:	ed5f7a1f 	flds	s15, [pc, #-124]
  3dc684:	e795300c 	ldr	r3, [r5, ip]
  3dc688:	e0810000 	add	r0, r1, r0
  3dc68c:	e0830100 	add	r0, r3, r0, lsl #2
  3dc690:	ed907a00 	flds	s14, [r0]
  3dc694:	eeb47a67 	fcmps	s14, s15
  3dc698:	eef1fa10 	fmstat
  3dc69c:	0afffee6 	beq	3dc23c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x280>
  3dc6a0:	e3a04001 	mov	r4, #1	; 0x1
  3dc6a4:	e59da00c 	ldr	sl, [sp, #12]
  3dc6a8:	e35a0f7d 	cmp	sl, #500	; 0x1f4
  3dc6ac:	ca0000ce 	bgt	3dc9ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0xa30>
  3dc6b0:	e3540000 	cmp	r4, #0	; 0x0
  3dc6b4:	059d101c 	ldreq	r1, [sp, #28]
  3dc6b8:	159d0050 	ldrne	r0, [sp, #80]
  3dc6bc:	159dc058 	ldrne	ip, [sp, #88]
  3dc6c0:	05913000 	ldreq	r3, [r1]
  3dc6c4:	059d2050 	ldreq	r2, [sp, #80]
  3dc6c8:	1580c000 	strne	ip, [r0]
  3dc6cc:	05823000 	streq	r3, [r2]
  3dc6d0:	e59d0050 	ldr	r0, [sp, #80]
  3dc6d4:	e28ddf49 	add	sp, sp, #292	; 0x124
  3dc6d8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3dc6dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3dc6e0:	e59d0018 	ldr	r0, [sp, #24]
  3dc6e4:	e7952000 	ldr	r2, [r5, r0]
  3dc6e8:	e1d220b0 	ldrh	r2, [r2]
  3dc6ec:	e1520009 	cmp	r2, r9
  3dc6f0:	1affff22 	bne	3dc380 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3c4>
  3dc6f4:	eaffffbc 	b	3dc5ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x630>
  3dc6f8:	e59d0010 	ldr	r0, [sp, #16]
  3dc6fc:	e5d03085 	ldrb	r3, [r0, #133]
  3dc700:	e3530000 	cmp	r3, #0	; 0x0
  3dc704:	0a000002 	beq	3dc714 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x758>
  3dc708:	e59d1054 	ldr	r1, [sp, #84]
  3dc70c:	e3510000 	cmp	r1, #0	; 0x0
  3dc710:	0affff27 	beq	3dc3b4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3f8>
  3dc714:	e3570002 	cmp	r7, #2	; 0x2
  3dc718:	caffff25 	bgt	3dc3b4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3f8>
  3dc71c:	e1dd07ba 	ldrh	r0, [sp, #122]
  3dc720:	e7952006 	ldr	r2, [r5, r6]
  3dc724:	e5dd307a 	ldrb	r3, [sp, #122]
  3dc728:	e1a001a0 	lsr	r0, r0, #3
  3dc72c:	e592c00c 	ldr	ip, [r2, #12]
  3dc730:	e2033007 	and	r3, r3, #7	; 0x7
  3dc734:	e0800180 	add	r0, r0, r0, lsl #3
  3dc738:	e1a01283 	lsl	r1, r3, #5
  3dc73c:	e08c0100 	add	r0, ip, r0, lsl #2
  3dc740:	e0411103 	sub	r1, r1, r3, lsl #2
  3dc744:	e5900008 	ldr	r0, [r0, #8]
  3dc748:	e0803001 	add	r3, r0, r1
  3dc74c:	e5d33018 	ldrb	r3, [r3, #24]
  3dc750:	e3530000 	cmp	r3, #0	; 0x0
  3dc754:	0affff16 	beq	3dc3b4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3f8>
  3dc758:	e1ddc7b8 	ldrh	ip, [sp, #120]
  3dc75c:	e1a03008 	mov	r3, r8
  3dc760:	e7901001 	ldr	r1, [r0, r1]
  3dc764:	e1a0c0ac 	lsr	ip, ip, #1
  3dc768:	e081128c 	add	r1, r1, ip, lsl #5
  3dc76c:	e5d11012 	ldrb	r1, [r1, #18]
  3dc770:	e2011003 	and	r1, r1, #3	; 0x3
  3dc774:	e1510008 	cmp	r1, r8
  3dc778:	0affff6c 	beq	3dc530 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x574>
  3dc77c:	e59d0014 	ldr	r0, [sp, #20]
  3dc780:	e98d0104 	stmib	sp, {r2, r8}
  3dc784:	ebff0d9e 	bl	39fe04 <_ZNK11TriangleUID14isIntersectionEv>
  3dc788:	e99d000c 	ldmib	sp, {r2, r3}
  3dc78c:	e3500000 	cmp	r0, #0	; 0x0
  3dc790:	1a000013 	bne	3dc7e4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x828>
  3dc794:	e1dd17ba 	ldrh	r1, [sp, #122]
  3dc798:	e5dd007a 	ldrb	r0, [sp, #122]
  3dc79c:	e592200c 	ldr	r2, [r2, #12]
  3dc7a0:	e1a011a1 	lsr	r1, r1, #3
  3dc7a4:	e2000007 	and	r0, r0, #7	; 0x7
  3dc7a8:	e58d003c 	str	r0, [sp, #60]
  3dc7ac:	e3a00024 	mov	r0, #36	; 0x24
  3dc7b0:	e1ddc7b8 	ldrh	ip, [sp, #120]
  3dc7b4:	e0222190 	mla	r2, r0, r1, r2
  3dc7b8:	e59d003c 	ldr	r0, [sp, #60]
  3dc7bc:	e3a0101c 	mov	r1, #28	; 0x1c
  3dc7c0:	e1a0c0ac 	lsr	ip, ip, #1
  3dc7c4:	e0010091 	mul	r1, r1, r0
  3dc7c8:	e5922008 	ldr	r2, [r2, #8]
  3dc7cc:	e7922001 	ldr	r2, [r2, r1]
  3dc7d0:	e082228c 	add	r2, r2, ip, lsl #5
  3dc7d4:	e5d22012 	ldrb	r2, [r2, #18]
  3dc7d8:	e7e12152 	ubfx	r2, r2, #2, #2
  3dc7dc:	e1520008 	cmp	r2, r8
  3dc7e0:	0affff52 	beq	3dc530 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x574>
  3dc7e4:	e28d0f45 	add	r0, sp, #276	; 0x114
  3dc7e8:	ebff0d85 	bl	39fe04 <_ZNK11TriangleUID14isIntersectionEv>
  3dc7ec:	e3500000 	cmp	r0, #0	; 0x0
  3dc7f0:	0afffeef 	beq	3dc3b4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3f8>
  3dc7f4:	e59d1054 	ldr	r1, [sp, #84]
  3dc7f8:	e3510000 	cmp	r1, #0	; 0x0
  3dc7fc:	1afffeec 	bne	3dc3b4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x3f8>
  3dc800:	e1dd38bc 	ldrh	r3, [sp, #140]
  3dc804:	ee182a10 	fmrs	r2, s16
  3dc808:	e2833001 	add	r3, r3, #1	; 0x1
  3dc80c:	e58d303c 	str	r3, [sp, #60]
  3dc810:	e3530005 	cmp	r3, #5	; 0x5
  3dc814:	c3a02ffa 	movgt	r2, #1000	; 0x3e8
  3dc818:	ee082a10 	fmsr	s16, r2
  3dc81c:	eafffee6 	b	3dc3bc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x400>
  3dc820:	e59da018 	ldr	sl, [sp, #24]
  3dc824:	e795300a 	ldr	r3, [r5, sl]
  3dc828:	e1d330b0 	ldrh	r3, [r3]
  3dc82c:	e1530009 	cmp	r3, r9
  3dc830:	1afffeed 	bne	3dc3ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x430>
  3dc834:	e59d2114 	ldr	r2, [sp, #276]
  3dc838:	e594a000 	ldr	sl, [r4]
  3dc83c:	e7e71852 	ubfx	r1, r2, #16, #8
  3dc840:	e58d2060 	str	r2, [sp, #96]
  3dc844:	e6ffc072 	uxth	ip, r2
  3dc848:	e1a02822 	lsr	r2, r2, #16
  3dc84c:	e15a0004 	cmp	sl, r4
  3dc850:	e30f3ff8 	movw	r3, #65528	; 0xfff8
  3dc854:	e3403000 	movt	r3, #0	; 0x0
  3dc858:	0affff63 	beq	3dc5ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x630>
  3dc85c:	e1da00ba 	ldrh	r0, [sl, #10]
  3dc860:	e0220000 	eor	r0, r2, r0
  3dc864:	e0003003 	and	r3, r0, r3
  3dc868:	e3530000 	cmp	r3, #0	; 0x0
  3dc86c:	1a00000a 	bne	3dc89c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x8e0>
  3dc870:	e5da000a 	ldrb	r0, [sl, #10]
  3dc874:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  3dc878:	e3403000 	movt	r3, #0	; 0x0
  3dc87c:	e0210000 	eor	r0, r1, r0
  3dc880:	e3100007 	tst	r0, #7	; 0x7
  3dc884:	1a000004 	bne	3dc89c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x8e0>
  3dc888:	e1da00b8 	ldrh	r0, [sl, #8]
  3dc88c:	e02c0000 	eor	r0, ip, r0
  3dc890:	e0003003 	and	r3, r0, r3
  3dc894:	e3530000 	cmp	r3, #0	; 0x0
  3dc898:	0a000001 	beq	3dc8a4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x8e8>
  3dc89c:	e59aa000 	ldr	sl, [sl]
  3dc8a0:	eaffffe9 	b	3dc84c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x890>
  3dc8a4:	e28d10b4 	add	r1, sp, #180	; 0xb4
  3dc8a8:	e28d20a8 	add	r2, sp, #168	; 0xa8
  3dc8ac:	e59d0010 	ldr	r0, [sp, #16]
  3dc8b0:	eddd7a3c 	flds	s15, [sp, #240]
  3dc8b4:	edcd7a2d 	fsts	s15, [sp, #180]
  3dc8b8:	eddd7a3d 	flds	s15, [sp, #244]
  3dc8bc:	edcd7a2e 	fsts	s15, [sp, #184]
  3dc8c0:	eddd7a3e 	flds	s15, [sp, #248]
  3dc8c4:	edcd7a2f 	fsts	s15, [sp, #188]
  3dc8c8:	eddd7a3f 	flds	s15, [sp, #252]
  3dc8cc:	edcd7a2a 	fsts	s15, [sp, #168]
  3dc8d0:	eddd7a40 	flds	s15, [sp, #256]
  3dc8d4:	edcd7a2b 	fsts	s15, [sp, #172]
  3dc8d8:	eddd7a41 	flds	s15, [sp, #260]
  3dc8dc:	edcd7a2c 	fsts	s15, [sp, #176]
  3dc8e0:	ebfffda3 	bl	3dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>
  3dc8e4:	e28d109c 	add	r1, sp, #156	; 0x9c
  3dc8e8:	e28d2090 	add	r2, sp, #144	; 0x90
  3dc8ec:	e59d3160 	ldr	r3, [sp, #352]
  3dc8f0:	eddd7a3c 	flds	s15, [sp, #240]
  3dc8f4:	ed9d7a3e 	flds	s14, [sp, #248]
  3dc8f8:	edcd7a27 	fsts	s15, [sp, #156]
  3dc8fc:	eeb88ac8 	fsitos	s16, s16
  3dc900:	eddd7a3d 	flds	s15, [sp, #244]
  3dc904:	edcd7a28 	fsts	s15, [sp, #160]
  3dc908:	edd37a00 	flds	s15, [r3]
  3dc90c:	ed8d7a29 	fsts	s14, [sp, #164]
  3dc910:	ed937a01 	flds	s14, [r3, #4]
  3dc914:	edcd7a24 	fsts	s15, [sp, #144]
  3dc918:	edd37a02 	flds	s15, [r3, #8]
  3dc91c:	ed8d7a25 	fsts	s14, [sp, #148]
  3dc920:	edcd7a26 	fsts	s15, [sp, #152]
  3dc924:	ee080a90 	fmsr	s17, r0
  3dc928:	e59d0010 	ldr	r0, [sp, #16]
  3dc92c:	ebfffd90 	bl	3dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>
  3dc930:	eddd7a21 	flds	s15, [sp, #132]
  3dc934:	ee487a88 	fmacs	s15, s17, s16
  3dc938:	ed9a7a05 	flds	s14, [sl, #20]
  3dc93c:	eeb47ae7 	fcmpes	s14, s15
  3dc940:	eef1fa10 	fmstat
  3dc944:	ee060a90 	fmsr	s13, r0
  3dc948:	daffff27 	ble	3dc5ec <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x630>
  3dc94c:	eeb27a04 	fconsts	s14, #36
  3dc950:	e59dc01c 	ldr	ip, [sp, #28]
  3dc954:	e59c2004 	ldr	r2, [ip, #4]
  3dc958:	edca7a05 	fsts	s15, [sl, #20]
  3dc95c:	e1ca71b8 	strh	r7, [sl, #24]
  3dc960:	e2823008 	add	r3, r2, #8	; 0x8
  3dc964:	e58a300c 	str	r3, [sl, #12]
  3dc968:	e1a03008 	mov	r3, r8
  3dc96c:	ee467a87 	fmacs	s15, s13, s14
  3dc970:	edca7a04 	fsts	s15, [sl, #16]
  3dc974:	e1d221ba 	ldrh	r2, [r2, #26]
  3dc978:	e59d003c 	ldr	r0, [sp, #60]
  3dc97c:	e2822001 	add	r2, r2, #1	; 0x1
  3dc980:	e1ca21ba 	strh	r2, [sl, #26]
  3dc984:	e1ca01bc 	strh	r0, [sl, #28]
  3dc988:	eafffee8 	b	3dc530 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x574>
  3dc98c:	e59dc01c 	ldr	ip, [sp, #28]
  3dc990:	e59c3004 	ldr	r3, [ip, #4]
  3dc994:	e5932008 	ldr	r2, [r3, #8]
  3dc998:	e3720001 	cmn	r2, #1	; 0x1
  3dc99c:	0affff3f 	beq	3dc6a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e4>
  3dc9a0:	e1d320ba 	ldrh	r2, [r3, #10]
  3dc9a4:	e7951006 	ldr	r1, [r5, r6]
  3dc9a8:	e5d3c00a 	ldrb	ip, [r3, #10]
  3dc9ac:	e1a031a2 	lsr	r3, r2, #3
  3dc9b0:	e591000c 	ldr	r0, [r1, #12]
  3dc9b4:	e20c2007 	and	r2, ip, #7	; 0x7
  3dc9b8:	e0831183 	add	r1, r3, r3, lsl #3
  3dc9bc:	e1a03282 	lsl	r3, r2, #5
  3dc9c0:	e080c101 	add	ip, r0, r1, lsl #2
  3dc9c4:	e0437102 	sub	r7, r3, r2, lsl #2
  3dc9c8:	e59c3008 	ldr	r3, [ip, #8]
  3dc9cc:	e0833007 	add	r3, r3, r7
  3dc9d0:	e5d33018 	ldrb	r3, [r3, #24]
  3dc9d4:	e3530000 	cmp	r3, #0	; 0x0
  3dc9d8:	0affff30 	beq	3dc6a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e4>
  3dc9dc:	e7d03101 	ldrb	r3, [r0, r1, lsl #2]
  3dc9e0:	e1520003 	cmp	r2, r3
  3dc9e4:	1afffe14 	bne	3dc23c <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x280>
  3dc9e8:	eaffff2c 	b	3dc6a0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e4>
  3dc9ec:	e51f03ec 	ldr	r0, [pc, #-1004]	; 3dc608 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x64c>
  3dc9f0:	e1a0100a 	mov	r1, sl
  3dc9f4:	e08f0000 	add	r0, pc, r0
  3dc9f8:	eb14a142 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3dc9fc:	eaffff2b 	b	3dc6b0 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6f4>
  3dca00:	e59d305c 	ldr	r3, [sp, #92]
  3dca04:	e3a04000 	mov	r4, #0	; 0x0
  3dca08:	e58d3058 	str	r3, [sp, #88]
  3dca0c:	eaffff24 	b	3dc6a4 <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi+0x6e8>
