Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458848;
	b=TbqfMB78CGDXGuSlSFuSvv7koNpCGI0I4ZlkEgD6pQvMS/JQqINPuw0CLS56jUbZDgxN
	 BKdCN01A07c1OgrmB/9IaJMVhbTSr8SoXdbVLMCCfeHjY5cGrHphfy80xVz15nWZQNSOF
	 KdeaDpNfjHwoap1whybqldSTONklr/ahLMtAtUZGPXd45eSYrRTtlf7X0jD4GHKJ/RXYC
	 +GQBHpbgCHfbgC1MGRzDIi97SxLTUQEly6/bsVSw8VyLKM9U6s4srksla3AGjXZ6mtL+F
	 /HuSVHBtnKRMOBHDBOnvztTjEZw0aaXn0IP4RWpPYG9s2A9TXVUZhxI8+Vk/e29M2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
	b=gK+g/iuAO/MZG29fY0HMGVULHhHmZhhJmdJtAqEev/+LqilZEsKnO8kvvcXmH4uOaPkq
	 /GlnVU6mrPyrK3sPCP3OJ79OX4AXmZ/q0Enf2gJ3AG32kgaZuaLCti30aKIOtpZZpmv+Q
	 JJMWtd3Nylaj+UfikhQFkoU1xMfoxwnb4pgQSAFz2xw2x+pAhvxlAOFWMxeWuVERy4Gb3
	 KJwxXrhEGrkSF3RIOzSv8lCnRxIMB/897qpCgryfim+GztG+C0wQnSdMYwcQY7vg17XSo
	 vJSSROjUp9dGIWXr8WkGcCdraVemrw4bpZoCwjBkDb0zeA36cL0By/ow8Wow9ppkI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF219606A33A
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF219606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK70tx2540793
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+GXWSawzVyh
	hK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=; b=ZvV174QVNjLG1SRSBaLGxTL0Y0z
	8qX5rIRecduhx9xfZ8rIxRCp54h7ioF9BfmbOKX10a9SfihdTGwZ6Vh8aPzgyDQa
	ZjmujSqVjR4Dun4S0t1XdUJ/AwvHHV9aPvCQ9/98KyNKWlVx16qX33CVi/xZiyow
	SwEkUnRYkzDdK2YYNXuJCKbuzoSECAwX65JLoXJQeeSuT9Qh5/CyRwYO+Y0qtj0T
	UdwHwlSLtnWmQZVQpfQIPAyJWN3opKha28SeVqAbnLcHoVquNCuDFtxwEAbLgoSj
	7eqVDxB3XMDnCqqT3aU2HjMt6V/TGdupfJb9nfLtSN3IH4C+XtCPx0Kx4mw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1y39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so23809a91.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458846; x=1798063646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=kc4yL26KfLGbVwac9ufS7IvLOTI7hpy0q0aUCM6s+ovsuKj2yG4Nnf8Gb486WwobmR
         /1q6/3UO947evvS1DtMnmFa0sWPr1bSik7jcPho/slt/OmrFACBFY0w2/3O1jH6Vloy3
         1heYPl1T9GZV74cyeoNdRrV6dGcsyiY7tKzhcgSfMLPiiw0yM2QH9959bE6NQKRBbeXD
         /T+15O1HR/cKL7ioifUvO7mHc3Rr6hbS2Ge0hW+b8hKndIRBX724oZ7iIcpSYXfm0Rqv
         Lr4XzbJgNWZlrTk0uhyjInl7s1drrz5Xe/IhAtjyGkdG4i1ABtetfvF7TFNXR7llmhMm
         0i3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458846; x=1798063646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=dAOWbatb9fNqJ2fOFO6Drcmc+5yADosrTENiNSQyhpod1brRG30r/It0lzI9F/87iS
         dtW/tnJQB1qftgRoyHx0AxcSuzT1ws37qwnAi8E3O4uaNfCPUIfyWjMgtKWyH8dfM9fW
         P0HjmZuUnz+RGMS+fv2b64MTnfq1cc/S5bABUtgWT61cdOZXOVcP/zUaEOmOCF/aPLNv
         hVCiFryqa3BA2KTmfSL1UhYXOZj02fj/xxFVOQwg/d+SnY9my3xzAsfNx/655iGnkfIM
         48/aPeOd7+LjIcVquDmORXBIstlWhzZSVNW4zpr9nhO6dR3DG9alsHaE/mGol68NzBA8
         nAQQ==
