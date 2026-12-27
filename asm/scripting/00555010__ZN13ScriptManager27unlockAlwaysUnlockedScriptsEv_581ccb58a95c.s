/* _ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv
 * ScriptManager::unlockAlwaysUnlockedScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34326
 * Address: 0x00555010  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34326
 * Status: analysis listing
 */

00555010 <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv>:
  555010:	e92d4070 	push	{r4, r5, r6, lr}
  555014:	e5902484 	ldr	r2, [r0, #1156]
  555018:	e1a05000 	mov	r5, r0
  55501c:	e3520000 	cmp	r2, #0	; 0x0
  555020:	da00000d 	ble	55505c <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv+0x4c>
  555024:	e3a04000 	mov	r4, #0	; 0x0
  555028:	e5951488 	ldr	r1, [r5, #1160]
  55502c:	e5953458 	ldr	r3, [r5, #1112]
  555030:	e7911104 	ldr	r1, [r1, r4, lsl #2]
  555034:	e2844001 	add	r4, r4, #1	; 0x1
  555038:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  55503c:	e1a00003 	mov	r0, r3
  555040:	e593301c 	ldr	r3, [r3, #28]
  555044:	e3530002 	cmp	r3, #2	; 0x2
  555048:	0a000001 	beq	555054 <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv+0x44>
  55504c:	ebfcb98e 	bl	48368c <_ZN6Script3runEv>
  555050:	e5952484 	ldr	r2, [r5, #1156]
  555054:	e1540002 	cmp	r4, r2
  555058:	bafffff2 	blt	555028 <_ZN13ScriptManager27unlockAlwaysUnlockedScriptsEv+0x18>
  55505c:	e59535ec 	ldr	r3, [r5, #1516]
  555060:	e3530001 	cmp	r3, #1	; 0x1
  555064:	05853718 	streq	r3, [r5, #1816]
  555068:	e8bd8070 	pop	{r4, r5, r6, pc}
