Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613092;
	b=lEtH40omICBrpDd84isp2An5ZaAykcn0Repl2K8cZB9jUz1RVpAlR6Zec4x0bhY+XGPQ
	 hmtG8BWAreLzPlneeHnTP9cQ9rxuC73P5l1cfoCfhvmIld29p5PMPYSZvIVN3dpBr89fw
	 bbIAE0uRoxD/SWQijeshAWjguBCThSniHCpBGSAmfY8AiTZwNG8lvLNUFXdOPrmhK+jjP
	 ryB6DuB4tYD9ZPFPD4QV4smdUhAISGZqhuTLrnauClnTURFBUj7u7TqcPzpEJ4SD5+A5Z
	 13EqecpLMOFFtn8ex7nMJ6NcjcWBlU5pQxSOM1PS4hav9e3CmJq0uIuOMkRJ5OprZ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
	b=c0jZu7rEVE34V10coGBMvAgcylzGxYVSEfEfhSjcaBa0Z6yVege3r9LmtRuFdoRdyOXg
	 LdeQALt9n2Ofh6DSwH5ITr9tdsNGjnir76Le8Fg5jYcDbT6QlzIWXwfcKCgkUfGh5OBUo
	 M5564lr91zAIjUZVIIStIKQ0k9xIKKzhC25t2Y9/MRZiI3OSP3li7jiUoWLdrLXyb0sNE
	 GRi/oFHIuwU36r1Bj6S3fk4OQQSRY7jjz14NbRW9eqq0h9ejKQUKHE6rk6+TtqE1s4IJp
	 ocKiuqnm4eewlE+d0oW1rNAIBMqhNTUWSYJpXUvhqFNXF2at1pgtazDdjoSY31om2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C75F606A68B
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C75F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQlYKVOS
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1497616a91.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613091; x=1799217891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=vQlYKVOS8/XMgoXBAysFSnCGso652TVQ4gJNF1NGZvLQ+pTbRodItd9267vMwYOqqf
         76CcWxqYosq9PFzCDph4nd/dzaBDpy8LLiT745W0U5Nrgo8IYrYfzIrGmRpC+/+TqSK+
         ViWFlV3SOpxeGSxNEWitT+mg66ATNP/PAtjgEI8M7/xhmK7794GXu+AK+yHWhRYn2OGy
         040iC66OWs3MyODsDunc8UeBiAx2jP7HYgHEgvHj4zEljBc48jFIbbHtzjs3JA9xmyiV
         i7cgXovsC3bflLwRhA/7sesJ3zdZgsQTMj59t/eU1L3d7QxxqnrutjedaFZwEoQDwkH4
         6Siw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613091; x=1799217891;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksd3G8AuDUIxepGwGGRj87B8YtB7DYlwV5n5n7mvlg4=;
        b=HXirSvxxXcMldF5GCPXnHDj3OC6ekBFk6rX6GgnkVhnxTCZSbXvF3NC2nnxcWYQjQ7
         0y82uD+TiDRBJzf5tt4JZuDvC/N9Pb/alY3EO8ljst7EoZc5kRSUNKVf6LR904qkGcyQ
         mH5vgBhyaPI4dwMkXT0Y1XFUACws3YdHkK0RQjAdkHO+OpiMZqOss4vqfdd0UpvsW6zb
         ildi/D3SZEsC6bEF0hxAkukt59gST7I8zEACj+5b6/5RrwRL6z0tlmhxdGTsYNfDcDKo
         6U0Oup9yImuoYKTXbMoBWNmDvbpKK1zSHISeXY0iRF9OA9JTMOn/i3jAPkMkbkgeyoaZ
         l0Lw==
X-Gm-Message-State: AB4q+uGpDiQDjCn6us1Tyv8fBMy5sZENl7m3AHLlb3BxKJl1NKg6mTVA
	QSJd4F72PNqyvBIt/l/PJHaJK/Nl+8v0qWwhCLJR4+ab897ERP8jB65V
