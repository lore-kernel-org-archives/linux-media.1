Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798777334;
	b=UrJTbiIXiBU9dYBvpoBQlKCFnu+ZgFzW+oTimMmouPBeh4f9yL5AChSt2FXGm9yccADR
	 N9DfXzH43z3Fe4aWFVLOPnRJcG/XP8vk8yEtCezbjF5OVkTfyPbi8Kyf95FTonBsr0xCX
	 iOFAkxNa1WQTyxRzWX5Y2eYZqAHbvSUZMVqyg13C6+DFAbn5lLl9FByg9xUwBVSZxtuHA
	 y73rcW/Ti+/OdMf+cOjJYrZJlqDS3x30h4v3s/wr9VfVr1kuPMb5A2i8WOM0jBwONbkbX
	 ynw5tv1DhSx/ZCGrub2dLkgPW/SAdROEAXi5pmbIBeruzVzdyRL2Bg1fL/nfx2gHIZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
	b=lJibieRA0WbB7wrOEZp2QliM3MbiIfe3dB+jl2CQYLH0Y6e6VdlLEg30t8hjhc6GZr6w
	 BDgq9trg5g93szu/PYtvsqgcJfsmj0Sfr8uz1/JngF08rtPtzFSMF6SIoHSK+ZcR+3G6O
	 rlW1XkDJ2NhFk5uTkq8fZHwaBISWexnu3ptG5uCV4feBNH32XhtCoeEIfh2urnS3TgK4m
	 UYCK5EIyB6rESA6eoPDui3kyGfXROl2vMIvvIZmBUvoJdYCGv9KuqenXW2nQnDMkulNO2
	 phYgUrjs5ElSGYZe9Ao9fwrORJzjNfK2B9TaaIqm6n6YR5OWEBpnqSISintVeRulMwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D31W4Aj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ACF606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 04:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24ACF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D31W4Aj8
Received: by mail-qk2-f9.google.com with SMTP id d75a77b69052e-54d2128cbd9so86033681cf.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 20:22:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798777333; cv=none;
        d=google.com; s=arc-20260327;
        b=TEJV0uupMYuBkssIOzikBW7zckpLK8ChfkOQfrGGprkI0v5yuif4YOkGmFF/NehIwc
         hCFuh5WfiLoG1fD7uxibk1R/FK/bvljU42KZ4suzaNLuyQcvSgOBe9E/Gl/Rf0ugc822
         vDqTTtTgQfk9JVkeDgQaAXqA5ITpFACnOXTG6PsFPwmMQvHFkVPAZMemHxVFpz/4vvHv
         l/uvg+9a/X4CEaBP3p0S0ULSOvXU/Ay9m62CcTFDiizhbEwLJedLh8Sees2alM1EBwcb
         wqjkq1QhCB2BVpGS9zDDV9ykqlv899yLI1KhdyynI8ILD0bVLxlyf38k9i8ZwpZK0QVr
         veYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        fh=k5VDsUZRmHkr0UAtGTJauqtNOsqyWKXI/4KqbTnYEpE=;
        b=RGG5SGr8adMfqe3YvDSLNRk8laJpdIy2hlr7t4mqjvH1wVXe7bA0Y6CjlytzGE8IVg
         OS16B7KWPGRMbh/Mo98qwuTztddUOOv7k7gnDVL0IhyCEogWyy2MRIzk5lnOPH0N6HO0
         xeOCmcRxV7QK2FZ/SxBLfk7+7qCTWUJHjiyh/djp3IQ2CtVbgYgCUnJEsTJewLSL3+To
         HmgPHg08OnkKEhDDVNKj//8CBBCvotLNzN0YAM/GNPka+NOih8ThtjASuO+KFdeFzKwE
         18RLBYLx4x4yti+V8giPoSv8VLQMZrFBC7cs24zqy65urC8XnDsFjtl47PPi4gwBy28u
         dMCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798777333; x=1799382133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        b=D31W4Aj8iRW6aRKG9lJoFT22eKyQlVtMQzrHNG+iMPgxZ6ek4qWjL57/SGNoI6/hk9
         Ia1Hn7+kLLz3uxOYeVAY0CwqwiLXbwAGuNrBCT9VUld6xFeRxgYIe95Y29R/yEu8LJt7
         +migmVLULZ/eGuzFjqMXNut6ts20uGAR/MrQDlF2jFLPz43ZMC8+qepGwJ+aBKBdrJvL
         /OpIp5yOWNCYgiI55L8RIcX5WMXsJtWmsKmUEnf9VWo6itTsu2pEsNil58xiAGbHTwgV
         DbekaaaZsmVhJ33lqpUP2O/q7O7dz2aOEyHTWZOI2Qfc+algncmzU1CxV57S80u+9ngV
         rWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777333; x=1799382133;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        b=koKKQos4Xx7T4Y5aFMFqebbbQU69Uu9zoepkHmmQYO37Y1jvKJ0nQ8xqt83T/8uZQ6
         9a2BH6catpkdBZbkoDqVcKTAUe/zfpXFoqLVVHNZzUyW9JtbHtLHQo/Agw//IH3ITuMf
         VxXNibYrDdaM05RfBmIH+sT4Clo7Oto7UrdJ6iRw9h9ZxuMC1W5Zt/i3UC+gLXIkATJL
         VAP3CfA2Ehv6CAKiJrY3jQduAiAWTxgL6MZlT68TaxPAlvEChLSK94+L68xXSx9DQ/+g
         ytTgmwh0PyWwIzLi7sJcITRjwzIM8MQD9XZltVXtOw77oVjKoJQ0X+SnDkqmK/iZTAP4
         Ap/w==
