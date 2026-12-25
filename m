Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184886;
	b=uOjN/GQW/c4/zVLQgnXFpAhA3kBVSrDh1NrwRLuSkwjKrLmmFeFy80JfNK9Q3zRk+5pG
	 cFjB7HFU8y9f2plgv9F8xkDnoZ9hljrMK0a3kl103p3x1zie/GRLt5uAKqc8pwjEvQLlA
	 4GqrtM/YEjjaVs0gR36S6B7oAKYJy3KnfPL1biBxiN1CdcPcfbuF3s2BMEEcRMQKIzA5w
	 3EMEYq868r+xfD3VwMdMBTF1SRwpnaaCq1aIY63EF7IbhXSHZxV9KfvbXZ5I26mnLn8Ee
	 YdRSbNiphRzLMhlFSs/gSsqR/7wtVih2iAV1kfhQAZCqFo+do6egLg9PBruWi5v6p3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
	b=QQAumJcYmwOrNnKVZp9sdL8dsDojan6V9+GSBy5h+BZ3BH+0LIPwe0F6GBGVgnbs911A
	 Czajm/nUe+2YgG0yJN3G8+ZWiyHtNPnmIGSx5VlYrd2PHFZl0AbxewaqmvdecDC2hydHU
	 jV/58jUTRlzn0v8Vznir/6A4D0LrJKfzPL+LSyci8JsezyYRtG0NM/gYb9uiZwDQNlhmH
	 445tmUnj8MHbk4Yzkr1acMDl7sV43nZGiqvZiTWhGXOsePoaBy2VGJfD3M8QhnX644rQM
	 9uWH2NDx8BxeWj/qBG8pQtYUdkfpcKC3VJnzY8BbMeNC2+sgYA9hFoxB8cAgIOPxKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwarX0Ej;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A317606A31A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A317606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwarX0Ej
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38abd922fc3so5229377eec.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184885; x=1798789685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=TwarX0Ejay5EzByr459kEHnFWg96gMZ6Gtk0ZTmDxJnFOJC2FqLbBJn8mbt0bQBTtw
         qaZNW+z9/o6m1J14RFn2OewSh9+skxf4CuLmnOoa2DcbHl+VRFCBfbr12M5b2Z9PZ4YV
         hNZOFTDuNPbgylPRfETWDN3Ct9x5arDaTmBS2vtLPL1ptyCWpqKUxQ92nEnoD6IZHhH3
         LoIn3ltuNtrZdSfJBXELun8uLdhc/wSGseb3OSzo7GpzOfCcvfc4zKlcP6/bMsnJJYg/
         hT3sjRyoKU/DLIbGiW97L1VrSKr1UlpyLnYNzFwwxFd5M9lT5wU6SM7jjLKHha3p16z5
         l74A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184885; x=1798789685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhiIUFwY8I9clMoagJ5bKbevPkAtTletFjTGBgl5g5w=;
        b=ppRGY4BQs7gtmrf9qcXeHXiC8vTRlzFG98dKWzLnfPVlvIQGckL0xxWP71vtYUAozw
         Mu0A0ADG06CCZaVRjLBDfqQ86PMGyY2UGfTQ+Y+VCYuK0BAZJcFu7oKQUS7LnlgR8kZa
         SW0Wi6Ufca+a6xtc3xQV9B6nPaLmjvmNcqnwM1TmnaROJLy4ApVANv1i4ppvJuLuPJBY
         tCsFP2b/xUZh+YJWQDQCMKtBcHXZodrE80f2BUo7DV4jo9uOgqb9ZmNQZpGf5862YNUo
         dyoM1cAK/V+brCWqLGskMWb/Bfom0wsYvWLiFgAmTQXiCrivKfMXQ1FenbRwnqfaNrNh
         l1Qw==
X-Forwarded-Encrypted: i=1; AL+hErGSvfCe2+2fKCety8vzzeb8kZwf96nazJyTQJpahMPz7Srm/B3N2ChG9vV1/xkWFtN6HIafBdKYjH/qVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2tHLHLidKXFjYToXQv8aBsFgIJgLKsnCCIMwMPAdLC30WRsOT
	WZuMhDWP9XTKvhgA9gRIK7Vtm8YS+c+UZ5hUE1bBQD4CjAFoPZ5rrv9a
X-Gm-Gg: AZFdTZc7JlI0kXAF7FbEPFFhTPSAIEM+IEdLMzSY5FhMNyWSNKCMLoP0n2PqPaHXQsY
	HAt2v6/jfN6lEXgRAmBr59C82auNgDVGKRGzHR9jOppDP0s7M1h1ZACeFmHMzQDuLfGKnS8s+4X
	LZSRENGKGS4DfO/HW1zWxCgHyiytzXXbvHiDZtlDeeKrF3cvw/WBnOML4K0+bTQYc6ktf2PKuuA
	98vzwxKHW4HzDK8j5HU2G/lytT2zCmykrq8547oCITkEDWkw0E6PyU3C7tPP351Oqka6pEaMMfu
	FhVQrW1vLaCAuB7jgA8OWpW5F/sXQEiLTnLFrfDVWubtvJbL/NZpPF5hZIfcGBPAl6AsrATk5rC
	6PdgOtyBZ9d8r8cZ85T0Mbcp4edjs6BEnP7UkzZ4WsrxFxAGP1ZXWOyHsDIutJGyZPjFcpsZOyf
	DRU13OmohJ3RUpjWcZs/0NpDSrDzRwm+K++XG6snOssxI3BPeF14JXTHc4rs27eyLQJeNPQJkwI
	TbjJtj4Wv6cpC4oeUxY47bSyFQ744OvCj+HIJIl9Vy1I5kBxwxnRwA/ZaQbpJz2s2W5zXWnXCBN
	i/n3vyNHSHwhm8hsX74kWAjHxBilG5dDZx/MtfS4f32zhQ==
X-Received: by 2002:a05:7300:6ca8:b0:386:a816:ca16 with SMTP id 5a478bee46e88-38b278840cemr14819870eec.15.1798184885214;
        Thu, 24 Dec 2026 23:48:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:04 -0800 (PST)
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
Subject: [PATCH 2/7] media: stm32: csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:44 +0700
Message-Id: <20261225074749.299670-3-congnt264@gmail.com>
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

stm32_csi_remove() disables runtime PM without powering the controller
off if it is still runtime active. pm_runtime_disable() does not invoke
the runtime suspend callback, so the bulk clocks and the supplies
enabled in stm32_csi_runtime_resume() can stay enabled after the driver
is removed.

If the device is not already runtime suspended, call
stm32_csi_runtime_suspend() and mark the runtime PM state as suspended.

Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index a03de0da306f..79839e0da643 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1126,6 +1126,11 @@ static void stm32_csi_remove(struct platform_device *pdev)
 	v4l2_async_unregister_subdev(&csidev->sd);
 
 	pm_runtime_disable(&pdev->dev);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		stm32_csi_runtime_suspend(&pdev->dev);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 }
 
 static struct platform_driver stm32_csi_driver = {
-- 
2.25.1

