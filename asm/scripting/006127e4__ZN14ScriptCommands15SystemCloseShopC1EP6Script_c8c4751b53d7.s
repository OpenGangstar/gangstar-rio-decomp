/* _ZN14ScriptCommands15SystemCloseShopC1EP6Script
 * ScriptCommands::SystemCloseShop::SystemCloseShop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31272
 * Address: 0x006127e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31272
 * Status: analysis listing
 */

006127e4 <_ZN14ScriptCommands15SystemCloseShopC1EP6Script>:
  6127e4:	e59fc028 	ldr	ip, [pc, #40]	; 612814 <_ZN14ScriptCommands15SystemCloseShopC1EP6Script+0x30>
  6127e8:	e59f2028 	ldr	r2, [pc, #40]	; 612818 <_ZN14ScriptCommands15SystemCloseShopC1EP6Script+0x34>
  6127ec:	e08fc00c 	add	ip, pc, ip
  6127f0:	e5801004 	str	r1, [r0, #4]
  6127f4:	e3a01000 	mov	r1, #0	; 0x0
  6127f8:	e580100c 	str	r1, [r0, #12]
  6127fc:	e79c2002 	ldr	r2, [ip, r2]
  612800:	e2821040 	add	r1, r2, #64	; 0x40
  612804:	e2822008 	add	r2, r2, #8	; 0x8
  612808:	e5801008 	str	r1, [r0, #8]
  61280c:	e5802000 	str	r2, [r0]
  612810:	e12fff1e 	bx	lr
  612814:	00872cb8 	.word	0x00872cb8
  612818:	00000a3c 	.word	0x00000a3c
