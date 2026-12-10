Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946162;
	b=xNAhm9H4UzEYFA7YWs863tbAKi1CJi9182crtlfMLN1j0nksi0zr34LlhBPgwc9CmOc4
	 18/YoWiKmcoi5Sqoeq1YqdJeLQLkuTnzHvQplbxhzk9z628/ZFX9IlV6a89BQGk/nCDSW
	 GvoiDB65K6tBXD9Q8C/CN4Dy5qXy9G44edDYSclTvQS4FY6a0Y/H70cxJrfF7lr6L89CJ
	 Hk+99V66PhTBsVSGxjf8p6rgO0XiPEkB1M43+e14lZ7aefBjF7Qd0eSL4Q6k57PNzJGAY
	 70wM6jdaveMR1vMqlMhJE4nsaRHYerqFKElQRgEFtgtT/AMOPkrde5amPKOHTOaRM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
	b=3seKB7I1gQvzjAS1XQyNX0YV58DOWLo7BzcrAf0cmSuMvLv4OqSlFm93BZRmMuJkzdEr
	 C9n09d7Hw+ZqHFTUBZicBroCD6rrGe99Blq+KhRTxjZ/FyWao0UdGmljHKS6yxroP0ZKF
	 PBXu0x0L/0ZBXeopH1IpDFKmaTSZGdmPJu0ktGyS+BD4Nzer1XOvicDHDGk8YiEw6UEg4
	 T1BmVNz77YcMNGFy0tq2Heer4dB3OOLSWMUXB9WDh4YQVUC/cYMZpEdB5cpv2wsKXY0k2
	 Wo2f2jaHUuyQOa4wYnATb5WyGorUBVSvhBF+MWutEzW2Jmk7NSENICzs1kmR+R5AVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJ8qYQU8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E2A606A692
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E2A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJ8qYQU8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKIvqN1930848
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bVqptRToFR2
	iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=; b=MGEAIV2S9oYefFb1wG5WBcCT0Oa
	Xmkhl1zoRPZwvrdBeJJpcfF8G9hG6U2FBkuJueotnmyIv54dYNt54euLZFSMrgmG
	HBLR3ncLr57Rh9NAGxy+bjAAWujyUxrezXJ7XrOTHkdU6hNPEFAs8F9dy0mbbHf1
	fM+ZFQUE2X/v8uuuzprfRGcYuQZHiwPeEHMfZssIkVKjbuk0rjaO55f18+BP6YFF
	hkEHbHCQo7ZE54zMtHSsUALdemT04pegBgtw5/vE0qnfhssH4n5LjIlIh0IbVG5T
	LtiNLyaWOAZluGQVNge2Og6TRpr/SBybujl6t5uYpbA13gS/PTS0/m7z29Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa3ae9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so434045ad.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946161; x=1797550961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=AJ8qYQU8av9FyvoDUpf9Uvr98rpBYHBw/KxTQ5EJ+5WKySm0RtJMjJvFw3UjyC17+K
         DXvBCaEtqYpx1NJJTtror2ZnULrsNU0DBaFPBW1od+rK8A1hX3MNkzQa4TEkR//CbECl
         Xux1WCQ4Rk7HpQL32zlZzXPny4SasubuC+x1wrakLMru1qQ6KDcaPy2nJINlP+LsWG5N
         3mgkeeYRZV/XY/n4ER0KVhzaKc2KUM0Pv4nfWwCzCj2fy9rmSiIodglPhbhX294CCtas
         nXomkgzJKWwdIbGMOPuR2d9o96whUgQ/c8kDYWOnUZbgVTVaDkbCyP4sRhYya1t8OdVP
         eRVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946161; x=1797550961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=KSBp93ZdsClFNkXsQxbUFMlVOUnKyB79ygNNXUhXkiW+oiM/DpuCLVuYquKQMDoQgX
         gu6e4ozZBCWJR+vuo16pLm3tFPyn/LD7Ypk07Ki0XR9BkIPXNKh2bgKBH0hF4qY4ZUuG
         rCEA6U8JmW21akMwIFC8iWdHviW4GvqIt5bdIRn40Xc2rFUj0OVY4a9jaOjUCQ6X/mrw
         x7xmKj2bKJZXNcCQYNbaoyUsFSbHZQPInAlz/HWuKZlVltiLvdYhiPryzIaNwJmile3W
         s8iHr/etv+jmiHKS0OkscJaASWoLm2aYXtKmb1bMjgb2Bc4W9edkLpDOwzvjRFExohxG
         BsTA==
