Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184882;
	b=U9tNqLBH4St51AeKpQoKuJRuUQuIcELo2+52YyshSesNFJbOu0TDLJdMX8lNA9ERnqz9
	 ZJupvUbUfkO2JruQ8WDiZ46gY55zYpqE23atBAxvL5n0I1A8RDFfl9mjpcBcPqN+3HDxH
	 UZ9piuyApvtGkqh/veZxPwEyz16z5S/OX4ca65UE+mRkZ78XWGcigzci94gcVZQ9At3AI
	 FMobrKOzC1nQOkbCNDP9cn9grmP8CVEAXHAYKWerdenazW1ul1x/Pq0e9xtMylbsJNnVO
	 MJraRmqgBvQoma8LbN6gzu3lSSSomFNw8kRRYhxRYU11m81Hp+SInizAvY6WgVchGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
	b=XtQuFASX8Mgdl/8rRkMEBASZ9ABB+Mv+eQw72/DVmEfjot3chahFaz6nZrhwbUA453R2
	 GIDZYGyY/IPgj+igEB8DqnV6rRnR5YiUQjtiZDgMXmsGEnxAw4jxdJD0Vsv553TkE018A
	 NZSP4RSRoxNqvcyB6bzmHAxCKSbhmlKe3mGv4kbLwd/88fwULdmg5E6f0w2blnmqzmAGl
	 3R5lVgCF02j7msk+JUYhn0eoNxE3r95+0y8Nj1990EscZ9j0qcCVrG97lj75NI9igGxkR
	 zxqIadK+xccq6OxTUqOfiULwfdzylfoPXA0yASxExqmRozXx9ku3BmrnBCL2/P+D1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+uEOXb0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED55606A324
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED55606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+uEOXb0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso477542eec.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 23:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184881; x=1798789681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=M+uEOXb0Xl8ioMgnr5H8sxolzC/WpvMdt2+231pljv4eZE7TcmIaC1u9cr5iGslZ0m
         ANc+tbAY38n1cPikr6PVOf7/H8UfJclYputniBOcbaJ2EsIIR02b/FBzeGGs1OPIRnq9
         V1DELHBqxfI+bnUF9TZ+kLHT9RAF9uUPyuuGRACnEI1dmJpbW3qwQMLTTd5aWc0GFP9N
         EctHSfkTV5b3jxaakTTmo0k6E9BETN3OVHmm2bYF+kHn/BqKQICO7HFqUHFcNezhot4N
         VcuUImiKNNJbeFqP9YXuqubTM3qBT9Y41xY06tgdmtkFHk2//uZ4ZNZFFgH3B7Ewgexv
         idIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184881; x=1798789681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOk8pvna7BZnZveG7Zb80CTWF4/aVZ2DwXU0CsPdBk4=;
        b=ZkIDLA6y5jPW5CN2hJv3ocHnbdtUV/xlwjDiFhIm3s5C7s2Dfl8Lpr89ORbF25jptI
         uc6Z805Lzjf1LzflvhbzVK58nVF2T0C/mFeyyOIyV9Ww82b40lZK9pVE/fFsQn9Fpvjy
         FfKl9KuPtXki9o0mNvK3cNz5fQwvFleh6j4E5FqKSBOh2J/9oNvHXILXD4V4f2hQRHcm
         xjWkmXqMh3Wj8I1DgcT6cS6u9I2nUmFXX4SZJFhUFmGb9etgKrKep0POYdwcRvov7wH7
         1N+IKCumkaweSfl7k5kNyTxjdzaikopuEYTHJIveHbmZ+rgVQhVyiN1WsI3txPmhXy7F
         yEAA==
X-Forwarded-Encrypted: i=1; AL+hErEKOrcFFRmA4nd6tBtn0RRM12btSEHJXgXPE7ul859CXV/Wjmnht2DGhXlJ2ebQbazL+2Zzqxd89dMmOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIkKQLi1P28rzkFj7ja4ymXcDMSOB+h4nVVyE9yx4ZOt6JhCj6
	myHDQCUzQtwX0Uqbs9nAivUVPiPlcU+Aq6+kk5U3SkcEI1uw/e15cMjG
X-Gm-Gg: AZFdTZeu1txIa1+Aw0mcDfXb20mJx7ficLL44j5thI6NtMag1CBzn3AlqNSBcb4AEsN
	emT+Ch3lph8GbiD2m1cygpuUiCSeTFfEVafrMhpf1jiCxOuWIXQ3C2VHPXIa1FJNKlNFNwVcUm0
	Zytusw12FNan2FWrxJjoavo5x3q2W5Vkvm2AaXPmizWI3yTODWnAJYEtYCKvdnjMH0luRNkSgPB
	P9hajFH6MndEN46qdfqm2D8zZnNv4iaJaBS8jOg/6sg51jQMLpj8s9PfVIeTA6uLDI0/P93T9sa
	BF8Bmr72RXAHld6fzfYpIunTSBElHG8UWgTQTxqh5dHcaUJXMnWy314silDVaNrY8ZGfDoSLlZ9
	L8rHe9JAAtT/SnTsKg9vjBjAG9eHdkIPVybxlS0Z+RZV9toeQiGlQgqhj/4uaiZeTMVuGNmTvMG
	XKhf1oLlvKBh+45SxhH2eptDSzup6NuTZqPOP34YLJVoskgaAklpbj0oormWe3B+FT2Bl4tIfgt
	F1/5FyHuJwWPf5tYMCdUHCsRX3rsaI+t7fU/35rl7wjHTL5cNqXlX7I4iBngj5lxNefjJIOnxdX
	kQmP6kg7tB2GiP4s2z1hEpCi+rjIO49OfelZGNavic/DTA==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr16916161eec.9.1798184881104;
        Thu, 24 Dec 2026 23:48:01 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:48:00 -0800 (PST)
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
Subject: [PATCH 1/7] media: stm32: csi: move remove() after the PM callbacks
Date: Fri, 25 Dec 2026 14:47:43 +0700
Message-Id: <20261225074749.299670-2-congnt264@gmail.com>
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

Move stm32_csi_remove() below the runtime PM callbacks and the PM ops
so that the next patch can call stm32_csi_runtime_suspend() from it
without a forward declaration.

No functional change intended.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/media/platform/st/stm32/stm32-csi.c | 22 ++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index e71142634a17..a03de0da306f 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1065,17 +1065,6 @@ static int stm32_csi_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static void stm32_csi_remove(struct platform_device *pdev)
-{
-	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
-
-	v4l2_async_nf_unregister(&csidev->notifier);
-	v4l2_async_nf_cleanup(&csidev->notifier);
-	v4l2_async_unregister_subdev(&csidev->sd);
-
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_csi_runtime_suspend(struct device *dev)
 {
 	struct stm32_csi_dev *csidev = dev_get_drvdata(dev);
@@ -1128,6 +1117,17 @@ static const struct dev_pm_ops stm32_csi_pm_ops = {
 		       stm32_csi_runtime_resume, NULL)
 };
 
+static void stm32_csi_remove(struct platform_device *pdev)
+{
+	struct stm32_csi_dev *csidev = platform_get_drvdata(pdev);
+
+	v4l2_async_nf_unregister(&csidev->notifier);
+	v4l2_async_nf_cleanup(&csidev->notifier);
+	v4l2_async_unregister_subdev(&csidev->sd);
+
+	pm_runtime_disable(&pdev->dev);
+}
+
 static struct platform_driver stm32_csi_driver = {
 	.driver	= {
 		.name = "stm32-csi",
-- 
2.25.1

