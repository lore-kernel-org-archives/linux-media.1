Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347515;
	b=YTLQb6a2UOUp5hT2I+f0dliFX9/jGRD89awSk4ZvwH3c3CtzSs4Y35TdqcrBFOTL0hsM
	 FNdjwqGjZItwcHWvRsWcynizJl/r2BcNt57uyrsfPhWrRhIu+oW25R3yv6IC5IoIUdqGt
	 HaCCCcsu6kl7RDxD7vNFPc9CGR+AN/VisgQfWSy+2KWh4Whc+zUYOfdVU3Uz9lgtUbryw
	 qhRUkXH6AI8FNOokEqHlK1XpYR7q5Ln0+4dccb+fe9pEm0jPY6pYI9kWWFzzu1SXtxCPj
	 mcQjVtZL+qTdUH75FbAkahactwsOM0ufdyQykklvjHZN436E9GQTKicY7+ElWrR6cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347515;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fBxbi1tQugWXy7DykBFHuR/dIT+oZ1IJiutTZUMA4Po=;
	b=z0Mg/IWDh9BezE509aCfV+Xet02pQqv0J6uL33jSBFxwqR7pTJGdArxcEHSmr61jcPBc
	 xnWcfczJHfO4+mLPSlLlFZFDL1W0j9DQyJqfQsGreE49JrwO3G9iZ5kap2RG9ikrqZQ8E
	 tQMyhzYhccV6GGu94cTUZSEpC8EzFD7ItvMka6FZd3xk1DDTY4ABC95CYnjzm/E51XkKi
	 g5n84t3vf5v8XzTe+c0N29bGn64E8Pmb+AAO/CFgIVGyI0Cgz8p5EnvqgZs6B2GxdOJLo
	 4aJm8eh0XcYRbFhymYm9+8nIsBRnSbnPDVj+q2aslIouuCZgZb0oB4HBrFf0KndSGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0079E606A31F
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 04:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0079E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so1971244b6e.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 20:58:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798347514; x=1798952314;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBxbi1tQugWXy7DykBFHuR/dIT+oZ1IJiutTZUMA4Po=;
        b=GaO4zStnSTh0zoMxn+GpKmlzgnF/yoH7eCmoU+hKCnTpdCfH9FHqRYsox8tGPP5SLW
         CNMk0EyNtqk5r8xQhP+uICbGpgcRAGirxucSQFFQHDSTyFdv7d2aEnYUR9nfAbHgEVQ1
         h+Z7OYiIIm7DWCml9ifzHL3bHuN23Z/PbffFNwse5Rdi3lKQUNPBqXSDYonc7VInp8XH
         07x4YQQYgAHrjviYQHdMoCNrt48jYS2/dcYFKg/7FIU1VW5eFIaed0qhLxTvUQsmG4z3
         BjGVAy861IaotUUPgs7pDEF5FKxOKzBe0nrBGjmVCjkRkqi/IC8Ks9xpl6UfYOYjsrkN
         ptjg==
X-Forwarded-Encrypted: i=1; AL+hErGi9l3mo9VJ/7y8vauxEGwlWUkCXDAqqfcGfqdqHvzoMnOurDJNhABmh+4wE7OxW5udFzaT/uTJdGXVcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqCE0uGl1e2wi4Is3VJhsNOPI95aQpBW3pgCvh8Gb5k35vFoaa
	xCDqIRn9ZkdCb1Fqzrun1ND/gVbG6GTqqGAMN76uqdygwk6Qck8Kjci3PogNir0mjPhj/UBj2aD
	LrRiQI+rLH2Pm+lXemWdKubhhWN9Oii3xFyI/oYC/nVwYiG3Voba4+ma69RI=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1302:b0:57f:c90:bbbf with SMTP id
 5614622812f47-589a451eef4mr13840539b6e.34.1798347514000; Sat, 26 Dec 2026
 20:58:34 -0800 (PST)
