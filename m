Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184901;
	b=RIWxMb8KX9lPFmUjy7pmVC95UN3gOJZJJWVUE1o1h4kxm6bxLyFUaoRSC+59IE451uUh
	 Jm8lFYmqDIJMVuywRct/uQPWQqVKCulh2x0clzmdFHUYSXkT+QJydIEk0QxDWLpmfmksF
	 hmqF4AleGk0sQ72PwS9sWR8tBiYeKZQnuWE7mdR5cF4Wv8EMz8h/p8c71rwnXMpylYfkQ
	 ECKFBT0w02QB1XykCaYfqBJ2d4u/gJLJY0V53QsXO+jilWiPPOCDUSHm3B+goHRSZrQHl
	 qqrhKThR9wUP4eboU36dQgfBi5p4b3aniYmvJ1U6AcjDyCPu8ezrxM3gAZzTw4V+Lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
	b=G4OgrcX4A2Nu7Iza32HyyWZ5cUGMr0ohMBbmAyTGv+BefOShmFFty1HiuXwl4oRj543x
	 XxuY0QaAtJCqXjq33Fq7MfAwXdPgB1c3386HD8WguyychTSX274v2XrGDTUW3TDUnjkIp
	 d/2qmZtMDDhF3pJS7nuG/FUTjpCoROsH5ldZsqqkGtObImgE414oAj4x6XMusdTDtol92
	 G8+cTyKXQrhhERnWLqUl2orKD9J2Xd/e3zGTkJUH4R1XK3cXnBmwJ1JhtvcR9Ws3Mrq2U
	 719wPAjYHaivzWJ1CTezCh0VJCm0EkS/XB5mlMKXL8jlmbAv7+Xd2skcT5iuHlHZxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfWx35YJ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EFA606A32C
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EFA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfWx35YJ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1c00498b978so1942505c88.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184900; x=1798789700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=mfWx35YJB9n36HzL25zbnOtUEPB+5+E/jw14Aw/Eq6wlSN/s76Gdjap6N2A03yUBwu
         6k3Pt9z3OCDR7COYVI6og1L5mUL/X6qIcBlOO3lpQtlkIrX0Cr85uSVA7zFpljd/O9cX
         /dbwRb9VlwX7WYG42cnCrZu9vXUYe1YpZonbo+BJNOjzYclaLBu1dGklu6jxR6PILSrm
         cYEZ1OnSh55Zjqch2jKq9Jh4MMRZyKsWco6LAg0kewLb5LZcYH30vu6cKHtCvu8muDWW
         VDuwH8qZ2MrSVt1Te1pYabGARUD3Sf70DiY3WVWOHqDrZfUzsItm/jIIP9ft4GRh5Y2u
         /JEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184900; x=1798789700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qpSOiQ8B8HhYsKg0+2bFgSgUQHY9PUTXyHZVVnmYZM=;
        b=QKJ4l0vS4wePn8iBxy6n9ik0qWRoLW3rBqZvXYuixeDzMRLg0s26yErxt3x0r/8wxr
         LqkXvkLZyTmwrhyzb9tDU9pifFNO51x2fms4aaoPbnY1f7FJRG4dooC16Q9tlZxU2xLe
         fmxbqhmtcpdyns/pDMBwtsD5oC4WGSIqK7kOoPzpMXifl7cWnjqZ8qpQ6SOCamhmx70L
         oIkDcH1FjHraQWcZbPcWxZWRJXokyd9FOm5HZB1ppuB6kqxeX3nSbxdkkyC04f0jpBBa
         f9F8eB7i5UpRXseOhHdfqUkBm+Pv+JKW21lBG/iTR/figiN+fXl1CDFJsARgsAEcIDWU
         GNHw==
X-Forwarded-Encrypted: i=1; AL+hErELOwaqLJpD+FuhersAJb4YcGBcJwajLLtNas0DbbpE1uSJbLNsUZ96KTWTHkv3C20XdPI6xgFk3shEqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4DLtiVe55XyEqWSXi4WhyhecdM3dio8IuJPBjG0+bg/35G5K7
	XKtBAm4k1N5FfGppFUFEuhzQjExx4vUfUbOaOgXBGglU17gEDB/CMZRO
