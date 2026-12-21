Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816130;
	b=CmnGYbRCKMbQVpKImSN4iHQncSrBe3j1gYiM5QRZDuzkmXh47JAKsGNS1KiJqf5pEo3W
	 uDBMoVKvq2x/SC+o1ibZc12VV96PIbCW7KdIVWnoy8s0CmTBVapp0/X2NlCdyzqgjZ7Jm
	 I32MS7qTHBVbNUHu832aXSAZOKFMq0PVSGbarpDyUqYX1oveNtppvhKxA78yi9cUjtHjY
	 cCo22U94DA67A0e1XkAAZWx6WKF+1DZc0yPERAFyYZP8w26xbM7tns53Ja1N/+E5PYj5h
	 Y1UM6vH8Nq4Y/EcvuKRBUtfv+7e46dU33M2xXy23pxuwv7f8W4ZkRJ7tc2SaI5uBHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
	b=fZ/m4g5SSOcXFP4ABu2e1pZXqR3K/YQL+H0nXjJLf0cnz4jONOe/ASpSxiIvhU+OEGO1
	 xrrX4bw+e823HzyebIltLV+bgkBOaKLYHgUdpaGt4PzTGA0vRh+NDTvzbzMWaJOSu/6rX
	 w72/EufAOpbxKQ4WGYnBzPVwT94zCwsacbAQRs1oZ/3N7dRTDCJHv5nc+Cao78/yNCCmJ
	 v9SViavqTIeVsjzm0MNXWHeJ2w0j5838k+fwpSY1sFx5HJ3Mr77jlWfCXBBA3uiEUXzqt
	 6dXrxy4V8ad9V1E/ShQA9kWIBaSKp/qTUPES6kXSz1V73sX9mYslHliNoGigmpGt3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhsyuWot;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610CD606A333
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhsyuWot
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95302c86c24so92548085a.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816129; x=1798420929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=XhsyuWotE3i2JFkCvdeatrouFW52iCjP5vJHjBbQ24CDes9zP7tCZUWGZvZYctioDn
         /8Ggg3XLX4p8LbAuWH9ESafy0hTFwL+7gnHpJVMIEk3hku+HEXq8MciBrSeI9h28dccO
         vv0DTVUV2hdiaBdycr/lZ0uxc2GvlvWmQfP3e1Fb4VTQubwIWq5XrDGm2l5yaO9U9shA
         oajf3rzayVx2IvCv3GTFST93v9s8oZt158BgoTmMkjpSdPttMJSbWduRs9FPN9ECJaJf
         1DLE8Lt0JQXQA7NOKQOKKDIwZXQoXs862mpcJE2JUW2m+usKChRUWhb8pltiuBBm0JAS
         O13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816129; x=1798420929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPPEJ4ba1cZbhbz8aeSGFm7w0EMHSDaxUevIgnuVvuU=;
        b=XD6gQy34JK12dV/5AYslMjr42adLT5YbXc+OezeQ41NUDbuqtcVx+LZKUaHqqDu0r/
         oD0jhlI8RpYk7CVGdtXo/dBNKCVqEqOxUNrWMumIyftPPv62vJ+8yB+/FoaJWRpVwEXX
         leygKGvyxQshv5dOuo2HDtv6p+yGD9e+mUdS/akxtV4EL+Ufhqz3MWAyhEZat8T8g5Yf
         t4vbremyyOyib0B1iQCHcL8Ztd+nKNTLS/7cVoW1nR+KgB+2FshrMPvS/CtOHFgr0F67
         D62p0mtVUVbBJKeG5TRFInAPYrsJCBflRrR+D2Lu7LIYwe5GUmww9MbpSC3Y6w/sNjCR
         SMig==
X-Gm-Message-State: AB4q+uGxpIkb3p0yNWozst9+xyeMHVlI+YC5U2gPaw5vz6KXOWyl0x7L
	ivN96byb9KPzoF76GM0MfC1PK1RxNBa+gFoOJEsV2xeycjtfHMb810R1FzqOLg==
