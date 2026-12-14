Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279355;
	b=K3L3Zl1zOR1SlxiE0VtPsBcRvmQnZBrj2s5JgonDT+0lSZXNonNWgQGJ2F5P/x0MpI+1
	 Pbr3+47BB33Xlcp/e8yQWili97HVvEcgcgBhL5WXc2sVDE3oYQhEXU5nvo+qpUa8UBFbY
	 ioKUJzWT8oDxRGEXgrioGYZemjJC1TuCZ0MJc97UoEp6qIL4jvroeZY1iQe/+8TP898II
	 G0h5WUnkZo5JsvDKpazxX7tLz4JCfwxYnqQOSB4eP5cSvgXejwBgDlJI89p+j2uqhzEQR
	 foaJdgVt3VlE9GPTzI+BMdprNz75iZXwh/xkUCb3Uv3Q+ieEz1XKP+F6ZOIw6E8G0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
	b=At82zix8SDrYCkbYLZRCVvA80E69jUxoj9EIqSGelMS5VJGgb7t4zVWw9tZIjbhEKvvO
	 4RnQgEPR0jNdbIGasBypIdv4LT923bL3Lut9IKXO1etzh2pkv1a4QOvhj7LEu++Cm04oo
	 /18bymPygGC8MDYhmSmdA/MD4wunFVG+c8+MFb4fAK/Qrcc4lX0XPyk/r1V+/aXbehe03
	 dxi+v+/PjQJoRsCKAqM7ZkZ86mzNHqZ4+pEgwZuG9B5F9MIwjsF5Zh4ZmKYZGVuQkFeRe
	 ODSYs/7bNHnusdJPpb1spYlTer8ZF8xgZiji0jo8oqIoqm8JHc8A+7J7rr5Vys4CW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAE0606A31F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK94Dv2282003
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQ
	k8oLHRg0=; b=FDflk0VMWTRTHO/4BJ04V8DtIiJt/CvTpEzupy1p39gwSWswDCw
	C2JJgmvryNyZ1ZlnzgZOAxizS6FTyKcA+neaCKE1dXR7nn80qYki+p+r2NotxsSR
	UCemqNoY5EQU3jpU8bdufw36JwYlQAoA5ZDVwDTURNx6x56Ux5YaAQ7w9XCbkNA5
	muThLzDp/MZPyKLZq1nN8G/k3XXCnOtLpcCUEpl8BbbbR0glZEeUbrQOwq7DuCjN
	FqbdpdCOSLnWraaw3qC3efdQa8UF60MOXtxI/iJXPdtuP5LcovahIgXjL0xhNvlF
	0KCzkx8Mtj5xkNcsgMVOM/ATDXVAmIfwwDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gt76r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4894946a91.2
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279354; x=1797884154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=cTYEWEZtR75XXF4FG8wpEEQs/XwGKDaBHFQh4PjxK5s3cxpxfeGSJ3xqaq63G9brp8
         qQYBfDzyPk3pEJI9SgeARGDXlxpVbhJftEkD4zrMEiBVoG1DvGhqsoC8aytN58t9323d
         lhqZFicYvd3DlpFiRk7Tx7TpK3c070U+aIxtKHRCnESUfpLiS7CZi70oE8w9Z3pEoLyR
         g1yFmWXEuvLl+wbILQXMOgeTeeB0Z6PFm3KfUrOlN2Q0sm2nthHa5hSpgfgDQ8/txzUi
         ut8hJnOgkzEqnVU4kXoWUTkPja14CpC9hM6ABQ2hZQh7khYn7yJCSSP4AgUBmJWr0rMG
         IHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279354; x=1797884154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=dwY/vLj04BiR30SapjT/5KM8T2MB72wr1+sYj4nkyuodoilhhdkVZW86djfcPvzlia
         mRlLBdl8bJPHKGtReyI3UC5yPudTa+y5S29UMGljJTvGI2JLkDVyu7xDsF51sbHF70aG
         mAE0u4T7gY9WrVTt8IfH0utZtmATMGLZICa6HukjXlctCJXFoluCDzMDC641QzkToQsf
         QgjTzgp/V2jRXawkZNboj5fNRgqqu38/E1tk8gMRk5QodvtyNVH4W+vUaRrR1TyzA837
         AzNzPGGRmOgY20K4sMcmc7+wkROvyyez5nPw25akVQokCH0+BXcsOAiTRiCopTcRWAKn
         enkA==
