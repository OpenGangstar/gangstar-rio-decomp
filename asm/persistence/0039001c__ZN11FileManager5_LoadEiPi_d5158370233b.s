/* _ZN11FileManager5_LoadEiPi
 * FileManager::_Load(int, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31787
 * Address: 0x0039001c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 31787
 * Status: analysis listing
 */

0039001c <_ZN11FileManager5_LoadEiPi>:
  39001c:	e92d4010 	push	{r4, lr}
  390020:	e590c008 	ldr	ip, [r0, #8]
  390024:	e1a03001 	mov	r3, r1
  390028:	e24dd008 	sub	sp, sp, #8	; 0x8
  39002c:	e08c4201 	add	r4, ip, r1, lsl #4
  390030:	e79c1201 	ldr	r1, [ip, r1, lsl #4]
  390034:	e3510000 	cmp	r1, #0	; 0x0
  390038:	da000007 	ble	39005c <_ZN11FileManager5_LoadEiPi+0x40>
  39003c:	e3520000 	cmp	r2, #0	; 0x0
  390040:	e2811001 	add	r1, r1, #1	; 0x1
  390044:	e78c1203 	str	r1, [ip, r3, lsl #4]
  390048:	15943008 	ldrne	r3, [r4, #8]
  39004c:	15823000 	strne	r3, [r2]
  390050:	e5940004 	ldr	r0, [r4, #4]
  390054:	e28dd008 	add	sp, sp, #8	; 0x8
  390058:	e8bd8010 	pop	{r4, pc}
  39005c:	e5900000 	ldr	r0, [r0]
  390060:	e3a0e001 	mov	lr, #1	; 0x1
  390064:	e2841008 	add	r1, r4, #8	; 0x8
  390068:	e5900004 	ldr	r0, [r0, #4]
  39006c:	e7900183 	ldr	r0, [r0, r3, lsl #3]
  390070:	e78ce203 	str	lr, [ip, r3, lsl #4]
  390074:	e58d2004 	str	r2, [sp, #4]
  390078:	eb0697e0 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  39007c:	e59d2004 	ldr	r2, [sp, #4]
  390080:	e3520000 	cmp	r2, #0	; 0x0
  390084:	15943008 	ldrne	r3, [r4, #8]
  390088:	e5840004 	str	r0, [r4, #4]
  39008c:	15823000 	strne	r3, [r2]
  390090:	e3a03001 	mov	r3, #1	; 0x1
  390094:	15940004 	ldrne	r0, [r4, #4]
  390098:	e5c4300c 	strb	r3, [r4, #12]
  39009c:	eaffffec 	b	390054 <_ZN11FileManager5_LoadEiPi+0x38>