Date: Sat, 26 Dec 2026 20:58:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
Subject: [syzbot] [media?] KASAN: slab-use-after-free Read in __dvb_frontend_open
From: syzbot <syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com>
To: dan.carpenter@linaro.org, hverkuil+cisco@kernel.org, 
	hverkuil-cisco@xs4all.nl, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, mchehab@kernel.org, ribalda@chromium.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       linux-next
console output: https://syzkaller.appspot.com/x/log.txt?x=1536c0ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=f90d88f0a3d2d65f
dashboard link: https://syzkaller.appspot.com/bug?extid=f18b93e4d877e6a4cae8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/48a715f8a468/disk-742bc5bf.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/4e17c5cddb1c/vmlinux-742bc5bf.xz
kernel image: https://storage.googleapis.com/syzbot-assets/efa46464f90b/bzImage-742bc5bf.xz

The issue was bisected by AI to:

commit a2dd235df435a05d389240be748909ada91201d2
Author: Dan Carpenter <dan.carpenter@linaro.org>
Date:   Tue Oct 31 09:53:33 2023 +0000

    media: dvbdev: drop refcount on error path in dvb_device_open()

reasoning:      https://syzkaller.appspot.com/ai_job?id=673aa85d-45a6-4afd-a504-450a880f03ee

AI-generated root cause summary:
In drivers/media/dvb-core/, there is a refcounting mismatch between
dvb_device_open(), dvb_generic_open()/dvb_generic_release(), and
__dvb_frontend_open()'s error path. dvb_device_open() acquires one dvbdev->ref
reference before calling file->f_op->open() and unconditionally calls
dvb_device_put(dvbdev) when open() returns an error, while dvb_generic_open()
does not take a reference but dvb_generic_release() does call
dvb_device_put(dvbdev). When __dvb_frontend_open() fails after
dvb_generic_open() (here because dvb_frontend_start() fails with -EINTR), it
calls dvb_generic_release(), causing a double dvb_device_put() that leaks a
reference per failed open and can prematurely free dvbdev while
dvb_minors[minor] and fepriv->dvbdev still reference it. Once
dvb_generic_release() drops the final reference and frees dvbdev (line 2837),
__dvb_frontend_open() immediately performs a slab-use-after-free read of
dvbdev->users at line 2839, and dvb_device_open() subsequently calls
dvb_device_put() on the freed object at line 113.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=f18b93e4d877e6a4cae8

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")

i2c i2c-0: dvb_frontend_start: failed to start kthread (-4)
==================================================================
BUG: KASAN: slab-use-after-free in __dvb_frontend_open+0xa99/0xca0 drivers/media/dvb-core/dvb_frontend.c:2839
Read of size 4 at addr ffff888028b6143c by task syz.3.912/9758

CPU: 0 UID: 0 PID: 9758 Comm: syz.3.912 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 __dvb_frontend_open+0xa99/0xca0 drivers/media/dvb-core/dvb_frontend.c:2839
 dvb_device_open+0x24f/0x340 drivers/media/dvb-core/dvbdev.c:109
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413
 do_dentry_open+0x80e/0x1360 fs/open.c:1010
 vfs_open_consume+0x4a/0x350 fs/open.c:1141
 do_open fs/namei.c:4973 [inline]
 path_openat+0x1755/0x20e0 fs/namei.c:5138
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f242fb6a4ce
Code: 08 0f 85 a5 a8 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 80 00 00 00 00 48 83 ec 08
RSP: 002b:00007f242ddf5b28 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007f242ddf66c0 RCX: 00007f242fb6a4ce
RDX: 0000000000000002 RSI: 00007f242ddf5c00 RDI: ffffffffffffff9c
RBP: 00007f242ddf5c00 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: cccccccccccccccd
R13: 00007f242fe36228 R14: 00007f242fe36190 R15: 00007fffe639a6b8
 </TASK>

