Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530412;
	b=4UPC/nuO25D5soc01X9Iwzm62+Ueqa05ccSegMOWA1u8KYRw4zFh8nxnRjCCmQBoRQk2
	 5DNMvuGzcBZ3oGhs8uUnUWdf6mlSAc98licGlRHRgRe1h3ygDr8/jRRmHKmIurPtDhQDm
	 3+e2zk42hWEPpqTCKAVld8eJ5vMLHUfvP/+1saHCuwtZxQCiUPtOrPqHvLFIAPNLlGQk0
	 TuLi9eBKa3w07cfOA+B7hEcLtyMr1nEh6OCdpM9fuB1vOsmn+8RZuGs58WsmVJuj1i0FH
	 2gk9Cl3VQYXs03Ijsh0ZzxEoRLzTDEerX1hLSDfP5L7gMAODLem6JDAgAFHslTikn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
	b=YTLQC9zYUBsacHycILhRI5rGIywCAHHQDlsO+M1qIKk/YYUHaxSSf1neqhsnwTYUIwPD
	 UCQ//NKBpmF6v6Zjp1+vbZ++CJ+Yxy6YCG/zSETSRHxS9FNuSiRZVKltI1HDwHMD0pbdz
	 JjIQLGHs5qqwSAqawcn5+JEzzhEXrARaxeZzPER7eSjwZxvwQJ7JOUcilOPUjMYxuHqai
	 i1thgp+ktYCZrxxgkkrZmqynYQggjcGFFjmMpJSgYmVzsEStUAgP9yqxuhcPts8BaSoqI
	 U8IktJpiszWlfy+H2B7h4AAaOgmEL4T85W7NqRw65d3SAUvJB8nrtMjbN2nxGrAaVIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MrAfN/IP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75284606A6AB
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75284606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MrAfN/IP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8T6G891052
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
	v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=MrAfN/IPlD2wabFC4ina4GCEQwX
	1TlHIwzwYmMHoGzil/Yi4St443B5Wu3/9R7yQ9Pw7nJwg5s+uHj0zn0lmAflCPpf
	xDjtWS3yB28wCjWA9S5d0FmWY7auhjaO/1p9aBFpOk7mUEfeTBXjjWhZuS74NTq3
	HcDiNl1rvOEyRQQ64csiEL/O9ZcmZcAY7Bhqq0Zb6JdfroENmvbKtqKGtKpT9a/S
	WiQ4iraDekr0+NGgAYfjXkEOOjVq+jJYyE0E63fqjBcDED3/yvLx4ZVzzuSBQIKK
	ulqreh5hC4cT06tidzu3S5MNfeWB9YuiEW/fI+mt4dG1GtfFL9i7ZTylKOw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1s0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f074b87307so9454635ad.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530410; x=1798135210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=Atao33c+Stwxx4OhxjU1O9phYhnOn9mG4R0XzjMvJeX9olUloH2BDnjJev7H5Bbd8e
         Om5ua44Yt4/FI8v0OHoxpD4lYkJ3VFKYb3uw8Y73GQvNX+Y4PxVZk42M7IAJOobNdAwY
         tSlgHQPSiC463glOCvl6aMUSxczRAJ4XUVntVmrZKetu/obFRirzjc1RHRMGcRxjIcUb
         pI/K3iOEw0ZVimiq6BVlIUc6hufpaAcvAnhBHG7KFRgNtPVvQWJNcg5suqju4d4ytyTl
         Q8IDj6FVNkmB4SUuEWGv6WoIejkI9iACFtuPRQE/l/ZoOX5jggPZ8m46sQibGdMxcA+e
         i6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530410; x=1798135210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=QvjHVIVp/kaoO0yIfUvob/MaZOw7r3aGhMPfyW3RrRYvv7aZL4yB/nKvTKgI0vB7Il
         SdqvZd0Ra26djdU29t7IOh9Mx+gLn3As6661tvFwTYNH628I63iw6eoPNPu/dSrHEU2X
         QnLCDXxY1a2ruzyqWoi8107BYQO6PNxf5YcIVRHLLEYTTksJt8V0wyIly4BTs24Ivv/W
         P+x7bQKznODsFsqqrx15kS4Yplh67BGE7slwf0DSni8gBDm/nJf/1Ubhv5tClWEF8lUl
         x80z32GU5nHCOJUs1UPQ8C0S1OykItFAUH05TclxHUmhmnikhheM/izSNsXmJy/45LyH
         XnNw==
X-Forwarded-Encrypted: i=1; AL+hErGDW7QOWzNzNm0sGwT9a/YgjpX7P4aFV29KSgjkFWAuPoEr8qVGSGumVmTIP62TBb33XVX6ZQ1Mc+jskw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXwekXFGAXMcG8aourfN+MoZteYwCH8yuc/9Lx9qIzf0YEAeM+
	nShDqY9BIU4pkY5arXykOAqDLytskj0MD2ONSAvtyCGTgScmZ/hxmMuH6V2PGNRcQBbeDJRCF/w
	EW618HSw7P+5WK7C4blAoGRSCn+38ETS4ST/IEGVYxZUVACwMLCJrvlxaPMlL/OUoDA==
