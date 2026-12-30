Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644896;
	b=VMZafZtx7SjusG6IQNAICSJ1wGwybitnLUBs6G53/kWf6RJm04M6D6H5PBGIrHkz9ink
	 GASyW6ka0irbd5TDCAhvthr2mJnnB3R0H5UPY8YevbvAU5Pso8oonN2b0DQK0QuN7mLRP
	 afT6pcm/zjbDyNJdYFOXAsHA4bz/+NdyeEGBxI766IZPzSqqHh+VDtNNhMBsw/+TJsniW
	 OCmx6yXDErQdEz0YYmokqNB/dQ+J2g4t5U/CifiH+tbmcdXNBfktwww1xz7B/Zcz6OfOn
	 Q52a7U/PMy7mQr0dDS2OSbPTADOgxBL48Vpe7Z4dhL0Yl46JX7XTt0YTdU6ZlvyCSOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
	b=D/lcLphrTILle6HKFRIeMAmUxzKSlTUNrL9ZTbJACNVvc16IaJNvEdbDiT4TLH1tMlNZ
	 BLBqopnpA8rv9ibBrpKTOB8FT/Ng69LKBTAs8LmIiYyTb9azO3ThYXNhcfPacMRbc57G7
	 hAOgsxrA3H84b91VAzO+MlpPdeoRtuQ/fkhnv22ZmwCAAqYG5gGkgMHY2M7DizpDjZFGB
	 jfRxbV56a0G0bwAT6e9KIP7tPZo9XqjwEYb5/k1lcqu6Ev0dgt8Q3OSGKJtLpI86QupNa
	 VN75ru1yiPTL+pAvreNwLPUfUj0gHgnPwhvYuAYHnWVqS3IpOFsb1HHtFkIpQgU237w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRhl8dUV;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF23606A69E
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 15:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF23606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRhl8dUV
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1e1a25c75d3so551327c88.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 07:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644895; x=1799249695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
        b=dRhl8dUV+0jIvBUUN0PrIJGumSwP9XrB6xfkFJw1gqVze7m6lhMkqpq4HiAA6aq6IS
         9oY16b67pnhe3GSXysFAQPkDKBmzq04Y56dVQrDlGeF6Eif+rhr/vOubwGWxO5v56WuU
         AbP7KcNEHr2Nhl3qbeEjAsTT95+EKNPJWCDQdErB5Kid4HVoAzTO/j1iwi6CSjqRhGh9
         bMt8ZzsUMAkMgfeTutNs91OwAetpBCXzzktAt6LQPsKG7NuB4UDq28+H9oE5y+PkK510
         x431dMad9JGOPsKdgeq1aDCiuIAR+nCCyrVQbbeK8t7Vn2woHbEIdRJm8iJvAdv9BaU0
         0Mtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644895; x=1799249695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxrscVnS4qB0LLWBr69Jfc0jYrRJlvAcO3Ze3G677Xc=;
        b=2VaZ5Zle1/8vBRN0zCTy+B5Gpa2HZlhQwHciq0jeKCSkn8WFmUSAzw6BhTLjYK/qVk
         +5cmqMg/kpfZtTH4wvNNOTcTBwUmBd6+XRbS4arnNHTPhI/Is1fz+QUz8ydTGOPzJXiP
         DcU/4p8/trWU3w8SBGh1aKK9mVp97XcSU7oGwFLBsYehu91zo+VIb63ikgufFvaPTXLR
         lXBzG9gdeynyu0l6LZBQ+Zn4IAWF5EhGh+lWfKn5eG6I7Uefn1bdLEMPR27QH+z0+qQI
         ptQuj1sY2HKgt22+w0nmNnqPqJaK83odhYweUw5nWIwIXh37xDmG32N4RlZiW7uFysJW
         B70g==
X-Forwarded-Encrypted: i=1; AL+hErEPwCgmkzBKsKVmemAHjIYXgfqv6c60nPttEnK2DnY0fRGPV1X9v3/0E2A1CqnWZj91x422ng5kEwadGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF66DFm7/XilxBcP5cwaVdMCqrcIJC5Xu/gkiX8Vja0aNV/Ih2T
	D0Al6tk/pRvCzVDcOQME067/MFUH3EdVTX5cCMFB+CzRVs0wuZygNzox+x7OZ/cL4U0=
X-Gm-Gg: AZFdTZeqBscCywpbh04CR9D43i2NOpKyo1U1gAGlKFaC8Qo14TnqoJB0dCApfheA/hQ
	uLNYm/vp27UotDpOvzX7CNcZFnjjeUigsf+VAUZDrEJRlVsYUUJBLHEpcmkkjwKVarbuceErUUB
	+foxBGgTsK2aPViBwhk3mvuIpeG0GHXh4n5bOfNmnD5PqRy+LO0y3ETqDjimppUM+gT1k62P6d2
	CUkruxtKufLvVdRjVGoclxfN5oiUI9HNgB2sYcwKYMq45pz7Ym9IYtArubVfVDDDluIwy59z05n
	V7AlxqbEU2U9fyuo0UAvDLICNjiyx6Y3tvYUWETr8vXsSyQ01PodSHIwsobzCjyU4tOC4euxlUN
	jrQzVf9i4ZxDADDcgdnwsyI+CLH8lUxX7lBpTy3X3S+C42YDfXWRH0K/CtLdNqAAJELtKaphH5F
	zKzlqh6Poc4kGbHOSE8bqkbhbg7I2+s1ZRcipNqO0AEPMhEWKVKOOn5qdn5AqwupzMUKgH3YLtS
	hIcD+Z4El2pF7VXXUq5jO5qCXoVh7nqnuYKM46sLtgEavWQlmMvHZxZi4exRvB9g11+kRryziUE
	kPkPHSm7m7ZLG16hVSL8Iom/gEYJdzw8fno=
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr24941212c88.13.1798644895173;
        Wed, 30 Dec 2026 07:34:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm104800931c88.0.2026.12.30.07.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:54 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Duoming Zhou <duoming@zju.edu.cn>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: usb: siano: poison URBs before cancelling work in smsusb_stop_streaming()
