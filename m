Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423243;
	b=aHTCy0ejIK2XKMn85214rEgRSE7D6MjRkxt7+Jt39GYTJA1hbNEkq6stqaFgibzHBUXs
	 N0W/OrLW8HZLzrhHg3XaZkeptclxVtO0S69sAmb3ppVFdgRUwGLDodyp/ILcOibgA6nM3
	 IEFjJ6ajaEh+MNMBh/NpybxPC0XprZYpP5iEnnX4GdbgF44S1nis0r20ToG0yRtv9sZUm
	 JOAlaoJZR63UoP3f/Q9SuTBkRzNcPcvsVbvT1YmyWdvsh+Y4oX1O7uuId0ZX+wJWG36eV
	 A7Q3e8BHQFWTIy+WphutejaAYKN8gCyRhJbJjgrHfqFo+SM9foad6lQfcomIfUOUJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
	b=3yEUdjE62u5Y+W8MVAcjWcmVuQN8Iv9SpbbsotQP3zIzeEIPRmxEiw56y7oIMr1w3wD6
	 gP5cgctsutoMHGR9LUJKgeeZjlKIuqmgv82Zh3n/mIFZIDbFRtdHEJw3oI0k/6bZfstwo
	 FbcdUAhSQtuQZ1Qpc3/ttlCmOHKZiJigkzfWXlYUejmF/oaNF+5Yehk5wMH43atFIfd24
	 KWQADX062x3Psmx/I0bzsqo2sb2+pEnmBpfHX6M+WHca7drzouZTiY3xTYKIFqzocDHeo
	 lV0hMXQIFoFqikQ8Mxbf4frSw/bdDxyX49cAWyiNhWCq0EpSihUKXS/3qBhf88RDTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gt.tech.gov.sg;
	spf=pass smtp.mailfrom=gt.tech.gov.sg;
	dkim=pass header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=iWSIr3Be;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48017606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 02:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48017606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=iWSIr3Be
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9237778eec.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 18:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gt.tech.gov.sg; s=google; t=1798423242; x=1799028042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=iWSIr3Bes1f+BATQP5M20jUu95m+409GLjSG9KUPwWMVSUrDFkbypIzrI6LMticuIY
         KbRpUeJtsihDWBTAtrO7JKWbkGecc6Gqm4UYmUvo3XlMjDxBZv75mGAkXd9BL9P0vYSc
         Fr1CmgSS3VvEHurZUh5Jv70MO21weXKfNDgVI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423242; x=1799028042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=MUYoGPaMoxb5sgeGiX0DX26N8ZhkDZRjPoBVv2oeQVH57TEszTPvj2YKtygfYYRFBd
         djo7NsqEmGg+Efj1wbDNqb1Q4HXdRav3FDIKXsAVYXWdUK5PiYNurduADJDdypNbyXHN
         omK2oHof2XzsPW4KfMRRJR2ZTEgv0+s95ODxGzDT7TIBfpGtEFp1fgxOpD7Ohq7TGdRf
         tEGDwN1fvxIlPg2qAPPIQFoLsezTIOOm0Bikozdu03EwpCWHcqhU4/3vBDVRl+Ek9PL+
         KxHTD8EKLIfJ/ppc36W98mrMx75n6iQ0vt8LnkQMWfNLmHypCkd10dA8DAtWxXTWoCRN
         qjuA==
X-Forwarded-Encrypted: i=1; AL+hErHCKJOEjU+TdIOxY441EUcpzoMhsxLjXNWQbHILMu9empS5WKAi+VFZ3jMptzL9eTcjF/cB4acB9F8gjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoaK68UZ0g5/WeZrrrXi6GsbAycYJ2L3Ly877ehxdhc+wxhG4n
	TZk1TJtloKQHhYuLtvnh3L1M4wQzEzfAdhWGidyQSYik6cxK3uc4AymERqMTw8MreLI=
