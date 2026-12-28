Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420616;
	b=yr2IATslZ/oembSqSTS8J4c+kj5nLfTaMQwRVtid32GTIdQTzUIMLwY2MCKhUFrjvMqm
	 FUybzhZZlqhy1SY8gzQM3FUruS2isioTZj3Y+3SAkmUk8Rhtp/vecN5Bn3V8+KFjIKDos
	 4go9t/c3v3iPQpTkYqXlGBkKxxmAsett48AB/qSPYzzh8XZEQiX7gIiPr/RQtu1CaBbbK
	 CMi61XamYE3POQPqKRnbI4KQ0CC0vcJq7frBeAQJziv+YA492dCnztkYo9VZQs+PtP6eP
	 kFdt2mp5d3dy9lp1y0FEtQ0o0qIMK7kIOMYQf44YF+KVNvLi08oAYe1G6PuiP4jzCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420616;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=XVkRxiFajSzAxeh1FuA80agHkePje1NDyPNAV5myqig=;
	b=SmLYQUGYJkzao8HcHuvcb6wbVP5Ql6epYP1AcLK9NHafMGMjzMDNL/0Pwsj/vLjvIazQ
	 WfKXk0n+0HMBKPzgvGS5ReYU0AKy8X+0xDhIKhdTkntjXpddl/smwRJScd1dtPDl902Xn
	 Bog0Y6io64pwwl6MMTC3agQ74rkvd75U2AyePMbHAe9a6Sbf0SZ9yT+OFpVQ1DfP2qodS
	 6lEhft3Of3Oiw7hUG08Vjd29YRP2vq0Pxk8gQbFjok5iZxnc577oT7mrmty+RBvk89Gda
	 6m9eB05jnZfWUor6zNRJbH6YRzGLIpbPGanQXAbaVHTdT11KMvjUY8AKMN7/S2irf4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403D7606A32A
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403D7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so1923964b6e.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 17:16:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798420615; x=1799025415;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVkRxiFajSzAxeh1FuA80agHkePje1NDyPNAV5myqig=;
        b=PSM2G2CeNqt9roctv7ihIlpfvJAjLGYci+vhWt186lK3rsMUfFpTjHb/dcXSGKBnAV
         H7QAOY9EOjYhPuJBmCIdmmDO8mlyw4TKWdLB/dYv7PiWQkXaKabLU8jWfFR/mSn+bR12
         Gyxnb4on8bPdnAMVWAauNzIseoMBQbnOL4slZcLUP/lUfwxF5jaUstCk74M7vb71NrvR
         ohnHyVYifphy2qyI7WM94/LqRRlEaI9YPQvTG/HxlIXnwEPKprldW0869Lv2Ceyqlzp5
         UJmO9JJkS3vg+XCTkK+sihyHRxLtU8cCZN05sgrJIhz0cphC+Mok6KJD73xyFF/IhBaR
         JdWw==
X-Forwarded-Encrypted: i=1; AL+hErFISLxKfyIyG4bEFx5n+XZwRp56KdmzZNw+eLxADAWw/LRAv2OtC6Kh3+yE2vRTiwt3e8OfEc+xgj8ebw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGopC+NSm4h8tdXiRrpR1PGHlZ71R6C+SsROQEErF1hkrhtOuqS
	ZWxtRo9B1WN/PgAK8aLK9NvN/tLBiMZFKMthbRdHceWonR2VK74NuTz5lVb6jUUZ0ASGWhyPR7D
	7PxDBa1XtXeWAuZx4fRTbrz4xmnW43Y7Yxj08nqmcrC/mNX7LIoHHN1bbYLs=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10cc:b0:588:9171:c770 with SMTP id
 5614622812f47-5899dccf411mr15538343b6e.34.1798420615280; Sun, 27 Dec 2026
 17:16:55 -0800 (PST)
Date: Sun, 27 Dec 2026 17:16:55 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31b887.4c78ddbf.218105.0011.GAE@google.com>
Subject: [syzbot] [media?] KASAN: slab-out-of-bounds Read in __dynamic_dev_dbg
From: syzbot <syzbot+38c91c605283b2f986a2@syzkaller.appspotmail.com>
To: dakr@kernel.org, driver-core@lists.linux.dev, gregkh@linuxfoundation.org, 
	johan@kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab+huawei@kernel.org, rafael@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       linux-next
