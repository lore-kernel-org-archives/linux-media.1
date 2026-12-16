Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458840;
	b=VMfhmuUX1yt55PGuXus53KyeUno/eM9iyy/EMBAZF/lbOHTCpekX6EIM8Jd/dBPQZwWX
	 4i57AMezibTTXlZDMHGStxNm4H12Wltf1lPxTCiDe6bWRIAuTGxs7LDMjdaK5NfFZN5zg
	 dy78Q9OMHiOBXN/GUy4MeoTRmOQQum9xPiNgvkDnoD65sF3Rbtxf0VYEpkMEyeBm0VyIU
	 aNY5TZ/tJyb8tU6lNrdfuhl9eekFXf3s3o6waCGHULQXlIuePEY+BWLEJenlTBRhMksh9
	 UQH0VD3+jnp5Ar0G0js4Vqw3ZlNh/md8KCinTU6/Om9QwEo5wQOIyJ647ZRpzGKzbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=RfgLQI7w53e8KOvOVx7ht+NQGX60iQzahOZLPa4xuVSBFIRY01rBJb4qBVkMDl1M7ZtE
	 MJWt8iSfrNcsjW/fgrgLIiLP/ZCyXvPI5wcPNvjvTyughuhLn8ABj15SAhxeoEjA0m1li
	 hzQn+E3OcYmRKPCRMwKt/A2dEEEp+6FvmkOYD5DhAZt2KXt1vykyK7GauHMBwaaXhwtGs
	 a1BuYeUFpHIuNVixBX6ubZdUy5ytltPD6OSHkIr9+Wn5yQzbxTL0NZhE1Xc4ruOJMlinS
	 vxCJ+xHTkFcdTOcOju5QgURIKYqmOPqgmNNb1l8Bg5lnB2sgvPWce7MebwfxjFwDt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EFC60A2612
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EFC60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jKL3166637
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=jJeElU2IJm8ZGOwE
	vDQjmcDhtLCkhj3eCKDUO3pVwmd77Qavk/81tJz+boHWAFtdmQXXrLT5p/kE4Sx2
	g5trU75xoS71GyDHVECxbQQ9/n/QX99KXNqFC29nTtX01U6wEOPaNa200cdCWVK9
	zlKlYin1VnKRhPUp1egv4zqVEJ3U4sLNfDwqqwgrqJI9Lu4UFbIYNTKi7gTf6Fpq
	T1quBC3H/eYEqByIbXzI+SnWGVCJJ3fERmH5SPy0/sZ6mt6F8FoK2iCGZYwpdYbc
	h6TUMpNZVV7ZRNLu/VTOqLz4JxgK4YAUGH7XvM58hoo5b6tdS/3b+yfxNX860ALR
	0UEfWQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so49983a91.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458838; x=1798063638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=bqspMwcYQcUfvLCTx6+BZsuC7qadL+XpuPQIMDMXEdR8Qm82ILj9NfhlNsz+O/CK9L
         bJC5waAoNhzoIJ8ynM0n164ah7KseWjSRUypnyO3pJ+e97nU7VfQgH47fJ8tgkOyES+j
         C45zn+YM8I+nuAp0nE4rxLCLHNQUJnoecrEFOSr9n7h5a02VdMtF2NnM5/Dlgvh0f0iz
         n7uY2JHi3DgPWoZaxydSZUuPmrtjDy5ZxHzM8Cu/nDARj0I7S4YM9SAtkfhohln4MWY7
         kz2+8ZOe7/9iM+ZOUM0hcQfXrjeFltWvnp6kjnnHE2mK2Yh1n6Q+4blg+N/BNetlQOH7
         fsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458838; x=1798063638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=mjiQtZ79aOBIINKVzJmEHWzqjN9WoktlzIlbsd/8vsahC9g4+mw4Zlc3NvsX/MLeFj
         iGsmqcWy60IlhhV5XKAk9dPMdSHZ3z70DqpEc3Ns19X5fDenKwqg1HHBUIQ2aOB4RBfZ
         YAaIGEb6J9fntX3/VLBfINZW9ukSsgWFgZl2XivRvNbFddFuGfys2xcYgypujPGV92Mr
         9V6yiJKyuOuNTPIykzNJykwif8SFaK8qQGZkD2e6Fm6qJs7pHm45lECYsN75jNgjDRuf
         5IfwdoHW/oMcJfD0tlqqTaLiLOK7h1I/wgLFmxSEoYBEbf0bW1IhTh6JMsZIV5Y12FM4
         itjQ==