X-Gm-Gg: AZFdTZf3gEtUcp1hoPsLKTy3nRLjUG3bldMMoPuc9mDXDhOjbOPpoTln+25ANxsbaWs
	pNs+dHAwIXr11DCZBfd928+gn6Pii/KwksweTWYd9pjqUyrdtrKTJehG9eIeHmeimn+NJNyAonx
	XGE8lsiE8qWP2EAP3LkLfYqd4T7Mx3OWn/0STPM4r/EpvHe/bFs7h2VELI4FlGgSF7g8G98AfMN
	DidguRz2p0dOTiL3i1W7rsGBJHPNjQ5pexj2iU/YFUhM1Hwl9xLU5JomtBBWFiV9NqK6H5Gyr2M
	FRVbJTXmGwCfyUfZm0i9Xb1YmkTKQMUASb0cujs+Wkjf96Dtg7iBQLWtmFuL/cqJTlpb6eBXimK
	2QxwW+/oH5JGOeB3KcTXraIr7Vy3hiZwBKqDnTe8sQ4aYf31TUH9bZ+kG0V5a+5YCve58BP3Hlj
	a5WXaQDySi03JsGzCdpspn7w15fnxTPq3l5/pwZmLUM5E+RyX5xZO+K0HqrY5BEXVYMMsABoZNB
	8Sjj7hBoKoVQFFrivgHziA2KINGV4akr1yPo0ewaxLAEuygfmxhCEmRg6ZjQxJE6/IaxgSCdn6B
	vhnA8TW0sVUZumC6LjxJnS9ISX369xbtYCBEPrKAeVa6xi8MHv7rAjC+xvbfhfjWmJcm3zx7TUw
	hbhv22pc1SValwAmQOJ6aqBUiG8hlx7StjmwLcyIp7Rjy5XH4B+I=
X-Received: by 2002:a05:620a:4005:b0:94c:b159:dd2c with SMTP id af79cd13be357-951df239c05mr1110474585a.81.1797816129457;
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: stm32: dcmi: wait for the irq thread before returning buffers
Date: Mon, 21 Dec 2026 01:21:55 +0000
Message-ID: <20261221012201.22580-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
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

dcmi_process_frame() drops dcmi->irqlock on the MDMA path while it
keeps a pointer to dcmi->active. dcmi_stop_streaming() does not wait
for the threaded handler, so it can return that buffer to vb2 while
the thread later completes it again with dcmi_buffer_done(). The
buffer is completed twice, and the thread may still use it after vb2
has given it back to userspace.

Set the state to STOPPED and call synchronize_irq() before returning
the buffers.

Found by static analysis.

Fixes: c1cde6574715 ("media: stm32: dcmi: perform all dma handling within irq_thread")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 53857f1aa..72a9170e9 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -934,6 +934,19 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	/* Disable DCMI */
 	reg_clear(dcmi->regs, DCMI_CR, CR_ENABLE);
 
+	dcmi->state = STOPPED;
+
+	spin_unlock_irq(&dcmi->irqlock);
+
+	/*
+	 * The threaded handler drops irqlock in dcmi_process_frame() while it
+	 * still holds a pointer to the active buffer. Wait for it to finish
+	 * before handing the buffers back to vb2.
+	 */
+	synchronize_irq(dcmi->irq);
+
+	spin_lock_irq(&dcmi->irqlock);
+
 	/* Return all queued buffers to vb2 in ERROR state */
 	list_for_each_entry_safe(buf, node, &dcmi->buffers, list) {
 		list_del_init(&buf->list);
@@ -941,7 +954,6 @@ static void dcmi_stop_streaming(struct vb2_queue *vq)
 	}
 
 	dcmi->active = NULL;
-	dcmi->state = STOPPED;
 
 	spin_unlock_irq(&dcmi->irqlock);
 
-- 
2.34.1