X-Gm-Gg: AZFdTZc3cgrLqQsRxj5QiLvZyTXt6bimf8QLc3cOu4lam2I/TcSBGTzKjlSj+XA+hZd
	oGx/8ijyEo+ekbqwlCCM7cykKRhNhwi5nAdB7p1ZbBtCu1VhLUNL7QbX97yKZQcRu3FKObGLFF5
	3hTQZizDf4h36f/KQmh8WLXVgUOBgAdLsvR4/V73ShtXUkCPxwPFX96KGxGT22aEAV6yuXt3nM0
	JAsNieK5m6WDYwxEWJ3d4j/f7VWQONBNzhBZYzdiTMQ8Bo8DUXL1Sr7Vs4WZKKC+tax1GsW0KwM
	eoSn4mPAMDmiwt7Km9IMedC8CqOGCvVt5RwmO4+9VDwqAxA7wTnHbkRi3J1gmkmsTimBMezxr+j
	2Sw0HQT/edBA1J0IqC8uWUaBNCUOGcr5Yf4nP7dUWgIGloMn6wEO0Tfrn39lyFryli2JDBLZlng
	/767b4NB2p2c/mOZZF+EldHp/0JSy6Y5slOaYPeIiiwzAPeYwFkLjH6FQzppE4kWvtWcCNlxQ=
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23359255ad.48.1797530410109;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23358745ad.48.1797530409544;
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm76823125ad.45.2026.12.17.10.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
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
Subject: [PATCH v6 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 17 Dec 2026 09:59:52 -0800
Message-ID: <20261217175957.31567-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: lQwVxc7daJAFG3tW6-vAYOKUNZUzWP0o
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24232b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: lQwVxc7daJAFG3tW6-vAYOKUNZUzWP0o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX2c2EDE4IuH3u
 97ANU7k3ifIaHussLrfcWi4/23smib9EECY1Cjf5hvroTqyzraHU/iKCeIt5z+YySfkzaagh0ir
 0d280oZxyhmYetCbpN9ZQSmvCfZGOg0zmzI5V1HBjNr9D/H/r831kqkFhb7D6gsNC/1axqAD6oT
 3d4w2TI9/G0t+3kD+wAkSMPNJ/Ak4cZ1K5tgtJ1wxR0w78PUHMwFTEho2e18pSQZIZY8LJ1Y6vc
 X2upeuHKszjDp64VwXiO6kVKV4ibeMEyy6Sg/0FQQ/H49nd3P8QzWlrpRQYn5SBoPCdwC5Ua4jT
 /A9ZVkgGXhX3sBt0yzBMWqFk/nCoeOSyaGTlhIMN7sZOk4e3tpcdt22vUJzNGvueWxzLWKHt2PH
 7sMDioVMZF/C3VnFWmQQPVn2c8VGdBQ/28rZQ4KakkW75OFfao7chKAh0bDGKiNtMgd/GOGr+yB
 WEwb14iDGv/8Q4PA+zw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX2DoXyVDDSqEL
 RKrmnoqabQghRGOuIxohkbl4EJEbQpkxZD9VM04xwuzuNi3MW0e4x8Mkb+wzU6dylxMPjM8F5pS
 U6YuoCGzxDkM7CIH+A1GRBX5ynDwjmE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 58 ++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..260ab3accc54 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
-	int ret = 0;
-	struct dma_buf *dmabuf;
+	int ret;
 
-	mutex_lock(&file_priv->prime.lock);
-	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	guard(mutex)(&file_priv->prime.lock);
+
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(file_priv, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
-	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
+	struct dma_buf *dmabuf __free(dma_buf) =
+		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
+
 	/* re-export the original imported object */
 	if (obj->import_attach) {
 		dmabuf = obj->import_attach->dmabuf;
 		get_dma_buf(dmabuf);
-		goto out_have_obj;
-	}
-
-	if (obj->dma_buf) {
+	} else if (obj->dma_buf) {
 		get_dma_buf(obj->dma_buf);
 		dmabuf = obj->dma_buf;
-		goto out_have_obj;
-	}
-
-	dmabuf = export_and_register_object(dev, obj, flags);
-	if (IS_ERR(dmabuf)) {
-		/* normally the created dma-buf takes ownership of the ref,
-		 * but if that fails then drop the ref
-		 */
-		mutex_unlock(&dev->object_name_lock);
-		goto out;
+	} else {
+		dmabuf = export_and_register_object(dev, obj, flags);
+		if (IS_ERR(dmabuf))
+			return dmabuf;
 	}
 
-out_have_obj:
 	/*
 	 * If we've exported this buffer then cheat and add it to the import list
 	 * so we get the correct handle back. We must do this under the
@@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	 */
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
-	mutex_unlock(&dev->object_name_lock);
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

