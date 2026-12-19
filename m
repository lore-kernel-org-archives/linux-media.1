Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704079;
	b=wy24pg5B3eSG0q2cIbW1DsQ6hsRY2h+birXg69FnG68UgMPxRoGfmp28WEG8qnotRc/I
	 OmNSD1Dl+I9e8MfmKoA7Ev/N8UIG/KLYv8GfOpHj7B0W32R0pGdXXv+ihQonrDLy2sDAG
	 M8fUS+IW79rF5GcEelg/WHG4zHuwRl1JeFHSYFfDiJ/FOsr6I/c97Zz8gFzt5d5MyzpPA
	 HJlkw8y4/5pdoM6/fPVG53Qct15/oZvre/Ni7FwleeSkAerNULuib+i3ukHsGK4UhUm1I
	 yeFOIE8haId2HMXFnlp7PjjImufXRO8bXIo+fzwufvwUlYeV6Uu1yUuQ6fTJRvsYXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7Grx+1ChHJRJ/6KteITKvp7LNjEwrHDW1KayzlbQLzU=;
	b=r19pHacx5DC+SU8X3QeP9NoznpGYAa2ejLF3sEvsNGCqZl/ifL8F9iXYWKwDPrEfMgp3
	 CvAJSoBrxCjfQRwmbv8USjZlAHV21vjFztRyzug1Eu00eEroeN47YQ0xESjcj/83dhuXc
	 00IuEcE1z69ktHIIRgAKrEmtbn/9KMhbJfwovLAd/10QiQmsKSMw4GRYb/jPyyQtS0woB
	 QfworyT5edvXg0Fg+jzaeRtw247800F8HrKKhJWZSMhZAiBkSNyawWY1SjNsXFrpkzkS/
	 FMfc8T/IS1qIRDu6AIbWEWa62Xo0fMflHXMPM2n+tXprAP789J/XyGMGqi5lg242GVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbfwj14+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E93606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 18:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E93606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbfwj14+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so3697648eec.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 10:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704078; x=1798308878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Grx+1ChHJRJ/6KteITKvp7LNjEwrHDW1KayzlbQLzU=;
        b=rbfwj14+birzm4tldIDUyvRG1e2qD5axmS97uraaxAs8XCTdFVKbNoDq0QJJMvG4dw
         dgGSIDdP575OL0aQnwoKG5YmH1t1eJYrumKfvAFLiIzPYXnook/Ltt1quDlkWDesYmOV
         8BBvVXWCyxaKcXvP1fnY7j4P6uC9dN9Rxlm+ST7HoNbAoIuOXsgc/LMeJIcfbt9LND2c
         vqxw6uKNYoE9mlJg1aX/YgBlTc2ROgoS+s7S7f4g2goH+YneJEC/8yxz/EL5lu7jZjPK
         BcF4uvMe33/PelbU77I+LFRM0+/p8/n3reZFB2bOR+OOH3d4amQi46/OXPZtgT3qkML9
         3pLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704078; x=1798308878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Grx+1ChHJRJ/6KteITKvp7LNjEwrHDW1KayzlbQLzU=;
        b=Q6blkuL7In4keQQdTy80Gfos4S1Kjei+OY4PjtghhfmYvNbo61SENbzXgBCCvkJqj6
         lLSoDyrPP9LkeYk3Po7cmyI6hLaWPiXoVgk+TkwBsNNdySA7Z3XrzBH0m4lLouNotQqA
         GFKCEVPN4xQZKfMMC2ZfJhpDwVxTGU3/xUDkx5tBt/FAmeG8WAqhMdaWyxysJ2t6kIQS
         mOzBk6DUfBthhQfJO9g+r8sI4C1WawkRO66IR5cROilJ50I50MZJAgiTGF2WxtGOgi2J
         iC8WSZiCqjOmP0Eut7gS2kHFQcoC/UXp3/V4/t/gOMA0T8ARVqbrpp3BhdJl98Icl0jE
         6Zlw==
X-Gm-Message-State: AB4q+uFkufuqMBMVPPRN60NjjMKR4V+nekl4ZyJb1ik9dzh16HhhL5Ug
	sh60OG7wrDSjLgoL414GOX9eZ66B9Kdk0BXPzJT9wmB2X1LVXVzZLWun
