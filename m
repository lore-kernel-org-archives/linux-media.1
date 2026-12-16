Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442709;
	b=bD90IDSI+16PhDLF+E1OOUs9Ku/0EPEOIs8UtKfvjctZJYATyk4jiHNoIe4ymSxjOOkS
	 QmcsjZ+b1AQZx/rRF/fzPZhtCkJuQW1jQQRVufchAXT5u7N9jivBR6KlcZTtF86I4booL
	 tlUGHHX4xRWZC1ZGzbZzJ6JSYm5AyX0XIoFEZICcIf+1U/dJz9+G953zfTOyjz66yqNWI
	 0Cx9NUYPeunOuv+VeUfJ8rlAgTmCEg02DkUgahy7oH7X2wEelLqMtxY4sASW9fQh2yTHL
	 vI0rCXNrs2Tu6svAsYKdU8UyrZTjPoFmvk0o5KN6o6BWaUeBh4w+65aEXSETeKlOdFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
	b=lxz6LyBN5UKrt8ssTHzv5op35Ax+CG1c5ODZngQiJ/UzF2Dgy3Q4bwh16Obc6QWGUlDf
	 jxXhwPdwYeDikvzwsTDFfcFuoD7UBpnyzPPsCRsBsNSH++eypsM2djdVLOe+vzY2KV8wD
	 lWG/THzQ80/JZVxcR6iO96r3jlNKi8hEhoDPqbfEF77GQZOR27Ii86dbk0ITN3RKrGwqF
	 vl7QbAD0owpCwzP7wPLgFkCiNm+wrdARAYRBHvJGQiPHSCvC0Dh5gvytFtQ57Hvi5Damy
	 /uaXdnC4qP+g+1HTEdgkJSCerdrALKsA3cPM5wYSxocr1EvB7/CBpgwBO9a+GtIb8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EY02Opux;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40564606A691
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40564606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EY02Opux
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so2810759a91.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442709; x=1798047509; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
        b=EY02OpuxK5iHDGEiiAVK8gvzWD5sIhewcfYrKuMGfdD9mRKPUbHckTfQubeI8TNnAI
         P2hG9GlLHlEYBVVO5t0bsKQ0b77KJ5BJdG0CAQ7aib4WZ9ddlryQfqm8pMs5Rg+3CsdR
         19D90NrW6BKReTdLZsG178a25/zT+6HKkHcir49/VAX+S7F3V2DcDr1AsJlP0D/qZjET
         E6YuZ3k8AdOrFj62iyAiD9ub70PEP81wpDhxDl9VAFLr7OOoW7/19rRk7GCIylcHjZKQ
         99qHS1TodDM9SH7VlBNSs2aNQh/Wyb7RzicqGa1bgS1YT4yIWcdHWzPjpEGhMzwrU2hK
         wPjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442709; x=1798047509;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
        b=h6KgUjS2lzn7409KGeAVSbTm/kqUpZslb47ypHKRIi9Pq6VvP8prvMzXaYYiy0/ybR
         24g1uT5Uwg4VSMqku4Txpqb6Z/ePX2VsJUZuF5eh9+y9j6gNOqBX95dys/nMKTmOmaMP
         DC9wXJN90fWnLpiWtn5VDE854tsgvG4QwwsTxkcd7PBu/F3shwe7FjBTC0Pzq/w3+eOT
         d6bk/x0fJNP4z5lshIEfL0KGErNNoeNokv3VGOT+XoxBYyEOHO/WdBCrXljx4z2BYG6E
         rQA3QQmF17vOQGHsDkUVMfjNeWCkMj+6deDOV4i5rc2d3onjZLbN0v2/hC2dMyeg1MoJ
         Tpug==
X-Gm-Message-State: AB4q+uEB+j4/9QD4hf7J7qi0gNjVnf5i5x+XUKfI6vrg1RYUX2T5FFcJ
	etQge4bThxjG9lh1fesYOXjNVsSyi+EtSo3ayjzaH6XD8kMKUoIsPscIofondYx/TaKAc4obfTN
	USQ==
X-Received: from pjbge15.prod.google.com ([2002:a17:90b:e0f:b0:3b4:8ba2:8801])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:d351:b0:3b9:564c:e041
 with SMTP id 98e67ed59e1d1-3b9564cef3emr1291481a91.31.1797442708563; Wed, 16
 Dec 2026 09:38:28 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:20 +0000
In-Reply-To: <20261216173820.59433-1-elkin@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216173820.59433-1-elkin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-4-elkin@google.com>
Subject: [PATCH v2 3/3] media: amlogic: c3-isp-core: clear src_pad and disable
 on error
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

In c3_isp_core_enable_streams(), c3_isp_core_enable(core->isp) is called
before media_pad_remote_pad_unique(). If media_pad_remote_pad_unique()
fails, core->src_pad is left holding an ERR_PTR() value and the ISP core
remains enabled.

Because c3-isp-core drives multiple video source pads gated by
pipe.start_count, starting a first capture node can succeed early while
starting the last enabled node fails in media_pad_remote_pad_unique().
When the first node later stops streaming, c3_isp_core_disable_streams()
sees `if (core->src_pad)` evaluate true and dereferences the ERR_PTR().

Reset core->src_pad to NULL and call c3_isp_core_disable(core->isp)
before returning -EPIPE.

Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
index 553c808f8f3b..e38525958b29 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
@@ -320,6 +320,8 @@ static int c3_isp_core_enable_streams(struct v4l2_subdev *sd,
 	if (IS_ERR(core->src_pad)) {
 		dev_dbg(core->isp->dev,
 			"Failed to get source pad for ISP core\n");
+		core->src_pad = NULL;
+		c3_isp_core_disable(core->isp);
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

