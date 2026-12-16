Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458836;
	b=Pa1EJjkQqc6v3xBBAvnW59KOcdDlOkrpg9HoI4LFFZrh5CGBlAf6MQwmH8KRmQtR7ds2
	 HKPu48e410N2sOrxj1FtTaeBsJPNX7uRC4LefVuFJHXGts2nptCnuFrcFFRGJaA/DgRsn
	 tzuP6mpW40IvPXY9v637124COKlA37mzMsx8v5srIgRNqSXuD04mdJXn34/qdB8IN5pBH
	 BRv70hpp4ML/QMsvmge8CrNE3y8ProEm+dfnx1C+CpCkueLUXGdX25gdbx4QKkza33zgo
	 edl5nw519K1FkezLKPpH7dKzJZkZpxlqZJml0Qf+vO6DE8nXgQDVRskvYlKYZRF1FcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
	b=mN9gTYxKdtMsSPYlYpNsZ17iGluyPWNWcqManptlkBFvRYPppiLGxyBO2o5JKZOAly9B
	 N01uh0SwgxFBPgTPgDcVOMWBCA6QEG1EVi8fneu5ik5MhVcmPXeM2XpfEveuzSazhAJpR
	 regBVD9HCIQMtgE760N1z1iYFHsJQSGp1oN83eij1djXS79bd+Wy5Cd8c804cvlkoAqb1
	 YGLGgCv099drZ+Pu1M9rirG7La3t5y7XfEb21vXhbvU/vTgtgSh44OdO9IsdEukI0W9q2
	 nEGxMjQ0OnSjJgh6ubx8vHYWGsZ/58nTrwQjkoSH3fZlh248oSrqghbT+jNVECIJHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FwTY0Kww;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11342606A331
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11342606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lIdsLG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FwTY0Kww
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jnm3166650
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KJpjkai2YDgaRSx+PHnIWY
	EbrY3OxA47FTmtBltTZzE=; b=Y9lIdsLG4yzh5FPwHxrm+YGMRASPs+4LSwBbNX
	rtE6OkTa4x31t1p67xvMUzhydcQuHdLxJLD2JPh/hs8QZpwDU/96X+X1OooSlutG
	oBJz2ziHWgfvOI22kYLqvmRXAIwfp6yoLdN9KE2GlVA//72QZ3BATegrYZBI44ZP
	nYoKV7hLnNgykA4iQZcxrwuo+xWEIM1BOw1ro2X8kRBX6BVpbGGqdSb69lISQ5tM
	RZ6zHP8A1esMG1NTYU4A0OLTZsQX9D58p3mqY3qXkRwwNLHid4TtTv52C8Fb6D1m
	TiJx9Un+4GEj08aM4LbeQz5ZNfyueivTLN8xaWql8jrmwvwg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:07:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so25119a91.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458834; x=1798063634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=FwTY0KwwTq78YXSPAYfwHLs0VzORJ47LP6RykrCXhyyg27lJDlVdxw3nvqXHVgWhLg
         fSJvF3b+cQ15xFoJOB/Xyv6eleXLCtIYgpEYpCSBmU4c8QOb/qcRoQOtihXZyOMix6BU
         ZJjtQ5qmQ8DYgHKjcJullX9+9o1Xiwfe9AhaBO6LzRQnt7nsSjV9NRfYYD56Nu60cpOY
         NkkiwLmcY7Mk0kVbe5xloDPNjVBVxstPtVshwLnp/fQR3ASVd6RzukFLGeabQr6P+HJs
         TkpqtEfmskYfia1Ssc3yfKo1G1y9vT7d2ufBEVemtN+q3GDmCYAnVpG8izCSsgvrguyT
         l5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458834; x=1798063634;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KJpjkai2YDgaRSx+PHnIWYEbrY3OxA47FTmtBltTZzE=;
        b=od4zvaRoCXL2AWeNsea6MhMwALRLONxeVZKFLh0mRsFDLmsL7AqQ6AeoDhEG8ndnS8
         bKR3kGSnhHgYoPMa9MNH/K1nUBP6NXIBb1i1ParZHg2rUAKIB0+AHgIVERd0Xm1t+U3u
         /sJZ7ZWjWav+UCMuhQw3i57UPO7/ZJAmBT4AWC7q+s85VxEiNHGfaxJh9oHCsHGrGPTj
         VQFY1fvu3pdCbij1osEegmbgtx1Re2wU/xebWl3VHZ57EnBm6yzZ6lE8WMm10aHPuef/
         8Un7J0byVh833xR9Lg28HCCOL8qKI6RNFQuiYULTBy315b0F8OTBFmTFhGyBzrRJFK5j
         uHEA==
