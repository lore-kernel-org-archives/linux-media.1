Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184897;
	b=u9k6s39X9qLgJwPI5HkFNHlnvgfAQcy20VdTUXNq/1zoPTaS8lyDqBKkmr20P8kBeqKI
	 U1VekIEJB7ooKdSjiDengoe0ypIHdFAcuWCWnUlr1LPI0dtjM7XOzqBd/U3y7DGkkvDzc
	 BlTtMSvfZoaBTo+gY8s3n9o/kwIjvw7ybOqmvDijUfSF9O9WRzAtpZ6ENKEN4+gCRE1OH
	 3SCk3fAMwJp5YXd04oByfHw69arwtoqRJk9k1DyTlfgt/tLcnPIDfduOsteauz95PBf9F
	 A0hGzSo11Jw+Az1T0Iv42OPthf1Cwf9S68fy6ypuMfSRfVCYL/vo9KFo+MRS/4fTyOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
	b=nq94qXKwlMMq3dpUgSejGd/aH4ZyvRoa1YqqIw1HRmxK7M3eKDbzXS8YRjsicwaJ6VC8
	 JZzRiErLkmTQjhUStJTSh/fBBi1vj+HExVrXhCUFxWXjA/FEeuNd1P93Az2zZxbFkxLcs
	 m5TE/hKEoj/0EoaxUnp1/9nG14l8k2ayjpMEQip8y+fzCX4fi+Bi+AUIIc5dJFUyOIjg/
	 eWA4tDgMTBYA/EFZ7UUVJ6ydClucybsXuXXJF0KPBe9eJw1YUBB6cgc04e954UYWRPnff
	 jKWUB4JbaBcV+ANiuEBxgNm34WpVbBsnj5bwymYjpyoPGBdNxVXojSwfcGD1f4kIoJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yVevKx6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92558606A32C
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92558606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yVevKx6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso477937eec.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184897; x=1798789697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=0yVevKx6Kt5XudtD5ug4lRL0YJ+hmjeMsVSnEoD1M+Ipm1VL/y1xsqOG/df4VxSJcT
         o4MwajpRxU5Mkj1iiddYbFJKGq0hHEy30jxtSvYJ4QZgiKyyj+fK4J840y5SvGs6SFgH
         0MtIYBORKJF6SHdUqgpwS3ztpj4yywkv9plRfflUfkvRlTVg9ukKlT4Une/Kof9B1V4o
         yLGWvrS/9JytT6GTMWb2y4KUdta61jl7oRSZsRcCP3SnvuleFuDVJgI9oxWqwn6XfXzH
         cjHaBCrs00XDGOQPFX0DhPCNkgrI8rXpR18z7AVTDqkvrkUENUKYm5ZIqSxGrC/BKys8
         MNng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184897; x=1798789697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mx2F3IbRs1oY5vDZATRtfVplzQlXWyGgwxMxTKx8fFw=;
        b=xFfjUqyfUkXWnHgXAcrAd6EgHbrlq9ln2oz3nSHbLoB95d8MFw+Fta+EdMO3MNCPfw
         TMZQ537L7OfUhnrq62Whd5aUCfCo1wDqgyfMVHoMzsGBoS+j21BN2hDVi421R1bFhybQ
         860+Rz+CUhQa4ZT3cVz+zluDNRjKoWXXI+XhIF5+J80SJD0S4B1EjDCpSgqRhVwsnMr1
         9y3k5Ff4hRIcEiCsU6cAQ740hRrfoFw4PTYVGij6QtWAV8EIATr8UrJ5YPdMBNdDhG+R
         DKVIzIr7EQWhN883ZXiB/Y8Ovo4UiCBA2FJUnTRCCzsc83Y/RKC6MF0yjfsELfQL7eCZ
         D67Q==
X-Forwarded-Encrypted: i=1; AL+hErG1jG/YItOj2SfPhKNV1CQ0W1QC/9tarnuFG89aqRUOQntKEdy3jDpCZIjepcRM6zcZOfS8PcFe6is2ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlNiIJXuGLVYn9nakY7bUKQvvZ2RAl2g/Ej0ZqpT/43ENLcYfL
	MMZHgJ4z5PXhRrwX71UzuFlyiEQypG6pOVrx+iBR0HYQTnHRrVhvSFJm
X-Gm-Gg: AZFdTZd8OzfUGwfTc2M8jFZV66QX4CI6datnyr94k3mX4dyZISgLK8oCtZi6XSfERGA
	9BTolmzzcFphOcagDZIN1YUumyqyG/IQZUn/GO78++oKW4F0nsfwuk010wuEEyQbX01VI/4kss2
	MAK1pFQUDnkzMlc8YzCwnMN9husNBIbiUMyVsyBl+HJ1SwN0FDFp6HjxwbDSsuIs/TE1u3gpy2s
	yZx9GQMkpV7zqD/M1Dld7/j0w4vztQYIlLIIqKN6ivZuO+NKP29VH7nu6vrxZDHEOVMXwYyEJzN
	csXHZjyzX65dH1R+/0j1EWLHm829ULNsHPiZselHWzt8/iqI+jLvsW1af5weSFHiTAIKepOos9+
	uGHtXDoqnFgWDRkWN4KadZrAGHZ0Y1GRpminmWmRENQjVcHKqb34O+OwlAV4jM9f8p0Jlv8ebgg
	DTiIbRZ6CTwlwe+SnCxSAtkm+hDi3uTL1IwmAQVEMZBc9j1d9Usd2UW3TN3/Y6hEW6rqQaRYi3F
	juRfpXIb4+MJANhvsnIqYxRwdPS5WL3ghxRoFG5S5R7nGSagNgSfdEz3Wie71ffh++afM1GWA8H
	2SlyOoeq4EwA0ZllV8sRPsduFBhhlXv5aFm2X7BT3scoBw==
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr15173811eec.18.1798184896395;
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:16 -0800 (PST)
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
Subject: [PATCH 5/7] media: sun6i-csi: power off on remove
Date: Fri, 25 Dec 2026 14:47:47 +0700
Message-Id: <20261225074749.299670-6-congnt264@gmail.com>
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

sun6i_csi_resources_cleanup(), used by remove(), disables runtime PM
without powering the controller off if it is still runtime active.
pm_runtime_disable() does not invoke the runtime suspend callback, so
the module and ram clocks enabled and the reset deasserted in
sun6i_csi_resume() can stay that way after the driver is removed.

If the device is not already runtime suspended, call
sun6i_csi_suspend() and mark the runtime PM state as suspended.

Fixes: 69b80659a728 ("media: sun6i-csi: Use runtime pm for clocks and reset")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
index af2a32c226a5..de01a59bff24 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi.c
@@ -313,6 +313,12 @@ static int sun6i_csi_resources_setup(struct sun6i_csi_device *csi_dev,
 static void sun6i_csi_resources_cleanup(struct sun6i_csi_device *csi_dev)
 {
 	pm_runtime_disable(csi_dev->dev);
+
+	if (!pm_runtime_status_suspended(csi_dev->dev)) {
+		sun6i_csi_suspend(csi_dev->dev);
+		pm_runtime_set_suspended(csi_dev->dev);
+	}
+
 	clk_rate_exclusive_put(csi_dev->clock_mod);
 }
 
-- 
2.25.1

