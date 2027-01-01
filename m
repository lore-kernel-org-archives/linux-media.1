Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825660;
	b=XpTTKM8iCcbQ5PxxhpgsYLZ+0DNu9U9vHM7Hn69UeJ58wdhDldv13T6dmD1AYqVOQoIS
	 wfQLPPuRHfStiSWp0RHiPjU+u2BE1oWTVqUUwNmNRUIsDqdtE8HBgsAqe3+h9toTUkxqT
	 Yr2uxwyzBQ7PrUal1AUE9vyB67Kc4Y8ugDDvPUAFAsbUey/KIn3W+/dV7BeGOGmJZOJyb
	 M1X6qxYhxfilQMxlaaWYUf/dtSCLi8sE5dvnqj4LDf1njo2SONLvVYVO4DCBOcQDaA4Qp
	 y0vXu5aLMsE6zyQ1VT1MLJCoESHfYlaz2mBnhT87jJEHbdeiI0rNCSti7xdYQIv/XIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
	b=f+sIbDYTj4UM/wYE99rSh7R93tGaBYy+BxWhCjxy6eILSCdiJdMII4IrLQjZyTlscd4z
	 No2MDPMZn5KDyA30KZB9cppxuFxaZkFrJ8EOx9d9LGBLffIfvcuLjC2SxJuPUrMZP/zsL
	 I98gdOtIe7jl8RlnmZp0vc20Dl7BOPOR/jPIdsrusJTuqlGkqAI84YjKLksPWRWHDbmL3
	 33u5lXjxSPQCwd4NkcKPCVCD1TIjIPH6OtLSclqsaSCca7Tjp5EESRtiPcLUWc2xo5X3b
	 cS4nkMf1DKF6T3ItJI/lLsVf6AeZQVvkaWG/qzdVfMqXBLOLqg7mVyvQhbnLOt7OsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZdlVJOE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEED1606A692
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEED1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZdlVJOE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so45411445e9.1
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825658; x=1799430458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=HZdlVJOE16t2E0OtiEzSdyVguYb6BFVmHfTg8j5wWldwnTJAObxpk33YQfuYO+oQTU
         ummeC3mRQyjCks3WEZL6HW5+I80PDcHS2QJHfy3yERs9LFIjNjldTSwJjT0JbyLNW4ep
         Ifiw5hBQBTU+rs8PMadmm58+DAwF6OE60iMkuFLsaVivPud1QjA0KoGvowC0rGuo5EvB
         +MCuI0znMZTQ1AEND6aVC6Mrbit5gPmXFVy02aTTbhD7rMgYbT/K73m9oFu2gol+Lf+l
         ja6YV9cqcULRG4mYpHeC45S7w8qi16+8EOiVxpxyKmFx0r372nhdhAIPNLQLlitF0iNw
         bVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825658; x=1799430458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=JDVWjufDs377VFhQNhLQA2yEgzxKQsm37UjV726p0HXdDJ9xHGVMKTFlPnQPi0rjqY
         iA9Yg6mmfYlhY75mSO9vKFLDRkzYs4ifDq9kuStMwEEO23mP0F1hYQawSWnAc+Q6i0Ho
         vzzjMu9WM8rp4tmGaTRfFMGmrdt6qlYdvDeIu4O/cJknzXsU3znIZM/Qi6k64YCgMmWc
         +ULC4tSP+KommmSSOw60WwiuAIwlkgluDmsVrALycIZilOob+X7Krey+HScOoaxB/2Pe
         r8Qn8hhITIBz9RhYaI8X0kXHOdGVPNZoSetEcLMmrvQXiiksURItoiIvS7hLDWYGKBhT
         UvhQ==
X-Gm-Message-State: AB4q+uGvjhkOJbbR5f55hBy4urvr0aIUQtVTIW5+FYUrx0G6EoNoVzhv
	T4whoueoU3OH37x66PKt+7gxLQFFFpGUM63pG+uf1LGztzQ90Jf7djV7+nFFEDSCaQU=
X-Gm-Gg: AZFdTZeH5z7zizvrzShLEXRyW/nlYvlGaxofgnwyx0eQdKPRlYpBY6hQzs25guliY57
	c9xwKLmSGJwFS/hP3btONI48NY5luuU9P/pRcogkPyWmpPH+pWPU/UPHJEHSWSSGhxLRP0uq8rZ
	e4Ry6dI14Y6uHM4JYjPvnBXoUUucvnrvUuh8klc0/N8PBgPS0Y9SpcHY+0hgWfIiTt5szgALodS
	bSoHp1xQgSU3LVWvS3emJ7js0+/4RHt9k3oyNA9ZdGM4B4L+lK/H7sksKMjWNwvsNkZJSnNB6bT
	6yY7aKtTUnsWb1RPN8d6lhtTJqYDFwSXb59/pgZklgLeY8hQmFJLqKvMmkNprwOZpWjGPGYijIJ
	aYoBXJSkAnli9CpNrq3J8XW+otsNXUwgK1i3ihbThoOcLPTiRzpyfgLCbeNf6G9IG6Ib/3oRgb3
	gHT3B338w3ewjMhqXYN7wsskgOu07feLbzEstw/iQSfs/7+oixt5jvgbU04PVJEOLDLiFuZl8Ng
	fhOzsd4ENTNqXOwU4Z3TOd5nw/J2VmLTTgh4Bzpdnnb0dzV26QjpwXXI5etmillvbyVlSBK8szm
	5ifUqkp1F1Yjr6sMwNUhKU6v4fSL0xafLfr+++81J616YcM+sTfYFbY+whulaWrkFHGmfkOqddV
	sPcu7HYkv64fSjlSBiVk=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr474552715e9.10.1798825658055;
        Fri, 01 Jan 2027 09:47:38 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:37 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 04/10] media: meson: vdec: vp9: give back every unused hidden frame
Date: Fri,  1 Jan 2027 18:46:53 +0100
Message-ID: <20270101174659.883-5-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codec_vp9_rm_noshow_frame() returns after it freed one hidden frame. Now
that it skips the frames in use, it sometimes frees none and never catches
up: the CAPTURE buffers run out and the decoder stops. This happens in
less than 2 s in Kodi, with a clip that has many hidden frames.

Free all the unused ones.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index de7ccfb27..067c06fac 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1255,9 +1255,9 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;
 
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (tmp->show)
 			continue;
 
@@ -1278,7 +1278,6 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 		vp9->frames_num--;
-		return;
 	}
 }
 
-- 
2.43.0

