Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946163;
	b=RTerea4526CV/IPpRvJklWEz0SrsUZtG+DNC7IoB4WL9YoSq2jZnQaKuvBz+9iSt0STf
	 LRrjbsGOJ/kNYS+3OHCkNpUMFTrEnbs2Vb3zYDu0rdQ6LNWuf90WFKoBG039vD+PkMrxf
	 k+EFWRbUcdIV+EG3su02QUcyrlVN6My4NSDmy/e+A6uxCRu2ujy3tbQqss0hBJ1Fs9I64
	 GUbeNOemgRTQ9uJWETTvrY93sCP2koTzRFqX7ECPQAEi/K8pBJq6zuc38AX4GEJQm+DEB
	 h/eFJ/Ae+9HRtz6Rt2weZ4YgtgL1gnJHGG5CXvbjkgwlXbo98njN/sja0KC3FPoA2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
	b=LNdkaOV9xIX3dhhBjshZQWiloMv53/a2G6NJ7xQJrc6HfcbomtnCu5fwr6MHaGh0sBhG
	 xS8fslXre3sregcBP1UVH7jZ9/Reed0Ah0MMvqax/7olHMMkLWbu4BkSphl02F7RtBTk/
	 57KzD6oQsVqN8fT3A/izWZ1OdjQXXOl//+rY6ds9SDYnN82MavPNQiKqgJHubbi8tpdTT
	 2f7lSCIZeCUK6HeX42e/4wqe0hAi3qejEhhRLahrOGJFErW+MAKG/UyGyo5+pmk9OU/Zf
	 lkVviF+58OzS1YVaFpum16KBwHuDvZtDm9ibAs8LkRpfONaMuICE3yuhqYUjza82cUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="itXMD/lR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8653606A68B
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8653606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itXMD/lR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJkiOp1779829
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZI6Mtr4jfPn
	Yj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=; b=lnrXRCibD8aVDgLVFfBr1tyMOfz
	kvT7r1m87l7850nX00RwWnaH0ALrFDam8YJrvi92SBadaXp/yrg7D9zJezBgc6hw
	rWyb+E9YPruVt+FAIkFHM66PhVcdfDzXFiLALfBZEfmEUqJWcBpw1JfWyqjwDeqN
	HOPo07C9b92608QqzTyrrrfzwgYYAoJrtKhueae/fV+MmBmxTgdkJO638l5n2Nl8
	wKGC/ljednizkbqI/ikWvKGX5Trlh3eimNb8/Dq1Z7Uo2brLQohE1b+ua7XiA2kD
	lV2/+f42wUDjL2TUNrq/DiNsd6+/IoVwjq2K7NF7JLPPEY/8ZdtutHrxkew==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd8sst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0cc88f3dbso159413b3a.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946160; x=1797550960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=itXMD/lRaWujfQ/usaxsTFMGZ5bHUWxxtGItUb3vcZi1vMiIKG4dfSBrwngy8JUsdD
         FGoHbUIS+TBjcKCD0L9TeQv2T4gYxsMnUgL1ACmwooGZA1+6FUjW/IK9TM8QUGdKduqr
         8rheDPy3ni515VvaoaR9tjh3EYjnB9l9yeJwS1RmPGgfExVG6kb0ven9MYHQ0CJAOjiC
         prTHhIi+qm1W9FgbKjRweEZEo1u1O0mBKo7r64Zpu1eRp5hMmnJuGs5+fQipXgrTL8GM
         yLaGH0H59lxfX/rChsvdo/5JDtpayoe7uxJyedrijTNS3Z8OQanqD0ZPQyZE2fSxE7Ti
         NaGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946160; x=1797550960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=ZBHTY1OYz5PwkcwZJGNLNb/tz/0mLZy8SUPiaM3Hrfu4bKJOsfyZfNYkW4CFDN6rNt
         2EF15b2V5GWmHcM/KWE/mqiDym4Ktr+8WP1/nOib4iy3HIMY+IjAmDZblC93xstV/BE6
         P4UGWRM8IDtcUIzPllQICXMJ2jp+GdHxBqoKgiRM+qASzN90abYCD04eV0xcQLy8a2V/
         rB0VnsYGT8YMfraTKNVq8KPK9GZa6b69cedLHZnjdR+lamP6IxB+gyrg7hSPkdgCrhu+
         NEU1zDgNro5zEhm7js8ftlQKj6nGa1xDtvbm8xcw9CtimI4iupCjS0w2Pr5qP03ezPU/
         NgXw==
