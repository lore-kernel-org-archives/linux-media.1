Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184894;
	b=yRpuzO7mXt5++pxHxRu75NMeFUMGBYKv/Or5V5cruRQQi49vvjaBI7Tb0LhfDjfcEVHn
	 DZmG9SdI6WHvDkLpPDUcpP5BXPXSMKRA45ZSdvcChf/ib97qeatOd/4dfS8ja4a/VX7L9
	 W+Eqj0ZAaNdr1ngpL8sjE2alGPQ5JTKJ682HqCeTLXJ5HhZDGHg/xwYWvQKAQ/YLnOLpc
	 lbnxuGNoOz39t1dmoBAFRDEB5SVtOIyP19k1NHc2uLPw6s4DEhDi9Cs9mKbm/YRDIxBDF
	 cWpYCsEKjsjcynu7x0u3sb/TQwZ3fQ271T3QsfckIB5sUV44UlqPTGvDzHfITcTPjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
	b=gglzEAhAAkFpA9vV2mbmrYp9VoIgpZ3ztOJGngUyEcVGwB+EWlKYL6HElLTLWljsUMBO
	 t+ovhVScz3MPbHkv0VvhyhbgA3haIvuEfwjizpVnyd1FlMbc1WRwsBtkPkFr1OmqW8oyQ
	 yAniAhNJOjPFAn2HYy3l32zrci06Ov+KdGxyW98CEERweWyXOAJAT6F6y22pcfX+PrHaL
	 CLxGPcgdFcdi3Dg+hgcQ5cnp+D5NuuyPI9n+F4+h4eATaiufuf7aDVmUTD07748PNPlUX
	 CERAPKoCWewqrNQKJbHlcf/wZwCbAEjco/WQmCreRyAcYNtUkgj+Z+mnq+2hlkZFA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUwkbdK;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1969606A338
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1969606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCUwkbdK
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6121787eec.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184893; x=1798789693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=VCUwkbdK+oobRll8Q37oDMgksUkLBPTMjvr75AT3sV4lYERBZQP1LXRNzXEvS9Qzaq
         N0XBYtzcVp5tfBecUetUzTsHrLHa7Vbc3PNG5of2XzzoUu3FB7kpQMsEU8EQuchu/IQD
         PNsjZZQtzObL8/kFM2tkM/JMJ2T1gm1E5MFbWoPksm0qkYD7VAdWCszdOzO+Ozbooz21
         lZHkQl6HIEn9US6JihWGJ0xxd01RLnnfnkcSFJrTxdl3SMzN3pi8FXQULwrtm5ud54yI
         WscQ7hNr5q3ZyGzo7xnc98VkOJZ+6hJOkgVeG5ExxKVKYhD4s/05RZuDym1L0XiiP84O
         qdAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184893; x=1798789693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXBdFO1FUSaCtGFXJpoSOW4S5lhcsPWau0sVKJebGzg=;
        b=uWtBQqzlAjz4+PObrCydA6ctCrFX2lI9iW9dEqam4BjaXABhIwGuCFd7RsyjxPaXAS
         wXKvCBwD6J0cnGp0qOnG6acfcvzGSnISWOGNhWXfLr9YvwROOGidtdanKLtfzEI0X2Co
         zWc8Wx3jC5hUb21kcZCLuWcC6o7YEFBjAuHEZ6SgWhl/lAZeHh8xFUfz5YasrHPwinHp
         QWLeSKO6p4iyomVVdQy50Oc1ZNRNCswC0fD+aZFKb9AOwJyfFQTIHwku+Dogb0LdW9mX
         /Isnpcg5w2dtAQwx8b/Q6+Gj3h2/DRO7/0yVgKURN4ETmowW8A0M0XwGfvE4GW0bnUqd
         EKsw==
X-Forwarded-Encrypted: i=1; AL+hErF2xyf97A+GxOOrkMnbFEmN7k8PKuBBJlwfhuynQP2iKzf/v5jYKbHBweRcV9NDknOs/Xk3/p5kLNMyZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxfbfApM0vMzOL2WJHTbdJCb7et7/PwMGEsz0Q5e46IeOkbJMX
	VgBne8iynORUACDZDtDnPdEE8H3PCNC2gC7ZhyU+AGpqSx2YSUp1eYFO
X-Gm-Gg: AZFdTZesUizrucjPZiAZfVtpWMZ7qTi8xCxJlfHkrmO4zJTz8cs7CDZhF7kuEUPhAcP
	MrGeL/taHvfqxSIRJMERZApuzXfmbGJVw8evPubzuUq7pnIqMzzF4lGs+djcrnonEJAov4MJNEo
	T2v/WjsXs3QlWa2e9/O3e6zyBvTXlpLMzxbEO++BamCwiYmwKcbrDJlzTE8btcBAFOKO+v7voRs
	fDnIIVdh2IDeSecmLssZrzL1W7IOLd0teJCYiEozqQxQsyqKw3WCBGimcpJcqRsRLccUansbJ88
	Jy3jtoGfvV726BoV4gONTTQ7lC762OW3i8gIBdLCihT3kuczHij/DhMvFVhHlzJQTm/H6//QOrz
	dLvFcTHlPqU0hjvuPBggvPNP/Oz6ei3izKJA16bx7ftcEsM4WRM64E0BMKDZ/1T14aV6272VwCb
	YOeaEvpRwt+zVfAFGlZrcQx/dDHnMdCgJq3WBQm2s6XR/OLShjf496zXaru0745UqlBHTJsRc+C
	2XAGPmxBadIKFGSM/V42yvlxSVOYxe7wU35uCTg9G62jV0RyiNfDW1rIPltTrR7V19ozxDJoNTZ
	mmsSR/GI4IB0uMm0UGSJQQV7encoqwX+Y4UcraIvx2N3Rw==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr14592538eec.8.1798184892673;
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:12 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] media: sun8i-a83t-mipi-csi2: power off on remove
Date: Fri, 25 Dec 2026 14:47:46 +0700
Message-Id: <20261225074749.299670-5-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225074749.299670-1-congnt264@gmail.com>
References: <20261225074749.299670-1-congnt264@gmail.com>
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

sun8i_a83t_mipi_csi2_resources_cleanup(), used by remove(), disables
runtime PM without powering the controller off if it is still runtime
active. pm_runtime_disable() does not invoke the runtime suspend
callback, so the module clock enabled and the reset deasserted in
sun8i_a83t_mipi_csi2_resume() can stay that way after the driver is
removed.

If the device is not already runtime suspended, call
sun8i_a83t_mipi_csi2_suspend() and mark the runtime PM state as
suspended.

Fixes: 576d196c522b ("media: sunxi: Add support for the A83T MIPI CSI-2 controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
index 46604dcc8dcc..8915cf4050aa 100644
--- a/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
+++ b/drivers/media/platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_mipi_csi2.c
@@ -773,6 +773,12 @@ static void
 sun8i_a83t_mipi_csi2_resources_cleanup(struct sun8i_a83t_mipi_csi2_device *csi2_dev)
 {
 	pm_runtime_disable(csi2_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi2_dev->dev)) {
+		sun8i_a83t_mipi_csi2_suspend(csi2_dev->dev);
+		pm_runtime_set_suspended(csi2_dev->dev);
+	}
+
 	phy_exit(csi2_dev->dphy);
 	clk_rate_exclusive_put(csi2_dev->clock_mod);
 }
-- 
2.25.1

