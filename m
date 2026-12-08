Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723633;
	b=GS1vpgcRZ+UfBZp/aMV3FJUb+mMQBHrdYCcKIThwheQziSCe7TUDgC+YsoZ3QRPloUmY
	 Xk6AarndJ0Sdluj5mgiZo+4a+vxkHdsJ7I7fESR56nVuWN4Fgmc/5xAg4bgRZDY4onsjM
	 qcmlwlv+DGKihoPvJUs7DtUHUYgSJb2XjQsPvYqq3MEeL0mmDbZLBUCfTwnFET0Owb0W2
	 MqxXbjVINpqvSGu4IB2EadGQzmChGXDw2u+Dky4Iwnh5t/bJzMSh7uiUyRLqdP9jzKKHF
	 AZWJfmIJwc186SNSYl6u7riSbnGSsiAJhWIZxqR1dcCty7Pao5lMYF39T3M5QnPskqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3nG02c7d9eK7JolHT8JXm9/Cx1+G3w3FOaujWqkwqc=;
	b=X17Vt1XL+riZ+cmrk9Q2lgegZZhrTm0qoyUPG1aSvu8MhdxaoMU2dETjuTW+tbgaVVHy
	 uvIF1U2aek210xfsuj36eKkpFwtkzzCB97BTr2wRSA8jEWWxSQw3GMwWrasOXjNgspxNP
	 xbK5OE59nN1/cfotOYXehxTKq80KNaq1vuRwmItXkGqwjdRpb5j9+ggiIRqI/JieeJbYV
	 0xJxIOIKLZkrJiOA1cK9sGOvdIudEmPpM813XqyWrEgn7sLI2WBPEfvyZNB5V9RHP+4p7
	 FUC7PC9FDZiXBXmoUnVtfV34qgD8FEJclBfklW7XJysLbBGm5JYIK8xWcKvZ19qLTUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qE6ZrUI6;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED2C606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 09:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED2C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qE6ZrUI6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so7532715e9.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 01:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723631; x=1797328431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3nG02c7d9eK7JolHT8JXm9/Cx1+G3w3FOaujWqkwqc=;
        b=qE6ZrUI6BFFWVZVuqbUcU9J4ehG3qHHSj/tcosTAs7n0F51Tb7Wr2Sov4rLL8364mh
         vIe7TWb61XNL+cfshoGwNtf0IEAe9nskbA7r09dhmKiY41taAe7Ij40xJBsTon6LCxEm
         gABZPko4aIlpkLhgxNTFtU6b9SZ1DXQgwrcEFnyoPt265hRUAUUKU2JGB2qS89YeP6vi
         U29kVb625cdPdUDsxx6Q+HzD2N8+ZUpEFQT8tnY2Wc53PcyB9J8dfLipg8OJtOiIG9b7
         TASIZwIU5mm/XHrt/G83Pu2G2nWM/gh/VloeEAmnGrijndLdowMbm9rt/BoQ2Jh/iDqZ
         ePIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723631; x=1797328431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3nG02c7d9eK7JolHT8JXm9/Cx1+G3w3FOaujWqkwqc=;
        b=Le9NoT5uEDrizV/Q4Xd3uHIHhpjr2KDyS5pqno1InpFWdMb5jL4GqCyPlbKxybYFHj
         E2dlJkFj9Lmxco9Wk+OoZ1HnHCzMRtSpaE9JwOeH6qri8Nc6rYr1orFTz2RLzXksPyzS
         dHigurc7O2rZ+xupVBXFfV8wEjqWW806Ta8Qou5NDfHleK+IqW71PjCX/ekWBA1FvWD7
         pkgVfV82ulhPzRdTl9icIxjjEfy21Fpp+IYmOECA3ed11Rv3zu85HdB60cxWUDv5DEbv
         kYsYMteTxLEdW8NFqEwO7Oqd+UcZNu3/Pkz6Wax9GJReDWz5vJybU2OuyTz3IyaTPvGQ
         Rm/g==
X-Forwarded-Encrypted: i=1; AL+hErEgC67hXZx6o/GDehy66M1NYZ5/b2gv3+SJ2UWinF9ol5rC9FQ2AfDOfT1+4RV79NdbBKf2pLQmEtCebA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9o5oBBwM9xJh8+0zFRX2CdB+W53yKJgV9dh3GaAav0FyEjpvWC
	36yFmStK3zguORdCCZ1lddUmtdxWPUSSeekRi6T/U7XaPZnHYXPcd7U=