X-Forwarded-Encrypted: i=1; AL+hErHSS0tAT7M1WR62KqLvR+20v5R3uNik059kKY7Oo7rh5AtxuCHtWYK+pg09Ob5v917T+i1G4k3rlS6Bww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbx1kkHb5EeDCFyndHvF9ozDma3g8TbUjTr8lFj1UIu1KuTYDi
	cb8SUys2XtW8cnDrmV/faD8uiQ4UraFuNpv50w6mOnfFpbv+pRsSmbk+LtO3oDkCGLNwxtgSqHO
	1XvRkSV5qI5i1LsEHIrBSfpl+7heq/jDwk9mq5lfh0ad/hN1gej9L6t64FpgR8oItRw==
X-Gm-Gg: AZFdTZdWjydeDL8EHqKZaqD1xQeWed42tKh1DCSdWCYyZf8Ll+giJzhImu0eYu4Zoz2
	sD85rCqvpPYMpDJrbqWPAE2NRhbjb65ZjwSruO0u/N67B8i6mMHXkolqPkX34sRPier/qUt+OSf
	JoECKyzjJLlUBuYZ43eJIrGMY6Xwc9QT1xWIFrVsCSn6ZgdyiadWe3G1ysVQUYP5Mg60RJiHB4e
	nWRVX8rYAfztxE1j46nV7KXmHXdVqCTbbdJ9C0DqNkQyBJWOa06Mf0QXnAorVkuwfMaLHOCLoET
	k9YXGdPb7J0gYdgWGBt3m8OOoGHJ3sq5lxZy7p7zkFFrTSxNvis0+LXcQUFNbhJ4AeXF47+DnE+
	fZhciQ7YEkJpiYPxDFbxGrvVnybTM28g1TXmRztERQTrGaw1XWaS5yA50sBoHP4lOID2QA9CGD6
	blsQXkS2YWU8uZNWil7XRwMx+o4Of71WUq/IyUUHB3HJC3mE5oUKi+Vf8PSqDERA==
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7619135ad.48.1796946160552;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7618985ad.48.1796946160147;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm2923205ad.48.2026.12.10.15.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
Subject: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 10 Dec 2026 15:42:14 -0800
Message-ID: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX6lp/rvK6Re7K
 Od2aie/6/M4wJoiq9ET7bRipWYxg2kkcHVCbKyccRO36R2uRJQ3mvmNIAM373Xscy9s0FUYoVgh
 YPCxDFGix2oxig0vGVvNioThFnFLPbPvgYdD3fqZzW9f3Z3rJqD/WOTUrMJoUB7SeL4djgANtTN
 8kGj6sQ0BFuMNGX6TXBtnxiOlrEDAxoWFmjWbzQZn07Cb964vFe9iSR/fYk2crspT61pwpHGO5l
 1UMX57/Bu4v4hToroJe/0p2M9CHwZ7l2nvMIlnYGCn1LzjdTfmGSEO3GJU1YLenm0+dK8fnhnbL
 cBi9nMespNZAAqpwHZRUVspPVHkTdHguygQ4ZVej4SeC/abG46kXJWo6UZi+Q/Ug+V1nrHfwPNG
 ECoS8t7MPNPZuLabMjWRYCbVAH0A7XQ0RXZub6bVSk3ANtTj2ixzpuaGRPujO6SvHw6WR/2ONI7
 EUsKD2SRS47LWyHJ2jQ==
X-Proofpoint-ORIG-GUID: CYnRgsJefkhDMDEzq_7QhO3E7NNcwGNC
X-Proofpoint-GUID: CYnRgsJefkhDMDEzq_7QhO3E7NNcwGNC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX2C1lO0noRJVF
 UAp9JWVnBe9VCHQXlAvzY4SMYyl72TrcecP/B8Jit5uKFz9TgKOKGZzOh5q8N1f7AmnTQN/wYWO
 8K+zxHXMMShFt8gBP64lXUmBWCVj/7M=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1b38f1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=vSLPd4ArTQFHxS6BfacA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100094

Note that this changes slighly the scope of prime.lock, ie. in the fail
path it would still be held when drm_gem_handle_delete() is called.  But
that seems ok.

Otherwise, drm_gem_handle_create_tail() dropping object_name_lock is a
bit awkward (here and for other callers).  Which is maybe a sign that
this should be sliced differently.  But that is a bit more of a
refactor.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 30b0c7a5f727..aed0b3cfdb63 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,20 +293,20 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
+	struct dma_buf *dma_buf __free(dma_buf) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	dma_buf = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 
 	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
 			dma_buf, handle);
 	if (ret == 0)
-		goto out_put;
+		return ret;
 
 	/* never seen this one, need to import */
 	mutex_lock(&dev->object_name_lock);
@@ -328,18 +328,14 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 
 	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
 	if (ret)
-		goto out_put;
+		return ret;
 
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
 	if (ret)
 		goto fail;
 
-	dma_buf_put(dma_buf);
-
 	return 0;
 
 fail:
@@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 	 * to detach.. which seems ok..
 	 */
 	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
 	return ret;
 
 out_unlock:
 	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

