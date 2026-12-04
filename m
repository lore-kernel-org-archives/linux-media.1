Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381510;
	b=EwyelVvBlvJRN5mqVIi+bqse45deaK0UTzEXAISLv5mwHctqfYRQqSBONfCGsZ3IqGqT
	 k4p9Q4V2e9tg8Wo2vzGobGFjvA6Nbsq3tvJQFy3E8702WSX/YQcJUcDbR7/UakEvun6Uz
	 jEE2hGgINq/dDfBVcv/cCMG/tGuNcroyX0/QWfjbhRw33YAWEXknzeeVH8RJCxpKCT2GE
	 hNSjrEYoYVUNLt8upWF1URnr9udg+Ix6nitl5Viz5Y2XjzttoYzopiIVJvymv7+gxj/FF
	 Z8a3r9nR6OE4dlWA0Gpj395+iHeiAhTOptLIMQY5cWBff9hX0DTfODMLzmj2EqNMaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
	b=IGzuFkE1T6mvdBIbmsClB/kawaSTkaTBT11Knmwc84/5XRrh/5AMfIc+SEVJ93QIhlGT
	 B2OIOYYH/mJrAsObcq8eawwYZWo3zqi5fjkOKEUv36SxbmSD1JpkzOlbYoIlYY5yT3jRl
	 eGFLd6WmLHVdj8J9wTrSlEPBvk0F7XaEdlHZc2218wgmWROHl62k75Sc1gnrSO5gh8ZnI
	 R1whm8GPl6nTmiXwfHUh1anyAURQg1PGpg6CrPowjGdkkfzQ7+XJfOF73PH9EgK+howPi
	 NwgUJmT4tD688BPdXqebfE/ae1nEZdoHmfy4j7wcYRV1dKnyvPRmwsgIdFqNKNGDKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mem4JTRU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8DD606A684
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 10:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8DD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mem4JTRU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so6421765e9.2
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 02:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381503; x=1796986303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=Mem4JTRUQCk5jJXEwhgZupoR2EYy6zIXh5f6xTGs4+5Ipyt0JpwR9yeCjq9igy0gJq
         nMgLvEWio5yJpshIgZsGqXI61foWeoeyyjaHFqdKxIA50bFxWpbJms0FOFhraKbzl/lA
         MNFNEhIeeLCMOzQo42qFk+fqVCUMFaR4GjxtHAczL1Go+dBM3gdC1xLrb3KtZnNtWOIj
         pvo5/x8PQ/0HYFsc8ENIu4OXv90bSgVys+NwmqlnYFDIfyfY8G2m7zcWw1cRKy7L70WA
         6mJSmzPCWRXDmcaqqMq60Ub0NkmbmzL0JLRdoBkklxEvhvDxEg5E1bcrrpU0lphyYuIt
         jhIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381503; x=1796986303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=r6WScX2xUthqGcHrawPqsg24rt9t4HMn3zkZZ4wve9qg8GIb6kd0uk/4IdvRS3OVRE
         oL5TWwq8Mdiiy7bUtjm+BOiJoqkLz942A5Vk3xOWrfAI33Fld7u6GCVapuiZxAEmwnGz
         SACV+ln69/7l4f0NAmHPL6AUAfr7r+FNWImi/0Roz+Gb9IsqDVGUxe5jwcj4wqubxlpK
         Gjz5JC9EYCfb8p8DivA941FqYaaYgAarHd/K0ZZ3G6556a1DjiWfyPPMY4AFQYQ9XJEA
         pMsVg0fEGY8doL9YiovGgwna3ywIFnehVngn1G2yKRm/J+43PDrdna36reWhlJbsrEld
         kAcQ==
X-Gm-Message-State: APuU4Z/dYtl5iXuCu99fEutd6PMXpvOUJpyCpsmLJupJDU7qnAc9tfkm
	2ZpZq8XhQOG1FERTlhFE0IDnPgwDMmYjjT4vBr319aIuhrmrvUlnNx7p
X-Gm-Gg: AZFdTZdx9cmLXMuq/81Il2xlOMlTYzTUgpiUDLLE9k8L0kpPs7MUETxWrC0G4PimbSK
	uI1RpU/qdScVZoFYAsTCn8E1MR1nVAbOrniI3b3uAtDj7o6PFoOkUwCTlb57i1j2aGpAdUsLdLd
	OKwTZY9in4wyKNycTVRJl3qOaSkV5/GYSdWigZ3p2c4bUk2u/TOrgtBSDFlTgbc7NT8exUIxQTk
	Xn24qcUQgBVQxVYO6p8yKo/N9zZv4IDe9Bhsn/qN+NaYihFBmJw/32m+WXsA8mKnVHxcmCqV99D
	2D743dRR7C2zgLX7n9ATI44hP14tT2Afp/ZBwL1vNOjodiE0hFfcirM8gMYMNhoGYN2GXq/Q7uH
	/SHciJ+/i4yJJylxHE0p6d972jc770HMDXoQMP2VQBKphTw6vPmTjnI/PS+ddxjr/UQe3xfxKUI
	hboI/2lfq1aMmT7+QlMxNqCmwohZ2RLod1MGp16Wp5BLt58Z2iTYBMVqt5igjWswt0h4GRJI2NJ
	nTLYuRp/waigDK8IHsA+tB5nyA5ZVj4dCs1uTj/JCygsed+H9S0LeDzx69mEdO9OGtpFCExGGcN
	3lhfGCoL+Zwk0f7/GCKodoNWQ1+crRCsc9tHivLWHLlEvjqjVNN/D2csthJy6PHSFnUgleaW/u5
	kYYR8W7HKanE=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr31463265e9.8.1796381502900;
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4902321f8f.44.2026.12.04.02.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 3/3] media: sun6i-csi: bridge: Remove duplicate mbus format entries
Date: Fri,  4 Dec 2026 14:21:14 +0330
Message-Id: <20261204105114.23758-4-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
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

The driver reports MEDIA_BUS_FMT_UYVY8_2X8 and
MEDIA_BUS_FMT_UYVY8_1X16 twice when enumerating supported media bus
codes.

Remove the duplicated entries from sun6i_csi_bridge_formats[].

Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>
---
 .../platform/sunxi/sun6i-csi/sun6i_csi_bridge.c      | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
index f9ee94fc1293..0331b55f489a 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
@@ -93,12 +93,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_2X8,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_2X8,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
@@ -123,12 +117,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_1X16,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_1X16,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-- 
2.34.1