X-Gm-Gg: AZFdTZfzn4VwlLkpVGIfTIGjViTe4wBE2bGXsxh9q7pkoatzAkDmy57wnA+SLYMqw2m
	4ysApNp48MwyQJuQAxNl3IILqrfWQf/IXpfcQZ9oNMIP72/aL19/WBKW64PTjywsbV+S4FyyBIn
	utsWb3UVWLT+Qp6fRjG8r1XoIWlSQd7TXPlR98iY2iD5odsURnepQVFDitjcR7wsZOqszFY/lEd
	/QVoKqTeJnhA4LDGI74rLGvBdccdn9MFTz96ahQhZUVJET6VkVaD+cL7Eqtso94Zr1oIsUvhTaQ
	cfUF2IkQf/KlgdTsMQcacOhyiOY3sthdiFJg+2OTGHdWepJ2GutFbf0n8CE45SIvDN/QR0/VYI3
	pXrWv4ngZewYFsZ4HvLRhM8lph2xeR7sdGNNV81C16MNP6crZQ6Nghl4KZyGWy+0d9kFVmnguI4
	7WoJ2riEECY/fLbsmnCEKHLJ2n12Pomzbuk9z+9CUvKfLsmY45/9lrYvTVaGDJqiOJlJEAsnhad
	7b8ysqqwagxHTg8WdUghU3AGxA7Q86zqdNf0eMKmxPb0Ekm8W3NSwqgkOZBTTnkEH9RxI4F0/Cv
	gfKARhtsgKhJGK7tCxM9ap8W+IASvpSdnwA=
X-Received: by 2002:a17:90b:1b02:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3bbbb7c3b32mr20849070a91.47.1798613091282;
        Tue, 29 Dec 2026 22:44:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm52351470a91.17.2026.12.29.22.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:44:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: sti: delta: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 14:44:46 +0800
Message-ID: <20261230064446.1396012-1-0xbeac@gmail.com>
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

delta_unregister_device() calls v4l2_m2m_release(delta->m2m_dev) before
video_unregister_device(delta->vdev) and without holding delta->lock. A
concurrent open() can enter delta_open() and pass the freed m2m_dev to
v4l2_m2m_ctx_init(), causing a use-after-free when subsequent m2m
operations (such as v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  delta_release

Unregister the video device before tearing down delta->m2m_dev, detach
and clear delta->m2m_dev under delta->lock, and check
video_is_registered() and delta->m2m_dev under delta->lock in
delta_open() so in-flight open() calls past v4l2_open() cannot bind to a
released m2m_dev.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
delta_dev) still require converting driver state to a reference-counted
V4L2 release callback.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Detach and clear delta->m2m_dev under delta->lock in
  delta_unregister_device(), and check video_is_registered() and
  delta->m2m_dev under delta->lock in delta_open() to close the race
  with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044934.2618673-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 (`drivers/media/platform/st/sti/delta/delta-v4l2.o`,
  0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module, and verified 10/10
  iterations pass cleanly with this patch applied. Not tested on
  physical STi hardware.

 .../media/platform/st/sti/delta/delta-v4l2.c    | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6..78e82b2 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1628,6 +1628,10 @@ static int delta_open(struct file *file)
 	int ret = 0;
 
 	mutex_lock(&delta->lock);
+	if (!video_is_registered(video_devdata(file)) || !delta->m2m_dev) {
+		ret = -ENODEV;
+		goto err;
+	}
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -1796,13 +1800,20 @@ err:
 
 static void delta_unregister_device(struct delta_dev *delta)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!delta)
 		return;
 
-	if (delta->m2m_dev)
-		v4l2_m2m_release(delta->m2m_dev);
-
 	video_unregister_device(delta->vdev);
+
+	mutex_lock(&delta->lock);
+	m2m_dev = delta->m2m_dev;
+	delta->m2m_dev = NULL;
+	mutex_unlock(&delta->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int delta_probe(struct platform_device *pdev)
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

