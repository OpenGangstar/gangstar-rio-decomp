/* _ZN14ScriptCommands14SystemOpenShopC2EP6Script
 * ScriptCommands::SystemOpenShop::SystemOpenShop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5733
 * Address: 0x00612450  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5733
 * Status: analysis listing
 */

00612450 <_ZN14ScriptCommands14SystemOpenShopC2EP6Script>:
  612450:	e59f2040 	ldr	r2, [pc, #64]	; 612498 <_ZN14ScriptCommands14SystemOpenShopC2EP6Script+0x48>
  612454:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612458:	e59fc03c 	ldr	ip, [pc, #60]	; 61249c <_ZN14ScriptCommands14SystemOpenShopC2EP6Script+0x4c>
  61245c:	e59f403c 	ldr	r4, [pc, #60]	; 6124a0 <_ZN14ScriptCommands14SystemOpenShopC2EP6Script+0x50>
  612460:	e08f2002 	add	r2, pc, r2
  612464:	e5801004 	str	r1, [r0, #4]
  612468:	e792c00c 	ldr	ip, [r2, ip]
  61246c:	e7924004 	ldr	r4, [r2, r4]
  612470:	e3a02000 	mov	r2, #0	; 0x0
  612474:	e580200c 	str	r2, [r0, #12]
  612478:	e28c2040 	add	r2, ip, #64	; 0x40
  61247c:	e284400c 	add	r4, r4, #12	; 0xc
  612480:	e28cc008 	add	ip, ip, #8	; 0x8
  612484:	e5804010 	str	r4, [r0, #16]
  612488:	e5802008 	str	r2, [r0, #8]
  61248c:	e580c000 	str	ip, [r0]
  612490:	e8bd0010 	pop	{r4}
  612494:	e12fff1e 	bx	lr
  612498:	00873044 	.word	0x00873044
  61249c:	00000d14 	.word	0x00000d14
  6124a0:	000041b8 	.word	0x000041b8
