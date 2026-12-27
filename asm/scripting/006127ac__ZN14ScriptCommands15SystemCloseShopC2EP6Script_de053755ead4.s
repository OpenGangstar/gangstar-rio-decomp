/* _ZN14ScriptCommands15SystemCloseShopC2EP6Script
 * ScriptCommands::SystemCloseShop::SystemCloseShop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16047
 * Address: 0x006127ac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16047
 * Status: analysis listing
 */

006127ac <_ZN14ScriptCommands15SystemCloseShopC2EP6Script>:
  6127ac:	e59fc028 	ldr	ip, [pc, #40]	; 6127dc <_ZN14ScriptCommands15SystemCloseShopC2EP6Script+0x30>
  6127b0:	e59f2028 	ldr	r2, [pc, #40]	; 6127e0 <_ZN14ScriptCommands15SystemCloseShopC2EP6Script+0x34>
  6127b4:	e08fc00c 	add	ip, pc, ip
  6127b8:	e5801004 	str	r1, [r0, #4]
  6127bc:	e3a01000 	mov	r1, #0	; 0x0
  6127c0:	e580100c 	str	r1, [r0, #12]
  6127c4:	e79c2002 	ldr	r2, [ip, r2]
  6127c8:	e2821040 	add	r1, r2, #64	; 0x40
  6127cc:	e2822008 	add	r2, r2, #8	; 0x8
  6127d0:	e5801008 	str	r1, [r0, #8]
  6127d4:	e5802000 	str	r2, [r0]
  6127d8:	e12fff1e 	bx	lr
  6127dc:	00872cf0 	.word	0x00872cf0
  6127e0:	00000a3c 	.word	0x00000a3c
