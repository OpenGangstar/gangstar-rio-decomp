/* _ZN14ScriptCommands14SystemOpenShopC1EP6Script
 * ScriptCommands::SystemOpenShop::SystemOpenShop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25611
 * Address: 0x006124a4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25611
 * Status: analysis listing
 */

006124a4 <_ZN14ScriptCommands14SystemOpenShopC1EP6Script>:
  6124a4:	e59f2040 	ldr	r2, [pc, #64]	; 6124ec <_ZN14ScriptCommands14SystemOpenShopC1EP6Script+0x48>
  6124a8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6124ac:	e59fc03c 	ldr	ip, [pc, #60]	; 6124f0 <_ZN14ScriptCommands14SystemOpenShopC1EP6Script+0x4c>
  6124b0:	e59f403c 	ldr	r4, [pc, #60]	; 6124f4 <_ZN14ScriptCommands14SystemOpenShopC1EP6Script+0x50>
  6124b4:	e08f2002 	add	r2, pc, r2
  6124b8:	e5801004 	str	r1, [r0, #4]
  6124bc:	e792c00c 	ldr	ip, [r2, ip]
  6124c0:	e7924004 	ldr	r4, [r2, r4]
  6124c4:	e3a02000 	mov	r2, #0	; 0x0
  6124c8:	e580200c 	str	r2, [r0, #12]
  6124cc:	e28c2040 	add	r2, ip, #64	; 0x40
  6124d0:	e284400c 	add	r4, r4, #12	; 0xc
  6124d4:	e28cc008 	add	ip, ip, #8	; 0x8
  6124d8:	e5804010 	str	r4, [r0, #16]
  6124dc:	e5802008 	str	r2, [r0, #8]
  6124e0:	e580c000 	str	ip, [r0]
  6124e4:	e8bd0010 	pop	{r4}
  6124e8:	e12fff1e 	bx	lr
  6124ec:	00872ff0 	.word	0x00872ff0
  6124f0:	00000d14 	.word	0x00000d14
  6124f4:	000041b8 	.word	0x000041b8
