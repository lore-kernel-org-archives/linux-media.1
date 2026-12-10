Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946153;
	b=ZmyzfaMP9wiR9JgPyThOC0qNCb0KUCMQ3iS+MWj3Ad37FurLEYvSzwRtciWMn1w7VEX/
	 tiAK2qkGhfoE5MBKrjk2t6QBUGB4QXTN8Sz3hUw9kLuMG1zU/+EvoQiaMm9vs+0LYBMUO
	 oL6p0Fn3UUpsSNMnABQqZ8Ze9rXMSa37nyAVzr+gj62q0rwbkya2r3tfMBvomfJiNg00r
	 QoBEDhXm09YGOKbyUcqPeP0R0P86Lf6V+OCujVVFdoYH1Z9acegNPNugBL7Jhrjo2mN2Y
	 UKarCEbgvN9ZpLVdnkgLNcF9/VkCctzCntHcoMbwPh+2b0xUEuDdajoRhESiQryACCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
	b=MTxYRGoniVs4D4fXL/WanPYaqxa9+yshHN1MZktkj0+NqoAtjTPh+cIHTlH9Nb0sZH9d
	 0V83ngBvpB40BW8KLffRd5Vcy6O6n86yKBtSCJ3vO54hXnENYwJoIFcL1lLO27eLDABWB
	 OZ4jb267F2VNtWrHhU9DrocW9X6MQHpxD9ax7+pnwXADSYUxlvZMdf/eiVz6QXtktWRSZ
	 6q9h774d7KqGXAtLu9go7oCLsTVA+n8ay9ZdW7171ZKcNVt6D8iMl+si+I4a0o6Qnh+aM
	 73AwDsqlteEnoBwST1mDdO2clidQ/3ctnMr5LYKBdP7VWAbIJorc6aXrfdTa8Y776RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F910606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F910606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aIDypvbm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0Jgo+xr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJs3Ak3228260
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7
	q393G+78=; b=aIDypvbmkQtby9QspKvgBkPRv2GpEnKyWAwgyx/8nj9/rKYO7rA
	tZic8gvKxaeTh1jYAheHMSyYOneqsvreXEmjwavEHSBZgnmDKKa+xbL4OahlWmRQ
	j3NxbSI5SPwtwBKEaNgc/sQMnYQZNtynwW3013iq41ZWYy47NLrTMswJtUDazPYT
	yj6le9FEgNHDH0b0TPNRE2rJWmOmp6zqIPBMsEvXgvJn0BVRBJ3cFiEMW0KiAflv
	+jb8eXVD2a8XqwkZt3v1ZT7kzisZV86taYYh6PCyKpqhab7g0KFp5jOBOwZega5C
	c9QZC28O63dzo8NbUjQZh1Qzrvg/HzOE31Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgaj0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:31 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so2932895ad.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946151; x=1797550951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=K0Jgo+xrYcWYrK/VEJ9YE9pO+IvvL66BgtfHhXq22htxbYxexc6Lp7cq8d7xZj2FB7
         4wNqaN0ZxRNFJW8sTRWjq1O1TscII72EqKEfhmf3OOZ0061kc+5rvDKYbHOb2kLYYAnx
         Sj3xNao6xTLAh5YSbAMw61hxkhGwrikkEHOWkxdTG+CM+WxHo7AuJDX9VC0oRVZEnl9x
         JoASkJ/UNppSYc/qT9c0v+B5c734I11j48+hHdh7sKapQKlyyKYYtzxpv0sqUqb52cFr
         iAiej36z2LqRKZE20qPvSruK2YmKEM46WSfl8Z1/WHBrajzIt2rFqspLgnl/DPQz/a2F
         fXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946151; x=1797550951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfWslckfjXWumV5JikC05I5pDOdOHpcfCQ7q393G+78=;
        b=nB8QWAttj1vbRFsaEmCKYKITQOvk6XoGXcURF7/xrXsWtHZaFe6Ukgh1izLdcNX0Rk
         yCiW8F6TZQfjy+KR5hAzYxpmFURliVBL6tfoSxHmCT0NmIHYEKwffK0oqItT1uwTQffI
         PIL4ocSBMCFvvztbTEeyPojuiYmQlxON/WSRQqjNcA3yj//slN85EYO2/F+PbuqU7GGY
         qZnOkoh89Vvuw6ADkU38HEl8XGP41bOp+PqibRehnbLZ7sZw8ZnY9z30sRcQikUSu83l
         xJeoDTJgSa5fzIuNEiIex8iAG4i6uazs56/WFp4ykF49o96UfbU5g1KLLk/N9u5pVIq8
         oliA==
