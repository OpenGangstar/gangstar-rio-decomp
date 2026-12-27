/* _ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script
 * ScriptCommand<Data::StoryWaitCondition>::ScriptCommand(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22353
 * Address: 0x00616208  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22353
 * Status: analysis listing
 */

00616208 <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script>:
  616208:	e59f2068 	ldr	r2, [pc, #104]	; 616278 <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script+0x70>
  61620c:	e92d0030 	push	{r4, r5}
  616210:	e59fc064 	ldr	ip, [pc, #100]	; 61627c <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script+0x74>
  616214:	e59f4064 	ldr	r4, [pc, #100]	; 616280 <_ZN13ScriptCommandIN4Data18StoryWaitConditionEEC2EP6Script+0x78>
  616218:	e08f2002 	add	r2, pc, r2
  61621c:	e3a05000 	mov	r5, #0	; 0x0
  616220:	e5801004 	str	r1, [r0, #4]
  616224:	e792c00c 	ldr	ip, [r2, ip]
  616228:	e7924004 	ldr	r4, [r2, r4]
  61622c:	e5805010 	str	r5, [r0, #16]
  616230:	e28c2040 	add	r2, ip, #64	; 0x40
  616234:	e284400c 	add	r4, r4, #12	; 0xc
  616238:	e28cc008 	add	ip, ip, #8	; 0x8
  61623c:	e5804038 	str	r4, [r0, #56]
  616240:	e5802008 	str	r2, [r0, #8]
  616244:	e580c000 	str	ip, [r0]
  616248:	e580500c 	str	r5, [r0, #12]
  61624c:	e5804014 	str	r4, [r0, #20]
  616250:	e5804018 	str	r4, [r0, #24]
  616254:	e580401c 	str	r4, [r0, #28]
  616258:	e5804020 	str	r4, [r0, #32]
  61625c:	e5804024 	str	r4, [r0, #36]
  616260:	e5804028 	str	r4, [r0, #40]
  616264:	e580402c 	str	r4, [r0, #44]
  616268:	e5804030 	str	r4, [r0, #48]
  61626c:	e5804034 	str	r4, [r0, #52]
  616270:	e8bd0030 	pop	{r4, r5}
  616274:	e12fff1e 	bx	lr
  616278:	0086f28c 	.word	0x0086f28c
  61627c:	000012dc 	.word	0x000012dc
  616280:	000041b8 	.word	0x000041b8
