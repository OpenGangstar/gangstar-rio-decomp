/* _ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_
 * CollisionMesh::intersectLine(glitch::core::line3d<float> const&, float&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32135
 * Address: 0x003e4340  Size: 0x3c4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32135
 * Status: analysis listing
 */

003e4340 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_>:
  3e4340:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e4344:	eddf7aec 	flds	s15, [pc, #944]
  3e4348:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3e434c:	edcd7a11 	fsts	s15, [sp, #68]
  3e4350:	eef77a00 	fconsts	s15, #112
  3e4354:	e1a04000 	mov	r4, r0
  3e4358:	e58d3014 	str	r3, [sp, #20]
  3e435c:	e1a06001 	mov	r6, r1
  3e4360:	e1a07002 	mov	r7, r2
  3e4364:	edc27a00 	fsts	s15, [r2]
  3e4368:	ed917a00 	flds	s14, [r1]
  3e436c:	edd07a09 	flds	s15, [r0, #36]
  3e4370:	eeb47ae7 	fcmpes	s14, s15
  3e4374:	eef1fa10 	fmstat
  3e4378:	bd906a0c 	fldslt	s12, [r0, #48]
  3e437c:	ba000019 	blt	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e4380:	ed906a0c 	flds	s12, [r0, #48]
  3e4384:	eeb47ac6 	fcmpes	s14, s12
  3e4388:	eef1fa10 	fmstat
  3e438c:	8a000015 	bhi	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e4390:	edd15a01 	flds	s11, [r1, #4]
  3e4394:	edd06a0a 	flds	s13, [r0, #40]
  3e4398:	eef45ae6 	fcmpes	s11, s13
  3e439c:	eef1fa10 	fmstat
  3e43a0:	ba000010 	blt	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e43a4:	edd06a0d 	flds	s13, [r0, #52]
  3e43a8:	eef45ae6 	fcmpes	s11, s13
  3e43ac:	eef1fa10 	fmstat
  3e43b0:	8a00000c 	bhi	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e43b4:	edd14a02 	flds	s9, [r1, #8]
  3e43b8:	edd06a0b 	flds	s13, [r0, #44]
  3e43bc:	eef44ae6 	fcmpes	s9, s13
  3e43c0:	eef1fa10 	fmstat
  3e43c4:	ba000007 	blt	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e43c8:	edd06a0e 	flds	s13, [r0, #56]
  3e43cc:	eef44ae6 	fcmpes	s9, s13
  3e43d0:	eef1fa10 	fmstat
  3e43d4:	8a000003 	bhi	3e43e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xa8>
  3e43d8:	ed965a04 	flds	s10, [r6, #16]
  3e43dc:	ed964a05 	flds	s8, [r6, #20]
  3e43e0:	edd66a03 	flds	s13, [r6, #12]
  3e43e4:	ea00002e 	b	3e44a4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x164>
  3e43e8:	edd66a03 	flds	s13, [r6, #12]
  3e43ec:	eef47ae6 	fcmpes	s15, s13
  3e43f0:	eef1fa10 	fmstat
  3e43f4:	9a000013 	bls	3e4448 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x108>
  3e43f8:	ee170a90 	fmrs	r0, s15
  3e43fc:	eddf7abf 	flds	s15, [pc, #764]
  3e4400:	edcd7a10 	fsts	s15, [sp, #64]
  3e4404:	eef77a00 	fconsts	s15, #112
  3e4408:	ee161a10 	fmrs	r1, s12
  3e440c:	ee172a10 	fmrs	r2, s14
  3e4410:	ee163a90 	fmrs	r3, s13
  3e4414:	e28d8040 	add	r8, sp, #64	; 0x40
  3e4418:	e28d503c 	add	r5, sp, #60	; 0x3c
  3e441c:	e58d8000 	str	r8, [sp]
  3e4420:	e58d5004 	str	r5, [sp, #4]
  3e4424:	edcd7a0f 	fsts	s15, [sp, #60]
  3e4428:	eb00a797 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  3e442c:	e3500000 	cmp	r0, #0	; 0x0
  3e4430:	1a00009b 	bne	3e46a4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x364>
  3e4434:	e3a03000 	mov	r3, #0	; 0x0
  3e4438:	e58d3010 	str	r3, [sp, #16]
  3e443c:	e1a00003 	mov	r0, r3
  3e4440:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3e4444:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e4448:	eef46ac6 	fcmpes	s13, s12
  3e444c:	eef1fa10 	fmstat
  3e4450:	8affffe8 	bhi	3e43f8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xb8>
  3e4454:	ed965a04 	flds	s10, [r6, #16]
  3e4458:	edd45a0a 	flds	s11, [r4, #40]
  3e445c:	eeb45ae5 	fcmpes	s10, s11
  3e4460:	eef1fa10 	fmstat
  3e4464:	baffffe3 	blt	3e43f8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xb8>
  3e4468:	edd45a0d 	flds	s11, [r4, #52]
  3e446c:	eeb45ae5 	fcmpes	s10, s11
  3e4470:	eef1fa10 	fmstat
  3e4474:	8affffdf 	bhi	3e43f8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xb8>
  3e4478:	ed964a05 	flds	s8, [r6, #20]
  3e447c:	edd45a0b 	flds	s11, [r4, #44]
  3e4480:	eeb44ae5 	fcmpes	s8, s11
  3e4484:	eef1fa10 	fmstat
  3e4488:	baffffda 	blt	3e43f8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xb8>
  3e448c:	edd45a0e 	flds	s11, [r4, #56]
  3e4490:	eeb44ae5 	fcmpes	s8, s11
  3e4494:	eef1fa10 	fmstat
  3e4498:	9dd65a01 	fldsls	s11, [r6, #4]
  3e449c:	9dd64a02 	fldsls	s9, [r6, #8]
  3e44a0:	8affffd4 	bhi	3e43f8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xb8>
  3e44a4:	e594201c 	ldr	r2, [r4, #28]
  3e44a8:	ee367ac7 	fsubs	s14, s13, s14
  3e44ac:	e5943018 	ldr	r3, [r4, #24]
  3e44b0:	eddf7a92 	flds	s15, [pc, #584]
  3e44b4:	edcd7a08 	fsts	s15, [sp, #32]
  3e44b8:	edcd7a09 	fsts	s15, [sp, #36]
  3e44bc:	e0633002 	rsb	r3, r3, r2
  3e44c0:	edcd7a0a 	fsts	s15, [sp, #40]
  3e44c4:	edcd7a0b 	fsts	s15, [sp, #44]
  3e44c8:	edcd7a06 	fsts	s15, [sp, #24]
  3e44cc:	e1a03143 	asr	r3, r3, #2
  3e44d0:	edcd7a07 	fsts	s15, [sp, #28]
  3e44d4:	e0832103 	add	r2, r3, r3, lsl #2
  3e44d8:	e0822202 	add	r2, r2, r2, lsl #4
  3e44dc:	ee755a65 	fsubs	s11, s10, s11
  3e44e0:	ed8d7a0c 	fsts	s14, [sp, #48]
  3e44e4:	e0822402 	add	r2, r2, r2, lsl #8
  3e44e8:	e0822802 	add	r2, r2, r2, lsl #16
  3e44ec:	e0833082 	add	r3, r3, r2, lsl #1
  3e44f0:	e3530000 	cmp	r3, #0	; 0x0
  3e44f4:	ee744a64 	fsubs	s9, s8, s9
  3e44f8:	edcd5a0d 	fsts	s11, [sp, #52]
  3e44fc:	edcd4a0e 	fsts	s9, [sp, #56]
  3e4500:	0affffcb 	beq	3e4434 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xf4>
  3e4504:	e59d3070 	ldr	r3, [sp, #112]
  3e4508:	e3530000 	cmp	r3, #0	; 0x0
  3e450c:	0a000035 	beq	3e45e8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x2a8>
  3e4510:	e28d8030 	add	r8, sp, #48	; 0x30
  3e4514:	e28da044 	add	sl, sp, #68	; 0x44
  3e4518:	e28d9024 	add	r9, sp, #36	; 0x24
  3e451c:	e28db018 	add	fp, sp, #24	; 0x18
  3e4520:	e3a05000 	mov	r5, #0	; 0x0
  3e4524:	e58d5010 	str	r5, [sp, #16]
  3e4528:	e1a03005 	mov	r3, r5
  3e452c:	e1a00004 	mov	r0, r4
  3e4530:	e1a01006 	mov	r1, r6
  3e4534:	e1a02008 	mov	r2, r8
  3e4538:	e58da000 	str	sl, [sp]
  3e453c:	e2855001 	add	r5, r5, #1	; 0x1
  3e4540:	e98d0a00 	stmib	sp, {r9, fp}
  3e4544:	eb000070 	bl	3e470c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_>
  3e4548:	e3500000 	cmp	r0, #0	; 0x0
  3e454c:	0a000018 	beq	3e45b4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x274>
  3e4550:	eddd7a11 	flds	s15, [sp, #68]
  3e4554:	eef57ac0 	fcmpezs	s15
  3e4558:	eef1fa10 	fmstat
  3e455c:	da000014 	ble	3e45b4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x274>
  3e4560:	ed977a00 	flds	s14, [r7]
  3e4564:	eef47ac7 	fcmpes	s15, s14
  3e4568:	eef1fa10 	fmstat
  3e456c:	5a000010 	bpl	3e45b4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x274>
  3e4570:	e3a03001 	mov	r3, #1	; 0x1
  3e4574:	e58d3010 	str	r3, [sp, #16]
  3e4578:	edc77a00 	fsts	s15, [r7]
  3e457c:	eddd7a09 	flds	s15, [sp, #36]
  3e4580:	e59d3014 	ldr	r3, [sp, #20]
  3e4584:	edc37a00 	fsts	s15, [r3]
  3e4588:	eddd7a0a 	flds	s15, [sp, #40]
  3e458c:	edc37a01 	fsts	s15, [r3, #4]
  3e4590:	eddd7a0b 	flds	s15, [sp, #44]
  3e4594:	edc37a02 	fsts	s15, [r3, #8]
  3e4598:	eddd7a06 	flds	s15, [sp, #24]
  3e459c:	e59d3070 	ldr	r3, [sp, #112]
  3e45a0:	edc37a00 	fsts	s15, [r3]
  3e45a4:	eddd7a07 	flds	s15, [sp, #28]
  3e45a8:	edc37a01 	fsts	s15, [r3, #4]
  3e45ac:	eddd7a08 	flds	s15, [sp, #32]
  3e45b0:	edc37a02 	fsts	s15, [r3, #8]
  3e45b4:	e594201c 	ldr	r2, [r4, #28]
  3e45b8:	e5943018 	ldr	r3, [r4, #24]
  3e45bc:	e0633002 	rsb	r3, r3, r2
  3e45c0:	e1a03143 	asr	r3, r3, #2
  3e45c4:	e0832103 	add	r2, r3, r3, lsl #2
  3e45c8:	e0822202 	add	r2, r2, r2, lsl #4
  3e45cc:	e0822402 	add	r2, r2, r2, lsl #8
  3e45d0:	e0822802 	add	r2, r2, r2, lsl #16
  3e45d4:	e0832082 	add	r2, r3, r2, lsl #1
  3e45d8:	e1550002 	cmp	r5, r2
  3e45dc:	3affffd1 	bcc	3e4528 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x1e8>
  3e45e0:	e59d0010 	ldr	r0, [sp, #16]
  3e45e4:	eaffff95 	b	3e4440 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x100>
  3e45e8:	e1a05003 	mov	r5, r3
  3e45ec:	e28d8030 	add	r8, sp, #48	; 0x30
  3e45f0:	e28da044 	add	sl, sp, #68	; 0x44
  3e45f4:	e28d9024 	add	r9, sp, #36	; 0x24
  3e45f8:	e28db018 	add	fp, sp, #24	; 0x18
  3e45fc:	e58d3010 	str	r3, [sp, #16]
  3e4600:	e1a03005 	mov	r3, r5
  3e4604:	e1a00004 	mov	r0, r4
  3e4608:	e1a01006 	mov	r1, r6
  3e460c:	e1a02008 	mov	r2, r8
  3e4610:	e58da000 	str	sl, [sp]
  3e4614:	e2855001 	add	r5, r5, #1	; 0x1
  3e4618:	e98d0a00 	stmib	sp, {r9, fp}
  3e461c:	eb00003a 	bl	3e470c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_>
  3e4620:	e3500000 	cmp	r0, #0	; 0x0
  3e4624:	0a000011 	beq	3e4670 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x330>
  3e4628:	eddd7a11 	flds	s15, [sp, #68]
  3e462c:	eef57ac0 	fcmpezs	s15
  3e4630:	eef1fa10 	fmstat
  3e4634:	da00000d 	ble	3e4670 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x330>
  3e4638:	ed977a00 	flds	s14, [r7]
  3e463c:	eef47ac7 	fcmpes	s15, s14
  3e4640:	eef1fa10 	fmstat
  3e4644:	5a000009 	bpl	3e4670 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x330>
  3e4648:	e3a03001 	mov	r3, #1	; 0x1
  3e464c:	e58d3010 	str	r3, [sp, #16]
  3e4650:	edc77a00 	fsts	s15, [r7]
  3e4654:	eddd7a09 	flds	s15, [sp, #36]
  3e4658:	e59d3014 	ldr	r3, [sp, #20]
  3e465c:	edc37a00 	fsts	s15, [r3]
  3e4660:	eddd7a0a 	flds	s15, [sp, #40]
  3e4664:	edc37a01 	fsts	s15, [r3, #4]
  3e4668:	eddd7a0b 	flds	s15, [sp, #44]
  3e466c:	edc37a02 	fsts	s15, [r3, #8]
  3e4670:	e594201c 	ldr	r2, [r4, #28]
  3e4674:	e5943018 	ldr	r3, [r4, #24]
  3e4678:	e0633002 	rsb	r3, r3, r2
  3e467c:	e1a03143 	asr	r3, r3, #2
  3e4680:	e0832103 	add	r2, r3, r3, lsl #2
  3e4684:	e0822202 	add	r2, r2, r2, lsl #4
  3e4688:	e0822402 	add	r2, r2, r2, lsl #8
  3e468c:	e0822802 	add	r2, r2, r2, lsl #16
  3e4690:	e0833082 	add	r3, r3, r2, lsl #1
  3e4694:	e1550003 	cmp	r5, r3
  3e4698:	3affffd8 	bcc	3e4600 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x2c0>
  3e469c:	e59d0010 	ldr	r0, [sp, #16]
  3e46a0:	eaffff66 	b	3e4440 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x100>
  3e46a4:	e5940028 	ldr	r0, [r4, #40]
  3e46a8:	e5941034 	ldr	r1, [r4, #52]
  3e46ac:	e5962004 	ldr	r2, [r6, #4]
  3e46b0:	e5963010 	ldr	r3, [r6, #16]
  3e46b4:	e58d8000 	str	r8, [sp]
  3e46b8:	e58d5004 	str	r5, [sp, #4]
  3e46bc:	eb00a6f2 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  3e46c0:	e3500000 	cmp	r0, #0	; 0x0
  3e46c4:	0affff5a 	beq	3e4434 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xf4>
  3e46c8:	e594002c 	ldr	r0, [r4, #44]
  3e46cc:	e5941038 	ldr	r1, [r4, #56]
  3e46d0:	e5962008 	ldr	r2, [r6, #8]
  3e46d4:	e5963014 	ldr	r3, [r6, #20]
  3e46d8:	e58d8000 	str	r8, [sp]
  3e46dc:	e58d5004 	str	r5, [sp, #4]
  3e46e0:	eb00a6e9 	bl	40e28c <_ZN6glitch4core8aabbox3dIfE26intersectsWithLine_impl_1dEffffRfS3_>
  3e46e4:	e3500000 	cmp	r0, #0	; 0x0
  3e46e8:	0affff51 	beq	3e4434 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0xf4>
  3e46ec:	ed967a00 	flds	s14, [r6]
  3e46f0:	edd65a01 	flds	s11, [r6, #4]
  3e46f4:	edd64a02 	flds	s9, [r6, #8]
  3e46f8:	eaffff36 	b	3e43d8 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_+0x98>
  3e46fc:	7f7fffff 	.word	0x7f7fffff
  3e4700:	00000000 	.word	0x00000000
