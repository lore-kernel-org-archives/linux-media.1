Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692044;
	b=VCttK5UVf9wfXJlhqX5Ccgyji0KhabSiWbyooQUnEIN+j74FMyHkNOt8U3I+TaG0jqgd
	 frvOOqHUSKmg3K/+n5IfMRNmiGbzVEiXwKjh067nMOITm+HovYNMv5XJMtk2r86AAUaRR
	 pxFttoFaBZ50P3tWE8AqgvKERgZpmvdMwOVrgn/snPaVw3u6X11D5XEbSxcXDSLQrwa1G
	 LYILNEhHTAkQD0+GOBr6d4pvmmBgVPWH1fs0jUn5/YLqTS0KyfAiA3xsCVs6zE9gyU8pQ
	 XdmALFRWiwlW4YIejUhS0F1nOST5yjmBxnld0/hjbK97i7AUDlKEJqkwSLw2Pkfc5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692044;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9JEfLyKt9YjLi86M4HhkTKN8grPYQG5PLGizWr01yB8=;
	b=JIpfeiQ2W/Y3BXHwoL/M7hnh1D01V6GEUCN6CiisAdxO+7CqtpW3LcYhmuxbQk8ULXEZ
	 vjwNSXJ+3W51yJMECovgFG3a6P02PKtX30h3fJslsJnmj46ukwSDh9hhvTFgZPKZi3ui/
	 2SZGcJ7BHznhEPZoXnc0HZsWFYgNS5nvvXz31iuFu7DvFds3krlsU4aojJZ0nVrEgWATC
	 nDBeWH3+sQQ5NDIf+zQ8RW/lU2Wr8xIZFW9QBTNMhdWR45KhTDGst7XVc7UKKNwarRS0V
	 Ef/an55OFqVlq4HK8k/cXXFO6PMc147dCELWZhFJbSoSgYBSkg3Y9+5SGsyJ2DwTmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3876A606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 04:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3876A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-59484ac6899so1530722b6e.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 20:40:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692043; x=1799296843;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JEfLyKt9YjLi86M4HhkTKN8grPYQG5PLGizWr01yB8=;
        b=0KPo+Te4LfPlw0fcqt+K7b2e7ZUc7fvwkEurPZfKBjZHPk0dcdM4cLQ07RBwFdHNrH
         8r6vSTvGHlWIRPkkfe5hw4/etYxExfajka0q98BqnTWzIoF+zobFdnvcRVNb/qk8UBVe
         rwON++ouPOHZ9ZhzM20TkYUZZqYt6LZK7K6ucRTitrvBXS9P2mmjarZWadimwqA0mHyr
         SGUqL8G99HsWA951QAi4atHC+IX3/O/RtezoIraPDoTnAA0CyrjxZnBdXfuGS9B1dLfD
         shsWXncSFFALKZO9ORFyhsChIDmUsBBN4HSBOrUAMmEdVbQkfpfKeqLj8J9kXdM80fT0
         24Ug==
X-Forwarded-Encrypted: i=1; AL+hErHL3O924KuYBVh+YzNoeznR1gsu2lox+8VEB2EBOCMFvmoDV5htWKbJEgrJqwnGDrIjJuhX9DJq6z8CIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGu+zCOzlCAZz6NMaYEVtE+b90fG9BLSBd6NZi8BsoFmToz+Ulr
	X3EJfBBHkAprO5Rqv/ghOpfUmhnLx/3a2P1/158hTOjwH7X+2spHUqwfC1FGjETI7Azuybex8k3
	Dqcz6caUpMub91qoaYDWsG/OO+3kbO9WpkKMw7yBsV2gagmzwcMBJYaBfZFw=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1302:b0:580:34f2:7f6c with SMTP id
 5614622812f47-5899ebd3af2mr24102431b6e.61.1798692043230; Wed, 30 Dec 2026
 20:40:43 -0800 (PST)
Date: Wed, 30 Dec 2026 20:40:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35dccb.c414113d.21e78.136e.GAE@google.com>
Subject: [syzbot] [media?] KASAN: slab-use-after-free Write in usb_free_urb (2)
From: syzbot <syzbot+322c481fe67fc76753f1@syzkaller.appspotmail.com>
To: crope@iki.fi, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab@kernel.org, mchehab@redhat.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1608dfbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e5f22949337dd194
dashboard link: https://syzkaller.appspot.com/bug?extid=322c481fe67fc76753f1
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15ae5b65580000

