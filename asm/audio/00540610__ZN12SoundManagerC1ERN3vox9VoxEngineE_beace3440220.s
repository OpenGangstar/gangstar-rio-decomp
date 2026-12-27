/* _ZN12SoundManagerC1ERN3vox9VoxEngineE
 * SoundManager::SoundManager(vox::VoxEngine&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24804
 * Address: 0x00540610  Size: 0x2b4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 24804
 * Status: analysis listing
 */

00540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>:
  540610:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  540614:	eddf7a9a 	flds	s15, [pc, #616]
  540618:	e59f6268 	ldr	r6, [pc, #616]	; 540888 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x278>
  54061c:	e1a04000 	mov	r4, r0
  540620:	e59f3264 	ldr	r3, [pc, #612]	; 54088c <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x27c>
  540624:	e59fe264 	ldr	lr, [pc, #612]	; 540890 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x280>
  540628:	e08f6006 	add	r6, pc, r6
  54062c:	e2802038 	add	r2, r0, #56	; 0x38
  540630:	e2800050 	add	r0, r0, #80	; 0x50
  540634:	e584005c 	str	r0, [r4, #92]
  540638:	e3a05000 	mov	r5, #0	; 0x0
  54063c:	e5840058 	str	r0, [r4, #88]
  540640:	e3e08000 	mvn	r8, #0	; 0x0
  540644:	e59f0248 	ldr	r0, [pc, #584]	; 540894 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x284>
  540648:	e3e09000 	mvn	r9, #0	; 0x0
  54064c:	e7963003 	ldr	r3, [r6, r3]
  540650:	e24dd00c 	sub	sp, sp, #12	; 0xc
  540654:	e796e00e 	ldr	lr, [r6, lr]
  540658:	e5842044 	str	r2, [r4, #68]
  54065c:	e2833008 	add	r3, r3, #8	; 0x8
  540660:	e28ee008 	add	lr, lr, #8	; 0x8
  540664:	e5843000 	str	r3, [r4]
  540668:	e584e070 	str	lr, [r4, #112]
  54066c:	e3a03002 	mov	r3, #2	; 0x2
  540670:	e5842040 	str	r2, [r4, #64]
  540674:	e3a02f4b 	mov	r2, #300	; 0x12c
  540678:	e1c487f8 	strd	r8, [r4, #120]
  54067c:	e5845004 	str	r5, [r4, #4]
  540680:	e5845008 	str	r5, [r4, #8]
  540684:	e584500c 	str	r5, [r4, #12]
  540688:	e5845010 	str	r5, [r4, #16]
  54068c:	e5845014 	str	r5, [r4, #20]
  540690:	e5845018 	str	r5, [r4, #24]
  540694:	e584501c 	str	r5, [r4, #28]
  540698:	e5845020 	str	r5, [r4, #32]
  54069c:	e5845024 	str	r5, [r4, #36]
  5406a0:	e5845028 	str	r5, [r4, #40]
  5406a4:	e584502c 	str	r5, [r4, #44]
  5406a8:	e5845030 	str	r5, [r4, #48]
  5406ac:	e5845038 	str	r5, [r4, #56]
  5406b0:	e584503c 	str	r5, [r4, #60]
  5406b4:	e5845048 	str	r5, [r4, #72]
  5406b8:	e5845050 	str	r5, [r4, #80]
  5406bc:	e5845054 	str	r5, [r4, #84]
  5406c0:	e5845060 	str	r5, [r4, #96]
  5406c4:	e5845064 	str	r5, [r4, #100]
  5406c8:	e5845080 	str	r5, [r4, #128]
  5406cc:	e5845084 	str	r5, [r4, #132]
  5406d0:	e5845088 	str	r5, [r4, #136]
  5406d4:	e584508c 	str	r5, [r4, #140]
  5406d8:	e5845090 	str	r5, [r4, #144]
  5406dc:	edc47a32 	fsts	s15, [r4, #200]
  5406e0:	e7960000 	ldr	r0, [r6, r0]
  5406e4:	e58410cc 	str	r1, [r4, #204]
  5406e8:	e59f11a8 	ldr	r1, [pc, #424]	; 540898 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x288>
  5406ec:	e5907004 	ldr	r7, [r0, #4]
  5406f0:	e590c000 	ldr	ip, [r0]
  5406f4:	e08f1001 	add	r1, pc, r1
  5406f8:	e5900008 	ldr	r0, [r0, #8]
  5406fc:	e087c00c 	add	ip, r7, ip
  540700:	e584e098 	str	lr, [r4, #152]
  540704:	e08cc000 	add	ip, ip, r0
  540708:	e1c48af0 	strd	r8, [r4, #160]
  54070c:	e584c0d4 	str	ip, [r4, #212]
  540710:	e3e00001 	mvn	r0, #1	; 0x1
  540714:	e584c0d8 	str	ip, [r4, #216]
  540718:	e58400d0 	str	r0, [r4, #208]
  54071c:	e1a0031c 	lsl	r0, ip, r3
  540720:	e58450a8 	str	r5, [r4, #168]
  540724:	e58450ac 	str	r5, [r4, #172]
  540728:	e58450b0 	str	r5, [r4, #176]
  54072c:	e58450b4 	str	r5, [r4, #180]
  540730:	e58450b8 	str	r5, [r4, #184]
  540734:	e58450c0 	str	r5, [r4, #192]
  540738:	e58450c4 	str	r5, [r4, #196]
  54073c:	ebf92eda 	bl	38c2ac <_Z11CustomAllocjPKcii>
  540740:	e59f1154 	ldr	r1, [pc, #340]	; 54089c <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x28c>
  540744:	e59f2154 	ldr	r2, [pc, #340]	; 5408a0 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x290>
  540748:	e3e03000 	mvn	r3, #0	; 0x0
  54074c:	e08f1001 	add	r1, pc, r1
  540750:	e58430e8 	str	r3, [r4, #232]
  540754:	e08f2002 	add	r2, pc, r2
  540758:	e5c450e0 	strb	r5, [r4, #224]
  54075c:	e58450e4 	str	r5, [r4, #228]
  540760:	e59f713c 	ldr	r7, [pc, #316]	; 5408a4 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x294>
  540764:	e08f7007 	add	r7, pc, r7
  540768:	e58400dc 	str	r0, [r4, #220]
  54076c:	e28400ec 	add	r0, r4, #236	; 0xec
  540770:	ebfff59a 	bl	53dde0 <_ZN22RadioStationControllerC1EPKcS1_>
  540774:	eef77a00 	fconsts	s15, #112
  540778:	e59f3128 	ldr	r3, [pc, #296]	; 5408a8 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x298>
  54077c:	e59f2128 	ldr	r2, [pc, #296]	; 5408ac <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x29c>
  540780:	e5c4513c 	strb	r5, [r4, #316]
  540784:	e7963003 	ldr	r3, [r6, r3]
  540788:	e7962002 	ldr	r2, [r6, r2]
  54078c:	e5c4513d 	strb	r5, [r4, #317]
  540790:	e5c45150 	strb	r5, [r4, #336]
  540794:	e5c45151 	strb	r5, [r4, #337]
  540798:	e5c45152 	strb	r5, [r4, #338]
  54079c:	edc47a53 	fsts	s15, [r4, #332]
  5407a0:	edc47a51 	fsts	s15, [r4, #324]
  5407a4:	edc47a52 	fsts	s15, [r4, #328]
  5407a8:	e5c25000 	strb	r5, [r2]
  5407ac:	e5835000 	str	r5, [r3]
  5407b0:	eb102f92 	bl	94c600 <_ZN3vox19FileSystemInterface11GetInstanceEv>
  5407b4:	e1a08000 	mov	r8, r0
  5407b8:	e1a00007 	mov	r0, r7
  5407bc:	eb0f3016 	bl	90c81c <_ZN3glf2fs13DoesFileExistEPKc>
  5407c0:	e59f30e8 	ldr	r3, [pc, #232]	; 5408b0 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x2a0>
  5407c4:	e7965003 	ldr	r5, [r6, r3]
  5407c8:	e5953000 	ldr	r3, [r5]
  5407cc:	e5d31110 	ldrb	r1, [r3, #272]
  5407d0:	e1a02000 	mov	r2, r0
  5407d4:	e59f00d8 	ldr	r0, [pc, #216]	; 5408b4 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x2a4>
  5407d8:	e08f0000 	add	r0, pc, r0
  5407dc:	eb0f11c9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5407e0:	e5953000 	ldr	r3, [r5]
  5407e4:	e5d33110 	ldrb	r3, [r3, #272]
  5407e8:	e3530000 	cmp	r3, #0	; 0x0
  5407ec:	1a00000d 	bne	540828 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x218>
  5407f0:	e59f10c0 	ldr	r1, [pc, #192]	; 5408b8 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x2a8>
  5407f4:	e1a00008 	mov	r0, r8
  5407f8:	e5983000 	ldr	r3, [r8]
  5407fc:	e08f1001 	add	r1, pc, r1
  540800:	e1a0e00f 	mov	lr, pc
  540804:	e593f018 	ldr	pc, [r3, #24]
  540808:	eb00086b 	bl	5429bc <_ZN12SoundManager21initVehicleSoundPacksEv>
  54080c:	e1a00004 	mov	r0, r4
  540810:	eb0006bc 	bl	542308 <_ZN12SoundManager17_resetFrequenciesEv>
  540814:	e3a03000 	mov	r3, #0	; 0x0
  540818:	e1a00004 	mov	r0, r4
  54081c:	e58430e8 	str	r3, [r4, #232]
  540820:	e28dd00c 	add	sp, sp, #12	; 0xc
  540824:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  540828:	e1a00007 	mov	r0, r7
  54082c:	eb0f2ffa 	bl	90c81c <_ZN3glf2fs13DoesFileExistEPKc>
  540830:	e3500000 	cmp	r0, #0	; 0x0
  540834:	0affffed 	beq	5407f0 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x1e0>
  540838:	e59f307c 	ldr	r3, [pc, #124]	; 5408bc <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x2ac>
  54083c:	e7963003 	ldr	r3, [r6, r3]
  540840:	e5d33000 	ldrb	r3, [r3]
  540844:	e3530000 	cmp	r3, #0	; 0x0
  540848:	0affffe8 	beq	5407f0 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x1e0>
  54084c:	e3a0e001 	mov	lr, #1	; 0x1
  540850:	e1a01007 	mov	r1, r7
  540854:	e598c000 	ldr	ip, [r8]
  540858:	e1a0200e 	mov	r2, lr
  54085c:	e1a00008 	mov	r0, r8
  540860:	e1a0300e 	mov	r3, lr
  540864:	e58de000 	str	lr, [sp]
  540868:	e1a0e00f 	mov	lr, pc
  54086c:	e59cf010 	ldr	pc, [ip, #16]
  540870:	e1a01000 	mov	r1, r0
  540874:	e59f0044 	ldr	r0, [pc, #68]	; 5408c0 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x2b0>
  540878:	e08f0000 	add	r0, pc, r0
  54087c:	eb0f11a1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  540880:	eaffffe0 	b	540808 <_ZN12SoundManagerC1ERN3vox9VoxEngineE+0x1f8>
  540884:	00000000 	.word	0x00000000
  540888:	00944e7c 	.word	0x00944e7c
  54088c:	00004a34 	.word	0x00004a34
  540890:	00002e28 	.word	0x00002e28
  540894:	00003f64 	.word	0x00003f64
  540898:	00805fcc 	.word	0x00805fcc
  54089c:	00805fc0 	.word	0x00805fc0
  5408a0:	00805fcc 	.word	0x00805fcc
  5408a4:	00805fd0 	.word	0x00805fd0
  5408a8:	00003468 	.word	0x00003468
  5408ac:	000042e8 	.word	0x000042e8
  5408b0:	000019f8 	.word	0x000019f8
  5408b4:	00805f68 	.word	0x00805f68
  5408b8:	00805f70 	.word	0x00805f70
  5408bc:	00000ff0 	.word	0x00000ff0
  5408c0:	00805ee4 	.word	0x00805ee4