X-Gm-Message-State: AB4q+uGfh6nw95k3wxIACCOES0Z9GWoCu9tvpqGn1asgQbXUSo52yiQa
	UE3YBnftlbX1ATsdpXaACrJS5evEAQf3gPYVw0ZzwMqxl20E3PTlAFHXXgdNWh/lKvJMWVnC6Hl
	ViZ5Ck4BQxkLpU59Reo7Vllwp4wDovWQ=
X-Gm-Gg: AZFdTZd7H7hlgUVoP8I3SBKkEzUyFQNlKkx7Ck8YfqFgq+vZmM/TjNVDbGohgciAR7w
	nE7joHl0oON091SZ9ffRIglQjHR2k3F6TRrV11z8TVgoF3fVz++Pn+DeyLw866s/ABaGkfluDq3
	BjCQgauJbSTFpW46bAnxAd/wSV0QtJfpTy2jo57lyeiZEiSMKbLhNHYmeFR8xCaD+YA9wQodi5f
	+DXfEXoWZQbtC0E9nb9CEiBW5RW4jY9niq7pliulZ2cgcGeNJ3QlNY16it+v6m9MBvkM1I6sJC/
	DE6pwqp2DyPBZFUErzC+oBfB1lUof4TbV73sVuP/N8wBeOM5BzXaYkJdWlnsoQAEMRaAP/tG8ht
	HSeEJ3o9pEgW4S+A2THMjY7cSrEtMy2FjE1/BCwZ7j8dqYNSbA/k4mQlQ
X-Received: by 2002:a05:622a:9010:b0:560:8195:668 with SMTP id
 d75a77b69052e-5608f479121mr413280871cf.32.1798777333140; Thu, 31 Dec 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Fri, 1 Jan 2027 12:22:01 +0800
X-Gm-Features: Aa3M54qxQKZzpFaPCqlAjQ5NX3GpTNAie2K1I9rO1bFv9MXQJfvxdsqHkPQ7Lw8
Message-ID: <CAKW5h4U-OAW+Y0_NiuuLVfN6a_m0Cm_-NySOU6Jm5DXM4zHrSA@mail.gmail.com>
Subject: [PATCH v2] media: ti: vpe: fix runtime PM usage count leak in vip_probe()
To: y-abhilashchandra@ti.com, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, dagriego@biglakesoftware.com, 
	Dale Farnsworth <dale@farnsworth.org>, Xuanzhe Yu <xuanzheyu6@gmail.com>, 
	Yige Jiang <yigejiang86@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pm_runtime_get_sync() raises the device's usage count even when the
resume fails. On that failure vip_probe() jumps to err_runtime_disable,
which skips the pm_runtime_put_sync() under err_runtime_put, so the
usage count stays raised after the failed probe and the device can no
longer be runtime suspended if the driver is bound again later.

Use pm_runtime_resume_and_get(), which drops the usage count itself when
the resume fails.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

v2: Move the AI assistance and testing details below the tearline
    and include the driver authors in Cc.
v1: https://lore.kernel.org/r/20261208051059.18446-1-yigejiang86@gmail.com

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.

    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. The issue was not reproduced and the fix
    was not run on hardware, as no DRA7 hardware was available.

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c
b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a..a5fa27ed8cb2 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)

  pm_runtime_enable(&pdev->dev);

- ret = pm_runtime_get_sync(&pdev->dev);
+ ret = pm_runtime_resume_and_get(&pdev->dev);
  if (ret < 0)
  goto err_runtime_disable;


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