X-Forwarded-Encrypted: i=1; AL+hErHSw+gd+VLK7GdeypOBYqA0Q4F/fVt3hpsENO3yh2DLwjW00eBJCYAtTSFp8c6+Gs3qHgxXURyXkBl3Sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMUh3O5/6yuSKGf86mYVm3ZsfQcuHv7mkguMTH4dA0dFOHQt0y
	Q4Ut0rNQU00RudHJ/lGdgymxkewhhxdQJDLNmrl/knuURQ+zN6c+m5gv471bzyBL0NMvgei9EAN
	mc/V4lpicOY0KIKaDwkNAwCMxkILkr8C3aT8Zi1pczwvwMQnqDmrUcsu7RF2fgE8e2A==
X-Gm-Gg: AZFdTZfyquCCOSQCQ08WNY/PuEJarztst9cMia1H3Ic2Y6w2MTO3VbhfeEkF6FDz3Rl
	4wY1Bzcv6Q3YaSAkRbNzX1NR7yMQIn2tVZlNHbojtPJAuzFY37PLuWUFZyn/T7h24MsLFEAsGl4
	WoYyoe9pR0/eRffR70wdALRePt6TP/k4r49Om/qXp5I9DnbzLvLrIo1224rfhZfP3gU+RWBfuVA
	YYaKc01g4J4ykZfL1oL6XrbeiPF2J5xA4sTbHdWTnDUkDyj/J8UZCfUZZvpPI0/LF0L4a9/I3Wq
	P7Zct1Vep/+OXNXmuRM/T268qu/NYphhkj8RC7ocbfp23XOCBkCeYUeVnFkDBTTsfDAuYyteNKM
	e6V1tdXKT67451Kn3MTwvv/mQ18db891IY7efoIedyNR5B15viOkEGX9DhciXD9p14xUP2XMKtz
	UHELGh+FiR3zorKy3u9eBnmR5selYvmrraGYv+SWnzbH+3LedA5Gw7QA5cNBibKIMB2EmPHws=
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160920a91.8.1797458846420;
        Wed, 16 Dec 2026 14:07:26 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160896a91.8.1797458845928;
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm14814010a91.9.2026.12.16.14.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v5 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Wed, 16 Dec 2026 14:06:57 -0800
Message-ID: <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXwBR9CMhfQnti
 kpNO4ir+zqzvkFYuRRenLFi18jP6XE3cJLHYlpyNJ6728Gs/uTesU1nnormVmNs7vyT0ng+NW8E
 /ebgHvOVOWg/ckuANjUqjOXJ8OCOTzlm/xpCtA6zgQlwZQpRtUIjxxj/qCg/X5hki3bM4FEa0ky
 y5JOGOPSNTVSigTRSCnGwEGCcZVlv+Jbzqza3INq4CtB6XJCpOv192GgaUpB5ZDQXBIJUBNXnmE
 PzITLGpYtv0vy7iWalTHjhXugPwqfhc+VAcurET4ldv53sAucs1Gd+nA+23o+K5OxKiVe0O7FEM
 emmiKWK9J8xRqsj4KPbLIMfNiv2s5ZEw2cOo14a9GxwP6aVGMZo85r0pC9qMSwoeqLW/mpQNqfu
 WcoWh/DeHn9W0iDYkJhK1K2J/Sq7VYM1gRaKP7IXWLitVKB7dirhE+dJNZBtF+W9/bWnG+SxvXS
 oL/bLd4KQqCeTKgIkXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX6H3qcyZQw1HJ
 2OJlwLW7lrmY58wT+1UhPMpOdR9Cq6NeLohpApMwpnUU6pFPWArlwHL+i5plUp0nAJ3kfilCycU
 pjUksoPbHlLnhs7WsSyMCYDS9yXF0ZA=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b230b9f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=roOb9jhiJ3nmYeW1JFAA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: W2yabMhQzGKuPAErOYdIRp-uMfRRp29g
X-Proofpoint-GUID: W2yabMhQzGKuPAErOYdIRp-uMfRRp29g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

