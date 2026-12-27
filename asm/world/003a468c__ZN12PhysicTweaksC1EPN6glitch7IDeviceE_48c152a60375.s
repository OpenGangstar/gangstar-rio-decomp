/* _ZN12PhysicTweaksC1EPN6glitch7IDeviceE
 * PhysicTweaks::PhysicTweaks(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13471
 * Address: 0x003a468c  Size: 0xf2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13471
 * Status: analysis listing
 */

003a468c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE>:
  3a468c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a4690:	e59f9ce8 	ldr	r9, [pc, #3304]	; 3a5380 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xcf4>
  3a4694:	e1a05001 	mov	r5, r1
  3a4698:	e59f1ce4 	ldr	r1, [pc, #3300]	; 3a5384 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xcf8>
  3a469c:	e08f9009 	add	r9, pc, r9
  3a46a0:	e24ddf73 	sub	sp, sp, #460	; 0x1cc
  3a46a4:	e59f2cdc 	ldr	r2, [pc, #3292]	; 3a5388 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xcfc>
  3a46a8:	e1a04000 	mov	r4, r0
  3a46ac:	e7993001 	ldr	r3, [r9, r1]
  3a46b0:	e280c004 	add	ip, r0, #4	; 0x4
  3a46b4:	e58d104c 	str	r1, [sp, #76]
  3a46b8:	e2808008 	add	r8, r0, #8	; 0x8
  3a46bc:	e59f1cc8 	ldr	r1, [pc, #3272]	; 3a538c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd00>
  3a46c0:	e28d7088 	add	r7, sp, #136	; 0x88
  3a46c4:	e5933000 	ldr	r3, [r3]
  3a46c8:	e3a0a000 	mov	sl, #0	; 0x0
  3a46cc:	e58d2048 	str	r2, [sp, #72]
  3a46d0:	e28d2060 	add	r2, sp, #96	; 0x60
  3a46d4:	e58dc024 	str	ip, [sp, #36]
  3a46d8:	e28dc0c4 	add	ip, sp, #196	; 0xc4
  3a46dc:	e58d1028 	str	r1, [sp, #40]
  3a46e0:	e28d109c 	add	r1, sp, #156	; 0x9c
  3a46e4:	e58d2010 	str	r2, [sp, #16]
  3a46e8:	e28d20bc 	add	r2, sp, #188	; 0xbc
  3a46ec:	e58dc004 	str	ip, [sp, #4]
  3a46f0:	e28dc0a0 	add	ip, sp, #160	; 0xa0
  3a46f4:	e58d102c 	str	r1, [sp, #44]
  3a46f8:	e28d10c0 	add	r1, sp, #192	; 0xc0
  3a46fc:	e58d2030 	str	r2, [sp, #48]
  3a4700:	e58dc014 	str	ip, [sp, #20]
  3a4704:	e58d1034 	str	r1, [sp, #52]
  3a4708:	e58d31c4 	str	r3, [sp, #452]
  3a470c:	eb15a8a8 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a4710:	e59f3c78 	ldr	r3, [pc, #3192]	; 3a5390 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd04>
  3a4714:	e1a00004 	mov	r0, r4
  3a4718:	e59f1c74 	ldr	r1, [pc, #3188]	; 3a5394 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd08>
  3a471c:	e3a02006 	mov	r2, #6	; 0x6
  3a4720:	e5845054 	str	r5, [r4, #84]
  3a4724:	e28dc0b4 	add	ip, sp, #180	; 0xb4
  3a4728:	e7993003 	ldr	r3, [r9, r3]
  3a472c:	e08f1001 	add	r1, pc, r1
  3a4730:	e58dc054 	str	ip, [sp, #84]
  3a4734:	e28dc098 	add	ip, sp, #152	; 0x98
  3a4738:	e2833008 	add	r3, r3, #8	; 0x8
  3a473c:	e58dc044 	str	ip, [sp, #68]
  3a4740:	e28dc0b8 	add	ip, sp, #184	; 0xb8
  3a4744:	e58dc050 	str	ip, [sp, #80]
  3a4748:	e4803040 	str	r3, [r0], #64
  3a474c:	e28d30b0 	add	r3, sp, #176	; 0xb0
  3a4750:	e58d3058 	str	r3, [sp, #88]
  3a4754:	eb232d8b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a4758:	e59f1c38 	ldr	r1, [pc, #3128]	; 3a5398 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd0c>
  3a475c:	e1a00004 	mov	r0, r4
  3a4760:	e28dc0ac 	add	ip, sp, #172	; 0xac
  3a4764:	e58dc05c 	str	ip, [sp, #92]
  3a4768:	e08f1001 	add	r1, pc, r1
  3a476c:	e59f6c28 	ldr	r6, [pc, #3112]	; 3a539c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd10>
  3a4770:	ebff9d2a 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a4774:	e59f3c24 	ldr	r3, [pc, #3108]	; 3a53a0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd14>
  3a4778:	e59f1c24 	ldr	r1, [pc, #3108]	; 3a53a4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd18>
  3a477c:	e1a00004 	mov	r0, r4
  3a4780:	e08f6006 	add	r6, pc, r6
  3a4784:	e59f5c1c 	ldr	r5, [pc, #3100]	; 3a53a8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd1c>
  3a4788:	e7992003 	ldr	r2, [r9, r3]
  3a478c:	e08f1001 	add	r1, pc, r1
  3a4790:	ebff9c7f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4794:	e59f3c10 	ldr	r3, [pc, #3088]	; 3a53ac <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd20>
  3a4798:	e59f1c10 	ldr	r1, [pc, #3088]	; 3a53b0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd24>
  3a479c:	e1a00004 	mov	r0, r4
  3a47a0:	e08f5005 	add	r5, pc, r5
  3a47a4:	e7992003 	ldr	r2, [r9, r3]
  3a47a8:	e08f1001 	add	r1, pc, r1
  3a47ac:	ebff9c78 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a47b0:	e59f3bfc 	ldr	r3, [pc, #3068]	; 3a53b4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd28>
  3a47b4:	e59f1bfc 	ldr	r1, [pc, #3068]	; 3a53b8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd2c>
  3a47b8:	e1a00004 	mov	r0, r4
  3a47bc:	e7992003 	ldr	r2, [r9, r3]
  3a47c0:	e08f1001 	add	r1, pc, r1
  3a47c4:	ebff9c72 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a47c8:	e59f3bec 	ldr	r3, [pc, #3052]	; 3a53bc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd30>
  3a47cc:	e59f1bec 	ldr	r1, [pc, #3052]	; 3a53c0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd34>
  3a47d0:	e1a00004 	mov	r0, r4
  3a47d4:	e7992003 	ldr	r2, [r9, r3]
  3a47d8:	e08f1001 	add	r1, pc, r1
  3a47dc:	ebff9c6c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a47e0:	e59f3bdc 	ldr	r3, [pc, #3036]	; 3a53c4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd38>
  3a47e4:	e59f1bdc 	ldr	r1, [pc, #3036]	; 3a53c8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd3c>
  3a47e8:	e1a00004 	mov	r0, r4
  3a47ec:	e7992003 	ldr	r2, [r9, r3]
  3a47f0:	e08f1001 	add	r1, pc, r1
  3a47f4:	ebff9c66 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a47f8:	e59f3bcc 	ldr	r3, [pc, #3020]	; 3a53cc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd40>
  3a47fc:	e59f1bcc 	ldr	r1, [pc, #3020]	; 3a53d0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd44>
  3a4800:	e1a00004 	mov	r0, r4
  3a4804:	e7992003 	ldr	r2, [r9, r3]
  3a4808:	e08f1001 	add	r1, pc, r1
  3a480c:	ebff9c60 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4810:	e59d1048 	ldr	r1, [sp, #72]
  3a4814:	e1a00004 	mov	r0, r4
  3a4818:	e7992001 	ldr	r2, [r9, r1]
  3a481c:	e59f1bb0 	ldr	r1, [pc, #2992]	; 3a53d4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd48>
  3a4820:	e08f1001 	add	r1, pc, r1
  3a4824:	ebff9c5a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4828:	e59f3ba8 	ldr	r3, [pc, #2984]	; 3a53d8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd4c>
  3a482c:	e59f1ba8 	ldr	r1, [pc, #2984]	; 3a53dc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd50>
  3a4830:	e1a00004 	mov	r0, r4
  3a4834:	e7992003 	ldr	r2, [r9, r3]
  3a4838:	e08f1001 	add	r1, pc, r1
  3a483c:	ebff9c54 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4840:	e59f3b98 	ldr	r3, [pc, #2968]	; 3a53e0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd54>
  3a4844:	e59f1b98 	ldr	r1, [pc, #2968]	; 3a53e4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd58>
  3a4848:	e1a00004 	mov	r0, r4
  3a484c:	e7992003 	ldr	r2, [r9, r3]
  3a4850:	e08f1001 	add	r1, pc, r1
  3a4854:	ebff9c4e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4858:	e59f3b88 	ldr	r3, [pc, #2952]	; 3a53e8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd5c>
  3a485c:	e59f1b88 	ldr	r1, [pc, #2952]	; 3a53ec <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd60>
  3a4860:	e1a00004 	mov	r0, r4
  3a4864:	e7992003 	ldr	r2, [r9, r3]
  3a4868:	e08f1001 	add	r1, pc, r1
  3a486c:	ebff9c48 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4870:	e59f3b78 	ldr	r3, [pc, #2936]	; 3a53f0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd64>
  3a4874:	e59f1b78 	ldr	r1, [pc, #2936]	; 3a53f4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd68>
  3a4878:	e1a00004 	mov	r0, r4
  3a487c:	e7992003 	ldr	r2, [r9, r3]
  3a4880:	e08f1001 	add	r1, pc, r1
  3a4884:	ebff9c42 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4888:	e59f3b68 	ldr	r3, [pc, #2920]	; 3a53f8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd6c>
  3a488c:	e59f1b68 	ldr	r1, [pc, #2920]	; 3a53fc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd70>
  3a4890:	e1a00004 	mov	r0, r4
  3a4894:	e7992003 	ldr	r2, [r9, r3]
  3a4898:	e08f1001 	add	r1, pc, r1
  3a489c:	ebff9c3c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a48a0:	e59f3b58 	ldr	r3, [pc, #2904]	; 3a5400 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd74>
  3a48a4:	e59f1b58 	ldr	r1, [pc, #2904]	; 3a5404 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd78>
  3a48a8:	e1a00004 	mov	r0, r4
  3a48ac:	e7992003 	ldr	r2, [r9, r3]
  3a48b0:	e08f1001 	add	r1, pc, r1
  3a48b4:	ebff9c36 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a48b8:	e59f3b48 	ldr	r3, [pc, #2888]	; 3a5408 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd7c>
  3a48bc:	e59f1b48 	ldr	r1, [pc, #2888]	; 3a540c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd80>
  3a48c0:	e1a00004 	mov	r0, r4
  3a48c4:	e7992003 	ldr	r2, [r9, r3]
  3a48c8:	e08f1001 	add	r1, pc, r1
  3a48cc:	ebff9c30 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a48d0:	e59f3b38 	ldr	r3, [pc, #2872]	; 3a5410 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd84>
  3a48d4:	e59f1b38 	ldr	r1, [pc, #2872]	; 3a5414 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd88>
  3a48d8:	e1a00004 	mov	r0, r4
  3a48dc:	e7992003 	ldr	r2, [r9, r3]
  3a48e0:	e08f1001 	add	r1, pc, r1
  3a48e4:	ebff9c2a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a48e8:	e59f3b28 	ldr	r3, [pc, #2856]	; 3a5418 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd8c>
  3a48ec:	e1a01006 	mov	r1, r6
  3a48f0:	e1a00004 	mov	r0, r4
  3a48f4:	e7992003 	ldr	r2, [r9, r3]
  3a48f8:	ebff9bbf 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a48fc:	e59f2b18 	ldr	r2, [pc, #2840]	; 3a541c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd90>
  3a4900:	e59f3b18 	ldr	r3, [pc, #2840]	; 3a5420 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd94>
  3a4904:	e1a01006 	mov	r1, r6
  3a4908:	e08f2002 	add	r2, pc, r2
  3a490c:	e1a00004 	mov	r0, r4
  3a4910:	e08f3003 	add	r3, pc, r3
  3a4914:	ebff9c84 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4918:	e59f3b04 	ldr	r3, [pc, #2820]	; 3a5424 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd98>
  3a491c:	e59f1b04 	ldr	r1, [pc, #2820]	; 3a5428 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xd9c>
  3a4920:	e1a00004 	mov	r0, r4
  3a4924:	e7992003 	ldr	r2, [r9, r3]
  3a4928:	e08f1001 	add	r1, pc, r1
  3a492c:	ebff9c18 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4930:	e594303c 	ldr	r3, [r4, #60]
  3a4934:	e59f1af0 	ldr	r1, [pc, #2800]	; 3a542c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xda0>
  3a4938:	e1a00004 	mov	r0, r4
  3a493c:	e593301c 	ldr	r3, [r3, #28]
  3a4940:	e08f1001 	add	r1, pc, r1
  3a4944:	e584303c 	str	r3, [r4, #60]
  3a4948:	ebff9cb4 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a494c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  3a4950:	e28de064 	add	lr, sp, #100	; 0x64
  3a4954:	e59fcad4 	ldr	ip, [pc, #2772]	; 3a5430 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xda4>
  3a4958:	e58d9020 	str	r9, [sp, #32]
  3a495c:	e58d401c 	str	r4, [sp, #28]
  3a4960:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3a4964:	e799600c 	ldr	r6, [r9, ip]
  3a4968:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  3a496c:	e59fcac0 	ldr	ip, [pc, #2752]	; 3a5434 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xda8>
  3a4970:	e1a09008 	mov	r9, r8
  3a4974:	e1a0b006 	mov	fp, r6
  3a4978:	e08fc00c 	add	ip, pc, ip
  3a497c:	e58dc038 	str	ip, [sp, #56]
  3a4980:	e287c00c 	add	ip, r7, #12	; 0xc
  3a4984:	e58dc040 	str	ip, [sp, #64]
  3a4988:	e595c000 	ldr	ip, [r5]
  3a498c:	e286600c 	add	r6, r6, #12	; 0xc
  3a4990:	e2877008 	add	r7, r7, #8	; 0x8
  3a4994:	e58d600c 	str	r6, [sp, #12]
  3a4998:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3a499c:	e58d703c 	str	r7, [sp, #60]
  3a49a0:	e58ec000 	str	ip, [lr]
  3a49a4:	e59d3010 	ldr	r3, [sp, #16]
  3a49a8:	e59d1038 	ldr	r1, [sp, #56]
  3a49ac:	e59d0004 	ldr	r0, [sp, #4]
  3a49b0:	e5b32004 	ldr	r2, [r3, #4]!
  3a49b4:	e58d3010 	str	r3, [sp, #16]
  3a49b8:	ebff3213 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3a49bc:	e59d1020 	ldr	r1, [sp, #32]
  3a49c0:	e59dc028 	ldr	ip, [sp, #40]
  3a49c4:	e59d2030 	ldr	r2, [sp, #48]
  3a49c8:	e59d002c 	ldr	r0, [sp, #44]
  3a49cc:	e791300c 	ldr	r3, [r1, ip]
  3a49d0:	e59d1004 	ldr	r1, [sp, #4]
  3a49d4:	e08a3003 	add	r3, sl, r3
  3a49d8:	e58d3018 	str	r3, [sp, #24]
  3a49dc:	eb2327ce 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3a49e0:	e59d201c 	ldr	r2, [sp, #28]
  3a49e4:	e592400c 	ldr	r4, [r2, #12]
  3a49e8:	e3540000 	cmp	r4, #0	; 0x0
  3a49ec:	0a000239 	beq	3a52d8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xc4c>
  3a49f0:	e59d709c 	ldr	r7, [sp, #156]
  3a49f4:	e1a08009 	mov	r8, r9
  3a49f8:	e247c00c 	sub	ip, r7, #12	; 0xc
  3a49fc:	e58dc008 	str	ip, [sp, #8]
  3a4a00:	e517600c 	ldr	r6, [r7, #-12]
  3a4a04:	ea000001 	b	3a4a10 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x384>
  3a4a08:	e1a08004 	mov	r8, r4
  3a4a0c:	e1a04003 	mov	r4, r3
  3a4a10:	e5943010 	ldr	r3, [r4, #16]
  3a4a14:	e1a01007 	mov	r1, r7
  3a4a18:	e1a00003 	mov	r0, r3
  3a4a1c:	e513500c 	ldr	r5, [r3, #-12]
  3a4a20:	e1560005 	cmp	r6, r5
  3a4a24:	31a02006 	movcc	r2, r6
  3a4a28:	21a02005 	movcs	r2, r5
  3a4a2c:	ebff30b8 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3a4a30:	e3500000 	cmp	r0, #0	; 0x0
  3a4a34:	00660005 	rsbeq	r0, r6, r5
  3a4a38:	e3500000 	cmp	r0, #0	; 0x0
  3a4a3c:	b594300c 	ldrlt	r3, [r4, #12]
  3a4a40:	b1a04008 	movlt	r4, r8
  3a4a44:	a5943008 	ldrge	r3, [r4, #8]
  3a4a48:	e3530000 	cmp	r3, #0	; 0x0
  3a4a4c:	1affffed 	bne	3a4a08 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x37c>
  3a4a50:	e1590004 	cmp	r9, r4
  3a4a54:	e1a05004 	mov	r5, r4
  3a4a58:	0a000205 	beq	3a5274 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xbe8>
  3a4a5c:	e5943010 	ldr	r3, [r4, #16]
  3a4a60:	e1a00007 	mov	r0, r7
  3a4a64:	e59d1008 	ldr	r1, [sp, #8]
  3a4a68:	e513600c 	ldr	r6, [r3, #-12]
  3a4a6c:	e5914000 	ldr	r4, [r1]
  3a4a70:	e1a01003 	mov	r1, r3
  3a4a74:	e1560004 	cmp	r6, r4
  3a4a78:	31a02006 	movcc	r2, r6
  3a4a7c:	21a02004 	movcs	r2, r4
  3a4a80:	ebff30a3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3a4a84:	e3500000 	cmp	r0, #0	; 0x0
  3a4a88:	00660004 	rsbeq	r0, r6, r4
  3a4a8c:	e3500000 	cmp	r0, #0	; 0x0
  3a4a90:	ba0001f7 	blt	3a5274 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xbe8>
  3a4a94:	e59d2008 	ldr	r2, [sp, #8]
  3a4a98:	e15b0002 	cmp	fp, r2
  3a4a9c:	1a000212 	bne	3a52ec <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xc60>
  3a4aa0:	e1590005 	cmp	r9, r5
  3a4aa4:	0a0001f4 	beq	3a527c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xbf0>
  3a4aa8:	e59d2034 	ldr	r2, [sp, #52]
  3a4aac:	e59d1004 	ldr	r1, [sp, #4]
  3a4ab0:	e59d0014 	ldr	r0, [sp, #20]
  3a4ab4:	eb232798 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3a4ab8:	e59d1014 	ldr	r1, [sp, #20]
  3a4abc:	e59d0024 	ldr	r0, [sp, #36]
  3a4ac0:	eb0141ae 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  3a4ac4:	e59d300c 	ldr	r3, [sp, #12]
  3a4ac8:	e59dc018 	ldr	ip, [sp, #24]
  3a4acc:	e3a02004 	mov	r2, #4	; 0x4
  3a4ad0:	e59d103c 	ldr	r1, [sp, #60]
  3a4ad4:	e58d2088 	str	r2, [sp, #136]
  3a4ad8:	e58dc08c 	str	ip, [sp, #140]
  3a4adc:	e58d3090 	str	r3, [sp, #144]
  3a4ae0:	e58d3094 	str	r3, [sp, #148]
  3a4ae4:	e1a04000 	mov	r4, r0
  3a4ae8:	e2800008 	add	r0, r0, #8	; 0x8
  3a4aec:	e5842000 	str	r2, [r4]
  3a4af0:	e59d308c 	ldr	r3, [sp, #140]
  3a4af4:	e5843004 	str	r3, [r4, #4]
  3a4af8:	eb232adf 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a4afc:	e284000c 	add	r0, r4, #12	; 0xc
  3a4b00:	e59d1040 	ldr	r1, [sp, #64]
  3a4b04:	eb232adc 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a4b08:	e59d4094 	ldr	r4, [sp, #148]
  3a4b0c:	e244400c 	sub	r4, r4, #12	; 0xc
  3a4b10:	e154000b 	cmp	r4, fp
  3a4b14:	1a000210 	bne	3a535c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xcd0>
  3a4b18:	e59d4090 	ldr	r4, [sp, #144]
  3a4b1c:	e244400c 	sub	r4, r4, #12	; 0xc
  3a4b20:	e154000b 	cmp	r4, fp
  3a4b24:	1a000203 	bne	3a5338 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xcac>
  3a4b28:	e59d40a0 	ldr	r4, [sp, #160]
  3a4b2c:	e244400c 	sub	r4, r4, #12	; 0xc
  3a4b30:	e154000b 	cmp	r4, fp
  3a4b34:	1a0001f6 	bne	3a5314 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xc88>
  3a4b38:	e28aa001 	add	sl, sl, #1	; 0x1
  3a4b3c:	e35a0009 	cmp	sl, #9	; 0x9
  3a4b40:	1affff97 	bne	3a49a4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x318>
  3a4b44:	e59d9020 	ldr	r9, [sp, #32]
  3a4b48:	e59dc048 	ldr	ip, [sp, #72]
  3a4b4c:	e59d401c 	ldr	r4, [sp, #28]
  3a4b50:	e59f18e0 	ldr	r1, [pc, #2272]	; 3a5438 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdac>
  3a4b54:	e799200c 	ldr	r2, [r9, ip]
  3a4b58:	e1a00004 	mov	r0, r4
  3a4b5c:	e08f1001 	add	r1, pc, r1
  3a4b60:	e59f88d4 	ldr	r8, [pc, #2260]	; 3a543c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdb0>
  3a4b64:	ebff9b8a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4b68:	e594303c 	ldr	r3, [r4, #60]
  3a4b6c:	e59f18cc 	ldr	r1, [pc, #2252]	; 3a5440 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdb4>
  3a4b70:	e1a00004 	mov	r0, r4
  3a4b74:	e08f8008 	add	r8, pc, r8
  3a4b78:	e59f58c4 	ldr	r5, [pc, #2244]	; 3a5444 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdb8>
  3a4b7c:	e593301c 	ldr	r3, [r3, #28]
  3a4b80:	e08f1001 	add	r1, pc, r1
  3a4b84:	e08f5005 	add	r5, pc, r5
  3a4b88:	e59fa8b8 	ldr	sl, [pc, #2232]	; 3a5448 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdbc>
  3a4b8c:	e59fb8b8 	ldr	fp, [pc, #2232]	; 3a544c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdc0>
  3a4b90:	e584303c 	str	r3, [r4, #60]
  3a4b94:	e08fa00a 	add	sl, pc, sl
  3a4b98:	ebff9c20 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a4b9c:	e59f38ac 	ldr	r3, [pc, #2220]	; 3a5450 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdc4>
  3a4ba0:	e59f18ac 	ldr	r1, [pc, #2220]	; 3a5454 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdc8>
  3a4ba4:	e1a00004 	mov	r0, r4
  3a4ba8:	e59f68a8 	ldr	r6, [pc, #2216]	; 3a5458 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdcc>
  3a4bac:	e08fb00b 	add	fp, pc, fp
  3a4bb0:	e7992003 	ldr	r2, [r9, r3]
  3a4bb4:	e08f1001 	add	r1, pc, r1
  3a4bb8:	ebff9b0f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4bbc:	e59f1898 	ldr	r1, [pc, #2200]	; 3a545c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdd0>
  3a4bc0:	e59f3898 	ldr	r3, [pc, #2200]	; 3a5460 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdd4>
  3a4bc4:	e1a00004 	mov	r0, r4
  3a4bc8:	e08f6006 	add	r6, pc, r6
  3a4bcc:	e59f7890 	ldr	r7, [pc, #2192]	; 3a5464 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdd8>
  3a4bd0:	e58d1004 	str	r1, [sp, #4]
  3a4bd4:	e59f188c 	ldr	r1, [pc, #2188]	; 3a5468 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xddc>
  3a4bd8:	e08f7007 	add	r7, pc, r7
  3a4bdc:	e7992003 	ldr	r2, [r9, r3]
  3a4be0:	e08f1001 	add	r1, pc, r1
  3a4be4:	ebff9b04 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4be8:	e59f387c 	ldr	r3, [pc, #2172]	; 3a546c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xde0>
  3a4bec:	e59d2004 	ldr	r2, [sp, #4]
  3a4bf0:	e1a00004 	mov	r0, r4
  3a4bf4:	e59f1874 	ldr	r1, [pc, #2164]	; 3a5470 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xde4>
  3a4bf8:	e58d3008 	str	r3, [sp, #8]
  3a4bfc:	e08f2002 	add	r2, pc, r2
  3a4c00:	e59f386c 	ldr	r3, [pc, #2156]	; 3a5474 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xde8>
  3a4c04:	e08f1001 	add	r1, pc, r1
  3a4c08:	e58d2004 	str	r2, [sp, #4]
  3a4c0c:	e7992003 	ldr	r2, [r9, r3]
  3a4c10:	ebff9af9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4c14:	e59f185c 	ldr	r1, [pc, #2140]	; 3a5478 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdec>
  3a4c18:	e59f385c 	ldr	r3, [pc, #2140]	; 3a547c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdf0>
  3a4c1c:	e1a00004 	mov	r0, r4
  3a4c20:	e59dc008 	ldr	ip, [sp, #8]
  3a4c24:	e58d100c 	str	r1, [sp, #12]
  3a4c28:	e59f1850 	ldr	r1, [pc, #2128]	; 3a5480 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdf4>
  3a4c2c:	e08fc00c 	add	ip, pc, ip
  3a4c30:	e7992003 	ldr	r2, [r9, r3]
  3a4c34:	e08f1001 	add	r1, pc, r1
  3a4c38:	e58dc008 	str	ip, [sp, #8]
  3a4c3c:	ebff9aee 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4c40:	e59f383c 	ldr	r3, [pc, #2108]	; 3a5484 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdf8>
  3a4c44:	e59d200c 	ldr	r2, [sp, #12]
  3a4c48:	e1a00004 	mov	r0, r4
  3a4c4c:	e59f1834 	ldr	r1, [pc, #2100]	; 3a5488 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xdfc>
  3a4c50:	e58d3010 	str	r3, [sp, #16]
  3a4c54:	e08f2002 	add	r2, pc, r2
  3a4c58:	e59f382c 	ldr	r3, [pc, #2092]	; 3a548c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe00>
  3a4c5c:	e08f1001 	add	r1, pc, r1
  3a4c60:	e58d200c 	str	r2, [sp, #12]
  3a4c64:	e7992003 	ldr	r2, [r9, r3]
  3a4c68:	ebff9ae3 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4c6c:	e59d1010 	ldr	r1, [sp, #16]
  3a4c70:	e59f3818 	ldr	r3, [pc, #2072]	; 3a5490 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe04>
  3a4c74:	e1a00004 	mov	r0, r4
  3a4c78:	e59fc814 	ldr	ip, [pc, #2068]	; 3a5494 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe08>
  3a4c7c:	e08f1001 	add	r1, pc, r1
  3a4c80:	e58d1010 	str	r1, [sp, #16]
  3a4c84:	e59f180c 	ldr	r1, [pc, #2060]	; 3a5498 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe0c>
  3a4c88:	e7992003 	ldr	r2, [r9, r3]
  3a4c8c:	e08f1001 	add	r1, pc, r1
  3a4c90:	e58dc014 	str	ip, [sp, #20]
  3a4c94:	ebff9ad8 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4c98:	e59f37fc 	ldr	r3, [pc, #2044]	; 3a549c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe10>
  3a4c9c:	e59d2014 	ldr	r2, [sp, #20]
  3a4ca0:	e1a00004 	mov	r0, r4
  3a4ca4:	e59f17f4 	ldr	r1, [pc, #2036]	; 3a54a0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe14>
  3a4ca8:	e58d3018 	str	r3, [sp, #24]
  3a4cac:	e08f2002 	add	r2, pc, r2
  3a4cb0:	e59f37ec 	ldr	r3, [pc, #2028]	; 3a54a4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe18>
  3a4cb4:	e08f1001 	add	r1, pc, r1
  3a4cb8:	e58d2014 	str	r2, [sp, #20]
  3a4cbc:	e7992003 	ldr	r2, [r9, r3]
  3a4cc0:	ebff9acd 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4cc4:	e59f37dc 	ldr	r3, [pc, #2012]	; 3a54a8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe1c>
  3a4cc8:	e59f17dc 	ldr	r1, [pc, #2012]	; 3a54ac <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe20>
  3a4ccc:	e1a00004 	mov	r0, r4
  3a4cd0:	e59dc018 	ldr	ip, [sp, #24]
  3a4cd4:	e7992003 	ldr	r2, [r9, r3]
  3a4cd8:	e08f1001 	add	r1, pc, r1
  3a4cdc:	e08fc00c 	add	ip, pc, ip
  3a4ce0:	e58dc018 	str	ip, [sp, #24]
  3a4ce4:	ebff9ac4 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4ce8:	e59f17c0 	ldr	r1, [pc, #1984]	; 3a54b0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe24>
  3a4cec:	e59f37c0 	ldr	r3, [pc, #1984]	; 3a54b4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe28>
  3a4cf0:	e1a00004 	mov	r0, r4
  3a4cf4:	e58d101c 	str	r1, [sp, #28]
  3a4cf8:	e59f17b8 	ldr	r1, [pc, #1976]	; 3a54b8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe2c>
  3a4cfc:	e7992003 	ldr	r2, [r9, r3]
  3a4d00:	e08f1001 	add	r1, pc, r1
  3a4d04:	ebff9abc 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4d08:	e59f37ac 	ldr	r3, [pc, #1964]	; 3a54bc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe30>
  3a4d0c:	e59d201c 	ldr	r2, [sp, #28]
  3a4d10:	e1a00004 	mov	r0, r4
  3a4d14:	e59f17a4 	ldr	r1, [pc, #1956]	; 3a54c0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe34>
  3a4d18:	e58d3020 	str	r3, [sp, #32]
  3a4d1c:	e08f2002 	add	r2, pc, r2
  3a4d20:	e59f379c 	ldr	r3, [pc, #1948]	; 3a54c4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe38>
  3a4d24:	e08f1001 	add	r1, pc, r1
  3a4d28:	e58d201c 	str	r2, [sp, #28]
  3a4d2c:	e7992003 	ldr	r2, [r9, r3]
  3a4d30:	ebff9ab1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4d34:	e59f178c 	ldr	r1, [pc, #1932]	; 3a54c8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe3c>
  3a4d38:	e59f378c 	ldr	r3, [pc, #1932]	; 3a54cc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe40>
  3a4d3c:	e1a00004 	mov	r0, r4
  3a4d40:	e59dc020 	ldr	ip, [sp, #32]
  3a4d44:	e58d1024 	str	r1, [sp, #36]
  3a4d48:	e59f1780 	ldr	r1, [pc, #1920]	; 3a54d0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe44>
  3a4d4c:	e08fc00c 	add	ip, pc, ip
  3a4d50:	e7992003 	ldr	r2, [r9, r3]
  3a4d54:	e08f1001 	add	r1, pc, r1
  3a4d58:	e58dc020 	str	ip, [sp, #32]
  3a4d5c:	ebff9aa6 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4d60:	e59f376c 	ldr	r3, [pc, #1900]	; 3a54d4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe48>
  3a4d64:	e59d2024 	ldr	r2, [sp, #36]
  3a4d68:	e1a00004 	mov	r0, r4
  3a4d6c:	e59f1764 	ldr	r1, [pc, #1892]	; 3a54d8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe4c>
  3a4d70:	e58d3028 	str	r3, [sp, #40]
  3a4d74:	e08f2002 	add	r2, pc, r2
  3a4d78:	e59f375c 	ldr	r3, [pc, #1884]	; 3a54dc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe50>
  3a4d7c:	e08f1001 	add	r1, pc, r1
  3a4d80:	e58d2024 	str	r2, [sp, #36]
  3a4d84:	e7992003 	ldr	r2, [r9, r3]
  3a4d88:	ebff9a9b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4d8c:	e59f174c 	ldr	r1, [pc, #1868]	; 3a54e0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe54>
  3a4d90:	e59f374c 	ldr	r3, [pc, #1868]	; 3a54e4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe58>
  3a4d94:	e1a00004 	mov	r0, r4
  3a4d98:	e59dc028 	ldr	ip, [sp, #40]
  3a4d9c:	e58d102c 	str	r1, [sp, #44]
  3a4da0:	e59f1740 	ldr	r1, [pc, #1856]	; 3a54e8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe5c>
  3a4da4:	e08fc00c 	add	ip, pc, ip
  3a4da8:	e7992003 	ldr	r2, [r9, r3]
  3a4dac:	e08f1001 	add	r1, pc, r1
  3a4db0:	e58dc028 	str	ip, [sp, #40]
  3a4db4:	ebff9a90 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4db8:	e59f372c 	ldr	r3, [pc, #1836]	; 3a54ec <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe60>
  3a4dbc:	e59d202c 	ldr	r2, [sp, #44]
  3a4dc0:	e1a00004 	mov	r0, r4
  3a4dc4:	e59f1724 	ldr	r1, [pc, #1828]	; 3a54f0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe64>
  3a4dc8:	e58d3030 	str	r3, [sp, #48]
  3a4dcc:	e08f2002 	add	r2, pc, r2
  3a4dd0:	e59f371c 	ldr	r3, [pc, #1820]	; 3a54f4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe68>
  3a4dd4:	e08f1001 	add	r1, pc, r1
  3a4dd8:	e58d202c 	str	r2, [sp, #44]
  3a4ddc:	e7992003 	ldr	r2, [r9, r3]
  3a4de0:	ebff9a85 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4de4:	e59f170c 	ldr	r1, [pc, #1804]	; 3a54f8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe6c>
  3a4de8:	e59f370c 	ldr	r3, [pc, #1804]	; 3a54fc <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe70>
  3a4dec:	e1a00004 	mov	r0, r4
  3a4df0:	e59dc030 	ldr	ip, [sp, #48]
  3a4df4:	e58d1034 	str	r1, [sp, #52]
  3a4df8:	e59f1700 	ldr	r1, [pc, #1792]	; 3a5500 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe74>
  3a4dfc:	e08fc00c 	add	ip, pc, ip
  3a4e00:	e7992003 	ldr	r2, [r9, r3]
  3a4e04:	e08f1001 	add	r1, pc, r1
  3a4e08:	e58dc030 	str	ip, [sp, #48]
  3a4e0c:	ebff9a7a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4e10:	e59f36ec 	ldr	r3, [pc, #1772]	; 3a5504 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe78>
  3a4e14:	e59d2034 	ldr	r2, [sp, #52]
  3a4e18:	e1a00004 	mov	r0, r4
  3a4e1c:	e59f16e4 	ldr	r1, [pc, #1764]	; 3a5508 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe7c>
  3a4e20:	e58d3038 	str	r3, [sp, #56]
  3a4e24:	e08f2002 	add	r2, pc, r2
  3a4e28:	e59f36dc 	ldr	r3, [pc, #1756]	; 3a550c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe80>
  3a4e2c:	e08f1001 	add	r1, pc, r1
  3a4e30:	e58d2034 	str	r2, [sp, #52]
  3a4e34:	e7992003 	ldr	r2, [r9, r3]
  3a4e38:	ebff9a6f 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4e3c:	e59f16cc 	ldr	r1, [pc, #1740]	; 3a5510 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe84>
  3a4e40:	e59f36cc 	ldr	r3, [pc, #1740]	; 3a5514 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe88>
  3a4e44:	e1a00004 	mov	r0, r4
  3a4e48:	e59dc038 	ldr	ip, [sp, #56]
  3a4e4c:	e58d103c 	str	r1, [sp, #60]
  3a4e50:	e59f16c0 	ldr	r1, [pc, #1728]	; 3a5518 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe8c>
  3a4e54:	e08fc00c 	add	ip, pc, ip
  3a4e58:	e7992003 	ldr	r2, [r9, r3]
  3a4e5c:	e08f1001 	add	r1, pc, r1
  3a4e60:	e58dc038 	str	ip, [sp, #56]
  3a4e64:	ebff9a64 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4e68:	e59f36ac 	ldr	r3, [pc, #1708]	; 3a551c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe90>
  3a4e6c:	e59d203c 	ldr	r2, [sp, #60]
  3a4e70:	e1a00004 	mov	r0, r4
  3a4e74:	e59f16a4 	ldr	r1, [pc, #1700]	; 3a5520 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe94>
  3a4e78:	e58d3040 	str	r3, [sp, #64]
  3a4e7c:	e08f2002 	add	r2, pc, r2
  3a4e80:	e59f369c 	ldr	r3, [pc, #1692]	; 3a5524 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe98>
  3a4e84:	e08f1001 	add	r1, pc, r1
  3a4e88:	e58d203c 	str	r2, [sp, #60]
  3a4e8c:	e7992003 	ldr	r2, [r9, r3]
  3a4e90:	ebff9a59 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4e94:	e59f368c 	ldr	r3, [pc, #1676]	; 3a5528 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xe9c>
  3a4e98:	e59f168c 	ldr	r1, [pc, #1676]	; 3a552c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xea0>
  3a4e9c:	e1a00004 	mov	r0, r4
  3a4ea0:	e59dc040 	ldr	ip, [sp, #64]
  3a4ea4:	e7992003 	ldr	r2, [r9, r3]
  3a4ea8:	e08f1001 	add	r1, pc, r1
  3a4eac:	e08fc00c 	add	ip, pc, ip
  3a4eb0:	e58dc040 	str	ip, [sp, #64]
  3a4eb4:	ebff9a50 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4eb8:	e594303c 	ldr	r3, [r4, #60]
  3a4ebc:	e59f166c 	ldr	r1, [pc, #1644]	; 3a5530 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xea4>
  3a4ec0:	e1a00004 	mov	r0, r4
  3a4ec4:	e593301c 	ldr	r3, [r3, #28]
  3a4ec8:	e08f1001 	add	r1, pc, r1
  3a4ecc:	e584303c 	str	r3, [r4, #60]
  3a4ed0:	ebff9b52 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a4ed4:	e59f3658 	ldr	r3, [pc, #1624]	; 3a5534 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xea8>
  3a4ed8:	e59f1658 	ldr	r1, [pc, #1624]	; 3a5538 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xeac>
  3a4edc:	e1a00004 	mov	r0, r4
  3a4ee0:	e799c003 	ldr	ip, [r9, r3]
  3a4ee4:	e08f1001 	add	r1, pc, r1
  3a4ee8:	e1a0200c 	mov	r2, ip
  3a4eec:	e58dc000 	str	ip, [sp]
  3a4ef0:	ebff9a74 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a4ef4:	e59f3640 	ldr	r3, [pc, #1600]	; 3a553c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xeb0>
  3a4ef8:	e1a00004 	mov	r0, r4
  3a4efc:	e59f163c 	ldr	r1, [pc, #1596]	; 3a5540 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xeb4>
  3a4f00:	e7992003 	ldr	r2, [r9, r3]
  3a4f04:	e08f1001 	add	r1, pc, r1
  3a4f08:	ebff9aa1 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4f0c:	e59f3630 	ldr	r3, [pc, #1584]	; 3a5544 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xeb8>
  3a4f10:	e1a00004 	mov	r0, r4
  3a4f14:	e1a01008 	mov	r1, r8
  3a4f18:	e7992003 	ldr	r2, [r9, r3]
  3a4f1c:	ebff9a36 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4f20:	e59f2620 	ldr	r2, [pc, #1568]	; 3a5548 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xebc>
  3a4f24:	e1a01008 	mov	r1, r8
  3a4f28:	e1a03005 	mov	r3, r5
  3a4f2c:	e08f2002 	add	r2, pc, r2
  3a4f30:	e1a00004 	mov	r0, r4
  3a4f34:	ebff9afc 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4f38:	e59f360c 	ldr	r3, [pc, #1548]	; 3a554c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xec0>
  3a4f3c:	e1a00004 	mov	r0, r4
  3a4f40:	e1a0100a 	mov	r1, sl
  3a4f44:	e7992003 	ldr	r2, [r9, r3]
  3a4f48:	ebff9a2b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4f4c:	e59f25fc 	ldr	r2, [pc, #1532]	; 3a5550 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xec4>
  3a4f50:	e1a0100a 	mov	r1, sl
  3a4f54:	e1a03005 	mov	r3, r5
  3a4f58:	e08f2002 	add	r2, pc, r2
  3a4f5c:	e1a00004 	mov	r0, r4
  3a4f60:	ebff9af1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4f64:	e59f35e8 	ldr	r3, [pc, #1512]	; 3a5554 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xec8>
  3a4f68:	e1a00004 	mov	r0, r4
  3a4f6c:	e1a0100b 	mov	r1, fp
  3a4f70:	e7992003 	ldr	r2, [r9, r3]
  3a4f74:	ebff9a20 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4f78:	e1a0100b 	mov	r1, fp
  3a4f7c:	e1a00004 	mov	r0, r4
  3a4f80:	e1a02006 	mov	r2, r6
  3a4f84:	e1a03005 	mov	r3, r5
  3a4f88:	ebff9ae7 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4f8c:	e59f35c4 	ldr	r3, [pc, #1476]	; 3a5558 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xecc>
  3a4f90:	e1a00004 	mov	r0, r4
  3a4f94:	e59d1004 	ldr	r1, [sp, #4]
  3a4f98:	e7992003 	ldr	r2, [r9, r3]
  3a4f9c:	ebff9a16 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4fa0:	e1a00004 	mov	r0, r4
  3a4fa4:	e59d1004 	ldr	r1, [sp, #4]
  3a4fa8:	e1a02006 	mov	r2, r6
  3a4fac:	e1a03005 	mov	r3, r5
  3a4fb0:	ebff9add 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4fb4:	e59f35a0 	ldr	r3, [pc, #1440]	; 3a555c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xed0>
  3a4fb8:	e1a00004 	mov	r0, r4
  3a4fbc:	e59d1008 	ldr	r1, [sp, #8]
  3a4fc0:	e7992003 	ldr	r2, [r9, r3]
  3a4fc4:	ebff9a0c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4fc8:	e59f2590 	ldr	r2, [pc, #1424]	; 3a5560 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xed4>
  3a4fcc:	e59d1008 	ldr	r1, [sp, #8]
  3a4fd0:	e1a03005 	mov	r3, r5
  3a4fd4:	e08f2002 	add	r2, pc, r2
  3a4fd8:	e1a00004 	mov	r0, r4
  3a4fdc:	ebff9ad2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4fe0:	e59f357c 	ldr	r3, [pc, #1404]	; 3a5564 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xed8>
  3a4fe4:	e1a00004 	mov	r0, r4
  3a4fe8:	e59d100c 	ldr	r1, [sp, #12]
  3a4fec:	e7992003 	ldr	r2, [r9, r3]
  3a4ff0:	ebff9a01 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4ff4:	e59f256c 	ldr	r2, [pc, #1388]	; 3a5568 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xedc>
  3a4ff8:	e59d100c 	ldr	r1, [sp, #12]
  3a4ffc:	e1a03005 	mov	r3, r5
  3a5000:	e08f2002 	add	r2, pc, r2
  3a5004:	e1a00004 	mov	r0, r4
  3a5008:	ebff9ac7 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a500c:	e59f3558 	ldr	r3, [pc, #1368]	; 3a556c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xee0>
  3a5010:	e1a00004 	mov	r0, r4
  3a5014:	e59d1010 	ldr	r1, [sp, #16]
  3a5018:	e7992003 	ldr	r2, [r9, r3]
  3a501c:	ebff99f6 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5020:	e59d2014 	ldr	r2, [sp, #20]
  3a5024:	e59d1010 	ldr	r1, [sp, #16]
  3a5028:	e1a03005 	mov	r3, r5
  3a502c:	e1a00004 	mov	r0, r4
  3a5030:	ebff9abd 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a5034:	e594303c 	ldr	r3, [r4, #60]
  3a5038:	e59f1530 	ldr	r1, [pc, #1328]	; 3a5570 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xee4>
  3a503c:	e1a00004 	mov	r0, r4
  3a5040:	e593301c 	ldr	r3, [r3, #28]
  3a5044:	e08f1001 	add	r1, pc, r1
  3a5048:	e584303c 	str	r3, [r4, #60]
  3a504c:	ebff9af3 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a5050:	e59dc000 	ldr	ip, [sp]
  3a5054:	e59f1518 	ldr	r1, [pc, #1304]	; 3a5574 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xee8>
  3a5058:	e1a00004 	mov	r0, r4
  3a505c:	e1a0200c 	mov	r2, ip
  3a5060:	e08f1001 	add	r1, pc, r1
  3a5064:	ebff9a17 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a5068:	e59f3508 	ldr	r3, [pc, #1288]	; 3a5578 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xeec>
  3a506c:	e59f1508 	ldr	r1, [pc, #1288]	; 3a557c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xef0>
  3a5070:	e1a00004 	mov	r0, r4
  3a5074:	e7992003 	ldr	r2, [r9, r3]
  3a5078:	e08f1001 	add	r1, pc, r1
  3a507c:	ebff9a44 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5080:	e59f34f8 	ldr	r3, [pc, #1272]	; 3a5580 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xef4>
  3a5084:	e1a00004 	mov	r0, r4
  3a5088:	e59d1018 	ldr	r1, [sp, #24]
  3a508c:	e7992003 	ldr	r2, [r9, r3]
  3a5090:	ebff99d9 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5094:	e59d1018 	ldr	r1, [sp, #24]
  3a5098:	e1a00004 	mov	r0, r4
  3a509c:	e1a02007 	mov	r2, r7
  3a50a0:	e1a03005 	mov	r3, r5
  3a50a4:	ebff9aa0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a50a8:	e59f34d4 	ldr	r3, [pc, #1236]	; 3a5584 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xef8>
  3a50ac:	e1a00004 	mov	r0, r4
  3a50b0:	e59d101c 	ldr	r1, [sp, #28]
  3a50b4:	e7992003 	ldr	r2, [r9, r3]
  3a50b8:	ebff99cf 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a50bc:	e1a00004 	mov	r0, r4
  3a50c0:	e59d101c 	ldr	r1, [sp, #28]
  3a50c4:	e1a02007 	mov	r2, r7
  3a50c8:	e1a03005 	mov	r3, r5
  3a50cc:	ebff9a96 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a50d0:	e59f34b0 	ldr	r3, [pc, #1200]	; 3a5588 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xefc>
  3a50d4:	e1a00004 	mov	r0, r4
  3a50d8:	e59d1020 	ldr	r1, [sp, #32]
  3a50dc:	e7992003 	ldr	r2, [r9, r3]
  3a50e0:	ebff99c5 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a50e4:	e1a00004 	mov	r0, r4
  3a50e8:	e59d1020 	ldr	r1, [sp, #32]
  3a50ec:	e1a02007 	mov	r2, r7
  3a50f0:	e1a03005 	mov	r3, r5
  3a50f4:	ebff9a8c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a50f8:	e59f348c 	ldr	r3, [pc, #1164]	; 3a558c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf00>
  3a50fc:	e1a00004 	mov	r0, r4
  3a5100:	e59d1024 	ldr	r1, [sp, #36]
  3a5104:	e7992003 	ldr	r2, [r9, r3]
  3a5108:	ebff99bb 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a510c:	e1a00004 	mov	r0, r4
  3a5110:	e59d1024 	ldr	r1, [sp, #36]
  3a5114:	e1a02007 	mov	r2, r7
  3a5118:	e1a03005 	mov	r3, r5
  3a511c:	ebff9a82 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a5120:	e59f3468 	ldr	r3, [pc, #1128]	; 3a5590 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf04>
  3a5124:	e1a00004 	mov	r0, r4
  3a5128:	e59d1028 	ldr	r1, [sp, #40]
  3a512c:	e7992003 	ldr	r2, [r9, r3]
  3a5130:	ebff99b1 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5134:	e59f2458 	ldr	r2, [pc, #1112]	; 3a5594 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf08>
  3a5138:	e59d1028 	ldr	r1, [sp, #40]
  3a513c:	e1a03005 	mov	r3, r5
  3a5140:	e08f2002 	add	r2, pc, r2
  3a5144:	e1a00004 	mov	r0, r4
  3a5148:	ebff9a77 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a514c:	e59f3444 	ldr	r3, [pc, #1092]	; 3a5598 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf0c>
  3a5150:	e1a00004 	mov	r0, r4
  3a5154:	e59d102c 	ldr	r1, [sp, #44]
  3a5158:	e7992003 	ldr	r2, [r9, r3]
  3a515c:	ebff99a6 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5160:	e59f2434 	ldr	r2, [pc, #1076]	; 3a559c <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf10>
  3a5164:	e59d102c 	ldr	r1, [sp, #44]
  3a5168:	e1a03005 	mov	r3, r5
  3a516c:	e08f2002 	add	r2, pc, r2
  3a5170:	e1a00004 	mov	r0, r4
  3a5174:	ebff9a6c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a5178:	e59f3420 	ldr	r3, [pc, #1056]	; 3a55a0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf14>
  3a517c:	e1a00004 	mov	r0, r4
  3a5180:	e59d1030 	ldr	r1, [sp, #48]
  3a5184:	e7992003 	ldr	r2, [r9, r3]
  3a5188:	ebff999b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a518c:	e59f2410 	ldr	r2, [pc, #1040]	; 3a55a4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf18>
  3a5190:	e59d1030 	ldr	r1, [sp, #48]
  3a5194:	e1a00004 	mov	r0, r4
  3a5198:	e08f2002 	add	r2, pc, r2
  3a519c:	e1a03005 	mov	r3, r5
  3a51a0:	ebff9a61 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a51a4:	e59f33fc 	ldr	r3, [pc, #1020]	; 3a55a8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf1c>
  3a51a8:	e1a00004 	mov	r0, r4
  3a51ac:	e59d1034 	ldr	r1, [sp, #52]
  3a51b0:	e7992003 	ldr	r2, [r9, r3]
  3a51b4:	ebff9990 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a51b8:	e1a00004 	mov	r0, r4
  3a51bc:	e59d1034 	ldr	r1, [sp, #52]
  3a51c0:	e1a02006 	mov	r2, r6
  3a51c4:	e1a03005 	mov	r3, r5
  3a51c8:	ebff9a57 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a51cc:	e59f33d8 	ldr	r3, [pc, #984]	; 3a55ac <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf20>
  3a51d0:	e1a00004 	mov	r0, r4
  3a51d4:	e59d1038 	ldr	r1, [sp, #56]
  3a51d8:	e7992003 	ldr	r2, [r9, r3]
  3a51dc:	ebff9986 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a51e0:	e1a00004 	mov	r0, r4
  3a51e4:	e59d1038 	ldr	r1, [sp, #56]
  3a51e8:	e1a03005 	mov	r3, r5
  3a51ec:	e59d2014 	ldr	r2, [sp, #20]
  3a51f0:	ebff9a4d 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a51f4:	e59f33b4 	ldr	r3, [pc, #948]	; 3a55b0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf24>
  3a51f8:	e1a00004 	mov	r0, r4
  3a51fc:	e59d103c 	ldr	r1, [sp, #60]
  3a5200:	e7992003 	ldr	r2, [r9, r3]
  3a5204:	ebff997c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5208:	e1a00004 	mov	r0, r4
  3a520c:	e59d103c 	ldr	r1, [sp, #60]
  3a5210:	e1a02006 	mov	r2, r6
  3a5214:	e1a03005 	mov	r3, r5
  3a5218:	ebff9a43 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a521c:	e59f3390 	ldr	r3, [pc, #912]	; 3a55b4 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xf28>
  3a5220:	e1a00004 	mov	r0, r4
  3a5224:	e59d1040 	ldr	r1, [sp, #64]
  3a5228:	e7992003 	ldr	r2, [r9, r3]
  3a522c:	ebff9972 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5230:	e1a00004 	mov	r0, r4
  3a5234:	e59d1040 	ldr	r1, [sp, #64]
  3a5238:	e1a02006 	mov	r2, r6
  3a523c:	e1a03005 	mov	r3, r5
  3a5240:	ebff9a39 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a5244:	e59d204c 	ldr	r2, [sp, #76]
  3a5248:	e594103c 	ldr	r1, [r4, #60]
  3a524c:	e1a00004 	mov	r0, r4
  3a5250:	e7993002 	ldr	r3, [r9, r2]
  3a5254:	e591101c 	ldr	r1, [r1, #28]
  3a5258:	e59d21c4 	ldr	r2, [sp, #452]
  3a525c:	e584103c 	str	r1, [r4, #60]
  3a5260:	e5933000 	ldr	r3, [r3]
  3a5264:	e1520003 	cmp	r2, r3
  3a5268:	1a000028 	bne	3a5310 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0xc84>
  3a526c:	e28ddf73 	add	sp, sp, #460	; 0x1cc
  3a5270:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a5274:	e1a05009 	mov	r5, r9
  3a5278:	eafffe05 	b	3a4a94 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x408>
  3a527c:	e59d301c 	ldr	r3, [sp, #28]
  3a5280:	e59d2050 	ldr	r2, [sp, #80]
  3a5284:	e59d1004 	ldr	r1, [sp, #4]
  3a5288:	e593403c 	ldr	r4, [r3, #60]
  3a528c:	e59d0044 	ldr	r0, [sp, #68]
  3a5290:	e2844004 	add	r4, r4, #4	; 0x4
  3a5294:	eb2325a0 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3a5298:	e1a00004 	mov	r0, r4
  3a529c:	e59d1044 	ldr	r1, [sp, #68]
  3a52a0:	eb01407c 	bl	3f5498 <_ZNSt6vectorISsSaISsEE9push_backERKSs>
  3a52a4:	e59d4098 	ldr	r4, [sp, #152]
  3a52a8:	e244400c 	sub	r4, r4, #12	; 0xc
  3a52ac:	e154000b 	cmp	r4, fp
  3a52b0:	0afffdfc 	beq	3a4aa8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x41c>
  3a52b4:	e2840008 	add	r0, r4, #8	; 0x8
  3a52b8:	e3e01000 	mvn	r1, #0	; 0x0
  3a52bc:	eb237b07 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a52c0:	e3500000 	cmp	r0, #0	; 0x0
  3a52c4:	cafffdf7 	bgt	3a4aa8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x41c>
  3a52c8:	e1a00004 	mov	r0, r4
  3a52cc:	e59d1058 	ldr	r1, [sp, #88]
  3a52d0:	eb232327 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3a52d4:	eafffdf3 	b	3a4aa8 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x41c>
  3a52d8:	e59d709c 	ldr	r7, [sp, #156]
  3a52dc:	e1a04009 	mov	r4, r9
  3a52e0:	e247300c 	sub	r3, r7, #12	; 0xc
  3a52e4:	e58d3008 	str	r3, [sp, #8]
  3a52e8:	eafffdd8 	b	3a4a50 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x3c4>
  3a52ec:	e2820008 	add	r0, r2, #8	; 0x8
  3a52f0:	e3e01000 	mvn	r1, #0	; 0x0
  3a52f4:	eb237af9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a52f8:	e3500000 	cmp	r0, #0	; 0x0
  3a52fc:	cafffde7 	bgt	3a4aa0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x414>
  3a5300:	e59d0008 	ldr	r0, [sp, #8]
  3a5304:	e59d1054 	ldr	r1, [sp, #84]
  3a5308:	eb232319 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3a530c:	eafffde3 	b	3a4aa0 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x414>
  3a5310:	ebff2dc5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3a5314:	e2840008 	add	r0, r4, #8	; 0x8
  3a5318:	e3e01000 	mvn	r1, #0	; 0x0
  3a531c:	eb237aef 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a5320:	e3500000 	cmp	r0, #0	; 0x0
  3a5324:	cafffe03 	bgt	3a4b38 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x4ac>
  3a5328:	e1a00004 	mov	r0, r4
  3a532c:	e28d10a4 	add	r1, sp, #164	; 0xa4
  3a5330:	eb23230f 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3a5334:	eafffdff 	b	3a4b38 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x4ac>
  3a5338:	e2840008 	add	r0, r4, #8	; 0x8
  3a533c:	e3e01000 	mvn	r1, #0	; 0x0
  3a5340:	eb237ae6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a5344:	e3500000 	cmp	r0, #0	; 0x0
  3a5348:	cafffdf6 	bgt	3a4b28 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x49c>
  3a534c:	e1a00004 	mov	r0, r4
  3a5350:	e28d10a8 	add	r1, sp, #168	; 0xa8
  3a5354:	eb232306 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3a5358:	eafffdf2 	b	3a4b28 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x49c>
  3a535c:	e2840008 	add	r0, r4, #8	; 0x8
  3a5360:	e3e01000 	mvn	r1, #0	; 0x0
  3a5364:	eb237add 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a5368:	e3500000 	cmp	r0, #0	; 0x0
  3a536c:	cafffde9 	bgt	3a4b18 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x48c>
  3a5370:	e1a00004 	mov	r0, r4
  3a5374:	e59d105c 	ldr	r1, [sp, #92]
  3a5378:	eb2322fd 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3a537c:	eafffde5 	b	3a4b18 <_ZN12PhysicTweaksC1EPN6glitch7IDeviceE+0x48c>
  3a5380:	00ae0e08 	.word	0x00ae0e08
  3a5384:	00004038 	.word	0x00004038
  3a5388:	000019e4 	.word	0x000019e4
  3a538c:	00002b98 	.word	0x00002b98
  3a5390:	00002c08 	.word	0x00002c08
  3a5394:	0098791c 	.word	0x0098791c
  3a5398:	009878e8 	.word	0x009878e8
  3a539c:	00987a08 	.word	0x00987a08
  3a53a0:	0000083c 	.word	0x0000083c
  3a53a4:	009878cc 	.word	0x009878cc
  3a53a8:	00a84e08 	.word	0x00a84e08
  3a53ac:	0000245c 	.word	0x0000245c
  3a53b0:	009878c0 	.word	0x009878c0
  3a53b4:	00001138 	.word	0x00001138
  3a53b8:	009878b8 	.word	0x009878b8
  3a53bc:	00004768 	.word	0x00004768
  3a53c0:	009878b8 	.word	0x009878b8
  3a53c4:	00003e18 	.word	0x00003e18
  3a53c8:	009878b4 	.word	0x009878b4
  3a53cc:	0000140c 	.word	0x0000140c
  3a53d0:	009878b4 	.word	0x009878b4
  3a53d4:	009878b8 	.word	0x009878b8
  3a53d8:	00002f88 	.word	0x00002f88
  3a53dc:	009878b4 	.word	0x009878b4
  3a53e0:	000035d4 	.word	0x000035d4
  3a53e4:	009878ac 	.word	0x009878ac
  3a53e8:	00000688 	.word	0x00000688
  3a53ec:	009878ac 	.word	0x009878ac
  3a53f0:	00004af8 	.word	0x00004af8
  3a53f4:	009878a8 	.word	0x009878a8
  3a53f8:	0000444c 	.word	0x0000444c
  3a53fc:	009878a4 	.word	0x009878a4
  3a5400:	0000141c 	.word	0x0000141c
  3a5404:	009878a0 	.word	0x009878a0
  3a5408:	000034e4 	.word	0x000034e4
  3a540c:	009878a0 	.word	0x009878a0
  3a5410:	00001fd0 	.word	0x00001fd0
  3a5414:	00987894 	.word	0x00987894
  3a5418:	000043d4 	.word	0x000043d4
  3a541c:	0098789c 	.word	0x0098789c
  3a5420:	009cfbd4 	.word	0x009cfbd4
  3a5424:	00001be4 	.word	0x00001be4
  3a5428:	00987888 	.word	0x00987888
  3a542c:	00987884 	.word	0x00987884
  3a5430:	00004b4c 	.word	0x00004b4c
  3a5434:	00987858 	.word	0x00987858
  3a5438:	0098757c 	.word	0x0098757c
  3a543c:	009878a4 	.word	0x009878a4
  3a5440:	00986b78 	.word	0x00986b78
  3a5444:	009cf960 	.word	0x009cf960
  3a5448:	0098789c 	.word	0x0098789c
  3a544c:	0098789c 	.word	0x0098789c
  3a5450:	00004270 	.word	0x00004270
  3a5454:	00987624 	.word	0x00987624
  3a5458:	00987890 	.word	0x00987890
  3a545c:	00987864 	.word	0x00987864
  3a5460:	00000864 	.word	0x00000864
  3a5464:	0098792c 	.word	0x0098792c
  3a5468:	00987610 	.word	0x00987610
  3a546c:	0098784c 	.word	0x0098784c
  3a5470:	009875fc 	.word	0x009875fc
  3a5474:	00000d7c 	.word	0x00000d7c
  3a5478:	00987854 	.word	0x00987854
  3a547c:	000020e8 	.word	0x000020e8
  3a5480:	009875dc 	.word	0x009875dc
  3a5484:	00987844 	.word	0x00987844
  3a5488:	009875d0 	.word	0x009875d0
  3a548c:	000021b4 	.word	0x000021b4
  3a5490:	000016cc 	.word	0x000016cc
  3a5494:	0098781c 	.word	0x0098781c
  3a5498:	009875b0 	.word	0x009875b0
  3a549c:	00987818 	.word	0x00987818
  3a54a0:	009875a8 	.word	0x009875a8
  3a54a4:	00001554 	.word	0x00001554
  3a54a8:	00004534 	.word	0x00004534
  3a54ac:	0098759c 	.word	0x0098759c
  3a54b0:	009877f4 	.word	0x009877f4
  3a54b4:	00004798 	.word	0x00004798
  3a54b8:	0098759c 	.word	0x0098759c
  3a54bc:	009877d4 	.word	0x009877d4
  3a54c0:	009875a0 	.word	0x009875a0
  3a54c4:	000027ac 	.word	0x000027ac
  3a54c8:	009877c4 	.word	0x009877c4
  3a54cc:	000038ac 	.word	0x000038ac
  3a54d0:	00987598 	.word	0x00987598
  3a54d4:	009877ac 	.word	0x009877ac
  3a54d8:	00987584 	.word	0x00987584
  3a54dc:	00003c08 	.word	0x00003c08
  3a54e0:	0098779c 	.word	0x0098779c
  3a54e4:	00004160 	.word	0x00004160
  3a54e8:	0098756c 	.word	0x0098756c
  3a54ec:	0098778c 	.word	0x0098778c
  3a54f0:	00987568 	.word	0x00987568
  3a54f4:	00003780 	.word	0x00003780
  3a54f8:	0098777c 	.word	0x0098777c
  3a54fc:	00000b5c 	.word	0x00000b5c
  3a5500:	00987548 	.word	0x00987548
  3a5504:	00987768 	.word	0x00987768
  3a5508:	00987544 	.word	0x00987544
  3a550c:	00000e90 	.word	0x00000e90
  3a5510:	00987750 	.word	0x00987750
  3a5514:	00003684 	.word	0x00003684
  3a5518:	00987534 	.word	0x00987534
  3a551c:	00987734 	.word	0x00987734
  3a5520:	00987530 	.word	0x00987530
  3a5524:	00002b14 	.word	0x00002b14
  3a5528:	00003528 	.word	0x00003528
  3a552c:	00987530 	.word	0x00987530
  3a5530:	009a2fcc 	.word	0x009a2fcc
  3a5534:	00003e14 	.word	0x00003e14
  3a5538:	00987518 	.word	0x00987518
  3a553c:	000006ac 	.word	0x000006ac
  3a5540:	00987500 	.word	0x00987500
  3a5544:	00002f9c 	.word	0x00002f9c
  3a5548:	009874f4 	.word	0x009874f4
  3a554c:	00002d80 	.word	0x00002d80
  3a5550:	009874e0 	.word	0x009874e0
  3a5554:	000047f0 	.word	0x000047f0
  3a5558:	00004b18 	.word	0x00004b18
  3a555c:	000006cc 	.word	0x000006cc
  3a5560:	009874c8 	.word	0x009874c8
  3a5564:	00004878 	.word	0x00004878
  3a5568:	009874b4 	.word	0x009874b4
  3a556c:	00001ac4 	.word	0x00001ac4
  3a5570:	00986674 	.word	0x00986674
  3a5574:	00987474 	.word	0x00987474
  3a5578:	000010b0 	.word	0x000010b0
  3a557c:	00987468 	.word	0x00987468
  3a5580:	000029cc 	.word	0x000029cc
  3a5584:	000037c4 	.word	0x000037c4
  3a5588:	0000307c 	.word	0x0000307c
  3a558c:	00002b78 	.word	0x00002b78
  3a5590:	0000410c 	.word	0x0000410c
  3a5594:	0098741c 	.word	0x0098741c
  3a5598:	0000311c 	.word	0x0000311c
  3a559c:	0098740c 	.word	0x0098740c
  3a55a0:	00002ebc 	.word	0x00002ebc
  3a55a4:	00987400 	.word	0x00987400
  3a55a8:	00003948 	.word	0x00003948
  3a55ac:	00002f14 	.word	0x00002f14
  3a55b0:	00004930 	.word	0x00004930
  3a55b4:	00002974 	.word	0x00002974
