/* _ZN7EnvZone10NewAndLoadER10DataStreamb
 * EnvZone::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21875
 * Address: 0x004885d8  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 21875
 * Status: analysis listing
 */

004885d8 <_ZN7EnvZone10NewAndLoadER10DataStreamb>:
  4885d8:	e59f2214 	ldr	r2, [pc, #532]	; 4887f4 <_ZN7EnvZone10NewAndLoadER10DataStreamb+0x21c>
  4885dc:	e59f3214 	ldr	r3, [pc, #532]	; 4887f8 <_ZN7EnvZone10NewAndLoadER10DataStreamb+0x220>
  4885e0:	e08f2002 	add	r2, pc, r2
  4885e4:	e92d4070 	push	{r4, r5, r6, lr}
  4885e8:	e7923003 	ldr	r3, [r2, r3]
  4885ec:	e24dd0e0 	sub	sp, sp, #224	; 0xe0
  4885f0:	e1a04000 	mov	r4, r0
  4885f4:	e1a06001 	mov	r6, r1
  4885f8:	e1a0000d 	mov	r0, sp
  4885fc:	e1a01004 	mov	r1, r4
  488600:	e283300c 	add	r3, r3, #12	; 0xc
  488604:	e3a02000 	mov	r2, #0	; 0x0
  488608:	e58d30b0 	str	r3, [sp, #176]
  48860c:	e58d2014 	str	r2, [sp, #20]
  488610:	e1a0500d 	mov	r5, sp
  488614:	e58d3004 	str	r3, [sp, #4]
  488618:	e58d200c 	str	r2, [sp, #12]
  48861c:	e58d2010 	str	r2, [sp, #16]
  488620:	e58d3028 	str	r3, [sp, #40]
  488624:	e58d3030 	str	r3, [sp, #48]
  488628:	e58d3034 	str	r3, [sp, #52]
  48862c:	e58d3074 	str	r3, [sp, #116]
  488630:	e58d3078 	str	r3, [sp, #120]
  488634:	e58d307c 	str	r3, [sp, #124]
  488638:	e58d3090 	str	r3, [sp, #144]
  48863c:	e58d30ac 	str	r3, [sp, #172]
  488640:	ebfe5d3d 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  488644:	e1a00004 	mov	r0, r4
  488648:	eb02b366 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48864c:	e58d0064 	str	r0, [sp, #100]
  488650:	e1a00004 	mov	r0, r4
  488654:	eb02b363 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488658:	e58d0068 	str	r0, [sp, #104]
  48865c:	e1a00004 	mov	r0, r4
  488660:	eb02b360 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488664:	e58d006c 	str	r0, [sp, #108]
  488668:	e1a00004 	mov	r0, r4
  48866c:	eb02b35d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488670:	e28d1074 	add	r1, sp, #116	; 0x74
  488674:	e58d0070 	str	r0, [sp, #112]
  488678:	e1a00004 	mov	r0, r4
  48867c:	eb02b3f4 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488680:	e1a00004 	mov	r0, r4
  488684:	e28d1078 	add	r1, sp, #120	; 0x78
  488688:	eb02b3f1 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  48868c:	e28d107c 	add	r1, sp, #124	; 0x7c
  488690:	e1a00004 	mov	r0, r4
  488694:	eb02b3ee 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488698:	e1a00004 	mov	r0, r4
  48869c:	eb02b351 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886a0:	e58d0080 	str	r0, [sp, #128]
  4886a4:	e1a00004 	mov	r0, r4
  4886a8:	eb02b34e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886ac:	e58d0084 	str	r0, [sp, #132]
  4886b0:	e1a00004 	mov	r0, r4
  4886b4:	eb02b34b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886b8:	e58d0088 	str	r0, [sp, #136]
  4886bc:	e1a00004 	mov	r0, r4
  4886c0:	eb02b348 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886c4:	e28d1090 	add	r1, sp, #144	; 0x90
  4886c8:	e58d008c 	str	r0, [sp, #140]
  4886cc:	e1a00004 	mov	r0, r4
  4886d0:	eb02b3df 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4886d4:	e1a00004 	mov	r0, r4
  4886d8:	eb02b342 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886dc:	e58d0094 	str	r0, [sp, #148]
  4886e0:	e1a00004 	mov	r0, r4
  4886e4:	eb02b33f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886e8:	e58d0098 	str	r0, [sp, #152]
  4886ec:	e1a00004 	mov	r0, r4
  4886f0:	eb02b33c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4886f4:	e58d009c 	str	r0, [sp, #156]
  4886f8:	e1a00004 	mov	r0, r4
  4886fc:	eb02b339 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488700:	e58d00a0 	str	r0, [sp, #160]
  488704:	e1a00004 	mov	r0, r4
  488708:	eb02b336 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48870c:	e58d00a4 	str	r0, [sp, #164]
  488710:	e1a00004 	mov	r0, r4
  488714:	eb02b333 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488718:	e28d10ac 	add	r1, sp, #172	; 0xac
  48871c:	e58d00a8 	str	r0, [sp, #168]
  488720:	e1a00004 	mov	r0, r4
  488724:	eb02b3ca 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488728:	e28d10b0 	add	r1, sp, #176	; 0xb0
  48872c:	e1a00004 	mov	r0, r4
  488730:	eb02b3c7 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488734:	e1a00004 	mov	r0, r4
  488738:	eb02b32a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48873c:	e58d00b4 	str	r0, [sp, #180]
  488740:	e1a00004 	mov	r0, r4
  488744:	eb02b327 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488748:	e58d00b8 	str	r0, [sp, #184]
  48874c:	e1a00004 	mov	r0, r4
  488750:	eb02b324 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488754:	e58d00bc 	str	r0, [sp, #188]
  488758:	e1a00004 	mov	r0, r4
  48875c:	eb02b321 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  488760:	e58d00c0 	str	r0, [sp, #192]
  488764:	e1a00004 	mov	r0, r4
  488768:	eb02b342 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  48876c:	e1a01006 	mov	r1, r6
  488770:	e58d00c4 	str	r0, [sp, #196]
  488774:	e1a0000d 	mov	r0, sp
  488778:	eb00001f 	bl	4887fc <_ZN7EnvZone10NewAndLoadERKN7Structs7EnvZoneEb>
  48877c:	e28d10dc 	add	r1, sp, #220	; 0xdc
  488780:	e1a04000 	mov	r4, r0
  488784:	e59d00b0 	ldr	r0, [sp, #176]
  488788:	e240000c 	sub	r0, r0, #12	; 0xc
  48878c:	ebfdf233 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488790:	e59d00ac 	ldr	r0, [sp, #172]
  488794:	e28d10d8 	add	r1, sp, #216	; 0xd8
  488798:	e240000c 	sub	r0, r0, #12	; 0xc
  48879c:	ebfdf22f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4887a0:	e59d0090 	ldr	r0, [sp, #144]
  4887a4:	e28d10d4 	add	r1, sp, #212	; 0xd4
  4887a8:	e240000c 	sub	r0, r0, #12	; 0xc
  4887ac:	ebfdf22b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4887b0:	e59d007c 	ldr	r0, [sp, #124]
  4887b4:	e28d10d0 	add	r1, sp, #208	; 0xd0
  4887b8:	e240000c 	sub	r0, r0, #12	; 0xc
  4887bc:	ebfdf227 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4887c0:	e59d0078 	ldr	r0, [sp, #120]
  4887c4:	e28d10cc 	add	r1, sp, #204	; 0xcc
  4887c8:	e240000c 	sub	r0, r0, #12	; 0xc
  4887cc:	ebfdf223 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4887d0:	e59d0074 	ldr	r0, [sp, #116]
  4887d4:	e28d10c8 	add	r1, sp, #200	; 0xc8
  4887d8:	e240000c 	sub	r0, r0, #12	; 0xc
  4887dc:	ebfdf21f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4887e0:	e1a0000d 	mov	r0, sp
  4887e4:	eb00221e 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4887e8:	e1a00004 	mov	r0, r4
  4887ec:	e28dd0e0 	add	sp, sp, #224	; 0xe0
  4887f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4887f4:	009fcec4 	.word	0x009fcec4
  4887f8:	000041b8 	.word	0x000041b8
