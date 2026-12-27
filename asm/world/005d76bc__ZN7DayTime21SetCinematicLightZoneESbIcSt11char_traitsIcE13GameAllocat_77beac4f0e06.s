/* _ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi
 * DayTime::SetCinematicLightZone(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19590
 * Address: 0x005d76bc  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 19590
 * Status: analysis listing
 */

005d76bc <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi>:
  5d76bc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5d76c0:	e580217c 	str	r2, [r0, #380]
  5d76c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d76c8:	e1a05001 	mov	r5, r1
  5d76cc:	e1a04000 	mov	r4, r0
  5d76d0:	ebfce592 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  5d76d4:	e5955000 	ldr	r5, [r5]
  5d76d8:	e245a00c 	sub	sl, r5, #12	; 0xc
  5d76dc:	e59a3008 	ldr	r3, [sl, #8]
  5d76e0:	e3530000 	cmp	r3, #0	; 0x0
  5d76e4:	e1a07000 	mov	r7, r0
  5d76e8:	ba00000f 	blt	5d772c <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x70>
  5d76ec:	e59f3150 	ldr	r3, [pc, #336]	; 5d7844 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x188>
  5d76f0:	e79f5003 	ldr	r5, [pc, r3]
  5d76f4:	e15a0005 	cmp	sl, r5
  5d76f8:	1a000041 	bne	5d7804 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x148>
  5d76fc:	e28a600c 	add	r6, sl, #12	; 0xc
  5d7700:	e28d1008 	add	r1, sp, #8	; 0x8
  5d7704:	e1a00007 	mov	r0, r7
  5d7708:	e5216004 	str	r6, [r1, #-4]!
  5d770c:	ebfcebcc 	bl	512644 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5d7710:	e59d6004 	ldr	r6, [sp, #4]
  5d7714:	e246600c 	sub	r6, r6, #12	; 0xc
  5d7718:	e1560005 	cmp	r6, r5
  5d771c:	e5840178 	str	r0, [r4, #376]
  5d7720:	1a00003b 	bne	5d7814 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x158>
  5d7724:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d7728:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5d772c:	e515600c 	ldr	r6, [r5, #-12]
  5d7730:	e59a3004 	ldr	r3, [sl, #4]
  5d7734:	e3760113 	cmn	r6, #-1073741820	; 0xc0000004
  5d7738:	8a00003e 	bhi	5d7838 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x17c>
  5d773c:	e1560003 	cmp	r6, r3
  5d7740:	9a000002 	bls	5d7750 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x94>
  5d7744:	e1a02083 	lsl	r2, r3, #1
  5d7748:	e1560002 	cmp	r6, r2
  5d774c:	31a06002 	movcc	r6, r2
  5d7750:	e286201d 	add	r2, r6, #29	; 0x1d
  5d7754:	e286000d 	add	r0, r6, #13	; 0xd
  5d7758:	e3520a01 	cmp	r2, #4096	; 0x1000
  5d775c:	93a01000 	movls	r1, #0	; 0x0
  5d7760:	83a01001 	movhi	r1, #1	; 0x1
  5d7764:	e1530006 	cmp	r3, r6
  5d7768:	23a01000 	movcs	r1, #0	; 0x0
  5d776c:	e3510000 	cmp	r1, #0	; 0x0
  5d7770:	0a000008 	beq	5d7798 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0xdc>
  5d7774:	e1a02a02 	lsl	r2, r2, #20
  5d7778:	e2866a01 	add	r6, r6, #4096	; 0x1000
  5d777c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  5d7780:	e1a02a22 	lsr	r2, r2, #20
  5d7784:	e0622006 	rsb	r2, r2, r6
  5d7788:	e1520003 	cmp	r2, r3
  5d778c:	31a06002 	movcc	r6, r2
  5d7790:	21a06003 	movcs	r6, r3
  5d7794:	e286000d 	add	r0, r6, #13	; 0xd
  5d7798:	ebf6d2f2 	bl	38c368 <_Z11CustomAllocj>
  5d779c:	e3a03000 	mov	r3, #0	; 0x0
  5d77a0:	e5806004 	str	r6, [r0, #4]
  5d77a4:	e1a08000 	mov	r8, r0
  5d77a8:	e5803008 	str	r3, [r0, #8]
  5d77ac:	e515200c 	ldr	r2, [r5, #-12]
  5d77b0:	e1520003 	cmp	r2, r3
  5d77b4:	0280600c 	addeq	r6, r0, #12	; 0xc
  5d77b8:	0a000006 	beq	5d77d8 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x11c>
  5d77bc:	e3520001 	cmp	r2, #1	; 0x1
  5d77c0:	e280600c 	add	r6, r0, #12	; 0xc
  5d77c4:	e28a100c 	add	r1, sl, #12	; 0xc
  5d77c8:	1a000009 	bne	5d77f4 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x138>
  5d77cc:	e5da300c 	ldrb	r3, [sl, #12]
  5d77d0:	e5c0300c 	strb	r3, [r0, #12]
  5d77d4:	e515200c 	ldr	r2, [r5, #-12]
  5d77d8:	e59f1068 	ldr	r1, [pc, #104]	; 5d7848 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x18c>
  5d77dc:	e3a03000 	mov	r3, #0	; 0x0
  5d77e0:	e5882000 	str	r2, [r8]
  5d77e4:	e5883008 	str	r3, [r8, #8]
  5d77e8:	e79f5001 	ldr	r5, [pc, r1]
  5d77ec:	e7c63002 	strb	r3, [r6, r2]
  5d77f0:	eaffffc2 	b	5d7700 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x44>
  5d77f4:	e1a00006 	mov	r0, r6
  5d77f8:	ebf665ed 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5d77fc:	e515200c 	ldr	r2, [r5, #-12]
  5d7800:	eafffff4 	b	5d77d8 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x11c>
  5d7804:	e28a0008 	add	r0, sl, #8	; 0x8
  5d7808:	e3a01001 	mov	r1, #1	; 0x1
  5d780c:	eb1ab1fc 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  5d7810:	eaffffb9 	b	5d76fc <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x40>
  5d7814:	e2860008 	add	r0, r6, #8	; 0x8
  5d7818:	e3e01000 	mvn	r1, #0	; 0x0
  5d781c:	eb1ab1af 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5d7820:	e3500000 	cmp	r0, #0	; 0x0
  5d7824:	caffffbe 	bgt	5d7724 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x68>
  5d7828:	e1a00006 	mov	r0, r6
  5d782c:	e3a01000 	mov	r1, #0	; 0x0
  5d7830:	ebf6d2d2 	bl	38c380 <_Z10CustomFreePvi>
  5d7834:	eaffffba 	b	5d7724 <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x68>
  5d7838:	e59f000c 	ldr	r0, [pc, #12]	; 5d784c <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi+0x190>
  5d783c:	e08f0000 	add	r0, pc, r0
  5d7840:	eb19873a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5d7844:	008b1f6c 	.word	0x008b1f6c
  5d7848:	008b1e74 	.word	0x008b1e74
  5d784c:	00756aa0 	.word	0x00756aa0