X-Gm-Gg: AZFdTZdPk4N06WulvqiVy7IRTXYmGtqoyK7kzfk5KCBrWdIiHVO9lG1nNUf+GVixQ55
	unjKDZH32I4jiRhYjY2gYCQwlr4E/NC1nYciKQpPgMByusw5DCp3GWUeRMcpTReZ24/ltN1TEb9
	2oIAq4D7j81jgz8LnrSVi6aAq6b9fBUH23xl7t7rhmrCiiyC2PqnVfIgOmTWSK6eardUyUOL3r1
	Nc/FXL8WTT9cxvRwACuQ9DkQ+wh6kh9zxQGoVbNptv3YkqbrQ8v37y/fdHtVbgAMje5PE+lGwrv
	26MJWl17HO7iUuE6FG3BMCWrC45AZbOJXFrOEzAOhlmS9b6kocjns45RFjeqn1zc8l1zpGB0dWl
	CNV91g30y4EycupSCx41dZVZNSFkWyWFE2BtA/rNzcaWuYSQ1E/BORu8pwCBUN5IFS8AGcVLI98
	6mqOh9cXmHuS1XSpjMOZKP9C/msfhXLwT4FummEUfg8ipuAW+c56OSFvEEMojlFR9RJFq5U8VuC
	4TPCczRFKQhACHd5G8/gnw6su5YnAOw3vPl7X9dRQx38JdCH16eFEyxurmB3bcT6GA59QsOfY6l
	MXshhw37I+FX8/gdL346odP9FcwR+pylmV8vAYPR208W2ZjNPM07TC1thrf3IJNGktEajOW14Km
	sM9F55N2t2JbL62LE
X-Received: by 2002:a05:600c:45c3:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc06baf8c8mr42518465e9.8.1796723631162;
        Tue, 08 Dec 2026 01:53:51 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:50 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] media: rkvdec: fix the clk leaks on unbind
Date: Tue,  8 Dec 2026 10:53:37 +0100
Message-ID: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This is v6 of the rkvdec unbind fixes. It answers the sashiko review
of v5: remove() did not wait for a job already running, and patch 3
then cut the clocks under that job.

Patch 1 reorders the V4L2 teardown in remove() and now drains the m2m
jobs before any PM or IOMMU step. Patch 2 is Jonas Karlman's fix for
the clock reference leak on an ordinary unbind, with his authorship.
It is his WIP commit "media: rkvdec: pm runtime dont use autosuspend
before disable and cleanup", reduced to the reorder of the two PM
calls. Patch 3 makes remove() suspend the device also when something
holds a runtime PM usage count, as power/control set to "on" does.

Changes since v5:

 - Patch 1 calls v4l2_m2m_suspend() after unregistering the devices,
   which waits for the running job, then cancels the watchdog and
   disables the IRQ. It keeps the IRQ number in struct rkvdec_dev for
   that. The watchdog is cancelled after the wait, not before: a job
   running at that point was never finished, because the IRQ handler
   finishes a job only if it cancels a pending watchdog. New subject.
 - Patch 1 no longer says that unregistering stops new jobs. An open
   request fd can still queue one, MEDIA_REQUEST_IOC_QUEUE does not
   check that the media device is registered. The drain covers it.
 - Patch 2: the note said I moved pm_runtime_disable() below
   iommu_domain_free(). That order is Jonas's own; the note now says
   what I actually changed. The message also says that the leak hits
   an ordinary unbind of an idle device.
 - Patch 3: v5 said the driver had not resumed the device in the
   probe error path. That was wrong, adding the media devnode resumes
   it. The message now describes the older bug there instead.
 - All three patches carry Fixes: cd33c830448b. In v5 patch 1 had
   none, but the remove() of that commit already freed the m2m device
   with no wait while requests and the watchdog existed.

v4l2_m2m_suspend() waits on the context of the running job without
taking a reference to it, and v4l2_release() frees a context under
req_queue_mutex when the driver supports requests. So remove() holds
req_queue_mutex across the wait. No other driver in drivers/media
takes that mutex in remove(), so please tell me if there is a better
way. The wait is bounded by the watchdog: 2 s for the RK3399 codecs;
on vdpu381 and vdpu383 twice the hardware timeout threshold at the
AXI clock rate, or 2 s if that rate reads 0. An unbind can block that
long. Jobs that are queued but not started are dropped.

