Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147666;
	b=wt0cl+kcmgFEkPJYDCvEKcwgQoZzCxa8mDlC4UgAlJpKMlJVAk2LIEfFK4GZzR4/EWgl
	 ARolW2jjpri7fibq1y3DqDAkSG5xQbFDMVpLKPRIedZDYFV0F4zCr1aeEeA/o854XHmAT
	 AUSTvmlA0gVVOA6rbjhyV9fP87F38aOQDjIL2i79yJnDH1C5xbAny8WBkkzijk9VHw1MQ
	 irYcruvHUvJYSVBZlVGbrVe8gmXXm5HcAKPRuQwOeOYrsvGQDOcVuA88RmUEgeo3Rl2ry
	 rcEJWY+c9FLrSmb8x7Z1deE37EFlViHvf7akUTDx4XzyAaeK5shzwV3i9jvMvy1fnAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
	b=V7z3b04Q/28Q+HJl9WNnLkGFSX3s7btrZ15k7nRiPH7omAT39hndoIvC+FUBolOyrneP
	 /wsyXEERprJa931OH++dEqwHpRBLE0YmYqZJ/gWF6IMXEl3zQB8oseGGCnamSHe+vIHvf
	 HAjYkiWImnsqwLixBJfCj0dycChUOR33yX+csG7/kJfxfErN5FUFih0k6uOmEQP2Ml0fr
	 SCAe9xtvsi98A/jXxrhDyoMUFo7hRYsVun+nKniGQPNr8wJwS2L+q02hVqbDhG7myuqZc
	 /wQATOF5Zd7LYD2v5Em83JKHbuW5OwAdtj1kg17boIP8IS6dtWlCN0cN4Y1TEwjuiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIdQ4+aq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAB4606A334
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 07:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAB4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIdQ4+aq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11923515e9.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 23:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147665; x=1797752465; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
        b=yIdQ4+aqEkdhqn0e91O1xLsGlxTVanQQf3bjt36SP/0n1Iqr0zWgc7/AvpjooEjMaR
         xI0q1hq/EtRj686pbDkcKrwuYynXgO/j+OA+WBHjzvB6a7G7s51Sqp4HLqIL/m1BbBii
         YnIxkvOomMInIs2pB1a+otkClXfaAyhHkd7S8LTFilMmyRo36SivHG7ZcuEEmZtAU6iJ
         bnQmdQC7QFUOyGcFnyG8T/WDSGcBfsLbsgVoEVOdWnLMcfcAfugfwiNY0hTnUXisdeut
         i2b/E3gqWxNReQiE1aIpg8iinW3VASA1MAanwFe7POTO//emjaL0r756cyvlYQ13vxIw
         cgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147665; x=1797752465;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PjIrLYs4vsWlIcqAs3OGNqenRULrzetrRvz7nEWCPo=;
        b=bhqsWNnM80TelWv142DsqcMSn+DvFRdv16qSeI1LI4IzjZTF3Q4kkRuTQMglsWCy7Z
         ItzXwECoHVOSVciZBG1yEY8oJQntxXRL2BtovUNHtIyN7qrDHANLcwco4Pu63bcZ/0hE
         PqOyO0qVqCQXEpz2K7wgmpUiTjfznq5Rc/k2MNB3RQd1iT6RxIrYQAjSS8YBC4KWALHA
         b0+phQzSJDexTVJaGyOPbsXaKA7fUXPvo8F4ZQy6QpAs6klL2svDUkkoxcWy+czZL6pW
         ZdHt3Raiu81/ZqnvY2uxlcxh6meTJyfkBisdgmLBBB4KZ7Ua6pYtILNYOTQq3h0gTP5h
         lTcg==
X-Forwarded-Encrypted: i=1; AL+hErFaYbVTAGmgQDbb0ZXk+F/miZnCdfWhUmyNNcZhgFqfIfRUDqx9vIf5QPBr/QxU/VLsZ+kyMfM64O8e9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8DPckc1VBzwgDtCxw5TkXfd34cAgiFr5tukV2WBev6NAwg82DB
	ABXfaTFQbMQY81MawwA8biLEiedZuYeCG2NJNHx+TML0yGnLAGIp4sXNDxo8Sex9
X-Gm-Gg: AZFdTZc4yKfpDpnEaAgJOd2bI1T4Sg/VtyNnq1pOveZ93CYCv5vHwjEobzzIDCRO5vn
	n7Z0uZmE7ozdT+2x+RkUgZ+tfrZgu8BoJWUktYcqSes9rBRFK332qcikkyG9g3+etpEG10oxtoY
	IcAGH6SMKY/vHhwEd1IxQwLzzenK3NJzvfSLxBCwFAh1u/DbuXEbKNzYEewJWApW26ZeIuIPfYL
	I5UghxK7W8EIs9t3vFjn3rcruaAzJMUkyVkLJDjl/CFNeXhvYbbe0U4beym5Kqzlg6nLIh6Itwy
	9iBSVLaT6aTPpowTuwXpW7sUrmEZcUkj2zPU9KN2yc9pSNmQUB7r3ULXATW0UMr4s+7s9R1koE4
	tr5WeGXxMYjprdtNqtcoShlFygRhMSKAebTSzn7LWBct4XLvZiAfPXSYl9811+qYMZfNrs6CFcV
	dnWBVILtYPgqHE2fvFMcXp23Ut2N5DbOOI+T5VzcoPJmzKeWft7U5Io93WrywYRkcEZq3d0Sz64
	R+vF1FlbCFqLkjsRT08AJ0erO/XJyzWz8OhWaMmwepLqxZulMNOpqfpdINfXr4mZvOWX5J6yC1a
	71o8hUORNghBXCjhIUyFfqmK8/twUZ2ewuNB0nEO
