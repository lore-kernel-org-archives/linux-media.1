Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530414;
	b=SlXBJTARuXeE7RnRiX2ieL/jTAldxAVlKjh3+eKd2M1C/XUe4pkWnAP2Mprqj4Zx7V4d
	 Tf1yN+WnVfqlilTHHOMnik+B8OKu0BBNYvuKc05TmbOzielBwI8mjfPlmh2WVSnffsPxs
	 vIsBz78aoZ75hQznQvx4qHr6DLSfomkaFEMYi4xa0mzBWkwQRmuAMnN9y8Wum7LfJHS2t
	 86zOiKmp56q0QRqN3obFdRldjUlivYwnR9/fbiW2Lyp/UTuWReHags2OOBB0yJtBNBhRg
	 cUCYFfPsPzDgLL5TPAkHpwR+iAqpawEWdX0qgay6Tp9i9kPQiN84bFfk+FqI/lEMwkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
	b=RemjLH1WhbfrFJDAeaI1aKHlCmVQ62TIEmtUtFTil7h19LDt84r+k1flQuvriwrDXlm7
	 lGxW52v7BHHgrssBmObVhYI/tr+QoXrlT2cjHXS5Q0AjN0JT6zPBtDC3jQtdh8BYoQ/X6
	 gUTqpgmxAMp+A4m8dDD2cZKQ8o0i09j250okV8rYqlTFponaYUhTfNGlZM9sRpB+e7vx3
	 rthJ9jibDy8iKthUj9rUFKNJg0g/rKfZpcrRnbviElQ4PbK6XrLPzwLqGbo0MktByCeL7
	 yRq6y6uw/jhEsCKWscd5Iif8k/b5i24EAXIVMaTp2IcjCeCxB3+l4zR9aU5I7y5+eiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrKdi9+M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE88D606A6BF
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE88D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrKdi9+M
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8bSn045692
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xf9l09kqHmH
	GtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=; b=hfo63H9q6WIqsYAnRVxuN0KpSpY
	fuCMQsfmV6wfY23+yA/0hSxSJ2Sjb666OiUJOYEn2uIxScZcGZPSswPZK0GReoLK
	9UpxHl/gPJFAWYX4s8uOGyKtEmarDF3F7pmuFM0Stf+q8qvl06BRXoWhUPCmR/pQ
	ZId9krWalDTRHaXDf9cThVAXpI0yFfY4OibCjLhNWRzT98Hu4gts+3UKPMb14RpJ
	ibHOJVbbnJ8ofqx970TgoT5BAX/gFznphMyZKYnOxURJsLr8EgpycIbWco+GOa/S
	wV9H1bJeIMFZ8uglwwxWCcoNBHPcCdXcYH7lIWJRQFFBMVEH1uuwVBkMWsw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgke6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:12 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so724209a12.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530412; x=1798135212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=TrKdi9+MkYpo/qh0AYDPFUs1X296ur2I1EQem70Y2lFivLNbZlFy2fF2JDa50CQ5yo
         wms9RGj8Qu1pz7aNAPdqE2FzwiMMAM5xt+Oyb2XVHiAwYzoxsEtbNzm7ndGP+328rTxA
         H7/L6NEtpgbYXTXKMHAshAefjge6L17NAKz2KSZo1PQk4/8UDJN4iok9bsdWWi7jDXim
         zu+qBh6MpYO98capllsD3jG8RbAR7c3Y/5J3+lsL1cju/LuQbRzIYvD8tHsUaOdBy1s3
         XT54OHV6r5IXPgDgWFm9HwOoF05zf6gFVDNY4RdZIUvnZQ+Lq60OczJ6oZz2G5gJpCek
         S0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530412; x=1798135212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=V0gdF183QE6oVRRXiepfLWvjoe086AIowFvJ9ADGHBeBdkiNNuo5xVDx/w39LgCmSV
         LSDLCGWw3kW1aexdOWq0tIlyJhUCW2ZtL3MgVhfuJvrT4U6uotzTqdgSHljWjneBi7Bj
         z5tBxUiISca6v8E7XPzWxDTsyeKy6znUP1biW+Ehd1BWsxjZyY5NfWYFE+IcAHiQK4qE
         fNyGC04ZTzOwxCR4eLxTrVFR590STpA8zzPgFwkR7oaLEw1ZVbC04kq0KRQN3aXE0yuh
         bZS8h4cbjbQnhtBsYg9blY3CBlOCRKpbfHSh56wES8EtBY+f4hjSqSyORAS4041X9ljj
         vfzA==
