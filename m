Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102417;
	b=DH2bYRcx/RZ7s17FcfyVoqL08rRIy0PdhQWhpsN0i4hYvFCEzsRiJtKoeeLUKcVJhAkb
	 gYoUyW2pgFMNxPFHj0kW097Jfa1GqGynZ1D2BU2tJW28n4IYIOBt8FQvzHrpnAWVPD1IG
	 4TZQTj0ffQ//39OuikefeFJejboOdA+EQPaU1BpBvSWwkDo8hfnSkf+3OPgx6H/FK8xi6
	 pwQUwD6yR3kN69UhtNkt+jQ3MbJkp/WWeRCagqYVS7LodLW9CVF2QltPU1BvzYEw0G26D
	 e7Bt+AANOYcHsVjg2YSRLNjn6mzVvowWe1gpfMNtp/J5K37yKbTIvNwbRjM8215z7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=CNrHhwtTozNNfQOK1j5vegDBNvo7ZwvuROSxaMTdm5s=;
	b=f0eS2/QthxVVqV12z96lLnPsr4Ealn9dOZKuMX5I0P0TADyhGSJ/iN7Qwzw28QiIGK6u
	 vbR8P9NGAFhvgj028ImRekvGmcmyfijRzv9RdluU6Z4oCUup1ZrLgVEQGqfSEwZkpFl6G
	 7hd4Pr5g0V7GxdU+D2Pio0PDqO1N122TiZXOOxxbvSUMw3RdechBEleFnxMfLfZNOAjuJ
	 8XtNiF9dBzZqJE+P4Gg8tvXnkFKHN7pQ8wNqHc0b6btfmO8RsdEFB7yzDq/7W4Aq2ZiBR
	 sX7eHthQ4LnzJrLYSItae5JF68bKySN75Z97+avyW6XZPP51g/HepMBZG41QhLBmKEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2970606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 08:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2970606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804343488cso3242164b6e.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 00:53:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102416; x=1798707216;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CNrHhwtTozNNfQOK1j5vegDBNvo7ZwvuROSxaMTdm5s=;
        b=bUJ0oX/pUmEB4/sd9nL8Msjn8OmvlAj4q2uqdwIvXnWz/DDw+YD5MxHFdTkGrbNqPl
         2RzsGJg3gPz2/WSDj2WeSZmmlaB03yoVkfyFBcato43thQx2KKLGLqZ7lOEG6+tF5KH0
         cM9GfGKsOzrHpMSMLcJv0yMjtiV8c2H3ybwj8la5DGwme0YDFl6PitPK0nk+NiipU9Iy
         YWTK2oBB6ttxvEMZSxCA0CxBuUpEY3zh9Fr20KLEw+Zloue7+G+tZ+rsG6BcQu2ZQbFq
         fsx3Z2SgCoV1JdlfCZ+dNuJv3WCcB9GHldNPh2aQqQKrCFaCcJMJY/kqH+CYbw40FiQI
         Aa9Q==
X-Forwarded-Encrypted: i=1; AL+hErFcBrRFGdvGhSrC0RzbhBbNvOJScvPZATeGekwSbtdZFsbb2hxErA9IE2RaaY23jA1tbI+iTUg+or0k2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRENslYgwJN1aiR6Q+uKskl6lCV1H8yhTRMEIvGft8hvZK0OFX
	PBiuT/eMgyiQdR/lNoPAc821aLIUnAme+8X3S3ZMZUwuZNHdKXTgZbAahgqXN+0AqodnX4d1fyz
	cmCKoI3oS+nnQdMWypr3XkvPkQpIFASRKCsiI+7c4EWYPv141wT3wRGHVq/g=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:e89:b0:56d:3258:bafe with SMTP id
 5614622812f47-589299372f0mr5878745b6e.6.1798102415964; Thu, 24 Dec 2026
 00:53:35 -0800 (PST)
Date: Thu, 24 Dec 2026 00:53:35 -0800
In-Reply-To: <6b2cd2cc.eb87b31e.378437.001b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cdd8f.2b5b5d80.356c7.0a22.GAE@google.com>
Subject: Re: [syzbot] [media?] KMSAN: uninit-value in dvb_register_frontend
From: syzbot <syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com>
To: darron@kewl.org, hverkuil+cisco@kernel.org, hverkuil@kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, mchehab@kernel.org, 
	mchehab@redhat.com, ribalda@chromium.org, stoth@linuxtv.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=153cda87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=de61d8634de82280b12d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=173ea7b5580000

The issue was bisected by AI to:

commit 363c35fc448943c3d6121332d28bcda2d2fbf87c
Author: Steven Toth <stoth@linuxtv.org>
Date:   Sat Oct 11 14:05:50 2008 +0000

    V4L/DVB (9222): S2API: Add Multiple-frontend on a single adapter support.

reasoning:      https://syzkaller.appspot.com/ai_job?id=ddb3e3f3-7bd8-453e-a8c0-0e6a0a0c3f10

AI-generated root cause summary:
ttusbdecfe_dvbt_attach() (and identically ttusbdecfe_dvbs_attach()) in
drivers/media/usb/ttusb-dec/ttusbdecfe.c allocates struct ttusbdecfe_state
(which embeds struct dvb_frontend frontend) using kmalloc_obj() instead of
kzalloc_obj(), leaving most fields of state->frontend uninitialized. The attach
functions only populate frontend.ops and frontend.demodulator_priv, and
dvb_register_frontend() only initializes refcount, dvb, frontend_priv, and the
pre-strength portion of dtv_property_cache, leaving id, exit, tuner_priv,
sec_priv, analog_demod_priv, callback, and the eight struct dtv_fe_stats fields
in dtv_property_cache uninitialized. When dvb_register_frontend() logs the
registration message at line 3070, it reads the uninitialized fe->id, triggering
the KMSAN uninit-value report. The same uninitialized allocation also exposes
the eight uninitialized struct dtv_fe_stats fields (296 bytes from kmalloc-2k)
to userspace via the FE_GET_PROPERTY ioctl.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=de61d8634de82280b12d

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 363c35fc4489 ("V4L/DVB (9222): S2API: Add Multiple-frontend on a single adapter support.")

usb 1-1: New USB device found: idVendor=0b48, idProduct=1008, bcdDevice=1.00
usb 1-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
dvbdev: DVB: registering new adapter (DEC2000-t)
=====================================================
BUG: KMSAN: uninit-value in dvb_register_frontend+0x71e/0x770 drivers/media/dvb-core/dvb_frontend.c:3070
 dvb_regi
 dvb_register_frontend+0x71e/0x770 drivers/media/dvb-core/dvb_frontend.c:3070
 ttusb_dec_probe+0x2c79/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1695
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 dvb_register_frontend+0x717/0x770 drivers/media/dvb-core/dvb_frontend.c:3072
 ttusb_dec_probe+0x2c79/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1695
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __kmalloc_cache_noprof+0x51f/0x1100 mm/slub.c:5746
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 ttusbdecfe_dvbt_attach+0x5d/0x1b0 drivers/media/usb/ttusb-dec/ttusbdecfe.c:201
 ttusb_dec_probe+0x2279/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1686
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

CPU: 0 UID: 0 PID: 5913 Comm: kworker/0:4 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
=====================================================
