Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374272;
	b=XBndk2N2ntNKxZF5kxMtXxRl0A6et6q6d2SvGLX9N7wLuWuhGt/fRxMBObCgC56OvgLy
	 fgquRR8fLQKT+lxmwPbaIpw9hNgFz0zA7sttvH237c/5Okx47oyMJUyK8fvAYhEYi3Cbm
	 NPz18CYk4gaz8nFx26U47aNXPefFOKlqtLgRzagczvuAuHkAOtSk+na8AjKJ6vRVVcvS5
	 r3UUaP2lCp5u3hEWF+kxhkDDoyzpAcN20mHuNiJUv1/LpEkHpcA8/TrS/y2gFXH6AKf/4
	 13mfjbUcPNk5CMEWjo53Bjt61TjSS6PV8tFs/t2RbSkVe0PkGodz1agGFQ7e7Apiy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
	b=az6t4727hgBibDc2L5eoLjsGmb/f6+6/mW75FNULAdj4qT0yQPIvJVay4RBGxNZPRWzt
	 vRXfCCJwxMcGqu+biVcPZfDjbD0nQ35nV6RwKRj0EDLJfeiuyMVE5NJ+iINbcDy4YcrhA
	 i7mk4P+YQO3TPnxUCB5HeRxN1j2tdX2L1V018uudVLKiKdarHc5oID7fIGgxeMmsCw53d
	 T+E6EmlUTYutJ9NNTfKXXAWVNIGsYrW7H6RkWDHmTVJzFVFGkKTXtt20grIWVhiIWc0i2
	 Vx3nv5XYyuLEsA957+c8R/tgFCLIvBMpURlOoentYKanQdYSUD9SwqAsDQL57dqEfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEED606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CEED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWyC3cAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihiRDlRq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGRho3683986
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEym
	xUA1N1Os=; b=nWyC3cAUqB7Fi4/7xYz/SL871jSckt8MOIgkN3WkOfZ4DtPV8CT
	EEpvEebo78TCOCcYv6eyawteXLGJ9uiFYvYZM5ZJ7kxnN/o/cfdXTZSyLpNJuhW3
	EuPe1/sYiwQ0GAWpILnAqQm/5vD+ZhAQBH1VwNAKHn4cLtuh6M2Jt3DRTJm3gUHz
	FF5LTt1eyFcAUhxsM2YqetUEpGsDo0irn/Jd5wJaNQnaeNaXEqIewpxG74alzi/E
	y79TSUAVbm34HMb1Ti6ru5+h4FaMfcGMsc3fZwTSWh0XXjNBnyFC/D3YavLc78GK
	con1YiVqFLiHKJMJmsR6UeJMmDT+O2GITgQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58kvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:51 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso16178665ad.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374270; x=1797979070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=ihiRDlRqyZ1P5YmEcO8QVteMYhGEIwNsFF4iKghFUL+gtbI2i/idmvpXTrHG6Fix1D
         7kKQ2mBGv5XSGxcclFZwTHwtXZj+3PWcprEbxSJNNs1rs2NQ+fryLFH2mcssDtrOUb8e
         Ph17Iwm9Ffll3z0bSrmxyItdg31Nk1LG6B5BOaliYemPVgyHTsiwe6HndUvtysQlostV
         xPIPcMac+cb7pttWhD4NHoeTPNl4ssAGerZZKCEtHKDjMomT+QfOOX8WTtisxda58D7j
         u7IjR5UVEHdDMlDdpbv9sSMW5S7ZsjGf0d5os7Bgf8+py1k/QSvls4PUh+mgbtDJw3vW
         pihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374270; x=1797979070;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwaIIvV8gpWFktElJ8JYbJuD4SnEchkTEymxUA1N1Os=;
        b=UCoBXZWs7waFxONrtTfws/XUHMIhYeNP7cgidR5FAA0/pXcuHslXKxE/TiW7uRXhTC
         bTEnKoxOffiNplnF7dBgjspcAWZM52UA2RHwI4mxciZD/R5r8CVB48V9GoGqVgkUEw7I
         mBgnL8Atiwa7wmVC/XKhMRdoBNjhBZITQwGjxPxhcu/qZJ4scE4dEIFBxpv/DJ1lYwz5
         Dqi3ZnQ+aWrpBwoVBPV2RTg7AyFnQKKrpOOk5KeUxHZii+m8l3DRQptzflHcKqwx9cYw
         joNBanr9Y4aWbHGIGigVjGr1dBEe5i+UTO5eH0vxrlPv+hsp1kX4XTt3RaNrhsdoXiSP
         nFvw==
