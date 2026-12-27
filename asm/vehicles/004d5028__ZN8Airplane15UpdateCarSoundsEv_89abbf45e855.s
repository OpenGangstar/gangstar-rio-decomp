/* _ZN8Airplane15UpdateCarSoundsEv
 * Airplane::UpdateCarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 473
 * Address: 0x004d5028  Size: 0x918
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 473
 * Status: analysis listing
 */

004d5028 <_ZN8Airplane15UpdateCarSoundsEv>:
  4d5028:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4d502c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4d5030:	e590357c 	ldr	r3, [r0, #1404]
  4d5034:	e24dd0f8 	sub	sp, sp, #248	; 0xf8
  4d5038:	e1a04000 	mov	r4, r0
  4d503c:	e3530000 	cmp	r3, #0	; 0x0
  4d5040:	0a000009 	beq	4d506c <_ZN8Airplane15UpdateCarSoundsEv+0x44>
  4d5044:	e5903580 	ldr	r3, [r0, #1408]
  4d5048:	e3530000 	cmp	r3, #0	; 0x0
  4d504c:	0a000006 	beq	4d506c <_ZN8Airplane15UpdateCarSoundsEv+0x44>
  4d5050:	e5902590 	ldr	r2, [r0, #1424]
  4d5054:	e5832000 	str	r2, [r3]
  4d5058:	e5903590 	ldr	r3, [r0, #1424]
  4d505c:	e3530002 	cmp	r3, #2	; 0x2
  4d5060:	0a000008 	beq	4d5088 <_ZN8Airplane15UpdateCarSoundsEv+0x60>
  4d5064:	e3530000 	cmp	r3, #0	; 0x0
  4d5068:	0a000002 	beq	4d5078 <_ZN8Airplane15UpdateCarSoundsEv+0x50>
  4d506c:	e28dd0f8 	add	sp, sp, #248	; 0xf8
  4d5070:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4d5074:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4d5078:	e5901580 	ldr	r1, [r0, #1408]
  4d507c:	e590057c 	ldr	r0, [r0, #1404]
  4d5080:	eb018eaa 	bl	538b30 <_ZN9CarSounds6UpdateEP18CSUpdateParameters>
  4d5084:	eafffff8 	b	4d506c <_ZN8Airplane15UpdateCarSoundsEv+0x44>
  4d5088:	e2801e5a 	add	r1, r0, #1440	; 0x5a0
  4d508c:	e2802e5a 	add	r2, r0, #1440	; 0x5a0
  4d5090:	e2811004 	add	r1, r1, #4	; 0x4
  4d5094:	e2822008 	add	r2, r2, #8	; 0x8
  4d5098:	edd16a00 	flds	s13, [r1]
  4d509c:	ed927a00 	flds	s14, [r2]
  4d50a0:	ee867a87 	fdivs	s14, s13, s14
  4d50a4:	e590359c 	ldr	r3, [r0, #1436]
  4d50a8:	ee073a90 	fmsr	s15, r3
  4d50ac:	e5903580 	ldr	r3, [r0, #1408]
  4d50b0:	e5902598 	ldr	r2, [r0, #1432]
  4d50b4:	eef87ae7 	fsitos	s15, s15
  4d50b8:	ee677a27 	fmuls	s15, s14, s15
  4d50bc:	eefd7ae7 	ftosizs	s15, s15
  4d50c0:	ee171a90 	fmrs	r1, s15
  4d50c4:	e0812002 	add	r2, r1, r2
  4d50c8:	e5832008 	str	r2, [r3, #8]
  4d50cc:	e5903580 	ldr	r3, [r0, #1408]
  4d50d0:	e5d02594 	ldrb	r2, [r0, #1428]
  4d50d4:	e5c32004 	strb	r2, [r3, #4]
  4d50d8:	e5903580 	ldr	r3, [r0, #1408]
  4d50dc:	e5902530 	ldr	r2, [r0, #1328]
  4d50e0:	e583200c 	str	r2, [r3, #12]
  4d50e4:	e59035b4 	ldr	r3, [r0, #1460]
  4d50e8:	e3530000 	cmp	r3, #0	; 0x0
  4d50ec:	0a000073 	beq	4d52c0 <_ZN8Airplane15UpdateCarSoundsEv+0x298>
  4d50f0:	e5903580 	ldr	r3, [r0, #1408]
  4d50f4:	e59025b0 	ldr	r2, [r0, #1456]
  4d50f8:	e5832020 	str	r2, [r3, #32]
  4d50fc:	e59035b4 	ldr	r3, [r0, #1460]
  4d5100:	e5902580 	ldr	r2, [r0, #1408]
  4d5104:	e59f146c 	ldr	r1, [pc, #1132]	; 4d5578 <_ZN8Airplane15UpdateCarSoundsEv+0x550>
  4d5108:	e79f1001 	ldr	r1, [pc, r1]
  4d510c:	edd17a00 	flds	s15, [r1]
  4d5110:	eefc7ae7 	ftouizs	s15, s15
  4d5114:	ee171a90 	fmrs	r1, s15
  4d5118:	e0613003 	rsb	r3, r1, r3
  4d511c:	e3530000 	cmp	r3, #0	; 0x0
  4d5120:	e58435b4 	str	r3, [r4, #1460]
  4d5124:	b3a03000 	movlt	r3, #0	; 0x0
  4d5128:	b58435b4 	strlt	r3, [r4, #1460]
  4d512c:	e5d43594 	ldrb	r3, [r4, #1428]
  4d5130:	e3530000 	cmp	r3, #0	; 0x0
  4d5134:	1a000004 	bne	4d514c <_ZN8Airplane15UpdateCarSoundsEv+0x124>
  4d5138:	e5d43460 	ldrb	r3, [r4, #1120]
  4d513c:	e3530000 	cmp	r3, #0	; 0x0
  4d5140:	03a03001 	moveq	r3, #1	; 0x1
  4d5144:	05823020 	streq	r3, [r2, #32]
  4d5148:	05942580 	ldreq	r2, [r4, #1408]
  4d514c:	eeb79a00 	fconsts	s18, #112
  4d5150:	ed829a04 	fsts	s18, [r2, #16]
  4d5154:	e5943580 	ldr	r3, [r4, #1408]
  4d5158:	e5932008 	ldr	r2, [r3, #8]
  4d515c:	e5832018 	str	r2, [r3, #24]
  4d5160:	e5943580 	ldr	r3, [r4, #1408]
  4d5164:	e5932008 	ldr	r2, [r3, #8]
  4d5168:	e5832014 	str	r2, [r3, #20]
  4d516c:	e5943580 	ldr	r3, [r4, #1408]
  4d5170:	ed938a02 	flds	s16, [r3, #8]
  4d5174:	ebfaeeed 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4d5178:	eeb88ac8 	fsitos	s16, s16
  4d517c:	e1a05000 	mov	r5, r0
  4d5180:	eb10ed54 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d5184:	e5942050 	ldr	r2, [r4, #80]
  4d5188:	e300311e 	movw	r3, #286	; 0x11e
  4d518c:	e1520003 	cmp	r2, r3
  4d5190:	0a00006d 	beq	4d534c <_ZN8Airplane15UpdateCarSoundsEv+0x324>
  4d5194:	eddf7af3 	flds	s15, [pc, #972]
  4d5198:	eeb48ae7 	fcmpes	s16, s15
  4d519c:	eef1fa10 	fmstat
  4d51a0:	ba0000ea 	blt	4d5550 <_ZN8Airplane15UpdateCarSoundsEv+0x528>
  4d51a4:	ee387a67 	fsubs	s14, s16, s15
  4d51a8:	eec78a27 	fdivs	s17, s14, s15
  4d51ac:	eddf7aee 	flds	s15, [pc, #952]
  4d51b0:	eef48ac9 	fcmpes	s17, s18
  4d51b4:	eec87a27 	fdivs	s15, s16, s15
  4d51b8:	eef1fa10 	fmstat
  4d51bc:	cef08a49 	fcpysgt	s17, s18
  4d51c0:	ca000003 	bgt	4d51d4 <_ZN8Airplane15UpdateCarSoundsEv+0x1ac>
  4d51c4:	eef58a40 	fcmpzs	s17
  4d51c8:	ed9f7af6 	flds	s14, [pc, #984]
  4d51cc:	eef1fa10 	fmstat
  4d51d0:	4ef08a47 	fcpysmi	s17, s14
  4d51d4:	e2846e86 	add	r6, r4, #2144	; 0x860
  4d51d8:	ee172a90 	fmrs	r2, s15
  4d51dc:	e2866008 	add	r6, r6, #8	; 0x8
  4d51e0:	e1a00005 	mov	r0, r5
  4d51e4:	e1a01006 	mov	r1, r6
  4d51e8:	eb01b568 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  4d51ec:	e1a00005 	mov	r0, r5
  4d51f0:	e1a01006 	mov	r1, r6
  4d51f4:	ee182a90 	fmrs	r2, s17
  4d51f8:	eb01b487 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d51fc:	e1a00005 	mov	r0, r5
  4d5200:	e1a01006 	mov	r1, r6
  4d5204:	eb01b475 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5208:	e3500000 	cmp	r0, #0	; 0x0
  4d520c:	0a000104 	beq	4d5624 <_ZN8Airplane15UpdateCarSoundsEv+0x5fc>
  4d5210:	eddf7ad4 	flds	s15, [pc, #848]
  4d5214:	eec87a27 	fdivs	s15, s16, s15
  4d5218:	eeb77a00 	fconsts	s14, #112
  4d521c:	eef47ac7 	fcmpes	s15, s14
  4d5220:	eef1fa10 	fmstat
  4d5224:	ce177a10 	fmrsgt	r7, s14
  4d5228:	ca000004 	bgt	4d5240 <_ZN8Airplane15UpdateCarSoundsEv+0x218>
  4d522c:	eef57ac0 	fcmpezs	s15
  4d5230:	ed9f7adc 	flds	s14, [pc, #880]
  4d5234:	eef1fa10 	fmstat
  4d5238:	5e177a90 	fmrspl	r7, s15
  4d523c:	4e177a10 	fmrsmi	r7, s14
  4d5240:	e2846e89 	add	r6, r4, #2192	; 0x890
  4d5244:	ee172a90 	fmrs	r2, s15
  4d5248:	e1a00005 	mov	r0, r5
  4d524c:	e1a01006 	mov	r1, r6
  4d5250:	eb01b54e 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  4d5254:	e1a00005 	mov	r0, r5
  4d5258:	e1a01006 	mov	r1, r6
  4d525c:	e1a02007 	mov	r2, r7
  4d5260:	eb01b46d 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5264:	e1a00005 	mov	r0, r5
  4d5268:	e1a01006 	mov	r1, r6
  4d526c:	eb01b45b 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5270:	e3500000 	cmp	r0, #0	; 0x0
  4d5274:	0a0000a1 	beq	4d5500 <_ZN8Airplane15UpdateCarSoundsEv+0x4d8>
  4d5278:	e5941580 	ldr	r1, [r4, #1408]
  4d527c:	e594057c 	ldr	r0, [r4, #1404]
  4d5280:	eb018e2a 	bl	538b30 <_ZN9CarSounds6UpdateEP18CSUpdateParameters>
  4d5284:	e5941530 	ldr	r1, [r4, #1328]
  4d5288:	ee071a90 	fmsr	s15, r1
  4d528c:	eef87ae7 	fsitos	s15, s15
  4d5290:	e5943580 	ldr	r3, [r4, #1408]
  4d5294:	e5d42594 	ldrb	r2, [r4, #1428]
  4d5298:	e3520000 	cmp	r2, #0	; 0x0
  4d529c:	ee172a90 	fmrs	r2, s15
  4d52a0:	e58425b8 	str	r2, [r4, #1464]
  4d52a4:	e5932008 	ldr	r2, [r3, #8]
  4d52a8:	e584258c 	str	r2, [r4, #1420]
  4d52ac:	e5933020 	ldr	r3, [r3, #32]
  4d52b0:	e58435b0 	str	r3, [r4, #1456]
  4d52b4:	13a03000 	movne	r3, #0	; 0x0
  4d52b8:	15c43594 	strbne	r3, [r4, #1428]
  4d52bc:	eaffff6a 	b	4d506c <_ZN8Airplane15UpdateCarSoundsEv+0x44>
  4d52c0:	e59022c4 	ldr	r2, [r0, #708]
  4d52c4:	e3520001 	cmp	r2, #1	; 0x1
  4d52c8:	0a0000e9 	beq	4d5674 <_ZN8Airplane15UpdateCarSoundsEv+0x64c>
  4d52cc:	e3520003 	cmp	r2, #3	; 0x3
  4d52d0:	05903518 	ldreq	r3, [r0, #1304]
  4d52d4:	07e030d3 	ubfxeq	r3, r3, #1, #1
  4d52d8:	e5942530 	ldr	r2, [r4, #1328]
  4d52dc:	ee072a90 	fmsr	s15, r2
  4d52e0:	eef87ae7 	fsitos	s15, s15
  4d52e4:	e2841e5b 	add	r1, r4, #1456	; 0x5b0
  4d52e8:	e2811008 	add	r1, r1, #8	; 0x8
  4d52ec:	ed917a00 	flds	s14, [r1]
  4d52f0:	eeb47a67 	fcmps	s14, s15
  4d52f4:	eef1fa10 	fmstat
  4d52f8:	1a000001 	bne	4d5304 <_ZN8Airplane15UpdateCarSoundsEv+0x2dc>
  4d52fc:	e3530000 	cmp	r3, #0	; 0x0
  4d5300:	1a000074 	bne	4d54d8 <_ZN8Airplane15UpdateCarSoundsEv+0x4b0>
  4d5304:	e5943580 	ldr	r3, [r4, #1408]
  4d5308:	e3a02000 	mov	r2, #0	; 0x0
  4d530c:	e5832020 	str	r2, [r3, #32]
  4d5310:	e5942580 	ldr	r2, [r4, #1408]
  4d5314:	e59415b0 	ldr	r1, [r4, #1456]
  4d5318:	e5923020 	ldr	r3, [r2, #32]
  4d531c:	e1510003 	cmp	r1, r3
  4d5320:	059435b4 	ldreq	r3, [r4, #1460]
  4d5324:	0affff76 	beq	4d5104 <_ZN8Airplane15UpdateCarSoundsEv+0xdc>
  4d5328:	e59414e8 	ldr	r1, [r4, #1256]
  4d532c:	e59f3248 	ldr	r3, [pc, #584]	; 4d557c <_ZN8Airplane15UpdateCarSoundsEv+0x554>
  4d5330:	e1a00281 	lsl	r0, r1, #5
  4d5334:	e08f3003 	add	r3, pc, r3
  4d5338:	e0401101 	sub	r1, r0, r1, lsl #2
  4d533c:	e0833001 	add	r3, r3, r1
  4d5340:	e5933004 	ldr	r3, [r3, #4]
  4d5344:	e58435b4 	str	r3, [r4, #1460]
  4d5348:	eaffff6d 	b	4d5104 <_ZN8Airplane15UpdateCarSoundsEv+0xdc>
  4d534c:	eeb58ac0 	fcmpezs	s16
  4d5350:	eef1fa10 	fmstat
  4d5354:	ca00004b 	bgt	4d5488 <_ZN8Airplane15UpdateCarSoundsEv+0x460>
  4d5358:	eddf7a82 	flds	s15, [pc, #520]
  4d535c:	eeb67a00 	fconsts	s14, #96
  4d5360:	ed9f6a82 	flds	s12, [pc, #520]
  4d5364:	ee786a67 	fsubs	s13, s16, s15
  4d5368:	ee665a87 	fmuls	s11, s13, s14
  4d536c:	eec58a86 	fdivs	s17, s11, s12
  4d5370:	eeb7aa00 	fconsts	s20, #112
  4d5374:	ee788a87 	fadds	s17, s17, s14
  4d5378:	eef48a4a 	fcmps	s17, s20
  4d537c:	eef1fa10 	fmstat
  4d5380:	eeb48ae7 	fcmpes	s16, s15
  4d5384:	cef08a4a 	fcpysgt	s17, s20
  4d5388:	eef1fa10 	fmstat
  4d538c:	da000086 	ble	4d55ac <_ZN8Airplane15UpdateCarSoundsEv+0x584>
  4d5390:	eddf7a80 	flds	s15, [pc, #512]
  4d5394:	eeb48ae7 	fcmpes	s16, s15
  4d5398:	eef1fa10 	fmstat
  4d539c:	8a000082 	bhi	4d55ac <_ZN8Airplane15UpdateCarSoundsEv+0x584>
  4d53a0:	eddf7a73 	flds	s15, [pc, #460]
  4d53a4:	ee869aa7 	fdivs	s18, s13, s15
  4d53a8:	ee3aaa49 	fsubs	s20, s20, s18
  4d53ac:	eeb5aac0 	fcmpezs	s20
  4d53b0:	eef1fa10 	fmstat
  4d53b4:	9a00015b 	bls	4d5928 <_ZN8Airplane15UpdateCarSoundsEv+0x900>
  4d53b8:	eeb59ac0 	fcmpezs	s18
  4d53bc:	e3a08000 	mov	r8, #0	; 0x0
  4d53c0:	e3a0a001 	mov	sl, #1	; 0x1
  4d53c4:	eddf9a77 	flds	s19, [pc, #476]
  4d53c8:	eef1fa10 	fmstat
  4d53cc:	83a06000 	movhi	r6, #0	; 0x0
  4d53d0:	93a06001 	movls	r6, #1	; 0x1
  4d53d4:	e3560000 	cmp	r6, #0	; 0x0
  4d53d8:	1a000141 	bne	4d58e4 <_ZN8Airplane15UpdateCarSoundsEv+0x8bc>
  4d53dc:	eeb5aac0 	fcmpezs	s20
  4d53e0:	eef1fa10 	fmstat
  4d53e4:	eeb59ac0 	fcmpezs	s18
  4d53e8:	d3a06000 	movle	r6, #0	; 0x0
  4d53ec:	c3a06001 	movgt	r6, #1	; 0x1
  4d53f0:	eef1fa10 	fmstat
  4d53f4:	d3a07000 	movle	r7, #0	; 0x0
  4d53f8:	c3a07001 	movgt	r7, #1	; 0x1
  4d53fc:	e35a0000 	cmp	sl, #0	; 0x0
  4d5400:	1a0000ad 	bne	4d56bc <_ZN8Airplane15UpdateCarSoundsEv+0x694>
  4d5404:	e59432c4 	ldr	r3, [r4, #708]
  4d5408:	e3530001 	cmp	r3, #1	; 0x1
  4d540c:	0a0000b1 	beq	4d56d8 <_ZN8Airplane15UpdateCarSoundsEv+0x6b0>
  4d5410:	e3560000 	cmp	r6, #0	; 0x0
  4d5414:	0a000002 	beq	4d5424 <_ZN8Airplane15UpdateCarSoundsEv+0x3fc>
  4d5418:	e5d43594 	ldrb	r3, [r4, #1428]
  4d541c:	e3530000 	cmp	r3, #0	; 0x0
  4d5420:	0a0000d3 	beq	4d5774 <_ZN8Airplane15UpdateCarSoundsEv+0x74c>
  4d5424:	e3570000 	cmp	r7, #0	; 0x0
  4d5428:	0a000002 	beq	4d5438 <_ZN8Airplane15UpdateCarSoundsEv+0x410>
  4d542c:	e5d43594 	ldrb	r3, [r4, #1428]
  4d5430:	e3530000 	cmp	r3, #0	; 0x0
  4d5434:	0a0000ed 	beq	4d57f0 <_ZN8Airplane15UpdateCarSoundsEv+0x7c8>
  4d5438:	e3580000 	cmp	r8, #0	; 0x0
  4d543c:	0a000002 	beq	4d544c <_ZN8Airplane15UpdateCarSoundsEv+0x424>
  4d5440:	e5d43594 	ldrb	r3, [r4, #1428]
  4d5444:	e3530000 	cmp	r3, #0	; 0x0
  4d5448:	0a000106 	beq	4d5868 <_ZN8Airplane15UpdateCarSoundsEv+0x840>
  4d544c:	e59432e0 	ldr	r3, [r4, #736]
  4d5450:	e5d32034 	ldrb	r2, [r3, #52]
  4d5454:	e3520000 	cmp	r2, #0	; 0x0
  4d5458:	0affff86 	beq	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d545c:	e5d32084 	ldrb	r2, [r3, #132]
  4d5460:	e3520000 	cmp	r2, #0	; 0x0
  4d5464:	0affff83 	beq	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d5468:	e5d320d4 	ldrb	r2, [r3, #212]
  4d546c:	e3520000 	cmp	r2, #0	; 0x0
  4d5470:	0affff80 	beq	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d5474:	e5d33124 	ldrb	r3, [r3, #292]
  4d5478:	e3530000 	cmp	r3, #0	; 0x0
  4d547c:	13a03001 	movne	r3, #1	; 0x1
  4d5480:	15c43958 	strbne	r3, [r4, #2392]
  4d5484:	eaffff7b 	b	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d5488:	eddf7a36 	flds	s15, [pc, #216]
  4d548c:	eeb48ae7 	fcmpes	s16, s15
  4d5490:	eef1fa10 	fmstat
  4d5494:	8affffaf 	bhi	4d5358 <_ZN8Airplane15UpdateCarSoundsEv+0x330>
  4d5498:	eeb67a00 	fconsts	s14, #96
  4d549c:	eddf9a41 	flds	s19, [pc, #260]
  4d54a0:	e3a08000 	mov	r8, #0	; 0x0
  4d54a4:	e3a06001 	mov	r6, #1	; 0x1
  4d54a8:	e1a07008 	mov	r7, r8
  4d54ac:	e1a0a006 	mov	sl, r6
  4d54b0:	ee287a07 	fmuls	s14, s16, s14
  4d54b4:	eec78a27 	fdivs	s17, s14, s15
  4d54b8:	eeb0aa49 	fcpys	s20, s18
  4d54bc:	eeb09a69 	fcpys	s18, s19
  4d54c0:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4d54c4:	e1a00005 	mov	r0, r5
  4d54c8:	e2841e8e 	add	r1, r4, #2272	; 0x8e0
  4d54cc:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4d54d0:	eb01affb 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d54d4:	eaffffc8 	b	4d53fc <_ZN8Airplane15UpdateCarSoundsEv+0x3d4>
  4d54d8:	e5943580 	ldr	r3, [r4, #1408]
  4d54dc:	e5932008 	ldr	r2, [r3, #8]
  4d54e0:	e3520000 	cmp	r2, #0	; 0x0
  4d54e4:	0affff87 	beq	4d5308 <_ZN8Airplane15UpdateCarSoundsEv+0x2e0>
  4d54e8:	e5d42594 	ldrb	r2, [r4, #1428]
  4d54ec:	e3520000 	cmp	r2, #0	; 0x0
  4d54f0:	03a02001 	moveq	r2, #1	; 0x1
  4d54f4:	05832020 	streq	r2, [r3, #32]
  4d54f8:	0affff84 	beq	4d5310 <_ZN8Airplane15UpdateCarSoundsEv+0x2e8>
  4d54fc:	eaffff81 	b	4d5308 <_ZN8Airplane15UpdateCarSoundsEv+0x2e0>
  4d5500:	e1a00005 	mov	r0, r5
  4d5504:	e1a01006 	mov	r1, r6
  4d5508:	eb01b901 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4d550c:	e3500000 	cmp	r0, #0	; 0x0
  4d5510:	1affff58 	bne	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d5514:	e59f2064 	ldr	r2, [pc, #100]	; 4d5580 <_ZN8Airplane15UpdateCarSoundsEv+0x558>
  4d5518:	e28d7008 	add	r7, sp, #8	; 0x8
  4d551c:	e1a01005 	mov	r1, r5
  4d5520:	e3a03001 	mov	r3, #1	; 0x1
  4d5524:	e08f2002 	add	r2, pc, r2
  4d5528:	e1a00007 	mov	r0, r7
  4d552c:	eddf7a1d 	flds	s15, [pc, #116]
  4d5530:	edcd7a00 	fsts	s15, [sp]
  4d5534:	eb011f1d 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d5538:	e1a00006 	mov	r0, r6
  4d553c:	e1a01007 	mov	r1, r7
  4d5540:	eb110d0f 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d5544:	e1a00007 	mov	r0, r7
  4d5548:	eb110caa 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d554c:	eaffff49 	b	4d5278 <_ZN8Airplane15UpdateCarSoundsEv+0x250>
  4d5550:	e2841e86 	add	r1, r4, #2144	; 0x860
  4d5554:	e1a00005 	mov	r0, r5
  4d5558:	e2811008 	add	r1, r1, #8	; 0x8
  4d555c:	e3a02000 	mov	r2, #0	; 0x0
  4d5560:	eb01afd7 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5564:	eaffff29 	b	4d5210 <_ZN8Airplane15UpdateCarSoundsEv+0x1e8>
  4d5568:	44c80000 	.word	0x44c80000
  4d556c:	45480000 	.word	0x45480000
  4d5570:	4573c000 	.word	0x4573c000
  4d5574:	44610000 	.word	0x44610000
  4d5578:	009b489c 	.word	0x009b489c
  4d557c:	00b58fe4 	.word	0x00b58fe4
  4d5580:	0086e07c 	.word	0x0086e07c
  4d5584:	0086df4c 	.word	0x0086df4c
  4d5588:	0086de1c 	.word	0x0086de1c
  4d558c:	0086ddac 	.word	0x0086ddac
  4d5590:	0086dd40 	.word	0x0086dd40
  4d5594:	0086dcd0 	.word	0x0086dcd0
  4d5598:	451c4000 	.word	0x451c4000
  4d559c:	459c4000 	.word	0x459c4000
  4d55a0:	45bb8000 	.word	0x45bb8000
  4d55a4:	3e4ccccd 	.word	0x3e4ccccd
  4d55a8:	00000000 	.word	0x00000000
  4d55ac:	ed5f7a07 	flds	s15, [pc, #-28]
  4d55b0:	eeb48ae7 	fcmpes	s16, s15
  4d55b4:	eef1fa10 	fmstat
  4d55b8:	da000030 	ble	4d5680 <_ZN8Airplane15UpdateCarSoundsEv+0x658>
  4d55bc:	ed1f7a0a 	flds	s14, [pc, #-40]
  4d55c0:	eeb48ac7 	fcmpes	s16, s14
  4d55c4:	eef1fa10 	fmstat
  4d55c8:	8a00002c 	bhi	4d5680 <_ZN8Airplane15UpdateCarSoundsEv+0x658>
  4d55cc:	ee388a67 	fsubs	s16, s16, s15
  4d55d0:	eec89a27 	fdivs	s19, s16, s15
  4d55d4:	eeb79a00 	fconsts	s18, #112
  4d55d8:	ee399a69 	fsubs	s18, s18, s19
  4d55dc:	eeb59ac0 	fcmpezs	s18
  4d55e0:	eef1fa10 	fmstat
  4d55e4:	83a06000 	movhi	r6, #0	; 0x0
  4d55e8:	93a06001 	movls	r6, #1	; 0x1
  4d55ec:	ed1faa13 	flds	s20, [pc, #-76]
  4d55f0:	e2841e8b 	add	r1, r4, #2224	; 0x8b0
  4d55f4:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4d55f8:	e1a00005 	mov	r0, r5
  4d55fc:	e2811008 	add	r1, r1, #8	; 0x8
  4d5600:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4d5604:	eb01afae 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d5608:	eef59ac0 	fcmpezs	s19
  4d560c:	eef1fa10 	fmstat
  4d5610:	d3a08000 	movle	r8, #0	; 0x0
  4d5614:	c3a08001 	movgt	r8, #1	; 0x1
  4d5618:	83a0a000 	movhi	sl, #0	; 0x0
  4d561c:	93a0a001 	movls	sl, #1	; 0x1
  4d5620:	eaffff6b 	b	4d53d4 <_ZN8Airplane15UpdateCarSoundsEv+0x3ac>
  4d5624:	e1a00005 	mov	r0, r5
  4d5628:	e1a01006 	mov	r1, r6
  4d562c:	eb01b8b8 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4d5630:	e3500000 	cmp	r0, #0	; 0x0
  4d5634:	1afffef5 	bne	4d5210 <_ZN8Airplane15UpdateCarSoundsEv+0x1e8>
  4d5638:	e51f20bc 	ldr	r2, [pc, #-188]	; 4d5584 <_ZN8Airplane15UpdateCarSoundsEv+0x55c>
  4d563c:	e28d7030 	add	r7, sp, #48	; 0x30
  4d5640:	e3a03001 	mov	r3, #1	; 0x1
  4d5644:	e1a00007 	mov	r0, r7
  4d5648:	e08f2002 	add	r2, pc, r2
  4d564c:	e1a01005 	mov	r1, r5
  4d5650:	ed5f7a2c 	flds	s15, [pc, #-176]
  4d5654:	edcd7a00 	fsts	s15, [sp]
  4d5658:	eb011ed4 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d565c:	e1a00006 	mov	r0, r6
  4d5660:	e1a01007 	mov	r1, r7
  4d5664:	eb110cc6 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d5668:	e1a00007 	mov	r0, r7
  4d566c:	eb110c61 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d5670:	eafffee6 	b	4d5210 <_ZN8Airplane15UpdateCarSoundsEv+0x1e8>
  4d5674:	e5903518 	ldr	r3, [r0, #1304]
  4d5678:	e2033001 	and	r3, r3, #1	; 0x1
  4d567c:	eaffff15 	b	4d52d8 <_ZN8Airplane15UpdateCarSoundsEv+0x2b0>
  4d5680:	ed5f7a3b 	flds	s15, [pc, #-236]
  4d5684:	eeb48ae7 	fcmpes	s16, s15
  4d5688:	eef1fa10 	fmstat
  4d568c:	da000006 	ble	4d56ac <_ZN8Airplane15UpdateCarSoundsEv+0x684>
  4d5690:	ed5f7a3e 	flds	s15, [pc, #-248]
  4d5694:	eeb48ae7 	fcmpes	s16, s15
  4d5698:	eef1fa10 	fmstat
  4d569c:	93a06001 	movls	r6, #1	; 0x1
  4d56a0:	9ef79a00 	fconstsls	s19, #112
  4d56a4:	9d1f9a41 	fldsls	s18, [pc, #-260]
  4d56a8:	9affffcf 	bls	4d55ec <_ZN8Airplane15UpdateCarSoundsEv+0x5c4>
  4d56ac:	ed5f9a43 	flds	s19, [pc, #-268]
  4d56b0:	e3a06001 	mov	r6, #1	; 0x1
  4d56b4:	eeb09a69 	fcpys	s18, s19
  4d56b8:	eaffffcb 	b	4d55ec <_ZN8Airplane15UpdateCarSoundsEv+0x5c4>
  4d56bc:	e2841c09 	add	r1, r4, #2304	; 0x900
  4d56c0:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4d56c4:	e1a00005 	mov	r0, r5
  4d56c8:	e2811008 	add	r1, r1, #8	; 0x8
  4d56cc:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4d56d0:	eb01af7b 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d56d4:	eaffff4a 	b	4d5404 <_ZN8Airplane15UpdateCarSoundsEv+0x3dc>
  4d56d8:	e5943518 	ldr	r3, [r4, #1304]
  4d56dc:	e3130001 	tst	r3, #1	; 0x1
  4d56e0:	0affff4a 	beq	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d56e4:	e59432e0 	ldr	r3, [r4, #736]
  4d56e8:	e5d32034 	ldrb	r2, [r3, #52]
  4d56ec:	e3520000 	cmp	r2, #0	; 0x0
  4d56f0:	1affff46 	bne	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d56f4:	e5d32084 	ldrb	r2, [r3, #132]
  4d56f8:	e3520000 	cmp	r2, #0	; 0x0
  4d56fc:	1affff43 	bne	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d5700:	e5d320d4 	ldrb	r2, [r3, #212]
  4d5704:	e3520000 	cmp	r2, #0	; 0x0
  4d5708:	1a000002 	bne	4d5718 <_ZN8Airplane15UpdateCarSoundsEv+0x6f0>
  4d570c:	e5d33124 	ldrb	r3, [r3, #292]
  4d5710:	e3530000 	cmp	r3, #0	; 0x0
  4d5714:	0affff3d 	beq	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d5718:	e2849d21 	add	r9, r4, #2112	; 0x840
  4d571c:	e1a00005 	mov	r0, r5
  4d5720:	e1a01009 	mov	r1, r9
  4d5724:	eb01b32d 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5728:	e2503000 	subs	r3, r0, #0	; 0x0
  4d572c:	1affff37 	bne	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d5730:	e5d42958 	ldrb	r2, [r4, #2392]
  4d5734:	e3520000 	cmp	r2, #0	; 0x0
  4d5738:	0affff34 	beq	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d573c:	e51f21bc 	ldr	r2, [pc, #-444]	; 4d5588 <_ZN8Airplane15UpdateCarSoundsEv+0x560>
  4d5740:	e28da0d0 	add	sl, sp, #208	; 0xd0
  4d5744:	e1a0000a 	mov	r0, sl
  4d5748:	e1a01005 	mov	r1, r5
  4d574c:	e08f2002 	add	r2, pc, r2
  4d5750:	ed5f7a6c 	flds	s15, [pc, #-432]
  4d5754:	edcd7a00 	fsts	s15, [sp]
  4d5758:	eb011e94 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d575c:	e1a00009 	mov	r0, r9
  4d5760:	e1a0100a 	mov	r1, sl
  4d5764:	eb110c86 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d5768:	e1a0000a 	mov	r0, sl
  4d576c:	eb110c21 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d5770:	eaffff26 	b	4d5410 <_ZN8Airplane15UpdateCarSoundsEv+0x3e8>
  4d5774:	ee6a7a28 	fmuls	s15, s20, s17
  4d5778:	e2846e8b 	add	r6, r4, #2224	; 0x8b0
  4d577c:	e2866008 	add	r6, r6, #8	; 0x8
  4d5780:	e1a00005 	mov	r0, r5
  4d5784:	e1a01006 	mov	r1, r6
  4d5788:	ee172a90 	fmrs	r2, s15
  4d578c:	eb01b322 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5790:	e1a00005 	mov	r0, r5
  4d5794:	e1a01006 	mov	r1, r6
  4d5798:	eb01b310 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d579c:	e3500000 	cmp	r0, #0	; 0x0
  4d57a0:	1affff1f 	bne	4d5424 <_ZN8Airplane15UpdateCarSoundsEv+0x3fc>
  4d57a4:	e1a00005 	mov	r0, r5
  4d57a8:	e1a01006 	mov	r1, r6
  4d57ac:	e3a02000 	mov	r2, #0	; 0x0
  4d57b0:	e28da0a8 	add	sl, sp, #168	; 0xa8
  4d57b4:	eb01b318 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d57b8:	e51f2234 	ldr	r2, [pc, #-564]	; 4d558c <_ZN8Airplane15UpdateCarSoundsEv+0x564>
  4d57bc:	e3a03001 	mov	r3, #1	; 0x1
  4d57c0:	e1a0000a 	mov	r0, sl
  4d57c4:	e08f2002 	add	r2, pc, r2
  4d57c8:	e1a01005 	mov	r1, r5
  4d57cc:	ed5f7a8c 	flds	s15, [pc, #-560]
  4d57d0:	edcd7a00 	fsts	s15, [sp]
  4d57d4:	eb011e75 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d57d8:	e1a00006 	mov	r0, r6
  4d57dc:	e1a0100a 	mov	r1, sl
  4d57e0:	eb110c67 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d57e4:	e1a0000a 	mov	r0, sl
  4d57e8:	eb110c02 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d57ec:	eaffff0c 	b	4d5424 <_ZN8Airplane15UpdateCarSoundsEv+0x3fc>
  4d57f0:	ee697a28 	fmuls	s15, s18, s17
  4d57f4:	e2846e8e 	add	r6, r4, #2272	; 0x8e0
  4d57f8:	e1a00005 	mov	r0, r5
  4d57fc:	e1a01006 	mov	r1, r6
  4d5800:	ee172a90 	fmrs	r2, s15
  4d5804:	eb01b304 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5808:	e1a00005 	mov	r0, r5
  4d580c:	e1a01006 	mov	r1, r6
  4d5810:	eb01b2f2 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5814:	e3500000 	cmp	r0, #0	; 0x0
  4d5818:	1affff06 	bne	4d5438 <_ZN8Airplane15UpdateCarSoundsEv+0x410>
  4d581c:	e1a00005 	mov	r0, r5
  4d5820:	e1a01006 	mov	r1, r6
  4d5824:	e3a02000 	mov	r2, #0	; 0x0
  4d5828:	e28d7080 	add	r7, sp, #128	; 0x80
  4d582c:	eb01b2fa 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5830:	e51f22a8 	ldr	r2, [pc, #-680]	; 4d5590 <_ZN8Airplane15UpdateCarSoundsEv+0x568>
  4d5834:	e3a03001 	mov	r3, #1	; 0x1
  4d5838:	e1a00007 	mov	r0, r7
  4d583c:	e08f2002 	add	r2, pc, r2
  4d5840:	e1a01005 	mov	r1, r5
  4d5844:	ed5f7aaa 	flds	s15, [pc, #-680]
  4d5848:	edcd7a00 	fsts	s15, [sp]
  4d584c:	eb011e57 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d5850:	e1a00006 	mov	r0, r6
  4d5854:	e1a01007 	mov	r1, r7
  4d5858:	eb110c49 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d585c:	e1a00007 	mov	r0, r7
  4d5860:	eb110be4 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d5864:	eafffef3 	b	4d5438 <_ZN8Airplane15UpdateCarSoundsEv+0x410>
  4d5868:	ee697aa8 	fmuls	s15, s19, s17
  4d586c:	e2846c09 	add	r6, r4, #2304	; 0x900
  4d5870:	e2866008 	add	r6, r6, #8	; 0x8
  4d5874:	e1a00005 	mov	r0, r5
  4d5878:	e1a01006 	mov	r1, r6
  4d587c:	ee172a90 	fmrs	r2, s15
  4d5880:	eb01b2e5 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5884:	e1a00005 	mov	r0, r5
  4d5888:	e1a01006 	mov	r1, r6
  4d588c:	eb01b2d3 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5890:	e3500000 	cmp	r0, #0	; 0x0
  4d5894:	1afffeec 	bne	4d544c <_ZN8Airplane15UpdateCarSoundsEv+0x424>
  4d5898:	e1a00005 	mov	r0, r5
  4d589c:	e1a01006 	mov	r1, r6
  4d58a0:	e3a02000 	mov	r2, #0	; 0x0
  4d58a4:	e28d7058 	add	r7, sp, #88	; 0x58
  4d58a8:	eb01b2db 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d58ac:	e51f2320 	ldr	r2, [pc, #-800]	; 4d5594 <_ZN8Airplane15UpdateCarSoundsEv+0x56c>
  4d58b0:	e1a01005 	mov	r1, r5
  4d58b4:	e3a03001 	mov	r3, #1	; 0x1
  4d58b8:	e08f2002 	add	r2, pc, r2
  4d58bc:	e1a00007 	mov	r0, r7
  4d58c0:	ed5f7ac9 	flds	s15, [pc, #-804]
  4d58c4:	edcd7a00 	fsts	s15, [sp]
  4d58c8:	eb011e38 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d58cc:	e1a00006 	mov	r0, r6
  4d58d0:	e1a01007 	mov	r1, r7
  4d58d4:	eb110c2a 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d58d8:	e1a00007 	mov	r0, r7
  4d58dc:	eb110bc5 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d58e0:	eafffed9 	b	4d544c <_ZN8Airplane15UpdateCarSoundsEv+0x424>
  4d58e4:	eef59ac0 	fcmpezs	s19
  4d58e8:	eef1fa10 	fmstat
  4d58ec:	eeb5aac0 	fcmpezs	s20
  4d58f0:	83a0a000 	movhi	sl, #0	; 0x0
  4d58f4:	93a0a001 	movls	sl, #1	; 0x1
  4d58f8:	eef1fa10 	fmstat
  4d58fc:	eeb59ac0 	fcmpezs	s18
  4d5900:	d3a06000 	movle	r6, #0	; 0x0
  4d5904:	c3a06001 	movgt	r6, #1	; 0x1
  4d5908:	eef1fa10 	fmstat
  4d590c:	eef59ac0 	fcmpezs	s19
  4d5910:	d3a07000 	movle	r7, #0	; 0x0
  4d5914:	c3a07001 	movgt	r7, #1	; 0x1
  4d5918:	eef1fa10 	fmstat
  4d591c:	d3a08000 	movle	r8, #0	; 0x0
  4d5920:	c3a08001 	movgt	r8, #1	; 0x1
  4d5924:	eafffee5 	b	4d54c0 <_ZN8Airplane15UpdateCarSoundsEv+0x498>
  4d5928:	eeb59ac0 	fcmpezs	s18
  4d592c:	ed5f9ae3 	flds	s19, [pc, #-908]
  4d5930:	eef1fa10 	fmstat
  4d5934:	83a06000 	movhi	r6, #0	; 0x0
  4d5938:	93a06001 	movls	r6, #1	; 0x1
  4d593c:	eaffff2b 	b	4d55f0 <_ZN8Airplane15UpdateCarSoundsEv+0x5c8>