X-Forwarded-Encrypted: i=1; AL+hErFLN+tz9oT5pstj4ePGdZqjhHHhWDx2ixIg4PHohxacV8t6+zI0I/0sx1bU9S6oQD0w9dOY9MtSM4g2fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1xYZR/YWYrxUmOsJLGcEgW/iFVZUQN0ltKt7AxpRm1B0T1mx3
	3c/LcaPGiU3lcGVftyNfGDjZgcgkkUen87N8N4UsOEYieE4DULeaOO9gjvl+mEolawVB+fzTK4C
	Fd5xeCoe7o4I6HpO4Zs/V0+QEVe5LMoqZTAyAfzJWBpk+LeycrfoAoD7g7aKQgIZodQ==
X-Gm-Gg: AZFdTZd5F02oF4uV6wQMq0K3RcyyVSGPZR74RqQqu67busaYy62I+7mON9pvaqFywhB
	df/IUDKkvsSIK7qRVv9aHT83MRiIZFYPYETLSZIShNULEIkC5gSJ9T7mBSrx3ZJr1QnaQrZ+Zdl
	9aYfpqZ3A0tHYq8fa1dgwz5Ra7LiWuqArF8zxg3ouMhRK3Zwr85mf+yqYDYuGKoFHJx8gkUYtuc
	45k6rw+XXLjxcifwbJDsm59sE+X0OmvEtiJFUirQW/TyiXhlK579xg31qqct1youS8TJYGHNioi
	TnFxGXFF0rf5B2MUls+a0JbM4GXLeKNDkJAHEK9tqXji24rB/ggvaxpfjWT/l/prlFfjmUX6cM5
	XuudsE4OMx5NMINnTbktCSfo65AHR5fxwEabeIzbBugyWrSWAQGRgVNpYi0m7MJKjKuz3KpLyQV
	V8B0hJyycADwu28dtUimYWL47p7o6nlDlXxXWS2GmABvUs40kOPkxOJeIMELXlkdlF+CXGlpU=
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725143637.78.1797530411588;
        Thu, 17 Dec 2026 10:00:11 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725088637.78.1797530410985;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm317482a12.8.2026.12.17.10.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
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
Subject: [PATCH v6 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 17 Dec 2026 09:59:53 -0800
Message-ID: <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: EzOKiM6IP4cIIer7Bw_b1YLQ1UuYLGB9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXxwmEd4Idvj+g
 8/6aSO4xJmEj84h4N4YXrCEPHDUPkqHcbzKypnMnmxVYVpvgfZoGY7/WxxwfEiTrmQbmhZZ0TY/
 bOWx0Ik3rUIDC0KsJCkar0rhw4Be7LANz3ocF3KC+rMKl7Q1yml+EEyk/o55LneQFKJ4Q1+1XhX
 cvtAZt1NdC2fygi08x5ActuO+JBCeZhu/MKSBVjEudPv2QLApWKYYtSlEHl/tuScTb4KB2//nD1
 Lj3xQNfndEXvJ72HjzImMgHgSsUqWzXCBe5K4RQg6XYnEU02GeOB27z9QAiFJhm2zQ6FUeQfCnk
 aLy8h+8qnr8HZxqACisOv+u93kgHuTfUV3CTn451OUonSutGrA9jamgLB/JXZ+mcxge11Wbs+fH
 RlhmMGFSb+Mn+/qKAwRzOBqV3ngOj+W66cP8vpKrxbOsrhT5nvzmL39EIRlVy6tucCJT2Xscq1K
 Pr7ZA4su+I0Kq63iQ0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX46k2ce3TszPC
 NcrbwzqiqsHt/cv+kdqWjR0WEZVNh8tH75lbZ6WVYKS3h+Y4XphYBkAf2LkohCVFm2Up0mooNgF
 SIbWD7EUujBPf/khNPROgGDAQY11mHw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b24232c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=0uYkMyxElRNnw2QMl1UA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: EzOKiM6IP4cIIer7Bw_b1YLQ1UuYLGB9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.

(The diff is smaller if you ignore whitespace, because of the extra
level of indentation scoped_guard() introduces.)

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