console+strace: https://syzkaller.appspot.com/x/log.txt?x=16ad7fbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=6f08896d5db00402
dashboard link: https://syzkaller.appspot.com/bug?extid=38c91c605283b2f986a2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=14df40ed580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1300d8ed580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/3ecc00009d0a/disk-742bc5bf.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/06d6da7a16d3/vmlinux-742bc5bf.xz
kernel image: https://storage.googleapis.com/syzbot-assets/cf64bb1f3739/bzImage-742bc5bf.xz

The issue was bisected by AI to:

commit 60f0618d157b8c8bf1d09d4a6e10070a0b580160
Author: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Date:   Mon Jun 14 08:43:24 2021 +0000

    media: dvb-core: frontend: make GET/SET safer

reasoning:      https://syzkaller.appspot.com/ai_job?id=f1b18524-4898-4eae-93a6-c2543552b624

AI-generated root cause summary:
In `dtv_property_process_get()`
(`drivers/media/dvb-core/dvb_frontend.c:1595-1598`), a `dev_dbg()` call prints
`tvp->u.buffer.data` using `%*ph` with the raw, userspace-controlled
`tvp->u.buffer.len` instead of the sanitized local variable `len`. For scalar
properties (e.g., `DTV_FREQUENCY` through `DTV_LNA`), the function writes only
`tvp->u.data` and leaves `tvp->u.buffer.len` untouched from the
`memdup_array_user()` copy. `hex_string()` (`lib/vsprintf.c:1203-1219`) caps
positive widths at 64 bytes, which exceeds the 60 bytes (native `struct
dtv_property`, 76 bytes) or 56 bytes (compat `struct compat_dtv_property`, 72
bytes) remaining from `u.buffer.data` (offset 16) to the end of the struct. When
triggered on the last element of the `tvp` array, this causes a 4-byte (native)
or 8-byte (compat) slab-out-of-bounds read past the end of the allocated buffer.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=38c91c605283b2f986a2

AI patch candidate, your feedback is welcome:
media: dvb-core: fix OOB read in dtv_property_process_get() debug log
https://lore.kernel.org/all/ccfa5273-c8d1-4df7-a35c-1fe559a3eb39@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+38c91c605283b2f986a2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 60f0618d157b ("media: dvb-core: frontend: make GET/SET safer")

i2c i2c-0: dvb_get_property: properties.num = 5
i2c i2c-0: dvb_get_property: properties.props = 0000200000000a80
i2c i2c-0: dtv_property_process_get: GET cmd 0x00000016 (DTV_ISDBT_SB_SEGMENT_COUNT) len 0: 
i2c i2c-0: dtv_property_process_get: GET cmd 0x0000002f (DTV_ATSCMH_NOG) len 32: 00 00 00 00 62 1c 77 14 53 7e 2f bd d5 75 6c d0 01 fb e9 6f 40 06 23 42 7d 72 df 4b e9 7a 4b a5
i2c i2c-0: dtv_property_process_get: GET cmd 0x00000031 (DTV_ATSCMH_SGN) len 0: 
i2c i2c-0: dtv_property_process_get: GET cmd 0x0000002b (DTV_DVBT2_PLP_ID_LEGACY) len 0: 
==================================================================
BUG: KASAN: slab-out-of-bounds in hex_string+0x419/0x520 lib/vsprintf.c:1215
Read of size 1 at addr ffff88807f1d517c by task syz-executor338/5663

CPU: 1 UID: 0 PID: 5663 Comm: syz-executor338 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 hex_string+0x419/0x520 lib/vsprintf.c:1215
 pointer+0x38a/0xe10 lib/vsprintf.c:2554
 vsnprintf+0x626/0xef0 lib/vsprintf.c:2959
 va_format lib/vsprintf.c:1731 [inline]
 pointer+0x971/0xe10 lib/vsprintf.c:2583
 vsnprintf+0x626/0xef0 lib/vsprintf.c:2959
 vscnprintf+0x41/0x90 lib/vsprintf.c:3024
 printk_sprint+0x31/0x480 kernel/printk/printk.c:2222
 vprintk_store+0x74f/0xd90 kernel/printk/printk.c:2364
 vprintk_emit+0x192/0x5f0 kernel/printk/printk.c:2455
 dev_vprintk_emit+0x338/0x400 drivers/base/core.c:5024
 dev_printk_emit+0xee/0x140 drivers/base/core.c:5035
 __dynamic_dev_dbg+0x211/0x2e0 lib/dynamic_debug.c:952
 dtv_property_process_get+0x4263/0x4480 drivers/media/dvb-core/dvb_frontend.c:1595
 dvb_get_property drivers/media/dvb-core/dvb_frontend.c:2397 [inline]
 dvb_frontend_handle_ioctl drivers/media/dvb-core/dvb_frontend.c:2478 [inline]
 dvb_frontend_do_ioctl+0x1d27/0x4290 drivers/media/dvb-core/dvb_frontend.c:2101
 dvb_usercopy+0x199/0x2e0 drivers/media/dvb-core/dvbdev.c:996
 dvb_frontend_ioctl+0x59/0x80 drivers/media/dvb-core/dvb_frontend.c:2115
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007fbb1a6c1309
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffc4cbc2048 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007fbb1a6c1309
RDX: 0000200000000c00 RSI: 0000000080106f53 RDI: 0000000000000004
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000006
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007fbb1a753c40 R15: 0000000000000002
 </TASK>

