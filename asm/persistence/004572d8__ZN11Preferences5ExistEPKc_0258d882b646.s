/* _ZN11Preferences5ExistEPKc
 * Preferences::Exist(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22244
 * Address: 0x004572d8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22244
 * Status: analysis listing
 */

004572d8 <_ZN11Preferences5ExistEPKc>:
  4572d8:	e59f3050 	ldr	r3, [pc, #80]	; 457330 <_ZN11Preferences5ExistEPKc+0x58>
  4572dc:	e3a02081 	mov	r2, #129	; 0x81
  4572e0:	e92d4030 	push	{r4, r5, lr}
  4572e4:	e79f4003 	ldr	r4, [pc, r3]
  4572e8:	e24ddd16 	sub	sp, sp, #1408	; 0x580
  4572ec:	e5943000 	ldr	r3, [r4]
  4572f0:	e24dd004 	sub	sp, sp, #4	; 0x4
  4572f4:	e1a0000d 	mov	r0, sp
  4572f8:	e58d357c 	str	r3, [sp, #1404]
  4572fc:	eb037a0f 	bl	535b40 <_ZN10FileStreamC1EPKci>
  457300:	e1a0000d 	mov	r0, sp
  457304:	e5dd5004 	ldrb	r5, [sp, #4]
  457308:	eb037a36 	bl	535be8 <_ZN10FileStreamD1Ev>
  45730c:	e59d257c 	ldr	r2, [sp, #1404]
  457310:	e5943000 	ldr	r3, [r4]
  457314:	e1a00005 	mov	r0, r5
  457318:	e1520003 	cmp	r2, r3
  45731c:	1a000002 	bne	45732c <_ZN11Preferences5ExistEPKc+0x54>
  457320:	e28ddf61 	add	sp, sp, #388	; 0x184
  457324:	e28ddb01 	add	sp, sp, #1024	; 0x400
  457328:	e8bd8030 	pop	{r4, r5, pc}
  45732c:	ebfc65be 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  457330:	00a321f8 	.word	0x00a321f8
