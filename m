Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974594;
	b=uLMLfD6F8FEx9D7pHZ6PKt+2dXD98Czt0HLRR41e65+Lq0todrw9yIvDhe7cmF9xJf2X
	 d+2tDgW93ilX3PhGCWczZ/NHuIZ48a4mWngaZJwwBfX2iSiSwlgKMuMvV7xaGNRvNsOeu
	 nYRAdJ0eeMJWtizUWFzaGW662wFWGk5DJ4E2rD6qxFVBeRnIq0fjXET//RqCcgAxuuVvT
	 b2hPZXdSZXi4oWe5uQIsFo//8aY4LQezDCUvas9adt+WJHmmOUtID9na/cQj1rO6JckY8
	 xbPn5Cg7j3LRdSLkmn05pXRwRrBnDu/4Bokyh4lxeyX+9qpg0dp54pbXQcuORX9KgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=yF44EeGYt6GhhwIiaaytZHjoD/R8AGz4yMFF4kNGENg=;
	b=n7sD0XIWKl20xcRDubQQuq2cs0PMh/wVnFqN+wAIGqQlz6zjTj5yoWPsLulvKztvmP8X
	 KMNafcEAJVaWsK5I7m8qrhEndIYmZu9qsmpLcDh+XAavj/KoTLSAkE/rFr8PSKpHJVbLH
	 4ZTosujpT56dpf+ipDAJcPj0gxmUEOyqB5mmNF8V6DsCv4oHyFJewh8Cu0bKMp3H//LAP
	 WC++CFwXWXdiMHxpgdtjJiedlK9i9YM4eamFQOFt+pdwF8qUg1luY74Xuw8gkLqTBEcxQ
	 3R6hZzNhryDzB+pT3Ua2cKl0cKXv40VbQBtpirsWLskASykz0ijnFW82hBnqvIs/8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lna214Xp;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D351606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 21:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D351606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lna214Xp
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso825570b6e.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797974593; x=1798579393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yF44EeGYt6GhhwIiaaytZHjoD/R8AGz4yMFF4kNGENg=;
        b=lna214XpnKDlOQJ2CvKawnlkEaGMbqHOA5N2abXGWkf6FEublA7Knt/6Wpf6W6lh/r
         ixmVa5LsL5kG7vWaBqawzFiItRo5ASTrKa3jPqXSb81Dymea9z+i1el7KtKgMAQ1taaS
         otGmxwOgzf3nxdpp5RZJtbWnnm288r59Lzmk2IrJiEVthyF5uZjiMYFBXNoJcYduYtYT
         x+s2YWDVjqOQx4wrT5xqiPLdnWY/3bK9ocM7nVY+/cy7Hlg2fsp4DCz6v3kZFiY40Wkd
         cxPcR+9IH86tcrwmSYdBocfswqpNP0ZTj8tsfD3qkHl3ZJZel2Y0v+Lv+Zz1P3gv5EEL
         ihbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974593; x=1798579393;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yF44EeGYt6GhhwIiaaytZHjoD/R8AGz4yMFF4kNGENg=;
        b=HzkfiTjUnQL0MJksaDc1efK42Yoq7zwkGhyyMK1xMyPYECsFRs1jUV47Ps59mmbG+Z
         LCBXezWXvv/oqgyK2CowXFqWTmeIfhDl+9ru2X7sg5yTc9TzBjZi1MoVIsPbF42tBEhx
         EEhURbunveZV9GHBSuEwaPJvx03vdvF3ix7FuR0nOnPHtCGfQGMRdS5McR/7FGTDtP2G
         D3nv4rNiRma3C5/wVnX5KCP5W/CpnAZHL6PntxbQjfUiFzalRI50f/ZWC0D++5yFZ+BG
         ZdUqAlT/do/8ECt7rbGq7ajxuKKKHiqMTGIhfUIac8XBhcY4/m4EBwAo1NeQPKBu2K9v
         8bjg==
