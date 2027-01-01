Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828999;
	b=g54FNkcTY/6gU+uIppvw+jhiTQgxgH4USq49nLx2sE7KQB59gGp3Nfod3MiqDSukr+nA
	 cDdtAUcarcPmS1FTPWZlOOn1/Rs7uf3GNFcvcXqAPwyD73hJPuu5UQ5YbWiCr9FmTJCTD
	 aZ8YjqGOLdwbQbG7A/x3UP9/sDjZprfY0eFVvFU/BvtBdu2pxbVixNhfwn/w+3hVvjGHo
	 xER+uZJdEcVGV5eAtUdpnYpsgAWIAa7FWw6pU6DIQ1V/AAcU8NsHI3sREhJJNbR03lp8T
	 QUpeWwhqf7F7UMidbulfCmcbqingSDp/tbd4mkQnnFaITYrYjFk6N+CKTGKmIlFMqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
	b=k52spAFbFjFX5Wad0oM9UUc7Uo/OPlhSPOjPxJkFj78PB2SyLTohrLk3azkeTVMcmvq/
	 I5DPPvJpqKE0PKeN5DQ9hhBTPmWTrGxGZkTOUFce0qU++VeAfxFqTBuScDTV7HePEn6mj
	 gEYpCDibCw5X7h/h5E9zIV0TbJd8uBHytGchaWqhe9CVMw6dh81Z33Lmh/WXtwPfJEWRa
	 t6jTrTC0yNVs4emEbjHtXXiQt2qyVe3a2EUtkjNI1cH+4/wZ92pJcMWs4BxObdiX+dKF6
	 oy7HPoW1VZDvVmv9SpfcXWhJCJFNrGCwBOMsppq3q7t9onBCk/sS4diglkd+ayKaeUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ2Bs76r;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5571A606A689
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 18:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5571A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ2Bs76r
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63945725e9.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 10:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828998; x=1799433798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
        b=UJ2Bs76rh6IqdvZOUEvolDQSeLpi5jJlJ7btpU7TeGgQILnltJBE7JmQk0w7gleuII
         9z73Okm5l0lowDPT+yEA2oZ8d5gzCnZydg+Sz782wITdQLkZx8wlNj85F1nLgSylkkRg
         svdR3WmBAZ4aZX+4/f8eaRgBkb/BAi1lSwCvhD+sMLWkKTcbHcbU9nK0Y0jR9H/3G6Mq
         OybMp508Dh2XT6WlcrcOcioTSlPAaH3/2VhxhERwL4/XRXrvQMYPD2OOiygaKHmYNs95
         UQm8w8IOc3E6x7YSSiTUBOWH74y142OEgW0Rnid0Us3Paav6nQtbGi+HxAeMb7eF/K9F
         un2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828998; x=1799433798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
        b=uHXx+cda5fceE/s5Mn85XFeW8hFQZSDXsikxzQWkJJG1l+w2/BbjKvici9nhkmjnuN
         ZjH8zDbwpORWKAg9pGwoGJlddY8pkyu+GLhc6eKEhBhCVNOKs5TMz+vwmO4ESC1Sp1tI
         gS9TikAvdAX9q970pp0J1er7Q44/gCMYlaOPk88ES/1/EPE6lTa3OKTLFGd6LWzTIyuE
         gjvE4ZvSZKIkU8IlJfjGJfCUhlPWgtsrwHLr2QDaVtLrfHYljmIyjgN+F9mYM/Gs1+Yx
         RVy9II8bNkRi0ECefpL3cL59vsyfrWGiE1At+hsUo7Tvfiju383abzDuwbunnnzRnUHM
         xb/g==
