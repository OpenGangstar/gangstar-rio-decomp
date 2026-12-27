/* _ZN14ScriptCommands13ObjectCatchUp5setupEv
 * ScriptCommands::ObjectCatchUp::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27302
 * Address: 0x00607930  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27302
 * Status: analysis listing
 */

00607930 <_ZN14ScriptCommands13ObjectCatchUp5setupEv>:
  607930:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  607934:	e280101c 	add	r1, r0, #28	; 0x1c
  607938:	e24dd00c 	sub	sp, sp, #12	; 0xc
  60793c:	e2806020 	add	r6, r0, #32	; 0x20
  607940:	e1a04000 	mov	r4, r0
  607944:	e5900004 	ldr	r0, [r0, #4]
  607948:	ebf9ec4b 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60794c:	e59f1094 	ldr	r1, [pc, #148]	; 6079e8 <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0xb8>
  607950:	e08f1001 	add	r1, pc, r1
  607954:	e1a05000 	mov	r5, r0
  607958:	e1a00006 	mov	r0, r6
  60795c:	ebf7c1d0 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  607960:	e2501000 	subs	r1, r0, #0	; 0x0
  607964:	1a00001a 	bne	6079d4 <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0xa4>
  607968:	e595304c 	ldr	r3, [r5, #76]
  60796c:	e5d33020 	ldrb	r3, [r3, #32]
  607970:	e3530000 	cmp	r3, #0	; 0x0
  607974:	0a000004 	beq	60798c <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0x5c>
  607978:	e59537d0 	ldr	r3, [r5, #2000]
  60797c:	e3530000 	cmp	r3, #0	; 0x0
  607980:	da000011 	ble	6079cc <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0x9c>
  607984:	e59537dc 	ldr	r3, [r5, #2012]
  607988:	e5935000 	ldr	r5, [r3]
  60798c:	e3550000 	cmp	r5, #0	; 0x0
  607990:	0a00000d 	beq	6079cc <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0x9c>
  607994:	e595304c 	ldr	r3, [r5, #76]
  607998:	e3a06002 	mov	r6, #2	; 0x2
  60799c:	e3a07000 	mov	r7, #0	; 0x0
  6079a0:	e1c381d8 	ldrd	r8, [r3, #24]
  6079a4:	e0082006 	and	r2, r8, r6
  6079a8:	e0093007 	and	r3, r9, r7
  6079ac:	e1920003 	orrs	r0, r2, r3
  6079b0:	0a000005 	beq	6079cc <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0x9c>
  6079b4:	e594c010 	ldr	ip, [r4, #16]
  6079b8:	e1a00005 	mov	r0, r5
  6079bc:	e5942018 	ldr	r2, [r4, #24]
  6079c0:	e5943014 	ldr	r3, [r4, #20]
  6079c4:	e58dc000 	str	ip, [sp]
  6079c8:	ebfe2e5c 	bl	593340 <_ZN9Character11initCatchUpEP11LevelObjectiii>
  6079cc:	e28dd00c 	add	sp, sp, #12	; 0xc
  6079d0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  6079d4:	e1a01006 	mov	r1, r6
  6079d8:	e5940004 	ldr	r0, [r4, #4]
  6079dc:	ebf9ec26 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6079e0:	e1a01000 	mov	r1, r0
  6079e4:	eaffffdf 	b	607968 <_ZN14ScriptCommands13ObjectCatchUp5setupEv+0x38>
  6079e8:	0076cb94 	.word	0x0076cb94
