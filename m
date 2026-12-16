Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442707;
	b=h36Wk0eW/7nXu2ITnMVOFMv76b2/8vSa7eU/IxP1oJYhWTrrA0kvgMhSITjVThKiSOc+
	 2hMrj5wt7yS3jUKCZnzwXYknVul6FLJoIJPkEnPCObVKTSe++bxjXWElv3xbofCfVRN9W
	 pm3kmqYGp0wdRH6yz9Ez6qTsHZKwO4sLFhJfa4OEucKfZst502nVHec/+xNnV7/ZPqqdn
	 5zlDPiLy7v1M4h1kE3PByEEWfb6iaD3CcV1rymHBPGIHuK8V3DbuL6Agj0b5tWy6sNNyT
	 A2dRx6SHfI32aeu8z+0xdT0g0alxzo0hbNe/bjCFUwVeDEVrRI4/o5RFAdNo1potufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
	b=leAeEN6ktSRRoPrg6I07CDHQ1FFJq8P5UbxJbGvu9AUw3t4F8T4SafE/a30clHm9TcoO
	 mEOrfT5T6IsnzMQUJ3yPu0wSUAIDyFP1tZCaaET58snNDLtu3Sga4OUOpViEEX+Oxdxww
	 gR+hYdsUzj03uMWvZaekx5NniaRQXGaWZby1jwVJwHlx7cImKubB2aQmU+h5QrivyNSzH
	 vJ2qSKPPTYB0/Dzhn/KqeP/Ls3dbtao00WgpBrZeIQM9DvcQry4Z5rZnJ5G0VffNkoVf3
	 rDdgt7UY8ckd+JTRvMGTZ6HZU6zcnRkB4vJK/+LKXOa5lxPed2luQqUv97WxJ/cEnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hy68IDkF;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75854606A680
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75854606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hy68IDkF
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-865e35ffa86so2262460a34.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442705; x=1798047505; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=hy68IDkFAbMGjo4DCgetU74FOAx/wp7s6jpm/+0NKx1stUHRQkhga8rQhxA6ILM+WP
         b8hvFj3QiHfYlkUNl/pW2v/llTEZfyvWba3IziU+NbJW/nsocjp8nU4+1yLhX9ugijnM
         GNsB6KZsdChZ0q3itYq4Cunw2HAf0DIoD5IboajKgHa4LN2zTXKX6UDeNu8J7FVRlhXo
         A3CQYEaX2zQL9apQjblAMgmKxp/ZVkkxD8F0aP+XhzzQuor9JaiO29lkgBPB6sLOqrQG
         h5foDPAm5K7RSUcwHgFzIKvWNkBjtO48E0ANUDnpNQQm/roJVus/KHExC9icc3iyn3i6
         qfpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442705; x=1798047505;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=rrrKhF2oHgeZ7GtAlHtQNmwXce2M8aF9KLtoVV+lRmjrCjhZIx5ZYNeiIf1JWS8YI3
         +CHJfHM8n7y3MEqTsOaW4Vb2aBi0METarzPjvRkDAO+uMyCNXjjda7uK3v0GQI0ylGqq
         HtYWZ2Qjciozr73rfy5kk3eqkYpDh5FB4KmFsDvuRuNRffJD1fP/Pk6RomQWr8ncBvvF
         aMoCzoJiXExBZxx0ROwwERsqi7qt96o0G1nDKCHQVovq9nQFwBRW5+fzQ3xW6IHtXNmU
         iLkkf/1vzREg4ZIIn+5qyX1WQSKsQ/0vyVzQ0RP08Rdd0mz6mwFjbHuUaUdXn2FweUP4
         nUNg==
X-Gm-Message-State: AB4q+uET7NNqebDf7n/FdYouI5pjkBlpZYImTNAU+9VKxd7f/9b9CAW4
	ApAyCoVhD0lodhhXBUzul/1OhaWuQ1mgwtflfsPWBzsGdvbgChJfqPj681mx8ZFo3K77aPUrIzN
	o1A==
X-Received: from jacp6-n2.prod.google.com ([2002:a05:6638:e186:20b0:622:24d6:7d27])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c8c:b0:703:10f3:89e4
 with SMTP id 006d021491bc7-71f6815154fmr2699889eaf.42.1797442705051; Wed, 16
 Dec 2026 09:38:25 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:18 +0000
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
Message-ID: <20261216173820.59433-2-elkin@google.com>
Subject: [PATCH v2 1/3] media: amlogic: c3-mipi-csi2: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in c3_mipi_csi_enable_streams(),
csi->src_pad is left holding an ERR_PTR() value. Although the V4L2
subdev core currently prevents c3_mipi_csi_disable_streams() from
running when enable_streams() fails on a single-pad subdev, storing an
ERR_PTR() in csi->src_pad leaves a poisoned pointer in device state
where disable_streams() checks `if (csi->src_pad)`.

Reset csi->src_pad to NULL before returning -EPIPE as defensive cleanup.

Reviewed-by: Keke Li <keke.li@amlogic.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
index b5e59e810e13..c261daef15b3 100644
--- a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
+++ b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
@@ -426,6 +426,7 @@ static int c3_mipi_csi_enable_streams(struct v4l2_subdev *sd,
 	csi->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(csi->src_pad)) {
 		dev_dbg(csi->dev, "Failed to get source pad for MIPI CSI-2\n");
+		csi->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