X-Gm-Gg: AZFdTZffZO7rxlGaLNkyjOIdI6sRGPIU70QcR3m/4BHF6r+d3m8BK2BZuq3bMn33gCZ
	weMuYzmXvrN96TSBx+SHsoG/sX8uWsFnJdBSAoXDpr87013+eKhugjJNYyb7bYX20+Blzl2GXta
	13Ov1rgsdyZ75kfdpmtjG067NbLDro+dcQR04QDUf+iVT9R2m0pW++SC2h9k/lg531bEVFwDypU
	7otKUipmzbKAMAKJH6UWTmkrPoVCGaBylmcYvIt5jfahGz5px1d5VG7+tbjS8d+cfO3A5RXaYe4
	NIjq79PthmePTN4KJnVZQrnpEjMDkw5h2q6klJj7tHaSSk9HT68xjtSH7CSZ3yFFZjrO4hJa2ZQ
	vJr9baF3Q00gc3BmB2U5bM+b7SNiLEtQwCADVaX29vhs5ES5xS3bGFBDjE+Rg/5xw1gMlx+gy/2
	tPvxl2UyUrOIrPnQBkPbqFXfEjcEsK2XzkyWzx9OWmt6LWNiLI9inoqjLJ3Mbdn+WziEtAoe6Jl
	omwa/tHbxht+WszrcDTUz+S594diW3ugR6ltU9JV7O2cfArvnhN9RAIPRBYFNH1PCSfzoxk7aKZ
	A+yfvb1GemuIzooCOl+YWKcYsY7P85wTY5bmLzUARicksA==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr17868692eec.7.1798184900136;
        Thu, 24 Dec 2026 23:48:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:19 -0800 (PST)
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
Subject: [PATCH 6/7] media: cadence: csi2rx: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:48 +0700
Message-Id: <20261225074749.299670-7-congnt264@gmail.com>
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

Move csi2rx_remove() below the runtime PM callbacks so that the next
patch can call csi2rx_runtime_suspend() from it without a forward
declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/cadence/cdns-csi2rx.c | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/cadence/cdns-csi2rx.c b/drivers/media/platform/cadence/cdns-csi2rx.c
index de7cce76397a..733ee3da8333 100644
--- a/drivers/media/platform/cadence/cdns-csi2rx.c
+++ b/drivers/media/platform/cadence/cdns-csi2rx.c
@@ -1020,19 +1020,6 @@ static int csi2rx_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void csi2rx_remove(struct platform_device *pdev)
-{
-	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csi2rx->notifier);
-	v4l2_async_nf_cleanup(&csi2rx->notifier);
-	v4l2_async_unregister_subdev(&csi2rx->subdev);
-	v4l2_subdev_cleanup(&csi2rx->subdev);
-	media_entity_cleanup(&csi2rx->subdev.entity);
-	pm_runtime_disable(csi2rx->dev);
-	kfree(csi2rx);
-}
-
 static int csi2rx_runtime_suspend(struct device *dev)
 {
 	struct csi2rx_priv *csi2rx = dev_get_drvdata(dev);
@@ -1095,6 +1082,19 @@ static const struct dev_pm_ops csi2rx_pm_ops = {
 	RUNTIME_PM_OPS(csi2rx_runtime_suspend, csi2rx_runtime_resume, NULL)
 };
 
+static void csi2rx_remove(struct platform_device *pdev)
+{
+	struct csi2rx_priv *csi2rx = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csi2rx->notifier);
+	v4l2_async_nf_cleanup(&csi2rx->notifier);
+	v4l2_async_unregister_subdev(&csi2rx->subdev);
+	v4l2_subdev_cleanup(&csi2rx->subdev);
+	media_entity_cleanup(&csi2rx->subdev.entity);
+	pm_runtime_disable(csi2rx->dev);
+	kfree(csi2rx);
+}
+
 static const struct of_device_id csi2rx_of_table[] = {
 	{ .compatible = "starfive,jh7110-csi2rx" },
 	{ .compatible = "cdns,csi2rx" },
-- 
2.25.1

