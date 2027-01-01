Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831550;
	b=jQKFuuM4igEuT2wE7EHR4m5QbufF7RwesSOiC4/Kk3ZqGXmvCbCn8L5BBpSyxCgd1gs7
	 MBw/teWmBbY7tN+eZ5V9pji3BCkTEN8VZOKVNCKwObOcx6uGf3msG0Wqnw86HcJWS0hXQ
	 mncckQgpEHQ3xc2vGA6E/nigs5riciOZtlGAj73/wuTdZltOGY3YjMCE3BEKWIOTHeiOW
	 C5ND8rCOfhtgZJdwCKeIVsxVnbhRjaoxbenJFzIcZHujOTNRjD8jXG5tZXlKJJRL593VT
	 Sj9+Q/S6diok//ajlKh+BfSY5GSOr+IYJHn0xAmnFJ0arlKMXqYQXj5IHeUhNlOChbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831550;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fgd3cxv8BJOubUO3DN3ZUAT1o7SOtyUWYjiMXJIGC9g=;
	b=qmSrbR0ZPbjkpR11NFg0kj2YDW1RRg7KIpCsbS1EjI43wDtrbjuJqwNrZ4AC7f3FjwbU
	 y+WFSKjXYmg93fkuh1iIZG+d/zkxGyj9uE5Hfpn1qmWaVaUB0heF5Tbr0Bhm9PZoBq6Md
	 Z9K4zVycV16lLZzBUTDyaG1ypBminbuOA8evfdBsGcbHixE/5bn8ET89hiUZeKSPwuGIP
	 6MqNrmVTpL6vQGMRyIDA3UIRnWeFHBsxbOtJnnEeHnKmfElkB+uOk+pJHMiR0oc3zIuGb
	 5mOPbOxzlMm392CTtH2F8lBNfu6mNuUtrNRKFZ6rLDQrUHeDM1A+3/pVt1pbaDKml3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJjBVZqM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B61606A68B;
	Fri,  1 Jan 2027 19:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJjBVZqM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831550;
	b=WqSLVVbLE+kyHrA5Bp1fExcCnEgIIyjoagN1/1hGVFwOqWcC3k9wPqlRu7mxqWFXcIUL
	 kPADCNlly6Y4T2BAk82uASxsVzsX5vRdIMdKGyHTQj7Aj0u2DdgAsnnNvmqIY0bff4UVh
	 vYaVBxjDfzZnuUmYTha628qjdhrIq8jbGBls2yRmZy0iXvBG4RZeLqoh4KlnvjmbbQyhz
	 n5PRTm5C7ksJjEpLd11XINRd2ybwTaP8SM3B7SzzHvLivtd1yNiz7YSeGlD68pqLsD3hU
	 pkozHAUt0dem6jZae/yDkQRxwL2X9T44FbTZ7ovtwqf4g0tLh63OTydA60nTROzz9/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fgd3cxv8BJOubUO3DN3ZUAT1o7SOtyUWYjiMXJIGC9g=;
	b=UqkzaH7fk/oiwooE0kNGhqc13tB50dR1GjLpvSKzDu0juvVupM3Qgi8JeVQjQlF+cwlE
	 Q9FX+tXQXsHffwaN/yRKO+vmW80REGOv+3fXpE7Hxap16hIhYLrMPDvDMvBRV6j7UOMpW
	 sgJ5RD+0uDI3xumzspSwflFQqPy+vim2r3+8LHYLeyo3cESVJ0tIkxJdJBlTXeb4ULNxM
	 rtSPpwaeCowes8Fi1OC6D9++S598nQuVx4os6QkVJC2Wd0K94WL30ch51+wolGaIqID2u
	 F+pj5vSb6JY11pYGMnX/GjkmYniBIWDBeHRlW4l5dC5uMicCHNnyeftIC3C4Xr4xQfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9344A1F000CA;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831550;
	bh=fgd3cxv8BJOubUO3DN3ZUAT1o7SOtyUWYjiMXJIGC9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lJjBVZqM8/FYcAQCtlRUNxcz/6pGj839h0NYDqlU4kLgeKlJulddeuITid1FPFc9s
	 fTanSr2HUKO71XTptdIAaSmQZr6ku6IAxQI/+i0sMqN68gxcs68zFyYjypXaGdx/Fh
	 MGfwo+GkcORsoCeKpbowdutpS6Z7o6ilG80CXBNx/7HH4iqHYrRojFKKLYmdRvEqCI
	 GBf48CtvKXy66LnUR6/azd5tP366eO2F84sjwjRnel8/l2Zmu8/y4oCUOZWtmljxzD
	 7xKFU9E9blK/RxIslc3fnjBpGkQ9QejlIhxR2NxICRIDjkQc0PhFa4lKoxSZOPZdzy
	 /LCTQdfyPfEdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23D8C551A4;
	Fri,  1 Jan 2027 19:25:49 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:25:48 -0600
Subject: [PATCH 1/3] media: venus: core: reserve full CP IOVA region on HFI
 3xx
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
Message-Id: <20270101-venus-hfi3xx-v1-1-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
In-Reply-To: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831547; l=1158;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=x4X1rsESAyBRWoTzQD3bQfbj8bRhRuAZcGgXLcEhgN4=;
 b=3UXLjhxxRJVKS+RogPaxUrCAP9qCZ/coZr5hDlrYsMN7/WgMVqufaJHCdIQYxT/uflsNIg3aM
 If7MMSSDDTOAy23Q7h6UinVDGP+u9wL+8CF9ZHLJzda3UaCBTyi1vhN
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

On HFI 3xx platforms (e.g. SDM630/SDM660), core->res->cp_size can exceed
VENUS_NP_RESERVE_IOVA_SIZE, leaving part of the protected region eligible
for non-pixel IOVA allocations.

Reserve max(core->res->cp_size, VENUS_NP_RESERVE_IOVA_SIZE) on IS_V3()
so non-pixel buffers stay outside the protected IOVA range.

Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
VIDEO.VE.4.4-00060).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746d1d..f7716ad6eac1 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -473,6 +473,9 @@ static int venus_probe(struct platform_device *pdev)
 	}
 
 	ret = venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESERVE_IOVA_START,
+					IS_V3(core) ?
+					max_t(unsigned long, core->res->cp_size,
+					      VENUS_NP_RESERVE_IOVA_SIZE) :
 					VENUS_NP_RESERVE_IOVA_SIZE);
 	if (ret)
 		goto err_core_put;

-- 
2.53.0