X-Forwarded-Encrypted: i=1; AL+hErE9pTolQdrVUlt0QWEjmsCHgO3N/+cJhnQZNqq5HKk/HYwZhBQmJ7XcxZeyTRuaAdb9pFSj/8iFBfIWrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmRTKEju5CBbBBxt3qcJ72nO9GkeE1KOst5y3wVlmtJzQEt2NJ
	GOYPsqui98At9bhIhZ+TUWazhXiEILmAuYI3TcICLOwP47Y245Yk/YLBvt2ffEKAZEd9flW7pwG
	Bfuhg8zLp0sUntus1RUPFmIOd2hjc/+ud15jUlwJ0RMXGTbgKmbP/zGUtx4x5WzxltA==
X-Gm-Gg: AZFdTZfvuimD3NGtOxXNtZo/BQ3evnBc8uSosh88+Jji8L7Rh4uOL4qsQGjY7f0MCUc
	ii58LozpNogqTY1gBfJJvXf5YpZm0h5h2xxBvUbQDsdT1P2O2qflJ2xGQklxfOnafz5ckgnxSOg
	6ZYey3GD7e9xXkcC0UE8Ai3s4AuvRsLj8yxLLNyZK8+xtdnUt05cd9NP7Jbr55uvrWjZxe1YNNN
	uHUq2Ft5sIlIdSpbMu1GyWNFVJxtGW6H38anDeVbSLIlwVL074Ejs9XtW4GMTdt+Qgr+xLqpqva
	mfutCaPMQ7DpEtBVfI+aIWM1IhXIjUfKXiEMMMsGC+L3GeGkWRl9dA4m5rq5L0Mq5beWB7yOVIP
	2LrAQxYp3B6XTgrnCUrZ73Il47ffngzX1+HTKkZC0sG4Ekz365gN0EcoCyziTFDTSljXB0a3EwX
	gUDgL54KELrlzjEhxRTahLq69qxqDxKbW7KcF7QRFqZnbix85jXVT8iwNN/x0qnv2dka3nzGRs
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169809a91.2.1797458834571;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b9691fc89cmr169796a91.2.1797458834074;
        Wed, 16 Dec 2026 14:07:14 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6194212b3a.14.2026.12.16.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v5 0/7] drm/gem: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:50 -0800
Message-ID: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-ORIG-GUID: x8Lsf3RuO6XpPePfcMcrLSprKs_fObMK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX2zx8RLDyqa9l
 dk9i1e2bNlS+pwR59Hc8CYZ3Cdjkyl/QIk7IbpWgFUO7CcGxeCxoWY1x+S5r5C4ITRyWDWKfXu3
 3XpJtoLumf9NTj5JFEhXiuMAycq5qnP4Vn1i9/rljLjsIOTPvlONdALDmDnD27avrQqvKgUENR/
 fkD6uXZMwldQnDi6krYBSIIZqWOQuCuIRVPWsytL/TixVHzpjieSOHILOwru12mv7n38TtefQsL
 9xX/N8j3HHy9ScoFkcskjNLIKUyM+Kj2/5b3wSGEhOZuVHcG6OvXws+Z+AitCVP8NdmvOV7P5AC
 ZH9rPBhe3WkK0S8HFUe/8xwtI6WRTr278WT6gH8MpFYOtNOf/6OxN0bh77w+Wizm+BjvDKbs4Ca
 k+R4D3dyqqEVsndDT2IPKWC5sAbvPJJULD2sNlZ89fhFWIS0pkzX3FVFDcPllPfNYbRwJkMT/t7
 uMKxTDgQpFwKhSZlvEg==
X-Proofpoint-GUID: x8Lsf3RuO6XpPePfcMcrLSprKs_fObMK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX02mb12gKvpjU
 YnVsTRdebwdcOn7t6GfuyuXsoEuWyVQLQTTeSxVj/NM8LA3n4EIZgfIfSM7k84ncCbcyRXQhZT5
 RzXsADnzgyb/lO2gCuIC65hbB8Oz3Pw=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b93 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pmFJFYhysnllom5_MlAA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++-----------------
 drivers/gpu/drm/drm_prime.c  | 160 +++++++++++++----------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 116 insertions(+), 202 deletions(-)

-- 
2.56.1