Allocated by task 1:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:268 [inline]
 __kmalloc_cache_noprof+0x31c/0x610 mm/slub.c:5750
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 dvb_register_device+0x309/0x1dd0 drivers/media/dvb-core/dvbdev.c:472
 dvb_register_frontend+0x603/0x900 drivers/media/dvb-core/dvb_frontend.c:3074
 vidtv_bridge_dvb_init drivers/media/test-drivers/vidtv/vidtv_bridge.c:507 [inline]
 vidtv_bridge_probe+0xab2/0x10e0 drivers/media/test-drivers/vidtv/vidtv_bridge.c:580
 platform_probe+0xf9/0x190 drivers/base/platform.c:1515
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __driver_attach+0x34e/0x630 drivers/base/dd.c:1311
 bus_for_each_dev+0x23b/0x2c0 drivers/base/bus.c:383
 bus_add_driver+0x38f/0x6e0 drivers/base/bus.c:834
 driver_register+0x23a/0x320 drivers/base/driver.c:174
 vidtv_bridge_init+0x3d/0x60 drivers/media/test-drivers/vidtv/vidtv_bridge.c:675
 do_one_initcall+0x1e5/0x720 init/main.c:1424
 do_initcall_level+0x10a/0x1a0 init/main.c:1486
 do_initcalls+0x70/0xe0 init/main.c:1502
 kernel_init_freeable+0x29d/0x3e0 init/main.c:1740
 kernel_init+0x22/0x1d0 init/main.c:1630
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Freed by task 9758:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:240 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kfree+0x1c7/0x650 mm/slub.c:7014
 dvb_free_device drivers/media/dvb-core/dvbdev.c:616 [inline]
 kref_put include/linux/kref.h:65 [inline]
 dvb_device_put drivers/media/dvb-core/dvbdev.c:629 [inline]
 dvb_generic_release+0x11d/0x1b0 drivers/media/dvb-core/dvbdev.c:169
 __dvb_frontend_open+0x6e4/0xca0 drivers/media/dvb-core/dvb_frontend.c:2837
 dvb_device_open+0x24f/0x340 drivers/media/dvb-core/dvbdev.c:109
 chrdev_open+0x4d9/0x600 fs/char_dev.c:413
 do_dentry_open+0x80e/0x1360 fs/open.c:1010
 vfs_open_consume+0x4a/0x350 fs/open.c:1141
 do_open fs/namei.c:4973 [inline]
 path_openat+0x1755/0x20e0 fs/namei.c:5138
 do_file_open+0x23e/0x4a0 fs/namei.c:5167
 do_sys_openat2+0x115/0x200 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888028b61400
 which belongs to the cache kmalloc-256 of size 256
The buggy address is located 60 bytes inside of
 freed 256-byte region [ffff888028b61400, ffff888028b61500)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff888028b61000 pfn:0x28b60
head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0xfff00000000240(workingset|head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000240 ffff88801c841b40 ffffea0001e97710 ffffea00008aff90
raw: ffff888028b61000 000000000010000d 00000000f5000000 0000000000000000
head: 00fff00000000240 ffff88801c841b40 ffffea0001e97710 ffffea00008aff90
head: ffff888028b61000 000000000010000d 00000000f5000000 0000000000000000
head: 00fff00000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000002
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 1, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 1, tgid 1 (swapper/0), ts 11132691102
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
 __kmalloc_cache_noprof+0x39e/0x610 mm/slub.c:5746
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 bus_add_driver+0x19d/0x6e0 drivers/base/bus.c:818
 driver_register+0x23a/0x320 drivers/base/driver.c:174
 usb_register_driver+0x1e4/0x390 drivers/usb/core/driver.c:1139
 uvc_init+0x22/0x40 drivers/media/usb/uvc/uvc_driver.c:2854
 do_one_initcall+0x1e5/0x720 init/main.c:1424
 do_initcall_level+0x10a/0x1a0 init/main.c:1486
 do_initcalls+0x70/0xe0 init/main.c:1502
 kernel_init_freeable+0x29d/0x3e0 init/main.c:1740
page_owner free stack trace missing

Memory state around the buggy address:
 ffff888028b61300: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888028b61380: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888028b61400: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                        ^
 ffff888028b61480: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888028b61500: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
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