X-Forwarded-Encrypted: i=1; AL+hErGKTqKiOPKCoqctS2fBD9FcL3xNFi0u8uIkWKnFuySr2Q97ZTwuIO9NJf5Okr49ky3QKOdgQknLQAGV1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uErVOnoC44dTAedOF0rzKbiGxtTnGfsiPXKzlPi+c7220K4C+St
	uN/J91Y1jqyAZf6QcRz7Ps+OmTndA7Q23GUaDfpSToVVQBUdn4uTFKVXjchpDsM5acAuGyttf1I
	gPlA/p26EcR5UhgaKwkKU+OYt73YHiZVZS++VhfwpAp40JTjWPuTlJeq4blxbNuDHbw==
X-Gm-Gg: AZFdTZenQl+2zVz5gtVDGUeTZVDuThrfbYVUj11NYUlLoKY0heX2AIIfzKyyTsCo7qq
	8SXNNEtmc637n4otbvoUNIL6Pw5uXhUD4IPN3yXfhk16saA6q/0XU3/HsYKEli7u4X7vvWRqmZh
	1urcnBgqVkzx8vCcqkdGnPB28O1t+1/lokPEvdUfAcddca1CHZYJTcgJec6L+jzy53l6cUsEJdo
	af/8ni+1ep5ny+0HIwSqMeTJXD0WmtUspYxDwkNsWcy3tQASnACLTJhWFuMRr/vnqC4vIsOoqsV
	3bPGDpIxqjsdGD9q33RB+/yjPFTlEpNEoqcKzTy+fr2SFhcdTNQkyrJzDx/o1/63lYvcD2wVOOz
	irvkTekgVY/wCpZXFDNsHzuGF+/hBZjECT7qFFaYVMpRDbB8bwhdMnWvafqWdIsC7/YaMTDkLgT
	ayd2dMPo0Qt1WD8pFYFmREFChbcMIhton/KxSglQ7BR/cQ3fOigwnQpokzKb5l
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518322a91.51.1796946159293;
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518291a91.51.1796946158779;
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm310940b3a.40.2026.12.10.15.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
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
Subject: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 10 Dec 2026 15:42:13 -0800
Message-ID: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: 8bMbbt-m3gmqIUhIPBb_o_m_lGa1ielP
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b38f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=matxIgQB8OF0wr1UTGIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 8bMbbt-m3gmqIUhIPBb_o_m_lGa1ielP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX4C4KkTS+OhWZ
 4/OA3e5RE1U2T/5Ed6jLKvrP5AM47aKAEvco0JsEET2qNYP52xWwEwnNFI5cslbREc8NxY7aSEt
 AMXv7t+W0pOaxaGJ4DuDjyN2/L1YEln49q8t/BDb9cT3nPsCnWFMhN4vW7LX2jSd+szlcFnXuPs
 RO+Z1wVHwKKF33aNR1BbvwkKal2buRkMrl3zVOEscZHOzx67xzg/9NJ9L8+FzysdXMKnP/8IW52
 U+4Qm1vgvHUv0CJ8kZYLA++zRp8z5j7/x1mxJ9Z7dpfVs0qOHtlXrXzGnSj2evdc4PGtvK3hh6t
 6B+VRURi1ozrekQQSj4rYdUnY+NjsRZIQAyZgy7u9EExzXd57IfYfY6s5x0jYUY7ma4GBkG22Aa
 Fn1s6S63DtlVoV8lCCyxHFBuF8srkX2gPvi+pLGGbyWhM64VeTpKRixKyR/snQd8XuK2vAOSy71
 PLH9HTlIN0S1So+XMUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX6vSzu9/2gvbo
 dHjPiDah3qw7i0jxh/Ju8LzD60+kZ3SEyFSDuGQNKMLfzEDnq7CaJwG2JbA82Cw7iB+PUqKJQhw
 oMP/tYO/Ov6oefhVnUL4DCTKC/WdQ9I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 63bd62be3fa1..30b0c7a5f727 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,21 +432,19 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+	struct dma_buf *dmabuf __free(dma_buf) = NULL;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
 	mutex_lock(&dev->object_name_lock);
@@ -469,7 +467,7 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 		 * but if that fails then drop the ref
 		 */
 		mutex_unlock(&dev->object_name_lock);
-		goto out;
+		return dmabuf;
 	}
 
 out_have_obj:
@@ -482,15 +480,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
 	mutex_unlock(&dev->object_name_lock);
-	if (ret) {
-		dma_buf_put(dmabuf);
-		dmabuf = ERR_PTR(ret);
-	}
-out:
-	drm_gem_object_put(obj);
-out_unlock:
-	mutex_unlock(&file_priv->prime.lock);
-	return dmabuf;
+	if (ret)
+		return ERR_PTR(ret);
+
+	return no_free_ptr(dmabuf);
 }
 EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
 
-- 
2.56.1