X-Gm-Message-State: AB4q+uHuzxGP+5yPKFWOCuW8bpt4+JiQyTnBEjkh0FfJRuBypqi+iqjf
	XuFz8eFxBM/55F0zBRu5raCJPa3QvvJw8KJ+A7EgZvMKcTt1EbjULkD80t5Y7WsP4gJ7fGeWV25
	C5Mx/Zl7TR3xeE3kEW5ZDBI+UWq/Qr0L//5d24rSPNGqQNXWxneveW9eLt9K/jDwhnufaQmXtJ1
	dQ5rcVCDhZ9z990uC4IcnJiDZzchhbJ1Sg7lSmvGIDlLzNL16ggIl3CNoFoTJNSvXruT135yilI
	N4=
X-Received: from jaav8-n2.prod.google.com ([2002:a05:6639:1c8:20b0:624:d885:6679])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3c4a:b0:57f:fb18:e3e9 with SMTP id 5614622812f47-5899eacab9amr3127373b6e.55.1797974592919;
 Tue, 22 Dec 2026 13:23:12 -0800 (PST)
Date: Tue, 22 Dec 2026 21:23:11 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222212311.3389313-1-zhenwenliang@google.com>
Subject: [PATCH] media: vidtv: create ES pid contexts in vidtv_mux_pid_ctx_init()
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-media@vger.kernel.org
Cc: "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>
Content-Type: text/plain; charset="UTF-8"

vidtv_mux_packetize_access_units() creates the pid context of each
elementary stream on the first mux tick and uses the result of
vidtv_mux_create_pid_ctx_once() without a check. If that allocation
fails, vidtv_pes_write_into() writes through a near-NULL continuity
counter pointer and the mux worker oopses.

Create these contexts in vidtv_mux_pid_ctx_init() with the other pids,
so that the failure makes stream start return -ENOMEM, and only look
them up in the worker, with a defensive NULL check, as done for the PMT
pids by commit 7d8bf3d8f910 ("media: vidtv: fix NULL pointer
dereference in vidtv_mux_push_si").

Reproduced on next-20261210 with KASAN and failslab: one failure of
this allocation oopses the mux worker (null-ptr-deref in
vidtv_pes_write_into()). With this patch, failing each of the 8 pid
context allocations makes DMX_START return -ENOMEM, and a later stream
and module unload are clean.

This problem was found with AI-assisted search for siblings of recent fixes and fault injection; I have reviewed the analysis and the patch.

Fixes: f90cf6079bf6 ("media: vidtv: add a bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/media/test-drivers/vidtv/vidtv_mux.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/media/test-drivers/vidtv/vidtv_mux.c b/drivers/media/test-drivers/vidtv/vidtv_mux.c
index ea2ea53102f9..6f0c390ecb48 100644
--- a/drivers/media/test-drivers/vidtv/vidtv_mux.c
+++ b/drivers/media/test-drivers/vidtv/vidtv_mux.c
@@ -76,6 +76,8 @@ static void vidtv_mux_pid_ctx_destroy(struct vidtv_mux *m)
 static int vidtv_mux_pid_ctx_init(struct vidtv_mux *m)
 {
 	struct vidtv_psi_table_pat_program *p = m->si.pat->program;
+	struct vidtv_channel *c;
+	struct vidtv_encoder *e;
 	u16 pid;
 
 	hash_init(m->pid_ctx);
@@ -106,6 +108,14 @@ static int vidtv_mux_pid_ctx_init(struct vidtv_mux *m)
 		p = p->next;
 	}
 
+	/* add a ctx for the elementary stream of every encoder */
+	for (c = m->channels; c; c = c->next) {
+		for (e = c->encoders; e; e = e->next) {
+			if (!vidtv_mux_create_pid_ctx_once(m, be16_to_cpu(e->es_pid)))
+				goto free;
+		}
+	}
+
 	return 0;
 
 free:
@@ -299,7 +309,11 @@ static u32 vidtv_mux_packetize_access_units(struct vidtv_mux *m,
 		args.send_pts = true;
 	}
 
-	pid_ctx = vidtv_mux_create_pid_ctx_once(m, be16_to_cpu(e->es_pid));
+	pid_ctx = vidtv_mux_get_pid_ctx(m, be16_to_cpu(e->es_pid));
+	if (!pid_ctx) {
+		e->clear(e);
+		return 0;
+	}
 	args.continuity_counter = &pid_ctx->cc;
 
 	while (au) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

