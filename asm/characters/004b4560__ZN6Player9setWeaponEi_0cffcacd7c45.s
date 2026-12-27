/* _ZN6Player9setWeaponEi
 * Player::setWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4438
 * Address: 0x004b4560  Size: 0x388
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4438
 * Status: analysis listing
 */

004b4560 <_ZN6Player9setWeaponEi>:
  4b4560:	e3510005 	cmp	r1, #5	; 0x5
  4b4564:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b4568:	e1a06001 	mov	r6, r1
  4b456c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4b4570:	e1a04000 	mov	r4, r0
  4b4574:	0a0000a4 	beq	4b480c <_ZN6Player9setWeaponEi+0x2ac>
  4b4578:	e5943884 	ldr	r3, [r4, #2180]
  4b457c:	e3530000 	cmp	r3, #0	; 0x0
  4b4580:	0a000007 	beq	4b45a4 <_ZN6Player9setWeaponEi+0x44>
  4b4584:	e30028b8 	movw	r2, #2232	; 0x8b8
  4b4588:	e3a08c01 	mov	r8, #256	; 0x100
  4b458c:	e3a09000 	mov	r9, #0	; 0x0
  4b4590:	e184a0d2 	ldrd	sl, [r4, r2]
  4b4594:	e00a0008 	and	r0, sl, r8
  4b4598:	e00b1009 	and	r1, fp, r9
  4b459c:	e3500c01 	cmp	r0, #256	; 0x100
  4b45a0:	0a000069 	beq	4b474c <_ZN6Player9setWeaponEi+0x1ec>
  4b45a4:	e5943000 	ldr	r3, [r4]
  4b45a8:	e1a00004 	mov	r0, r4
  4b45ac:	e1a0e00f 	mov	lr, pc
  4b45b0:	e593f164 	ldr	pc, [r3, #356]
  4b45b4:	e3500000 	cmp	r0, #0	; 0x0
  4b45b8:	0a000012 	beq	4b4608 <_ZN6Player9setWeaponEi+0xa8>
  4b45bc:	e5943000 	ldr	r3, [r4]
  4b45c0:	e1a00004 	mov	r0, r4
  4b45c4:	e1a0e00f 	mov	lr, pc
  4b45c8:	e593f164 	ldr	pc, [r3, #356]
  4b45cc:	ebfe4848 	bl	4466f4 <_ZN6Weapon12stopVxnSoundEv>
  4b45d0:	e5943000 	ldr	r3, [r4]
  4b45d4:	e1a00004 	mov	r0, r4
  4b45d8:	e1a0e00f 	mov	lr, pc
  4b45dc:	e593f164 	ldr	pc, [r3, #356]
  4b45e0:	e1a01004 	mov	r1, r4
  4b45e4:	e5943000 	ldr	r3, [r4]
  4b45e8:	e1a07000 	mov	r7, r0
  4b45ec:	e1a0000d 	mov	r0, sp
  4b45f0:	e1a0e00f 	mov	lr, pc
  4b45f4:	e593f06c 	ldr	pc, [r3, #108]
  4b45f8:	e1a00007 	mov	r0, r7
  4b45fc:	e1a0100d 	mov	r1, sp
  4b4600:	e1a02004 	mov	r2, r4
  4b4604:	ebfe49c2 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  4b4608:	ebfb7205 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b460c:	e1a01006 	mov	r1, r6
  4b4610:	e5942700 	ldr	r2, [r4, #1792]
  4b4614:	ebfe5e93 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  4b4618:	e1a05000 	mov	r5, r0
  4b461c:	ebfb7200 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4620:	e1a07000 	mov	r7, r0
  4b4624:	e1a00005 	mov	r0, r5
  4b4628:	ebfe55bf 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4b462c:	e5942700 	ldr	r2, [r4, #1792]
  4b4630:	e1a01000 	mov	r1, r0
  4b4634:	e1a00007 	mov	r0, r7
  4b4638:	ebfe5cca 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  4b463c:	e595709c 	ldr	r7, [r5, #156]
  4b4640:	e1a08000 	mov	r8, r0
  4b4644:	e1a00005 	mov	r0, r5
  4b4648:	ebfe5624 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4b464c:	e3500000 	cmp	r0, #0	; 0x0
  4b4650:	1a000001 	bne	4b465c <_ZN6Player9setWeaponEi+0xfc>
  4b4654:	e3570000 	cmp	r7, #0	; 0x0
  4b4658:	0a000065 	beq	4b47f4 <_ZN6Player9setWeaponEi+0x294>
  4b465c:	e1580007 	cmp	r8, r7
  4b4660:	b585809c 	strlt	r8, [r5, #156]
  4b4664:	e5d4373a 	ldrb	r3, [r4, #1850]
  4b4668:	e3530000 	cmp	r3, #0	; 0x0
  4b466c:	1a00006b 	bne	4b4820 <_ZN6Player9setWeaponEi+0x2c0>
  4b4670:	ebfb71eb 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4674:	e1a01004 	mov	r1, r4
  4b4678:	e1a02006 	mov	r2, r6
  4b467c:	e5943700 	ldr	r3, [r4, #1792]
  4b4680:	ebfe5e94 	bl	44c0d8 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos>
  4b4684:	e1a00004 	mov	r0, r4
  4b4688:	eb02d99d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b468c:	e3500000 	cmp	r0, #0	; 0x0
  4b4690:	0a00000d 	beq	4b46cc <_ZN6Player9setWeaponEi+0x16c>
  4b4694:	e59f3234 	ldr	r3, [pc, #564]	; 4b48d0 <_ZN6Player9setWeaponEi+0x370>
  4b4698:	e79f3003 	ldr	r3, [pc, r3]
  4b469c:	e5d33000 	ldrb	r3, [r3]
  4b46a0:	e3530000 	cmp	r3, #0	; 0x0
  4b46a4:	0a000071 	beq	4b4870 <_ZN6Player9setWeaponEi+0x310>
  4b46a8:	ebfb5912 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b46ac:	e5943000 	ldr	r3, [r4]
  4b46b0:	e1a06000 	mov	r6, r0
  4b46b4:	e1a00004 	mov	r0, r4
  4b46b8:	e1a0e00f 	mov	lr, pc
  4b46bc:	e593f164 	ldr	pc, [r3, #356]
  4b46c0:	e1a01000 	mov	r1, r0
  4b46c4:	e1a00006 	mov	r0, r6
  4b46c8:	ebfdbb0a 	bl	4232f8 <_ZN11CHudManager12setHUDWeaponEP6Weapon>
  4b46cc:	e5943000 	ldr	r3, [r4]
  4b46d0:	e1a00004 	mov	r0, r4
  4b46d4:	e1a0e00f 	mov	lr, pc
  4b46d8:	e593f164 	ldr	pc, [r3, #356]
  4b46dc:	e3a02001 	mov	r2, #1	; 0x1
  4b46e0:	e1a03002 	mov	r3, r2
  4b46e4:	e1a01000 	mov	r1, r0
  4b46e8:	e1a00004 	mov	r0, r4
  4b46ec:	eb03112d 	bl	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  4b46f0:	e1a00004 	mov	r0, r4
  4b46f4:	eb02d982 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b46f8:	e3500000 	cmp	r0, #0	; 0x0
  4b46fc:	1a000029 	bne	4b47a8 <_ZN6Player9setWeaponEi+0x248>
  4b4700:	e5943960 	ldr	r3, [r4, #2400]
  4b4704:	e3530000 	cmp	r3, #0	; 0x0
  4b4708:	0a000003 	beq	4b471c <_ZN6Player9setWeaponEi+0x1bc>
  4b470c:	e593204c 	ldr	r2, [r3, #76]
  4b4710:	e5922010 	ldr	r2, [r2, #16]
  4b4714:	e352000a 	cmp	r2, #10	; 0xa
  4b4718:	0a00002e 	beq	4b47d8 <_ZN6Player9setWeaponEi+0x278>
  4b471c:	e5d4373a 	ldrb	r3, [r4, #1850]
  4b4720:	e3530000 	cmp	r3, #0	; 0x0
  4b4724:	1a00000e 	bne	4b4764 <_ZN6Player9setWeaponEi+0x204>
  4b4728:	e1a00005 	mov	r0, r5
  4b472c:	ebfe47ba 	bl	44661c <_ZN6Weapon12playVxnSoundEv>
  4b4730:	e5953050 	ldr	r3, [r5, #80]
  4b4734:	e3530050 	cmp	r3, #80	; 0x50
  4b4738:	0a000054 	beq	4b4890 <_ZN6Player9setWeaponEi+0x330>
  4b473c:	e1a00004 	mov	r0, r4
  4b4740:	eb00143e 	bl	4b9840 <_ZN6Player20resetTimedKillStreakEv>
  4b4744:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4b4748:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b474c:	e3510000 	cmp	r1, #0	; 0x0
  4b4750:	1affff93 	bne	4b45a4 <_ZN6Player9setWeaponEi+0x44>
  4b4754:	e5933364 	ldr	r3, [r3, #868]
  4b4758:	e3530000 	cmp	r3, #0	; 0x0
  4b475c:	1afffff8 	bne	4b4744 <_ZN6Player9setWeaponEi+0x1e4>
  4b4760:	eaffff8f 	b	4b45a4 <_ZN6Player9setWeaponEi+0x44>
  4b4764:	e5943000 	ldr	r3, [r4]
  4b4768:	e1a00004 	mov	r0, r4
  4b476c:	e1a0e00f 	mov	lr, pc
  4b4770:	e593f164 	ldr	pc, [r3, #356]
  4b4774:	ebfe581e 	bl	44a7f4 <_ZNK6Weapon12getClassNameEv>
  4b4778:	e5943000 	ldr	r3, [r4]
  4b477c:	e1a06000 	mov	r6, r0
  4b4780:	e1a00004 	mov	r0, r4
  4b4784:	e1a0e00f 	mov	lr, pc
  4b4788:	e593f164 	ldr	pc, [r3, #356]
  4b478c:	ebfe57ef 	bl	44a750 <_ZNK6Weapon11getTypeNameEv>
  4b4790:	e1a01006 	mov	r1, r6
  4b4794:	e1a02000 	mov	r2, r0
  4b4798:	e59f0134 	ldr	r0, [pc, #308]	; 4b48d4 <_ZN6Player9setWeaponEi+0x374>
  4b479c:	e08f0000 	add	r0, pc, r0
  4b47a0:	eb1141d8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b47a4:	eaffffdf 	b	4b4728 <_ZN6Player9setWeaponEi+0x1c8>
  4b47a8:	e5943000 	ldr	r3, [r4]
  4b47ac:	e1a00004 	mov	r0, r4
  4b47b0:	e1a0e00f 	mov	lr, pc
  4b47b4:	e593f164 	ldr	pc, [r3, #356]
  4b47b8:	e3500000 	cmp	r0, #0	; 0x0
  4b47bc:	0affffcf 	beq	4b4700 <_ZN6Player9setWeaponEi+0x1a0>
  4b47c0:	e5943000 	ldr	r3, [r4]
  4b47c4:	e1a00004 	mov	r0, r4
  4b47c8:	e1a0e00f 	mov	lr, pc
  4b47cc:	e593f164 	ldr	pc, [r3, #356]
  4b47d0:	ebfe5563 	bl	449d64 <_ZN6Weapon24initializeGlobalConeVarsEv>
  4b47d4:	eaffffc9 	b	4b4700 <_ZN6Player9setWeaponEi+0x1a0>
  4b47d8:	e1a00003 	mov	r0, r3
  4b47dc:	e3a01001 	mov	r1, #1	; 0x1
  4b47e0:	e5933000 	ldr	r3, [r3]
  4b47e4:	e1a02004 	mov	r2, r4
  4b47e8:	e1a0e00f 	mov	lr, pc
  4b47ec:	e593f0b4 	ldr	pc, [r3, #180]
  4b47f0:	eaffffc9 	b	4b471c <_ZN6Player9setWeaponEi+0x1bc>
  4b47f4:	e1a00005 	mov	r0, r5
  4b47f8:	e5941700 	ldr	r1, [r4, #1792]
  4b47fc:	ebfe53e5 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4b4800:	e3500000 	cmp	r0, #0	; 0x0
  4b4804:	0affffce 	beq	4b4744 <_ZN6Player9setWeaponEi+0x1e4>
  4b4808:	eaffff93 	b	4b465c <_ZN6Player9setWeaponEi+0xfc>
  4b480c:	e59f00c4 	ldr	r0, [pc, #196]	; 4b48d8 <_ZN6Player9setWeaponEi+0x378>
  4b4810:	e3a06001 	mov	r6, #1	; 0x1
  4b4814:	e08f0000 	add	r0, pc, r0
  4b4818:	eb1141ba 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b481c:	eaffff55 	b	4b4578 <_ZN6Player9setWeaponEi+0x18>
  4b4820:	e59f00b4 	ldr	r0, [pc, #180]	; 4b48dc <_ZN6Player9setWeaponEi+0x37c>
  4b4824:	e08f0000 	add	r0, pc, r0
  4b4828:	eb1141b6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b482c:	e5943000 	ldr	r3, [r4]
  4b4830:	e1a00004 	mov	r0, r4
  4b4834:	e1a0e00f 	mov	lr, pc
  4b4838:	e593f164 	ldr	pc, [r3, #356]
  4b483c:	ebfe57ec 	bl	44a7f4 <_ZNK6Weapon12getClassNameEv>
  4b4840:	e5943000 	ldr	r3, [r4]
  4b4844:	e1a07000 	mov	r7, r0
  4b4848:	e1a00004 	mov	r0, r4
  4b484c:	e1a0e00f 	mov	lr, pc
  4b4850:	e593f164 	ldr	pc, [r3, #356]
  4b4854:	ebfe57bd 	bl	44a750 <_ZNK6Weapon11getTypeNameEv>
  4b4858:	e1a01007 	mov	r1, r7
  4b485c:	e1a02000 	mov	r2, r0
  4b4860:	e59f0078 	ldr	r0, [pc, #120]	; 4b48e0 <_ZN6Player9setWeaponEi+0x380>
  4b4864:	e08f0000 	add	r0, pc, r0
  4b4868:	eb1141a6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b486c:	eaffff7f 	b	4b4670 <_ZN6Player9setWeaponEi+0x110>
  4b4870:	e5943000 	ldr	r3, [r4]
  4b4874:	e1a00004 	mov	r0, r4
  4b4878:	e1a0e00f 	mov	lr, pc
  4b487c:	e593f164 	ldr	pc, [r3, #356]
  4b4880:	ebfe55a4 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4b4884:	e3500000 	cmp	r0, #0	; 0x0
  4b4888:	1affff8f 	bne	4b46cc <_ZN6Player9setWeaponEi+0x16c>
  4b488c:	eaffff85 	b	4b46a8 <_ZN6Player9setWeaponEi+0x148>
  4b4890:	e59f104c 	ldr	r1, [pc, #76]	; 4b48e4 <_ZN6Player9setWeaponEi+0x384>
  4b4894:	e28d600c 	add	r6, sp, #12	; 0xc
  4b4898:	e28d2014 	add	r2, sp, #20	; 0x14
  4b489c:	e1a00006 	mov	r0, r6
  4b48a0:	e08f1001 	add	r1, pc, r1
  4b48a4:	ebfd01e7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4b48a8:	e1a00005 	mov	r0, r5
  4b48ac:	e1a01006 	mov	r1, r6
  4b48b0:	ebfe47ac 	bl	446768 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4b48b4:	e59d000c 	ldr	r0, [sp, #12]
  4b48b8:	e28d1010 	add	r1, sp, #16	; 0x10
  4b48bc:	e240000c 	sub	r0, r0, #12	; 0xc
  4b48c0:	ebfd41e6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4b48c4:	e1a00005 	mov	r0, r5
  4b48c8:	ebfe4789 	bl	4466f4 <_ZN6Weapon12stopVxnSoundEv>
  4b48cc:	eaffff9a 	b	4b473c <_ZN6Player9setWeaponEi+0x1dc>
  4b48d0:	009d5408 	.word	0x009d5408
  4b48d4:	0088675c 	.word	0x0088675c
  4b48d8:	008866a0 	.word	0x008866a0
  4b48dc:	008866a8 	.word	0x008866a8
  4b48e0:	00886678 	.word	0x00886678
  4b48e4:	00886674 	.word	0x00886674
