/* _ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script
 * ScriptCommand<Data::StoryWaitKilled>::ScriptCommand(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24651
 * Address: 0x00616284  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24651
 * Status: analysis listing
 */

00616284 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script>:
  616284:	e59f2068 	ldr	r2, [pc, #104]	; 6162f4 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script+0x70>
  616288:	e92d0030 	push	{r4, r5}
  61628c:	e59fc064 	ldr	ip, [pc, #100]	; 6162f8 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script+0x74>
  616290:	e59f4064 	ldr	r4, [pc, #100]	; 6162fc <_ZN13ScriptCommandIN4Data15StoryWaitKilledEEC2EP6Script+0x78>
  616294:	e08f2002 	add	r2, pc, r2
  616298:	e3a05000 	mov	r5, #0	; 0x0
  61629c:	e5801004 	str	r1, [r0, #4]
  6162a0:	e792c00c 	ldr	ip, [r2, ip]
  6162a4:	e7924004 	ldr	r4, [r2, r4]
  6162a8:	e5c05010 	strb	r5, [r0, #16]
  6162ac:	e28c2040 	add	r2, ip, #64	; 0x40
  6162b0:	e284400c 	add	r4, r4, #12	; 0xc
  6162b4:	e28cc008 	add	ip, ip, #8	; 0x8
  6162b8:	e5804038 	str	r4, [r0, #56]
  6162bc:	e5802008 	str	r2, [r0, #8]
  6162c0:	e580c000 	str	ip, [r0]
  6162c4:	e580500c 	str	r5, [r0, #12]
  6162c8:	e5804014 	str	r4, [r0, #20]
  6162cc:	e5804018 	str	r4, [r0, #24]
  6162d0:	e580401c 	str	r4, [r0, #28]
  6162d4:	e5804020 	str	r4, [r0, #32]
  6162d8:	e5804024 	str	r4, [r0, #36]
  6162dc:	e5804028 	str	r4, [r0, #40]
  6162e0:	e580402c 	str	r4, [r0, #44]
  6162e4:	e5804030 	str	r4, [r0, #48]
  6162e8:	e5804034 	str	r4, [r0, #52]
  6162ec:	e8bd0030 	pop	{r4, r5}
  6162f0:	e12fff1e 	bx	lr
  6162f4:	0086f210 	.word	0x0086f210
  6162f8:	000044d4 	.word	0x000044d4
  6162fc:	000041b8 	.word	0x000041b8