X-Gm-Gg: AZFdTZdm94ZWQhIuYcN+Au+A+heCexKHpe3CCtkbQ4VGxDJidhTOtvJ0J+Kw3KXjlBr
	kMRpVQao+HBMtPGLuIHMSOO4xsvB3sgZRdTdHeinQ20yshfVGfXe5WV2BGvbo/xLlW5srxfDpPX
	dAQuZgMzKDhuR7u4u3j6ECBUwdR77IWtztPk0r6iR4rkBME4u3Y9UWcNmET9U0HFfp9zWrFPzm5
	CeT5EpykCIbzZH3QSIaiW62IgrcPvjcLud/GkisGisRQ57nrvs0AjLLQUzaOcUyHY+ozdGPzslX
	F3yAqCj87OF8CI/Hnr1D7Y7Q0NmkEtNKinA3xWsWTsAU0ecA3CgzTKhXV3zVKbPYd2BmyhOtZs5
	gNuDkdAKaoG+i8mx1LHSPZMibnerzgOQSw5YFZr3p2UFDoHpLlv9rqG9TYGSnh418FWM5uJy++h
	IIrj9Q559+ZpA683qhyqqDtZfGQzHrzqBssz8XLmNl6Ex8st6MWTDZMUWyrWlDR9iVIcgDYX4Js
	bqOdFXBy5VYw46clXs4EGbxX5lNa6s+MkaW+4Wej8unI4lNNwZDDNstSlU6maHc/xKcgUx3Sru2
	zgxmlZZ5B7HQHlrHVCd4dxI32cq5x0hFPtH8rjL9/EyrsLZs0fbTCUD+pktlxfoE7ZjQC4iWzfx
	aTuYw
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr25743654eec.12.1798423237536;
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
Received: from LAPTOP-UUUVNN1I.localdomain ([117.20.149.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm62856213eec.15.2026.12.27.18.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
From: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Wei Jie Law <98lawweijie@gmail.com>,
	Jarod Wilson <jarod@redhat.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rc: imon: fix use-after-free of touch input device in intf1 error path
Date: Mon, 28 Dec 2026 10:00:19 +0800
Message-ID: <20261228020019.17916-1-law.wei.jie@gt.tech.gov.sg>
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

For an IMON_DISPLAY_TYPE_VGA device, imon_init_intf1() stores the
registered touchscreen input device in ictx->touch. If the interface 1
rx URB submit then fails, the error path frees it with
input_unregister_device(ictx->touch) but leaves ictx->touch set.

Interface 0 is already probed with its rx URB live, and its completion
handler keeps dispatching on the freed ictx->touch: imon_incoming_packet()
calls imon_touch_event(), which dereferences ictx->touch and arms
ictx->ttimer, whose callback imon_touch_display_timeout() dereferences it
too. This is a use-after-free driven entirely by the USB device with no
host privileges, and is usable for local privilege escalation.

The interface 0 rx path takes only ictx->kc_lock, not ictx->lock, so it
runs concurrently with the error path. Clear ictx->touch before freeing
the device; the existing timer_delete_sync() then drains any armed timer.
Also read ictx->touch once in imon_touch_display_timeout() and return if
it is NULL.

Fixes: 21677cfc562a ("V4L/DVB: ir-core: add imon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
---
Reproduced on 6.12.118 under QEMU with a crafted iMON VGA device: the
unpatched kernel hits the UAF, the patched kernel holds. The UAF was also
taken to local privilege escalation on a physical laptop running a
vulnerable kernel. The code is unchanged through 6.12.123 and present in
mainline and stable.

 drivers/media/rc/imon.c | 21 ++++++++++++++++-----
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/media/rc/imon.c b/drivers/media/rc/imon.c
--- a/drivers/media/rc/imon.c
+++ b/drivers/media/rc/imon.c
@@ -1083,14 +1083,19 @@
 static void imon_touch_display_timeout(struct timer_list *t)
 {
 	struct imon_context *ictx = timer_container_of(ictx, t, ttimer);
+	struct input_dev *touch;

 	if (ictx->display_type != IMON_DISPLAY_TYPE_VGA)
 		return;

-	input_report_abs(ictx->touch, ABS_X, ictx->touch_x);
-	input_report_abs(ictx->touch, ABS_Y, ictx->touch_y);
-	input_report_key(ictx->touch, BTN_TOUCH, 0x00);
-	input_sync(ictx->touch);
+	touch = ictx->touch;
+	if (!touch)
+		return;
+
+	input_report_abs(touch, ABS_X, ictx->touch_x);
+	input_report_abs(touch, ABS_Y, ictx->touch_y);
+	input_report_key(touch, BTN_TOUCH, 0x00);
+	input_sync(touch);
 }

 /*
@@ -2358,8 +2363,12 @@
 	return ictx;

 urb_submit_failed:
-	if (ictx->touch)
-		input_unregister_device(ictx->touch);
+	if (ictx->touch) {
+		struct input_dev *touch = ictx->touch;
+
+		ictx->touch = NULL;
+		input_unregister_device(touch);
+	}
 touch_setup_failed:
 find_endpoint_failed:
 	if (ictx->display_type == IMON_DISPLAY_TYPE_VGA)
--
2.43.0