X-Forwarded-Encrypted: i=1; AL+hErEQtWx/dIFI2gBwn1ip4X3LJhI4EviBKdStvyZiynolAmxYF4ztnKBwxwxM4lApqu7aiCOqcltBysAxWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRjjgiyeY7XuAaEL33z2bIgvdLMeUd0PGJwiBx8dADefCQUHD
	P9CKbpwJnwGFpr0FwIqnf4oOglz7P9QEH/ua1CBHMVWa6Y8gYjUqavnt6rCPMG8hHw7WsZYnnvR
	0Qah3G4tDOk3v7MV+4SzM4rH7GllANb5oc04kiK3fkBoHmfBWVWvMwlLFaWsVbvO/rg==
X-Gm-Gg: AZFdTZfFDVjRrUAF7WYLB4Zv0VRrto46S2MaTR3Lqqit0SnQ4zswd73aTqf2fGgA+gj
	W1/Xmn40dE9SqfCYV7J2IdgWecQv2b1EcPm5IEpNawexBev8ORf0aSoRpV2xOcT2yUAzWd15qfx
	oZ1xu0IytHRd1QhvyknF/jvph1TxkVWxEo0quGJJbOEo2Uf42xczKVVLGT17qmaPXeqJOgt+Rhi
	g16NfbQ0zoOJHWBAoFXAWrhofePcHMS0lhHW+/68LcJ8ggp8ndhE5XWJYV5joSpj5rt21/q/jbV
	hTEzAOCO7/HVvZc9HQdaDXEXuyJOyTk8cxB5P1puhwW1uDjhMNUJZ3pa/no3GcZ+x3oTwXQ99/X
	vdlYU+VmnixPYXMsC06y4rpHFvfS0RsovbYsMV1JIeDgy5mltBKRV7lUyVqvsE5Vb6kZU99iiQy
	qRBxzzZK0Zkftp8dGKCuR44SKrh5mP/ekoJK35S+XB9i2q24HO61wVYTD7xKyv
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093355ad.45.1796946150892;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
X-Received: by 2002:a17:902:fd83:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f47ba08ee5mr9093145ad.45.1796946150458;
        Thu, 10 Dec 2026 15:42:30 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm3130245ad.5.2026.12.10.15.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:29 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
Subject: [PATCH v3 0/7] drm/gem: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:07 -0800
Message-ID: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXyJVnCyIgLvMP
 ABcgb4mbTOt7vWegdnsBmVE/XoY22NtVZbNLZBdxHVwqdSTxcnFpB5e9Kwba7czgokG/A71ygzM
 LT9f7zZ5aYnrhYIJ6dQ9NufRAg680bYrL7u3lkwxW4SMedd5pjP1aqr6khpBuuEOSRozGPInqtQ
 gSzTNzWrF37EQSSLXUe/8mPDqHsoLHwasizo8H0/9ajtEnQOd6qMKOfuTypig8YZSUkMJZn4gwF
 yRrib2BjIgmpcw9vKdf1gIgBToyWZKa31veEXAq7HEQBpCpbZzBKQs7X6gWHCusVxSlm/dlLqKp
 Xj0ishtThPAQOX8YykERjFol5os71NN1g3BVNPBwzo5pIHQmmuKY/bkLEThYsgzeJ8tjQii33ui
 A8cwRfvw1vmdT/Z5ExVyrvHkJiluyfeuUMHBX/XNWtn2vRXNQbJ5X452p3byJ23lSmBee4WOWpU
 ObHODpQRR7NwmZKwLCg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b38e7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pmFJFYhysnllom5_MlAA:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 5NUH1ZalWoV9BNt5tPPsyhaMxz1Q9PiS
X-Proofpoint-GUID: 5NUH1ZalWoV9BNt5tPPsyhaMxz1Q9PiS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX23dE9wWmKeni
 WORqH1GNWpYAVdhlojz1yQrneysEdPW/YiQ6wC0UlHf6/HPPl5z5fpyxcUrALD30t+y/DdI2Cdy
 tHKGXJJHnXdZHjUvT/OTvgHGwxV9yek=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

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

 drivers/gpu/drm/drm_client.c |  20 +++----
 drivers/gpu/drm/drm_gem.c    | 102 ++++++++++++-----------------------
 drivers/gpu/drm/drm_prime.c  |  62 ++++++++-------------
 include/drm/drm_gem.h        |   4 ++
 include/linux/dma-buf.h      |   2 +
 5 files changed, 67 insertions(+), 123 deletions(-)

-- 
2.56.1

