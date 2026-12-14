Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279368;
	b=owwT/MuWP8wgG1sBNQ/Box1QDtK0OQYN+fqec2m9gwh3101f7CPhvEelV8ZF/8SxMkH8
	 9UKWJiMIcJy4beKq6NHqOWK8Q7xkQPaV5PbNhQzZKUpZSWF/zRDY2n3YQqkhgVXGnfl/z
	 3Lw2DoZ1yB8WGaQkTl02C+Tc4OWkKjQdmjocfH8ezaHrNqARtYALdmEQJs3/i3sqCd5mP
	 3ymcBNWnGpTjZQ+G/0KjRwWT45BmKa0oUoxWKQr7B221ZCPQbqo9jICI51eGQrJxeQUFh
	 b1Ds01g7hFn7g4zEcOiM59Jx6DOUG9VLB87RqBZRALBJyDc5CEtVcShC+hO3NLqj6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279368;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
	b=vQXTNkpTWqTwsgNU35qrhLGvvV/SXP9Qg4X+O21CqpQs5aEbY1faIxUY/XArIsIK7SMO
	 /bBbKxingq5b5YeKStcIKxA928DAcbqGChyDvA+TBSHE5s9f4dQuXPYr0D7QRdB4KC0aY
	 q6FykBU/d3uNesOd92h2F5RxeuC+tOraLIJ/b5pnhjmBOXJ5LdE3nEg2Y2R7bnFuN//Ci
	 Fe9Myv1yyKsjjBPWMVRRudinxqC6EzgfWLxmIksXP2eveq8yfQWph83rDKFXmdxW/3Oqy
	 Db3PbJAp9zi50ST/WiRDrMWMkie9Ie6sGxe9scau1XLv49uH9eKpAY1wL8FxH3WECHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbaNG3jN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9Wr0ujg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93457606A698
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93457606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbaNG3jN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9Wr0ujg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9JEx3988101
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZI3SSpL2ztN
	UvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=; b=UbaNG3jNYf73JwSRMZu6PGxkAic
	+03isvMAOPLg/KNHctzAWDmRheUWQwNtHyRyNLHZttKy8ErXAudDttQen23EE1Ny
	tua/+zlKOhcfNCYpotTJI7atrF811SM4qUEL6OhNT1Tor0Il30ZyViJVu3O5aAoG
	EJttYEPl0oJof3mDxaSuO8GV3IDf2zqk3lEKucJM9iBT4QPh5TiFnLTLd4SIeSeZ
	eQdXALQcKpWzTXAxiOY++NpPunRIrXSmt5AyAIpjQPk+73v6eyy38DTmx/qQXMKy
	NZFQ/2m4KW+PFRUwEIQFTM7Jo6n3Jr+WPS7BT+XcRmQVCoKRoPJt7qMz0VQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfhxdy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:16:06 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2326321a12.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279365; x=1797884165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
        b=Q9Wr0ujgIIOh+fppnWimm2djXP8jVaQhDeESHeigJ2ET089SjfnkuxJOVucSMymrdl
         8haKX2sWoaiHlT3Y98Agqu08ra4wMYMHl6ZmQvmMI+LCGETznhtgOUbAkR3tF37yYgYm
         2VrDYfmQcdux0x0i80mv4gB8QDhtoDt27Yh/MM/v+r4aHKT6xlqv0qvnHdKPWkrDaN5p
         IaCXkqDS0kBbuFPcLbef0T0RHHmDpOpeM5rkIsU/xByfEkneCgXZNc28ScS38T4Kl1k6
         11Xrugi7atFoFIyI0i/9QT5XfUVOjwPWtgalWPga0IwuLTP00KCLMCoiwm8zW2XCGlxr
         FJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279365; x=1797884165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
        b=uEhCSKExZibGHlCbV1yhv7rzylGTJdSxzOR0ILrMcQ7cjwFLcNinIGZmjK0dQiITTe
         Vn33rjY4lTKDSHd8ej3E03vU9A0t6hVgCWygKpcXynkVn6OneEup49rcRc4YN5KebPzy
         pbdYSXLfHMAnucKJMapFzp0OlHol9g/Fyns94pBiq/hvy600tQ6KMESmbHFRmxrrFQS+
         NXwvMySR/tMmvseKdmLnrSXDXoxUjY0uSRCpNxVgcsJF7Od5/TWZ4FhRg7Uu/UsTDCaf
         /QDFHxa8/GPKUC1kq+WJbjyWaIHEGIhyunGTD0GZBlZiCxEhTLTvzxJ74TokZnL/QTMK
         HlFQ==
X-Forwarded-Encrypted: i=1; AL+hErH1/6uwCZaYdGOz2pBXHYs3DF8ABBNOR4qf27bSbGhG44eAgc5MQdz3BDaFATFeE8MfcP8y/9Wu6nMlvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z84ZE8JWaVnH4lW3TVKKrjwx9AOkeIt3AkjSwHUVFsTDPPyUZLw
	sNc0LUP6S9KqhAuHsY7/2ybmohgOveOTZsgSbT1myCpLACn142ARBtgrsW1WcbF630pMLTRJZvx
	S4Dq8rURWnhnQzf5vZZk6r1PEfRze2h76+LlQiQAdSfc+TLG5REmmf3hP9K31YcERnw==