X-Forwarded-Encrypted: i=1; AL+hErF2PE61n/KzFJjMvKW9YJAzqEfk2IrtFcbz7FXUk/pvom6T9+4vYG7rROQmlKkblnISA6JkTKqnLQsOvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWJDJsadh0/rNt3jhifj0IecAmVhfcfmaHJD5xFs3kkQ7SITVs
	7q75VkYZCc5KLCjXbJuH9VTr11P+qYr1vVgzWxOEpM9b9jvgh4PoLl2PfAjLC0afcnUNX8wgJ3a
	9ucJX9Mcls9eiCOhbLTyl5QSJwmLW8ernA1+NaR+irkw3/RUhXIbN+9tSu9mbjKPriw==
X-Gm-Gg: AZFdTZd4cynrxd8lgenBUgezyT6UqmvRjr33lyrAQlMHKWEHBzq6P8T2A0UMQzTjFQJ
	xpWExUHzrCoo5nLBE5XKGjOUakm6bNnYzAnN3E/lzb8zvtpJKEtYXrlyOIO0DznEUwBMw3S+r0w
	xSOam9z6MB3vgqKiuHEIDPu3cl7H8HyutLShIgvs56pb7+vg7En9noXgAIuAAn5UMH71I6M5sKL
	LhG00ghI4Uq2ucLcWSTUzyg3zHrSsXXfIyRIRh/pNQ+QOTfWAgRF7Fizi3fYmspecLzgw8RBTwQ
	yPdx9XQQHUAROjs8YXa4KpHU2L1Qy9ZKxBjbiBQRljcC1T1F4x09C4HxW+AE4vAokuCydjt0PK9
	DmPzrNMhjbHqoxvd1gx+kKcGsHBvt8/STLef3TVwfZ3zSVlIerUN4Khq/yCA8w51Kidz9o0/5/Z
	qjhqYCMMDRkjoohTkFiEyksWkBWPp0jCCnMysorgQcWcYRq/NoM+VrLA3I0g8f
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615605ad.72.1797374270517;
        Tue, 15 Dec 2026 14:37:50 -0800 (PST)
X-Received: by 2002:a17:903:3204:b0:2df:a4d8:57ad with SMTP id d9443c01a7336-2f51f2f85dbmr5615465ad.72.1797374269984;
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e4b3asm28605295ad.8.2026.12.15.14.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:49 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Tue, 15 Dec 2026 14:37:31 -0800
Message-ID: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXzssYAq+NxLag
 eO8OlVu8yPpjudKDAjY0kAKTv/vXH6g0sflAxfVd89dhNF76icMe3nbTaxjc9X6Fda6mdRL4mEN
 DbS530jiOzNCVi9YPUEy7JPb6/xuyjs=
X-Proofpoint-GUID: E_R3YBOlW1FV4hckIPGMITVdFzUrBmtN
X-Proofpoint-ORIG-GUID: E_R3YBOlW1FV4hckIPGMITVdFzUrBmtN
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c13f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=I43Fi3qS6dOzkz3fjb4A:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX2MftKTlSzmxt
 MFE1wbilipLarV3C3Xsbxh22lQFhe2azJEQFsgtGhMtFRjRZky07Pb6Wp/nd9YRaD12nONcR/zc
 Gnue6xZ/hXZaWi0TlXrPbJhX4H5oEzShYYhI9tdWwfUHGEmqRp2LQMy3X/3lP/CBdGnzXAPSfEn
 rE2Zhcq8cg6ZoWbuSn2ivSs5LQ5DSJ5pgV4MviM1+XMtmjOqFdoYbE3b2wbKbX/GI5pN+SXmU0I
 HzfH2nVe6MOnGUXC+0RPxW678JP+rEheA6JRrGPgeKoPIikLKbUe61Plqv0UfnaWpKQh1wtisZu
 vVThjrw2pcoQdyC1C8bl2usVYzxNwwRSkffxAz3KUkzzWTvFMt1DWs7+gETTYBbto/69ZwkHJqX
 XdaNXlgmaLXwrlKLgp6iTb8GA3DeOej92+t3zURvh4RSqhs4/LYtqHnx4wHkq7+HjqKGuHZKN0Z
 o8CWwPaYRXLzolIpD1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

The first two patches are small additions to dma_fence/sync_file used
later in the series.

Jiwoo Kim (1):
  drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs

Rob Clark (6):
  dma-buf/dma-fence: Add cleanup helper
  dma-buf/sync-file: Allow split allocation/initialization
  drm/msm/gem: Split sync_file alloc/init
  drm/msm/gem: Fix leaked obj in error path cleanup
  drm/msm/gem: Move unusable status under the VM's lock
  drm/msm/gem: Add VMA map_fence

 drivers/dma-buf/sync_file.c       |  30 +++++-
 drivers/gpu/drm/msm/msm_gem.h     |  46 +++++++--
 drivers/gpu/drm/msm/msm_gem_vma.c | 154 ++++++++++++++++++++++++------
 include/linux/dma-fence.h         |   2 +
 include/linux/sync_file.h         |   2 +
 5 files changed, 195 insertions(+), 39 deletions(-)

-- 
2.56.1

