/* _ZN11LevelObject13GetStringTypeEiPc
 * LevelObject::GetStringType(int, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29914
 * Address: 0x003cdba8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 29914
 * Status: analysis listing
 */

003cdba8 <_ZN11LevelObject13GetStringTypeEiPc>:
  3cdba8:	e351000a 	cmp	r1, #10	; 0xa
  3cdbac:	0a000012 	beq	3cdbfc <_ZN11LevelObject13GetStringTypeEiPc+0x54>
  3cdbb0:	e3510013 	cmp	r1, #19	; 0x13
  3cdbb4:	0a00000b 	beq	3cdbe8 <_ZN11LevelObject13GetStringTypeEiPc+0x40>
  3cdbb8:	e3510004 	cmp	r1, #4	; 0x4
  3cdbbc:	0a000004 	beq	3cdbd4 <_ZN11LevelObject13GetStringTypeEiPc+0x2c>
  3cdbc0:	e1a00002 	mov	r0, r2
  3cdbc4:	e1a02001 	mov	r2, r1
  3cdbc8:	e59f1040 	ldr	r1, [pc, #64]	; 3cdc10 <_ZN11LevelObject13GetStringTypeEiPc+0x68>
  3cdbcc:	e08f1001 	add	r1, pc, r1
  3cdbd0:	eafe8d8d 	b	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3cdbd4:	e1a00002 	mov	r0, r2
  3cdbd8:	e1a02001 	mov	r2, r1
  3cdbdc:	e59f1030 	ldr	r1, [pc, #48]	; 3cdc14 <_ZN11LevelObject13GetStringTypeEiPc+0x6c>
  3cdbe0:	e08f1001 	add	r1, pc, r1
  3cdbe4:	eafe8cf2 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3cdbe8:	e59f1028 	ldr	r1, [pc, #40]	; 3cdc18 <_ZN11LevelObject13GetStringTypeEiPc+0x70>
  3cdbec:	e1a00002 	mov	r0, r2
  3cdbf0:	e3a0200a 	mov	r2, #10	; 0xa
  3cdbf4:	e08f1001 	add	r1, pc, r1
  3cdbf8:	eafe8ced 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3cdbfc:	e59f1018 	ldr	r1, [pc, #24]	; 3cdc1c <_ZN11LevelObject13GetStringTypeEiPc+0x74>
  3cdc00:	e1a00002 	mov	r0, r2
  3cdc04:	e3a02004 	mov	r2, #4	; 0x4
  3cdc08:	e08f1001 	add	r1, pc, r1
  3cdc0c:	eafe8ce8 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3cdc10:	00982244 	.word	0x00982244
  3cdc14:	0097a2b4 	.word	0x0097a2b4
  3cdc18:	0095fdb4 	.word	0x0095fdb4
  3cdc1c:	0095da40 	.word	0x0095da40