X-Forwarded-Encrypted: i=1; AL+hErGst1GZr6bVAxfy8SYhkILic4yMouVsW4Wbb8K0tTh9Sjz8IQY1/wCH6ODTwiWJb69NV+cFO0VU0bwbOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcjdCZX3LVtfRVYGlCnCC2oudtL+SagrrTTmxx7aNz68UQHTtM
	9yU0C0IF7zE7QsHp69K997ny8vJ42Vi3h3dh8t76mvtg/qi0/UgeQz0UTf9SmmE7NJakyUTsdta
	ULZhxuURfc+tq2c2gCbO86wFbb/irbBY0njFfgyx399HEgAkhUbnZne6v2bJR/M7Xkw==
X-Gm-Gg: AZFdTZdT1aQdqkTO0iU+rtxcb79Q9w9dn3CKMMuJull7hXW0hsyc91PtYOPAxisly0I
	EGteLN+8r9bz+4SUpsg5cfcSGWeyGgQyXbFj34lpYUOX431XD9k18EUSf82VU02mwLrYgyN+aUE
	X3d4OLJ97bXQPcdrQgnmuI/rTprXF4GpEC0UcivfmmYZmI8LHSdqr7WJ6JcN5zwuuzMhUUAdBKZ
	LuoAnrD0uW0/GFXktdWHRd/ezNpZNBek5jgQvGEkjQfR1v/sECbbVaesstGuTyiaC9ZB9cihsrm
	E6AqhEexscb0AnejUw4xEDy6lIJ558UxJZIdt5L/Dfr1qE4Xc81puDCpkrq/K+r+a+yzRF8f9c3
	3I4iruO87GMS+Q5IK8tsjHBlfQRJ5EQOHtysw/dEhy3GFA2Pa0phXEGVOCXRUU6nmqQ+viu3aaG
	5ECyRksHie8dd1ErfrFxq/CURP0IkESfhJGqPCk/YIVpjTLqX+C6iGiNCfXncl
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650568a91.29.1797279353789;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650541a91.29.1797279353257;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed3f1sm1484627a91.9.2026.12.14.12.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:52 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v4 0/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:35 -0800
Message-ID: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX163hznTuPdCq
 iBk0kK9fzsJfSy9firrjsDZ/PLI0tgZRQnxns6mLX+pL1DINQsfbzRNxe9T4MobFRtKVfZqyvjt
 asIrgbX90KP/bE/RqXQCYaETnSM2TZ7kYY5Lmfa4SYfnzf6TLdOTHI6VZODF/GJ68SfEtwKYH1j
 ZAmYcPv5B3wfqSEZHMQ8/gpOdpiWRRqHVm7lqsSCmpqAddYRWiw5M++jLIW0csFLUI2Ypx1AmGq
 50cRN3UQG+KLYgXsQP4uaRLnV2RQFqFos0LFq26m6Z0SREC/CCdkOPgGYD0h1ewBFBa4fHeGvCC
 ZqWWENy7jWPRUsCMSevxMINwRuVeoHUldpGqpCOF8HytqQEdTVr2OJMMLlXnzj4pOKoeMMz5iHG
 ZEvk856Vz0FaPkxb4YO7fOtrRRfPmF1W2Chx/RHVbAPSL/O65jMUvy+HaSCPJmKNZviCAjTAZss
 F/1lFaD5Wd+icc7n5aA==
X-Proofpoint-GUID: Fc-rAzO0kKi9uK5MFBSypSyIPXO3k4H0
X-Proofpoint-ORIG-GUID: Fc-rAzO0kKi9uK5MFBSypSyIPXO3k4H0
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b204e7a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pmFJFYhysnllom5_MlAA:9
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXwvxnVv4/kBR8
 OT7Jq1QGfuYaSwTShnn1A9sHrbIkqfNku2kIIbRe8YyBf7aJgz5xrAr3YpMTLDp61aRXS/0QNEJ
 Etb84rz5pzgeih8FJdHP4tlup2dzSKI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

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
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++----------------
 drivers/gpu/drm/drm_prime.c  | 168 ++++++++++++++---------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 124 insertions(+), 202 deletions(-)

-- 
2.56.1