What this series does not fix:

 - A file closed or still open after remove() drops req_queue_mutex
   uses freed memory. struct rkvdec_dev is devm-allocated and embeds
   the video, media and V4L2 devices, and the video device release is
   video_device_release_empty(). Every kernel with this driver has
   that.
 - Finishing the last job queues m2m_dev->job_work. The work sees the
   paused queue and returns, but it can still be pending or running
   when v4l2_m2m_release() frees the m2m device, since that is a plain
   kfree() with no cancel_work_sync(). A one-line cancel_work_sync()
   in v4l2_m2m_release() would close it. Would you take that as a
   separate v4l2-core patch, and should it come before this series or
   after?
 - When the run op fails, rkvdec_device_run() finishes the job itself,
   and nothing waits for the rest of that call after the wake-up.
 - The probe error path can run the suspend callback after the driver
   data is cleared, if media_device_register() fails after adding the
   devnode. Patch 3 describes it and leaves it alone; I cannot test it
   without fault injection.
 - The watchdog writes the RK3399 interrupt register on all variants,
   so on vdpu381 and vdpu383 a timed-out job is finished in software
   but the block may not be stopped before the suspend.

Patch 3 uses pm_runtime_force_suspend() in remove(), as sun8i-di and
sun8i-rotate do, but its kernel-doc says it is meant for system-wide
PM transitions. The hantro fix 8f9ab25ffef6 ("media: verisilicon:
suspend the device before unregistering it on remove") calls the
suspend callback and pm_runtime_set_suspended() by hand instead, under
IS_ENABLED(CONFIG_PM). Which form do you prefer? I can switch to the
hantro one.

Test: ROCK 5B+ (RK3588), one decoder instance, fdc38000.video-codec,
five clocks. The kernel was media-committers next at 04b69b3a8acc,
the base of v5, a local rebuild of Igor Velkov's "Do not keep the
clocks enabled from probe" from the list posting, and these three
patches. Starting from 0, after one unbind while idle and six unbinds
with power/control set to "on", each rebound, the enable count of all
five clocks is back to 0. With the same sequence, next plus Velkov's
patch alone read 7 in v5. I then ran an H.264 1080p decode through
the GStreamer V4L2 stateless decoder on /dev/video0, which worked
after the rebinds, and repeated the sequence: again 0 on all five
clocks. Nothing was logged in dmesg during the test.

I also tried one unbind while a decode was running, with and without
the series. In both cases the unbind returned in about 0.1 s, and the
decoder, which still had its video and request fds open, then oopsed
twice: its next ioctl in v4l2_ioctl() and its exit in
media_request_release(). That is the first item of the list above.
The counts differ: with the series all five clocks read 0 after the
unbind, without it they read one more than before the decode. I do
not know whether a job was in flight at the unbind.

Velkov's patch is not in next yet. The series applies with or without
it, but the numbers above need it: without it the idle count does not
start at 0.

What I did not test:

 - An unbind with a job known to be in flight, so I cannot say that
   the wait itself has run on hardware.
 - lockdep and KASAN. The new lock order is device_lock, then
   req_queue_mutex; I found no reverse path by reading.
 - Other SoCs.
 - The series on plain media next without Velkov's patch. I only
   built it there.
 - The error path of pm_runtime_force_suspend().

The driver builds with W=1 and no warnings after each patch, with
CONFIG_PM=y and with CONFIG_PM=n.

v5: https://lore.kernel.org/all/20261204083123.30740-1-pavone.lawyer@gmail.com/

I used Claude (Anthropic) to draft the commit messages, the code of
patches 1 and 3, the measurement script and this letter. I reviewed
every line, ran the tests on my board and checked the raw counts.

Francesco Saverio Pavone (2):
  media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
  media: rkvdec: suspend the device in remove when a usage count is held

Jonas Karlman (1):
  media: rkvdec: fix clk reference leak on unbind

 .../media/platform/rockchip/rkvdec/rkvdec.c   | 26 ++++++++++++++++---
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 24 insertions(+), 3 deletions(-)


base-commit: 04b69b3a8acc04460cebf03820e2ee1ec77b549b
-- 
2.54.0