X-Received: by 2002:a05:600c:83c7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bc368c4394mr46044065e9.25.1797147664750;
        Sat, 12 Dec 2026 23:41:04 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:02 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Date: Sun, 13 Dec 2026 10:40:32 +0300
Subject: [PATCH 1/2] media: vicodec: return the buffer before completing
 its request
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-vicodec-manual-complete-order-v1-1-42e8e1d5f328@gmail.com>
References: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
In-Reply-To: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2772; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=FUmhDFgFAIlrRP2NXIBKb2yTKiC7lOX72BCWcDfr8R8=;
 b=kA0DAAoW6fr45hRypT0ByyZiAGseTAShEIvU8Gw6n1K8VKgrFNN3KTH+ijtmE5ycx/g6dhZ27
 Ih1BAAWCgAdFiEErSFPQskRjMnj2LAy6fr45hRypT0FAmseTAQACgkQ6fr45hRypT2hZgEAniqp
 kFvKz7abEsx4FjlRR7jYFa8ZHykm5m4qsVg7Kg4BAP9CEA0sskuOo65mRifcHoB4e/GVCXctN/e
 voEM0ekkA
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

Since commit d14d93f94076 ("media: vicodec: add support for manual
completion") the stateless decoder marks its requests for manual
completion. vicodec_return_bufs() then calls
media_request_manual_complete() for each OUTPUT buffer it gives back,
but it does so before v4l2_m2m_buf_done(). At that point the buffer is
still an incomplete object of the request, so the request core warns:

  WARNING: drivers/media/mc/mc-request.c:528 at media_request_manual_complete
  Call trace:
   media_request_manual_complete
   vicodec_return_bufs
   vicodec_stop_streaming
   __vb2_queue_cancel
   vb2_core_queue_release
   vb2_queue_release
   v4l2_m2m_ctx_release
   vicodec_release
   v4l2_release

This happens whenever the OUTPUT queue stops streaming while a queued
request has not been processed by device_run() yet, for example when
the file is closed after STREAMON on the OUTPUT queue only. The
request still completes once the buffer is returned, so the only
effect is the warning, which is fatal with panic_on_warn.

Complete the request after v4l2_m2m_buf_done(), in the order
device_run() already uses.

Fixes: d14d93f94076 ("media: vicodec: add support for manual completion")
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Closes: https://lore.kernel.org/linux-media/CA+0ovCgZDiT-7gRM+VtvwRpjycqDMkB3J6Qp401NyqvVbjMaSw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Gokcay <mgokcay@gmail.com>
---
 drivers/media/test-drivers/vicodec/vicodec-core.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/media/test-drivers/vicodec/vicodec-core.c b/drivers/media/test-drivers/vicodec/vicodec-core.c
index a6d12ab66a0f..a910d69d7465 100644
--- a/drivers/media/test-drivers/vicodec/vicodec-core.c
+++ b/drivers/media/test-drivers/vicodec/vicodec-core.c
@@ -1524,21 +1524,23 @@ static void vicodec_return_bufs(struct vb2_queue *q, u32 state)
 	struct vb2_v4l2_buffer *vbuf;
 
 	for (;;) {
+		struct media_request *req = NULL;
+
 		if (V4L2_TYPE_IS_OUTPUT(q->type))
 			vbuf = v4l2_m2m_src_buf_remove(ctx->fh.m2m_ctx);
 		else
 			vbuf = v4l2_m2m_dst_buf_remove(ctx->fh.m2m_ctx);
 		if (vbuf == NULL)
 			return;
-		if (ctx->is_stateless && V4L2_TYPE_IS_OUTPUT(q->type)) {
-			struct media_request *req = vbuf->vb2_buf.req_obj.req;
-
-			v4l2_ctrl_request_complete(req, &ctx->hdl);
-			media_request_manual_complete(req);
-		}
+		if (ctx->is_stateless && V4L2_TYPE_IS_OUTPUT(q->type))
+			req = vbuf->vb2_buf.req_obj.req;
 		spin_lock(ctx->lock);
 		v4l2_m2m_buf_done(vbuf, state);
 		spin_unlock(ctx->lock);
+		if (req) {
+			v4l2_ctrl_request_complete(req, &ctx->hdl);
+			media_request_manual_complete(req);
+		}
 	}
 }
 

-- 
2.43.0