The issue was bisected by AI to:

commit 6e3a5daa6ee7a0eae3b2161ed4783fee547654c2
Author: Antti Palosaari <crope@iki.fi>
Date:   Fri Jun 15 03:29:36 2012 +0000

    [media] dvb_usb_v2: try to remove all adapters on exit

reasoning:      https://syzkaller.appspot.com/ai_job?id=d033ac97-d433-4d1f-97dd-6db3f5d62452

AI-generated root cause summary:
In drivers/media/usb/dvb-usb-v2/usb_urb.c, usb_urb_alloc_isoc_urbs() frees
previously allocated URBs on usb_alloc_urb() failure without resetting
stream->urbs_initialized to 0 or clearing the freed entries in
stream->urb_list[]. Consequently, when the probe error path calls
usb_urb_free_urbs() via dvb_usbv2_exit() -> usb_urb_exitv2(), it iterates over
the stale stream->urbs_initialized count and calls usb_free_urb() on the
already-freed struct urb objects, causing a slab-use-after-free write on
urb->kref (at offset 0 of the freed kmalloc-1k object). The sibling function
usb_urb_alloc_bulk_urbs() contains the exact same bug on its error path.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=322c481fe67fc76753f1

AI patch candidate, your feedback is welcome:
media: dvb-usb-v2: fix double free of URBs on allocation failure
https://lore.kernel.org/all/8949190a-ce6a-4aa2-a29f-46343ea4ed05@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+322c481fe67fc76753f1@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6e3a5daa6ee7 ("[media] dvb_usb_v2: try to remove all adapters on exit")

R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc8c4ee740
R13: 0000000000000004 R14: 00000000c0105512 R15: 00007ffc8c4ee720
 </TASK>
==================================================================
BUG: KASAN: slab-use-after-free in instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
BUG: KASAN: slab-use-after-free in atomic_fetch_sub_release include/linux/atomic/atomic-instrumented.h:400 [inline]
BUG: KASAN: slab-use-after-free in __refcount_sub_and_test include/linux/refcount.h:389 [inline]
BUG: KASAN: slab-use-after-free in __refcount_dec_and_test include/linux/refcount.h:432 [inline]
BUG: KASAN: slab-use-after-free in refcount_dec_and_test include/linux/refcount.h:450 [inline]
BUG: KASAN: slab-use-after-free in kref_put include/linux/kref.h:64 [inline]
BUG: KASAN: slab-use-after-free in usb_free_urb+0x24/0x120 drivers/usb/core/urb.c:96
Write of size 4 at addr ffff888014af2000 by task syz-executor163/5665

CPU: 0 UID: 0 PID: 5665 Comm: syz-executor163 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:-1 [inline]
 kasan_check_range+0x264/0x2c0 mm/kasan/generic.c:200
 instrument_atomic_read_write include/linux/instrumented.h:112 [inline]
 atomic_fetch_sub_release include/linux/atomic/atomic-instrumented.h:400 [inline]
 __refcount_sub_and_test include/linux/refcount.h:389 [inline]
 __refcount_dec_and_test include/linux/refcount.h:432 [inline]
 refcount_dec_and_test include/linux/refcount.h:450 [inline]
 kref_put include/linux/kref.h:64 [inline]
 usb_free_urb+0x24/0x120 drivers/usb/core/urb.c:96
 usb_urb_free_urbs+0x248/0x3e0 drivers/media/usb/dvb-usb-v2/usb_urb.c:128
 usb_urb_exitv2+0x2c/0x1d0 drivers/media/usb/dvb-usb-v2/usb_urb.c:349
 dvb_usbv2_adapter_stream_exit drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:239 [inline]
 dvb_usbv2_adapter_exit drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:829 [inline]
 dvb_usbv2_exit+0x1be/0xb80 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:844
 dvb_usbv2_probe+0x4bb/0x3950 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:994
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 proc_ioctl+0x409/0x660 drivers/usb/core/devio.c:2370
 proc_ioctl_default+0xc4/0x110 drivers/usb/core/devio.c:2405
 usbdev_do_ioctl drivers/usb/core/devio.c:2769 [inline]
 usbdev_ioctl+0x139d/0x21a0 drivers/usb/core/devio.c:2829
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f0269675aeb
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007ffc8c4ee6a0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000043 RCX: 00007f0269675aeb
RDX: 00007ffc8c4ee730 RSI: 00000000c0105512 RDI: 0000000000000004
RBP: 0000000000000005 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc8c4ee740
R13: 0000000000000004 R14: 00000000c0105512 R15: 00007ffc8c4ee720
 </TASK>