Date: Wed, 30 Dec 2026 23:34:49 +0800
Message-ID: <20261230153449.1757466-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

smsusb_stop_streaming() uses transient usb_kill_urb() followed by
cancel_work_sync(&dev->surbs[i].wq). However, smsusb_onresponse() only
bails out on -ESHUTDOWN; when usb_kill_urb() completes an in-flight URB
with -ENOENT, smsusb_onresponse() falls through and re-initializes and
schedules surb->wq (do_submit_urb()).

Because usb_kill_urb() does not prevent resubmission once it returns, a
concurrent do_submit_urb() -> smsusb_submit_urb() can call
usb_submit_urb() after usb_kill_urb() finishes. cancel_work_sync() then
returns while the URB is actively in flight, leaving smsusb_term_device()
to free the buffer, URB, and smsusb_device_t while the completion
callback can still run and cause a use-after-free. Calling INIT_WORK()
repeatedly in interrupt context also races with cancel_work_sync().

Initialize surbs[i].wq once in smsusb_init_device(), silently return
from smsusb_onresponse() on -ENOENT, -ECONNRESET, and -EPERM (without
spamming error logs during normal teardown), use usb_poison_urb() before
cancel_work_sync() in smsusb_stop_streaming(), and unpoison the URBs in
smsusb_resume() before restarting streaming.

Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  This supersedes an earlier unmerged patch that only moved INIT_WORK()
  out of smsusb_onresponse() without poisoning URBs or handling -ENOENT
  completion (Yogesh Gaur is CC'd):
  https://lore.kernel.org/lkml/20261006124545.1778-1-yogeshgaur.83@gmail.com/

  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_SMS_USB_DRV=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  smsusb_onresponse and verified 10/10 clean iterations post-fix in QEMU
  using USB dummy_hcd; not tested on physical hardware.

 drivers/media/usb/siano/smsusb.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/media/usb/siano/smsusb.c b/drivers/media/usb/siano/smsusb.c
index 0fdc2e0..97c42e7 100644
--- a/drivers/media/usb/siano/smsusb.c
+++ b/drivers/media/usb/siano/smsusb.c
@@ -88,6 +88,10 @@ static void smsusb_onresponse(struct urb *urb)
 	struct smsusb_urb_t *surb = (struct smsusb_urb_t *) urb->context;
 	struct smsusb_device_t *dev = surb->dev;
 
+	if (urb->status == -ENOENT || urb->status == -ECONNRESET ||
+	    urb->status == -EPERM)
+		return;
+
 	if (urb->status == -ESHUTDOWN) {
 		pr_err("error, urb status %d (-ESHUTDOWN), %d bytes\n",
 			urb->status, urb->actual_length);
@@ -143,7 +147,6 @@ static void smsusb_onresponse(struct urb *urb)
 
 
 exit_and_resubmit:
-	INIT_WORK(&surb->wq, do_submit_urb);
 	schedule_work(&surb->wq);
 }
 
@@ -178,9 +181,8 @@ static void smsusb_stop_streaming(struct smsusb_device_t *dev)
 	int i;
 
 	for (i = 0; i < MAX_URBS; i++) {
-		usb_kill_urb(dev->surbs[i].urb);
-		if (dev->surbs[i].wq.func)
-			cancel_work_sync(&dev->surbs[i].wq);
+		usb_poison_urb(dev->surbs[i].urb);
+		cancel_work_sync(&dev->surbs[i].wq);
 
 		if (dev->surbs[i].cb) {
 			smscore_putbuffer(dev->coredev, dev->surbs[i].cb);
@@ -405,6 +407,8 @@ static int smsusb_init_device(struct usb_interface *intf, int board_id)
 	usb_set_intfdata(intf, dev);
 	dev->udev = interface_to_usbdev(intf);
 	dev->state = SMSUSB_DISCONNECTED;
+	for (i = 0; i < MAX_URBS; i++)
+		INIT_WORK(&dev->surbs[i].wq, do_submit_urb);
 
 	for (i = 0; i < intf->cur_altsetting->desc.bNumEndpoints; i++) {
 		struct usb_endpoint_descriptor *desc =
@@ -622,6 +626,8 @@ static int smsusb_resume(struct usb_interface *intf)
 		}
 	}
 
+	for (i = 0; i < MAX_URBS; i++)
+		usb_unpoison_urb(dev->surbs[i].urb);
 	smsusb_start_streaming(dev);
 	return 0;
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