X-Forwarded-Encrypted: i=1; AL+hErEY+GdLOD3l7lE5aTFjGwF5AMksXsoX6Q0ourtuJMhNwZo+2g/3aK6/eRLxgg+9jBx2HGRsBCKidXZSog==@vger.kernel.org
X-Gm-Message-State: AB4q+uERrzSErYN7ZRoeq4BSXinp+PMQDm3m7jgYBbRibNQ07zj4DUgr
	XA4klM+mQ2hHTj7ErJKsbsQwsWrCWdNGVuGbFGw5tg4OVi+c6rEifpM=
X-Gm-Gg: AZFdTZddEXqrmKapYxwhrgt6pTQOXfmbwWNl47jaL0y4yg5gH9r7wyJoCzwp3UyeZ9x
	kQSiA7pv1dgAEllOphb0u+kJfrWesXpwOgDc0g5UpW6Mw89CzfOCPkIm/qdNnZRTyM6DI01XPtE
	voUyml7qYAcak1eskKQwMF6lNXV8oJWFom7o37478AyvvvcECYveGLiQL/bbUw1LmXtzCKoWv41
	LauGdj7/2WDXqJJnikpb4945X3z4WOW8yJLAzfKkhSzDTlf9oeSXSMkR4s/5hYX351in/bWwIoj
	hm9MlHs45azxGuP45EsZ15M4wW5vqwdq1H6MjmpJGGL//Gl0b5+3lQOzCSKya2PSGUyybpu2/nG
	QNGyQzJoYYy4UWrRPqAej5+fo1tomC5Cad6RyR+hWKMR7FdyTp3ZfikLUwzjU76/8u04CZqY/Qk
	iU793CLeJnirv+MhBV94HdNJ0CuoZ5ufke0bAuAA3Q3UdYdEwVkr0dhHfuCpsqLYBLa2FnVZqGC
	aU69nGIdG7Je3dhoxry+XVDt37MuFyV/IxLQbgDXX4FlD8qNJkYd4ub8UlhrohZND+CYjnABKca
	bv8mPLlzeBX6pxtsgx1mwniNdc1fGY+w/NPJ5yL0cWBC5FFxMOOywcy1hPuunfYFNpBCHbaNH9o
	6tVvYs9tZyDypLZ7H0g==
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr455812265e9.15.1798828997712;
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 1/2] media: iris: reinit core_init_done and hold runtime PM on sys error recovery
Date: Fri,  1 Jan 2027 19:43:05 +0100
Message-ID: <20270101184306.42173-2-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184306.42173-1-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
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

When the core is reinitialised after a deinit or system error,
core->core_init_done may still be signalled from the previous init,
causing iris_wait_for_system_response() to return immediately before
the firmware reports ready.

In addition, iris_sys_error_handler() calls iris_core_init() after
iris_core_deinit() has dropped its runtime-PM reference, without
acquiring a runtime-PM reference for the reinitialisation.

Reinitialise core->core_init_done before iris_hfi_core_init() and hold
pm_runtime_resume_and_get() across iris_core_init() in
iris_sys_error_handler().

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/media/platform/qcom/iris/iris_core.c  | 1 +
 drivers/media/platform/qcom/iris/iris_probe.c | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475..39299a5 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -92,6 +92,7 @@ int iris_core_init(struct iris_core *core)
 	core->iris_firmware_data->init_hfi_ops(core);
 	iris_session_init_caps(core);
 
+	reinit_completion(&core->core_init_done);
 	ret = iris_hfi_core_init(core);
 	if (ret)
 		goto error_unload_fw;
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c..3c9bee9 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -269,9 +269,15 @@ static void iris_sys_error_handler(struct work_struct *work)
 {
 	struct iris_core *core =
 			container_of(work, struct iris_core, sys_error_handler.work);
+	int ret;
 
 	iris_core_deinit(core);
+	ret = pm_runtime_resume_and_get(core->dev);
+	if (ret < 0)
+		return;
+
 	iris_core_init(core);
+	pm_runtime_put_sync(core->dev);
 }
 
 static int iris_probe(struct platform_device *pdev)
-- 
2.56.1