Allocated by task 5665:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:268 [inline]
 __do_kmalloc_node mm/slub.c:5601 [inline]
 __kmalloc_noprof+0x366/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 usb_alloc_urb+0x46/0x150 drivers/usb/core/urb.c:75
 usb_urb_alloc_isoc_urbs+0x101/0xa40 drivers/media/usb/dvb-usb-v2/usb_urb.c:172
 dvb_usbv2_adapter_stream_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:231 [inline]
 dvb_usbv2_adapter_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:798 [inline]
 dvb_usbv2_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:867 [inline]
 dvb_usbv2_probe+0xe26/0x3950 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:982
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 proc_ioctl+0x409/0x660 drivers/usb/core/devio.c:2370
 proc_ioctl_default+0xc4/0x110 drivers/usb/core/devio.c:2405
 usbdev_do_ioctl drivers/usb/core/devio.c:2769 [inline]
 usbdev_ioctl+0x139d/0x21a0 drivers/usb/core/devio.c:2829
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 5665:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:240 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kfree+0x1c7/0x650 mm/slub.c:7014
 usb_urb_alloc_isoc_urbs+0x927/0xa40 drivers/media/usb/dvb-usb-v2/usb_urb.c:177
 dvb_usbv2_adapter_stream_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:231 [inline]
 dvb_usbv2_adapter_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:798 [inline]
 dvb_usbv2_init drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:867 [inline]
 dvb_usbv2_probe+0xe26/0x3950 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c:982
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 proc_ioctl+0x409/0x660 drivers/usb/core/devio.c:2370
 proc_ioctl_default+0xc4/0x110 drivers/usb/core/devio.c:2405
 usbdev_do_ioctl drivers/usb/core/devio.c:2769 [inline]
 usbdev_ioctl+0x139d/0x21a0 drivers/usb/core/devio.c:2829
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888014af2000
 which belongs to the cache kmalloc-1k of size 1024
The buggy address is located 0 bytes inside of
 freed 1024-byte region [ffff888014af2000, ffff888014af2400)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x14af0
head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0xfff00000000040(head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000040 ffff88801c841dc0 dead000000000100 dead000000000122
raw: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
head: 00fff00000000040 ffff88801c841dc0 dead000000000100 dead000000000122
head: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
head: 00fff00000000002 ffffffffffffff01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000004
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 2, migratetype Unmovable, gfp_mask 0xd2040(__GFP_IO|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5001, tgid 5001 (S35iptables), ts 57093265727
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
 tomoyo_supervisor+0x35f/0x1550 security/tomoyo/common.c:2232
 tomoyo_audit_env_log security/tomoyo/environ.c:37 [inline]
 tomoyo_env_perm+0x151/0x1f0 security/tomoyo/environ.c:64
 tomoyo_environ security/tomoyo/domain.c:673 [inline]
 tomoyo_find_next_domain+0x1332/0x1a90 security/tomoyo/domain.c:889
 tomoyo_bprm_check_security+0x11b/0x180 security/tomoyo/tomoyo.c:102
 security_bprm_check+0x85/0x240 security/security.c:859
 search_binary_handler fs/exec.c:1781 [inline]
 exec_binprm fs/exec.c:1823 [inline]
 bprm_execve+0x82d/0x1500 fs/exec.c:1878
 do_execveat_common+0x99f/0xbd0 fs/exec.c:1974
page last free pid 16 tgid 16 ts 56782381531 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2991
 __tlb_remove_table_free mm/mmu_gather.c:236 [inline]
 tlb_remove_table_rcu+0x85/0x100 mm/mmu_gather.c:297
 rcu_do_batch kernel/rcu/tree.c:2651 [inline]
 rcu_core+0x92e/0x1230 kernel/rcu/tree.c:2920
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 run_ksoftirqd+0x36/0x60 kernel/softirq.c:1141
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Memory state around the buggy address:
 ffff888014af1f00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888014af1f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888014af2000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff888014af2080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888014af2100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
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
