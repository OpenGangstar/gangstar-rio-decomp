/* _ZN10SpawnPoint12setSpawnTypeEii
 * SpawnPoint::setSpawnType(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3622
 * Address: 0x004c0fd4  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 3622
 * Status: analysis listing
 */

004c0fd4 <_ZN10SpawnPoint12setSpawnTypeEii>:
  4c0fd4:	e59f30d0 	ldr	r3, [pc, #208]	; 4c10ac <_ZN10SpawnPoint12setSpawnTypeEii+0xd8>
  4c0fd8:	e241c001 	sub	ip, r1, #1	; 0x1
  4c0fdc:	e580208c 	str	r2, [r0, #140]
  4c0fe0:	e5801088 	str	r1, [r0, #136]
  4c0fe4:	e08f3003 	add	r3, pc, r3
  4c0fe8:	e35c0004 	cmp	ip, #4	; 0x4
  4c0fec:	908ff10c 	addls	pc, pc, ip, lsl #2
  4c0ff0:	ea000004 	b	4c1008 <_ZN10SpawnPoint12setSpawnTypeEii+0x34>
  4c0ff4:	ea000010 	b	4c103c <_ZN10SpawnPoint12setSpawnTypeEii+0x68>
  4c0ff8:	ea000016 	b	4c1058 <_ZN10SpawnPoint12setSpawnTypeEii+0x84>
  4c0ffc:	ea00001c 	b	4c1074 <_ZN10SpawnPoint12setSpawnTypeEii+0xa0>
  4c1000:	ea000022 	b	4c1090 <_ZN10SpawnPoint12setSpawnTypeEii+0xbc>
  4c1004:	ea000005 	b	4c1020 <_ZN10SpawnPoint12setSpawnTypeEii+0x4c>
  4c1008:	e59f20a0 	ldr	r2, [pc, #160]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c100c:	e7933002 	ldr	r3, [r3, r2]
  4c1010:	e5803090 	str	r3, [r0, #144]
  4c1014:	e5933008 	ldr	r3, [r3, #8]
  4c1018:	e5803094 	str	r3, [r0, #148]
  4c101c:	e12fff1e 	bx	lr
  4c1020:	e59f2088 	ldr	r2, [pc, #136]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c1024:	e7932002 	ldr	r2, [r3, r2]
  4c1028:	e2823f41 	add	r3, r2, #260	; 0x104
  4c102c:	e5803090 	str	r3, [r0, #144]
  4c1030:	e5933008 	ldr	r3, [r3, #8]
  4c1034:	e5803094 	str	r3, [r0, #148]
  4c1038:	e12fff1e 	bx	lr
  4c103c:	e59f206c 	ldr	r2, [pc, #108]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c1040:	e7932002 	ldr	r2, [r3, r2]
  4c1044:	e2823034 	add	r3, r2, #52	; 0x34
  4c1048:	e5803090 	str	r3, [r0, #144]
  4c104c:	e5933008 	ldr	r3, [r3, #8]
  4c1050:	e5803094 	str	r3, [r0, #148]
  4c1054:	e12fff1e 	bx	lr
  4c1058:	e59f2050 	ldr	r2, [pc, #80]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c105c:	e7932002 	ldr	r2, [r3, r2]
  4c1060:	e2823068 	add	r3, r2, #104	; 0x68
  4c1064:	e5803090 	str	r3, [r0, #144]
  4c1068:	e5933008 	ldr	r3, [r3, #8]
  4c106c:	e5803094 	str	r3, [r0, #148]
  4c1070:	e12fff1e 	bx	lr
  4c1074:	e59f2034 	ldr	r2, [pc, #52]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c1078:	e7932002 	ldr	r2, [r3, r2]
  4c107c:	e282309c 	add	r3, r2, #156	; 0x9c
  4c1080:	e5803090 	str	r3, [r0, #144]
  4c1084:	e5933008 	ldr	r3, [r3, #8]
  4c1088:	e5803094 	str	r3, [r0, #148]
  4c108c:	e12fff1e 	bx	lr
  4c1090:	e59f2018 	ldr	r2, [pc, #24]	; 4c10b0 <_ZN10SpawnPoint12setSpawnTypeEii+0xdc>
  4c1094:	e7932002 	ldr	r2, [r3, r2]
  4c1098:	e28230d0 	add	r3, r2, #208	; 0xd0
  4c109c:	e5803090 	str	r3, [r0, #144]
  4c10a0:	e5933008 	ldr	r3, [r3, #8]
  4c10a4:	e5803094 	str	r3, [r0, #148]
  4c10a8:	e12fff1e 	bx	lr
  4c10ac:	009c44c0 	.word	0x009c44c0
  4c10b0:	000049e8 	.word	0x000049e8