X-Gm-Gg: AZFdTZfQ+EkO3fjYSApo+xsoAJGqGaJPJDEHaj6MBo73UmDm8uSl7nbCVuEvINdwikc
	EcSgzf4fIkYOmqWsXUhodSYalt4FxOtEw0vSc+L/aHXeMCiBqd9DHX09zjzWxUtH524XkVIZ467
	WSJNppTdQqWrb4c8cl2bhBWqM29a5DjP+TTgW8m5cFxeqN8yANu6qRqez3XE5QifQdvRTBZ6Brv
	rfqZioa/cWYKhqlkAwDkuFcvwye5OzHlLa2OHBIeP/XYGEXnRW3Z5G6gaEEu/OWi8o7pCCUOGOv
	qxNVYcEljqDmx4jZUDqbaj2m0sGguMlf1WLWqhi0+OQn1jKA29FlvF9bu/rzWFLviG3TQSLZu2N
	NB4csBiQSXXe47EjJeDcUaLNYJ5bpngXdBQfRjgXQU1poKOV/6sStqW9PCcuSFr2SLx5PFC9gxT
	1FBW18f05QfpBctnKYKEnH7AnCdqtQyFMtBFACkDtK6RlKFTt31j6QtGtSeBb45pvfVK0S5YjCt
	yxBWXC5RO1ovFqAtuW5gI+hNBR398/ZDoM/xnSZrKvNe2UmXsAX7I51ObbaruNX6onS+ZcIr9O1
	RkH6reWQ+Y6EzNUri6PNleDqxtASzohW0NfD/SjMviRusDDEvvEvZBCPqdvADRObnwtuN4Y=
X-Received: by 2002:a05:7300:7488:b0:387:4b48:637c with SMTP id 5a478bee46e88-38a9a345e82mr3532853eec.8.1797704077900;
        Sat, 19 Dec 2026 10:14:37 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm9806729eec.24.2026.12.19.10.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:37 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: dwlsalmeida@gmail.com,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] media: vidtv: treat mux_buf_sz_pkts as a number of packets
Date: Sat, 19 Dec 2026 18:14:27 +0000
Message-ID: <20261219181427.140798-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The mux_buf_sz_pkts module parameter is documented as the size of the
mux buffer "in multiples of 188 bytes", but vidtv_start_streaming()
passes its value to vidtv_mux_init() as a size in bytes. Setting it
therefore gives a buffer 188 times smaller than asked for. Packets that
no longer fit are dropped, and the log fills with:

  vidtv_memcpy, 45: overflow detected, skipping. Try increasing the
  buffer size. Needed 1009, had 1000

Multiply the parameter by TS_PACKET_LEN, and fail with -EINVAL if that
does not fit in the u32 size the mux takes. Also drop the unused
mux_buf_sz_pkts * TS_PACKET_LEN initializer in
vidtv_bridge_mux_buf_sz_for_mux_rate(), which is overwritten before it
is read.

Tested in QEMU (virtme-ng) with vidtv built in. A small program tunes to
474 MHz, then reads the whole transport stream (PID 0x2000) and the PAT
from the demux for 3 seconds:

  mux_buf_sz_pkts  before                 after
  (unset)          ~6.9 MB, no errors     ~6.9 MB, no errors
  1000             134 KB, overflows      ~6.9 MB, no errors
  4000             572 KB, overflows      ~7.0 MB, no errors

With the fix, mux_buf_sz_pkts=4294967295 makes DMX_SET_PES_FILTER fail
with -EINVAL.

Fixes: f90cf6079bf6 ("media: vidtv: add a bridge driver")
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/media/test-drivers/vidtv/vidtv_bridge.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/test-drivers/vidtv/vidtv_bridge.c b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
index 4c98dfbd406f..655719097afc 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_bridge.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_bridge.c
@@ -13,6 +13,7 @@
 #include <linux/dev_printk.h>
 #include <linux/moduleparam.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
 #include <linux/time.h>
 #include <linux/types.h>
@@ -124,7 +125,7 @@ MODULE_PARM_DESC(mux_buf_sz_pkts,
 static u32 vidtv_bridge_mux_buf_sz_for_mux_rate(void)
 {
 	u32 max_elapsed_time_msecs =  VIDTV_MAX_SLEEP_USECS / USEC_PER_MSEC;
-	u32 mux_buf_sz = mux_buf_sz_pkts * TS_PACKET_LEN;
+	u32 mux_buf_sz;
 	u32 nbytes_expected;
 
 	nbytes_expected = mux_rate_kbytes_sec;
@@ -188,10 +189,13 @@ static int vidtv_start_streaming(struct vidtv_dvb *dvb)
 		return 0;
 	}
 
-	if (mux_buf_sz_pkts)
-		mux_buf_sz = mux_buf_sz_pkts;
-	else
+	if (mux_buf_sz_pkts) {
+		if (check_mul_overflow(mux_buf_sz_pkts, TS_PACKET_LEN,
+				       &mux_buf_sz))
+			return -EINVAL;
+	} else {
 		mux_buf_sz = vidtv_bridge_mux_buf_sz_for_mux_rate();
+	}
 
 	mux_args.mux_buf_sz  = mux_buf_sz;
 
-- 
2.43.0

