/* _ZN14ScriptCommands6CamSet5setupEv
 * ScriptCommands::CamSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16556
 * Address: 0x0060459c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16556
 * Status: analysis listing
 */

0060459c <_ZN14ScriptCommands6CamSet5setupEv>:
  60459c:	e92d4070 	push	{r4, r5, r6, lr}
  6045a0:	e2801010 	add	r1, r0, #16	; 0x10
  6045a4:	e1a04000 	mov	r4, r0
  6045a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  6045ac:	e5900004 	ldr	r0, [r0, #4]
  6045b0:	ebf9f931 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6045b4:	e5943004 	ldr	r3, [r4, #4]
  6045b8:	e5830018 	str	r0, [r3, #24]
  6045bc:	e5943004 	ldr	r3, [r4, #4]
  6045c0:	e5935018 	ldr	r5, [r3, #24]
  6045c4:	e5d43014 	ldrb	r3, [r4, #20]
  6045c8:	e3550000 	cmp	r5, #0	; 0x0
  6045cc:	12455048 	subne	r5, r5, #72	; 0x48
  6045d0:	e5c530d0 	strb	r3, [r5, #208]
  6045d4:	e59f3074 	ldr	r3, [pc, #116]	; 604650 <_ZN14ScriptCommands6CamSet5setupEv+0xb4>
  6045d8:	e79f3003 	ldr	r3, [pc, r3]
  6045dc:	e5d33000 	ldrb	r3, [r3]
  6045e0:	e3530000 	cmp	r3, #0	; 0x0
  6045e4:	0a000005 	beq	604600 <_ZN14ScriptCommands6CamSet5setupEv+0x64>
  6045e8:	e59f0064 	ldr	r0, [pc, #100]	; 604654 <_ZN14ScriptCommands6CamSet5setupEv+0xb8>
  6045ec:	e1a01004 	mov	r1, r4
  6045f0:	e5952078 	ldr	r2, [r5, #120]
  6045f4:	e08f0000 	add	r0, pc, r0
  6045f8:	e594301c 	ldr	r3, [r4, #28]
  6045fc:	eb0c0241 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  604600:	e2841018 	add	r1, r4, #24	; 0x18
  604604:	e5940004 	ldr	r0, [r4, #4]
  604608:	ebf9f91b 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60460c:	e1a06000 	mov	r6, r0
  604610:	ebfbf3e3 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  604614:	e5805028 	str	r5, [r0, #40]
  604618:	ebfbf3e1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  60461c:	ed947a07 	flds	s14, [r4, #28]
  604620:	eeb87ac7 	fsitos	s14, s14
  604624:	eddf7a08 	flds	s15, [pc, #32]
  604628:	e3a03000 	mov	r3, #0	; 0x0
  60462c:	e1a02006 	mov	r2, r6
  604630:	e58d3000 	str	r3, [sp]
  604634:	e3a01003 	mov	r1, #3	; 0x3
  604638:	eec76a27 	fdivs	s13, s14, s15
  60463c:	ee163a90 	fmrs	r3, s13
  604640:	ebfbf71e 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604644:	e28dd008 	add	sp, sp, #8	; 0x8
  604648:	e8bd8070 	pop	{r4, r5, r6, pc}
  60464c:	447a0000 	.word	0x447a0000
  604650:	008853b0 	.word	0x008853b0
  604654:	0074f860 	.word	0x0074f860