X-Gm-Gg: AZFdTZf21WTHyWxf2H9PIMN2vsMt11FJ76DH6gyulA51L9oD3fVUqrI/VZep9LOZc0+
	jMjQbm06Ig99Oj/qiYelYEKQfc8Y9mvTBS5IJtc/uCZ3IJXjjbc/MatFRbGtOiS02sSJoOab3eJ
	TA5vMtqWQVeR4M8hcNGaB8ICDOwZFGEQLKM10qS108OIYCnABVv/aZiO89oYnuJOc31EL4+p7pD
	2hTWTKxWoO5Oz+Xkc2qN/byGFkXsAFq0CLUj6BFO0uVkfc/Du9RHnVZRoftkqV3pnBIo477VmHq
	HGRcB1q46muGUt8qR2JkWiGj7PzSOeg1T+OF8U+cLfeBaVmFnHC5/IzlXm6dtEI+VwzHzSgXdPU
	QCLeBoQ/o1/uGA5fcI3o3vc9RlqbEA87Q5BzZXrP+6tlPB/1+VusZWdfspH3hJkQvEbYhHQ8RIh
	p+XP9nSgOAvm4gOB/XBqaP+nVvK/e2aRuAggSwR2eQ2PCTh/EuzVw9H/dYc5LFTg==
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id adf61e73a8af0-423428fbdd8mr6340152637.71.1797279365308;
        Mon, 14 Dec 2026 12:16:05 -0800 (PST)
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id adf61e73a8af0-423428fbdd8mr6340122637.71.1797279364639;
        Mon, 14 Dec 2026 12:16:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcda97sm4519604a12.10.2026.12.14.12.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:04 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Mon, 14 Dec 2026 12:15:42 -0800
Message-ID: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: Cubq_KYhygm53zONE39KNjKeAC9zAMLA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX9e+dABCCyCfO
 qhRCdA1ZICmaneRX0gK4hsGxbi9hzlzi6xEQ0bE+Tid/MwkMFVStIotT6wdsZ8AOeFabxltCbPq
 JxReUhGWvOwmYrblCPX5YmwYRt+8UTfja1wWZdKDSYie9BVVFjNcsM1ezOa1/ITLmMjLki0RoDf
 L6kqeQRVNsv9RUf3lnPWq2q8ePSl8xPvmrhICD9gV+FJh7Jh8g/pTytf96Nl7Kip+Eib74YbwMe
 tXf7IhnNdfptWJPPHplbQ9ce+ZrsHglT4YfUbhAcoqAbzaFpydmjzpiFQN5N/It2K7QupxepL5v
 DxREQkHjlWTT2x2MOwGWM4ML+xS+EyWackzpyc24xo+8d9xfy/JRaSjdbnp9fsxBa2ndSeP7ZNQ
 E1zw+n1FO9/QdTnFmyKItCdEbs+zPsRlouz6ehvlPzWIs7YHkxWBvjYCIR8IZPFMaF0H06z9xvA
 AjPeAv9YxioSmfv44hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX+T0Yni1bEDsr
 yLnVfDZwdUjzIndF46b617ff13OjfURYdqP+t0Qs6OITYGc4JqwTpD1vsFdcuB6Px9FH8hmn8gB
 sVLLTnPMuRfTOQP40Ny9x9ckeeBlu/Y=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b204e86 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=KtM-uv2R25YzZJn933kA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: Cubq_KYhygm53zONE39KNjKeAC9zAMLA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
 1 file changed, 44 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index aee587c78ce2..2ef041129337 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_buf)
 }
 EXPORT_SYMBOL(drm_gem_dmabuf_release);
 
+static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_file *file_priv,
+				   struct dma_buf *dma_buf, uint32_t *handle)
+{
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+
+	WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
+
+	mutex_lock(&dev->object_name_lock);
+	if (dev->driver->gem_prime_import)
+		obj = dev->driver->gem_prime_import(dev, dma_buf);
+	else
+		obj = drm_gem_prime_import(dev, dma_buf);
+	if (IS_ERR(obj)) {
+		mutex_unlock(&dev->object_name_lock);
+		return PTR_ERR(obj);
+	}
+
+	if (obj->dma_buf) {
+		WARN_ON(obj->dma_buf != dma_buf);
+	} else {
+		obj->dma_buf = dma_buf;
+		get_dma_buf(dma_buf);
+	}
+
+	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+	return drm_gem_handle_create_tail(file_priv, obj, handle);
+}
+
 /**
  * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
  * @dev: drm_device to import into
@@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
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
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
+		/* never seen this one, need to import */
+		ret = dmabuf_to_handle_locked(dev, file_priv, dma_buf, handle);
+		if (ret)
+			return ret;
 
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
 	}
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
 	}
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
-
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
-
-	dma_buf_put(dma_buf);
-
-	return 0;
-
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
-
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

