/* _ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb
 * StringManager::GetLanguagePackId(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8726
 * Address: 0x00523ff4  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8726
 * Status: analysis listing
 */

00523ff4 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb>:
  523ff4:	e92d4030 	push	{r4, r5, lr}
  523ff8:	e1a05001 	mov	r5, r1
  523ffc:	e59f1200 	ldr	r1, [pc, #512]	; 524204 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x210>
  524000:	e24dd00c 	sub	sp, sp, #12	; 0xc
  524004:	e1a04000 	mov	r4, r0
  524008:	e08f1001 	add	r1, pc, r1
  52400c:	ebfb5024 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524010:	e3500000 	cmp	r0, #0	; 0x0
  524014:	1a000001 	bne	524020 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x2c>
  524018:	e28dd00c 	add	sp, sp, #12	; 0xc
  52401c:	e8bd8030 	pop	{r4, r5, pc}
  524020:	e59f11e0 	ldr	r1, [pc, #480]	; 524208 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x214>
  524024:	e1a00004 	mov	r0, r4
  524028:	e08f1001 	add	r1, pc, r1
  52402c:	ebfb501c 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524030:	e3500000 	cmp	r0, #0	; 0x0
  524034:	03a00001 	moveq	r0, #1	; 0x1
  524038:	0afffff6 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  52403c:	e59f11c8 	ldr	r1, [pc, #456]	; 52420c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x218>
  524040:	e1a00004 	mov	r0, r4
  524044:	e08f1001 	add	r1, pc, r1
  524048:	ebfb5015 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  52404c:	e3500000 	cmp	r0, #0	; 0x0
  524050:	1a000001 	bne	52405c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x68>
  524054:	e3a00003 	mov	r0, #3	; 0x3
  524058:	eaffffee 	b	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  52405c:	e59f11ac 	ldr	r1, [pc, #428]	; 524210 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x21c>
  524060:	e1a00004 	mov	r0, r4
  524064:	e08f1001 	add	r1, pc, r1
  524068:	ebfb500d 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  52406c:	e3500000 	cmp	r0, #0	; 0x0
  524070:	0afffff7 	beq	524054 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x60>
  524074:	e59f1198 	ldr	r1, [pc, #408]	; 524214 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x220>
  524078:	e1a00004 	mov	r0, r4
  52407c:	e08f1001 	add	r1, pc, r1
  524080:	ebfb5007 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524084:	e3500000 	cmp	r0, #0	; 0x0
  524088:	03a00002 	moveq	r0, #2	; 0x2
  52408c:	0affffe1 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  524090:	e59f1180 	ldr	r1, [pc, #384]	; 524218 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x224>
  524094:	e1a00004 	mov	r0, r4
  524098:	e08f1001 	add	r1, pc, r1
  52409c:	ebfb5000 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5240a0:	e3500000 	cmp	r0, #0	; 0x0
  5240a4:	03a00004 	moveq	r0, #4	; 0x4
  5240a8:	0affffda 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  5240ac:	e59f1168 	ldr	r1, [pc, #360]	; 52421c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x228>
  5240b0:	e1a00004 	mov	r0, r4
  5240b4:	e08f1001 	add	r1, pc, r1
  5240b8:	ebfb4ff9 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5240bc:	e3500000 	cmp	r0, #0	; 0x0
  5240c0:	03a00005 	moveq	r0, #5	; 0x5
  5240c4:	0affffd3 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  5240c8:	e59f1150 	ldr	r1, [pc, #336]	; 524220 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x22c>
  5240cc:	e1a00004 	mov	r0, r4
  5240d0:	e08f1001 	add	r1, pc, r1
  5240d4:	ebfb4ff2 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5240d8:	e3500000 	cmp	r0, #0	; 0x0
  5240dc:	1a000001 	bne	5240e8 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0xf4>
  5240e0:	e3a00007 	mov	r0, #7	; 0x7
  5240e4:	eaffffcb 	b	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  5240e8:	e59f1134 	ldr	r1, [pc, #308]	; 524224 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x230>
  5240ec:	e1a00004 	mov	r0, r4
  5240f0:	e08f1001 	add	r1, pc, r1
  5240f4:	ebfb4fea 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5240f8:	e3500000 	cmp	r0, #0	; 0x0
  5240fc:	0afffff7 	beq	5240e0 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0xec>
  524100:	e59f1120 	ldr	r1, [pc, #288]	; 524228 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x234>
  524104:	e1a00004 	mov	r0, r4
  524108:	e08f1001 	add	r1, pc, r1
  52410c:	ebfb4fe4 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524110:	e3500000 	cmp	r0, #0	; 0x0
  524114:	0afffff1 	beq	5240e0 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0xec>
  524118:	e59f110c 	ldr	r1, [pc, #268]	; 52422c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x238>
  52411c:	e1a00004 	mov	r0, r4
  524120:	e08f1001 	add	r1, pc, r1
  524124:	ebfb4fde 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524128:	e3500000 	cmp	r0, #0	; 0x0
  52412c:	02800006 	addeq	r0, r0, #6	; 0x6
  524130:	0affffb8 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  524134:	e59f10f4 	ldr	r1, [pc, #244]	; 524230 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x23c>
  524138:	e1a00004 	mov	r0, r4
  52413c:	e08f1001 	add	r1, pc, r1
  524140:	ebfb4fd7 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524144:	e3500000 	cmp	r0, #0	; 0x0
  524148:	1a000001 	bne	524154 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x160>
  52414c:	e3a00008 	mov	r0, #8	; 0x8
  524150:	eaffffb0 	b	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  524154:	e59f10d8 	ldr	r1, [pc, #216]	; 524234 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x240>
  524158:	e1a00004 	mov	r0, r4
  52415c:	e08f1001 	add	r1, pc, r1
  524160:	ebfb4fcf 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524164:	e3500000 	cmp	r0, #0	; 0x0
  524168:	0afffff7 	beq	52414c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x158>
  52416c:	e59f10c4 	ldr	r1, [pc, #196]	; 524238 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x244>
  524170:	e1a00004 	mov	r0, r4
  524174:	e08f1001 	add	r1, pc, r1
  524178:	ebfb4fc9 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  52417c:	e3500000 	cmp	r0, #0	; 0x0
  524180:	0afffff1 	beq	52414c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x158>
  524184:	e59f10b0 	ldr	r1, [pc, #176]	; 52423c <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x248>
  524188:	e1a00004 	mov	r0, r4
  52418c:	e08f1001 	add	r1, pc, r1
  524190:	ebfb4fc3 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  524194:	e3500000 	cmp	r0, #0	; 0x0
  524198:	02800009 	addeq	r0, r0, #9	; 0x9
  52419c:	0affff9d 	beq	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  5241a0:	e3550000 	cmp	r5, #0	; 0x0
  5241a4:	0a000007 	beq	5241c8 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x1d4>
  5241a8:	e59f2090 	ldr	r2, [pc, #144]	; 524240 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24c>
  5241ac:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5241b0:	e3403001 	movt	r3, #1	; 0x1
  5241b4:	e79f2002 	ldr	r2, [pc, r2]
  5241b8:	e5922000 	ldr	r2, [r2]
  5241bc:	e7923003 	ldr	r3, [r2, r3]
  5241c0:	e593001c 	ldr	r0, [r3, #28]
  5241c4:	eaffff93 	b	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  5241c8:	e1a0000d 	mov	r0, sp
  5241cc:	e1a0400d 	mov	r4, sp
  5241d0:	ebfcc612 	bl	455a20 <_ZN11PreferencesC1Ev>
  5241d4:	ebfccc3b 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5241d8:	e1a01000 	mov	r1, r0
  5241dc:	e1a0000d 	mov	r0, sp
  5241e0:	ebfccc3c 	bl	4572d8 <_ZN11Preferences5ExistEPKc>
  5241e4:	e3500000 	cmp	r0, #0	; 0x0
  5241e8:	1a000001 	bne	5241f4 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x200>
  5241ec:	e3a00001 	mov	r0, #1	; 0x1
  5241f0:	eb000018 	bl	524258 <_ZN13StringManager27showLanguageSelectionScreenEb>
  5241f4:	e1a0000d 	mov	r0, sp
  5241f8:	ebfcc622 	bl	455a88 <_ZN11PreferencesD1Ev>
  5241fc:	e3a00000 	mov	r0, #0	; 0x0
  524200:	eaffff84 	b	524018 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb+0x24>
  524204:	00845dd0 	.word	0x00845dd0
  524208:	00821578 	.word	0x00821578
  52420c:	0089f994 	.word	0x0089f994
  524210:	00821540 	.word	0x00821540
  524214:	00827a34 	.word	0x00827a34
  524218:	0082a378 	.word	0x0082a378
  52421c:	008214f4 	.word	0x008214f4
  524220:	008214dc 	.word	0x008214dc
  524224:	008214c0 	.word	0x008214c0
  524228:	008214b0 	.word	0x008214b0
  52422c:	008214ac 	.word	0x008214ac
  524230:	00821484 	.word	0x00821484
  524234:	00821468 	.word	0x00821468
  524238:	00899b34 	.word	0x00899b34
  52423c:	00821444 	.word	0x00821444
  524240:	00965ad0 	.word	0x00965ad0