Allocated by task 5663:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:268 [inline]
 __do_kmalloc_node mm/slub.c:5601 [inline]
 __kmalloc_node_track_caller_noprof+0x4af/0x720 mm/slub.c:5732
 memdup_user+0x2b/0xd0 mm/util.c:221
 memdup_array_user include/linux/string.h:51 [inline]
 dvb_get_property drivers/media/dvb-core/dvb_frontend.c:2380 [inline]
 dvb_frontend_handle_ioctl drivers/media/dvb-core/dvb_frontend.c:2478 [inline]
 dvb_frontend_do_ioctl+0x11a6/0x4290 drivers/media/dvb-core/dvb_frontend.c:2101
 dvb_usercopy+0x199/0x2e0 drivers/media/dvb-core/dvbdev.c:996
 dvb_frontend_ioctl+0x59/0x80 drivers/media/dvb-core/dvb_frontend.c:2115
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff88807f1d5000
 which belongs to the cache kmalloc-512 of size 512
The buggy address is located 0 bytes to the right of
 allocated 380-byte region [ffff88807f1d5000, ffff88807f1d517c)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff88807f1d6800 pfn:0x7f1d4
head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0xfff00000000240(workingset|head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000240 ffff88801cc41c80 ffff88801cc407c8 ffffea000075e510
raw: ffff88807f1d6800 000000000010000f 00000000f5000000 0000000000000000
head: 00fff00000000240 ffff88801cc41c80 ffff88801cc407c8 ffffea000075e510
head: ffff88807f1d6800 000000000010000f 00000000f5000000 0000000000000000
head: 00fff00000000002 ffffffffffffff01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000004
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 2, migratetype Unmovable, gfp_mask 0xd2040(__GFP_IO|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5010, tgid 5010 (S10udev), ts 22923864646
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1893
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1901
 get_page_from_freelist+0x2529/0x2570 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5577
 alloc_slab_page mm/slub.c:3432 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3547
 new_slab mm/slub.c:3598 [inline]
 refill_objects+0x339/0x3e0 mm/slub.c:7632
 refill_sheaf mm/slub.c:2962 [inline]
 __pcs_replace_empty_main+0x2d2/0x6c0 mm/slub.c:4871
 alloc_from_pcs mm/slub.c:4947 [inline]
 slab_alloc_node mm/slub.c:5081 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x47e/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 tomoyo_init_log+0x1a6b/0x1f60 security/tomoyo/audit.c:273
 tomoyo_supervisor+0x35f/0x1550 security/tomoyo/common.c:2233
 tomoyo_audit_path_number_log security/tomoyo/file.c:239 [inline]
 tomoyo_path_number_perm+0x463/0x5f0 security/tomoyo/file.c:739
 security_file_ioctl+0xc3/0x2a0 security/security.c:2567
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0x47/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
page last free pid 1 tgid 1 ts 20504988723 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 free_pages_prepare+0x9eb/0xaf0 mm/page_alloc.c:1480
 __free_contig_range_common+0x174/0x340 mm/page_alloc.c:7230
 destroy_args+0x4e5/0x570 mm/debug_vm_pgtable.c:993
 debug_vm_pgtable+0x3f8/0x410 mm/debug_vm_pgtable.c:1368
 do_one_initcall+0x1e5/0x720 init/main.c:1424
 do_initcall_level+0x10a/0x1a0 init/main.c:1486
 do_initcalls+0x70/0xe0 init/main.c:1502
 kernel_init_freeable+0x29d/0x3e0 init/main.c:1740
 kernel_init+0x22/0x1d0 init/main.c:1630
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Memory state around the buggy address:
 ffff88807f1d5000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ffff88807f1d5080: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>ffff88807f1d5100: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 04
                                                                ^
 ffff88807f1d5180: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff88807f1d5200: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