X-Forwarded-Encrypted: i=1; AL+hErGuRiimEwOKBiYYByetcHNh2h8uMzBdLsAyo+TyNrX+rbOdKgSqBH4eo/s5bdrjDjAaE5rAlOAVcH2PiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhHeTgG5uVHQMjHMyzaKfIXcl8Gm16eM8T6jBIKaFjnpHUhT1Z
	NWByIcsi2RJXqvnStMK6SB0pRbUJXGie1ppR6YOEkUGFKeGJRlUBOenUNTWHRkONvRAAoO0U8ho
	8ck5iY4kd6dY0/XJt29xVI7XkDjjShV/NhDP74aEDzRNfsL+Kjdi3Lv29yog6Efb3KDJsIyCG/g
	==
X-Gm-Gg: AZFdTZcdzhcm2wPJk8NRXHXxyvOXKwq5AbO8jTYxZUBwwGVMugIC6n8xnqdPr4WXGyn
	8O/EsT8LNF+AuUPctWQcY2pgPIaw0ngBdQsxhRg0yjxyVmCkp+VagNkZntLoMP4hkUHYPGMhfpQ
	i6jrRUzMvuQNUlgLhpHBOcUf15J1Zl65mJkfoCfETl+PnVpcI8PQWvcfC8lNyrQV1gNPhmmC89J
	4BKbCGLo7xAySLQ9YrRtef4Dqj7DrV4Njq8ih2D+SzN3zG+/Mh+U9b3aTwkwBlhoWBTgEnAo2Gh
	qqQFlyTh3Qffuond0VM+d8ATBzoP1PdYEgqlloyceUUyTLu3kz1u/idQFxlF14qjZ5Jr3aX+JAQ
	9Sl8jKFGSo5+cIpDqvLDTIQ6UF0wcCH2/ei8zWWYjRJSpuIq687CvqQwvffm9+vszzjNKbK1iqD
	EHyT+Dju3TVk0DtNT7ecma6zdVy/1ez3YTDuQ2ukkwInyaCWFKMXOI7584elAipj4ynvmVbak=
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052125a91.47.1797458838040;
        Wed, 16 Dec 2026 14:07:18 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052111a91.47.1797458837579;
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f67cdsm4163619a91.0.2026.12.16.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 2/7] dma-buf: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:52 -0800
Message-ID: <20261216220702.836602-3-robin.clark@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zxVHfd-RcJgt724QXDp7mR21EfGpIo5v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX4hfPFCDeTMRy
 Xiy1JnvGzFX+C7YQReMu6g4kadRDljF+sT1eL27W+W9mXkOHPtKnjGzR5d7/MreG9VGnbtwyclk
 FlEuXIbhzHgITpp+rhlGH9l5P/9ZA9zeLY3JQR+0hqS07IQyEVdCDgmDVEZocmwC6m2RgwX19Dj
 SsUv7WeUi4qvok0N6WlGGbdDAfBCmAzd6zRtwdWKyov7bjLXUphfv1Hu9wBuRf8wAmkzH+wSaOd
 8m5WllIdpNUJ59xfI1X9VvgIMcsUkb+FeG/nxZkR33BPdhPSUN412RWAWatZcEokkBV/XgzzH7i
 fqkMPV4uEVaF6h/5O98/B89bFLstOhUCfBHtOn3P1ZoCKBBmy0jOHCcTYBQ0OklNxN2pe0QB+/s
 ZuWVXtjcibQllYP9kZ9W2hewxJkz934+Ii8ZcML6CpoRRQd3teOu+ykMZQrOYMKGEY8CBvBdxz2
 lFWMh/UfJszapeS8OxQ==
X-Proofpoint-GUID: zxVHfd-RcJgt724QXDp7mR21EfGpIo5v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX3b032KvQt0xS
 iCw18IIXGxue0Dp/CbZr5hpjeNwKkgNscdSwfnGl/MqhHiFrWtJxCQ3j/2Z8uJMFaeOf/GHdmF7
 +tpov4WNxIVajnQngIfrQcGzzfUEuBI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b96 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

