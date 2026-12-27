/* _ZN14ScriptCommands14PlayerGiveCash5setupEv
 * ScriptCommands::PlayerGiveCash::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15792
 * Address: 0x0060be5c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15792
 * Status: analysis listing
 */

0060be5c <_ZN14ScriptCommands14PlayerGiveCash5setupEv>:
  60be5c:	e5901010 	ldr	r1, [r0, #16]
  60be60:	e3510000 	cmp	r1, #0	; 0x0
  60be64:	da000004 	ble	60be7c <_ZN14ScriptCommands14PlayerGiveCash5setupEv+0x20>
  60be68:	e59f3020 	ldr	r3, [pc, #32]	; 60be90 <_ZN14ScriptCommands14PlayerGiveCash5setupEv+0x34>
  60be6c:	e3002bb8 	movw	r2, #3000	; 0xbb8
  60be70:	e79f3003 	ldr	r3, [pc, r3]
  60be74:	e5930000 	ldr	r0, [r3]
  60be78:	eafaa482 	b	4b5088 <_ZN6Player7addCashEii>
  60be7c:	e59f3010 	ldr	r3, [pc, #16]	; 60be94 <_ZN14ScriptCommands14PlayerGiveCash5setupEv+0x38>
  60be80:	e2611000 	rsb	r1, r1, #0	; 0x0
  60be84:	e79f3003 	ldr	r3, [pc, r3]
  60be88:	e5930000 	ldr	r0, [r3]
  60be8c:	eafaa4e9 	b	4b5238 <_ZN6Player7subCashEi>
  60be90:	0087cd7c 	.word	0x0087cd7c
  60be94:	0087cd68 	.word	0x0087cd68
