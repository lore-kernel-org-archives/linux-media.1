Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463152;
	b=vAfcsgCD96m3s3DTC4IL7NeZuvPYG8160AEA3TYmbuGuZKg5skvLtri1ugC+bI2Uns6I
	 gspvf8Yz5PkF/TWb2xxk5joA6+KK+/xrbUomj1PvtFWEii11NyDtbbraD4TQXz/YlPqBZ
	 t1Geyto0OhGLsqVzAyPFXaafc14Eld+o9TSLT76Tg8CjRujzja84V/Ui345dIV+k6upnC
	 go/qbENetK1EhQVJJpL1wzIM68d6viKRZ0lmeNINOrjNp4USSh5EZIkQ6xlzG1/ToChEV
	 FGhA2KVYBlrI3+8hSE6gCPmwFB0CQbuweesMpV3Y0rScJ1wCFBrkrEd5jZz7IuU46Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
	b=syRP6HT4SoXP7kyT2iw9rv8xHHNC3WSxvlVNDU0Jc1BbblwQ5wXiO8b3fYWLC2E8nVgk
	 Z+aev3N3HBp6qjzyZ7xJ9iyt8VLLwEJ/A9ncMMl8hkynos3YxNmQn6TIwt0ivXF7jCaxJ
	 eJi/6SQiVBEjgNVoJcrIn74drpAaYWyhn7pCaELbV12Ibuk9PPzZ/r46UIc0wDFvtODIJ
	 fDYlL2eHQLcZdRLU4sTc06NGI6StiPe5DjwN1UrS6AMfPeEO3pNTo1ebAs5TyLRFVDBRF
	 6QIJkFwgQFHP/EV96uf9PYRGY2hJQzNISVPIWKyCuidcov+2YHADUhMpzBPeeI0Fi/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF28E606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF28E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RNLMPbMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ChyQB9Qp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6sOV2597175
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3ZNKHNk0cdKwtu/KUovopH
	GB9r4vnKOMh+1LxZbncHU=; b=RNLMPbMmwhbQtiDWhVdQzRMZZ1dELP/3lBB/tS
	RzEzoR0orAqvX3LJEo80k2WdO7YbxvyXhx0+U3mzxn7VmqOJlZT7mGYPJ6gwYp3g
	y85X8rH3ucc3n4ALL5FMomUKRX9aZ8u8n5H686ZrJmdGh52ILa57iIMWJJWQRWKA
	r9Uru7M3ilNP1yCq2ONH5ITMTDyz01xa81J8FDofuHZEiTAKm5oVoCAB/yUuUb/c
	P6hNIMnPZe5ActWf5XsT2AtoR/Xb4RKO3w7Nvp5qc/61nUtSjRL1R+aU/nGfyDcU
	Cb9QOiOtBSH1wb0GKfWhy5XTPTCtZZGdCkFqurx+n9sd+Haw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72wdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso111901b3a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463149; x=1798067949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=ChyQB9Qpq+/wQ9yIQ+Ul2E2wiFBMLqyuSmvjF55moHs6VPqEPP2WmyvgQa3Rf0is8l
         BCVtptAewxMFHuDkoEHf9y+cGftFedtNhDiagMXsdCLtOb5Jv/fMeWBAL4Cz99GikjwG
         046sdLD0CgRFWwcYf5NzZVfIJjjcu4d3zlIg46UdNK+MSeujnt+HEyek6IrN8okFfjZw
         TWSBFJxNQoyBP2GsruvgfrfwoQPhrG+pUWdstFvRFZin8RN7XVelZB96fsqgFJ/hIUIv
         h/90nb5fNTaQrCjJBlXmKJD5MIs06J2qC7HMNCpwTDs1ySFlpthouzquS5a8tXqlhX6P
         TU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463149; x=1798067949;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZNKHNk0cdKwtu/KUovopHGB9r4vnKOMh+1LxZbncHU=;
        b=scCndm1P0uSEWubUdVyVU0UM4JbguaYqetO9Aa1vLkTJMVSMapfPIUu7lzMkLJxKnm
         DSjQlHsKSeJsbLPBEgCsNbja7qzo71BR5UqN+rZRqwiQ39RdHh4tGFQk+HPszYfcXiP5
         ZjrElrvljqsm9EY8mmHGfImIB9sQaG5/Tgw9fzuGwjFAlf04BQUkL0Bo70FDyEGDo3sz
         A8oWDlEnTswHq3D8gyJjmo1lTk/Z+mAmDpMso71k1YBMY8+va9ZW0c6whvxBMGMk3DNv
         KfEmk/0gWAkSWI5p0pGhdTNU2iElgmePCxPgP4CqaOtwAk5Q0THW9D5wcqcuHhvwZw6M
         QIzw==
X-Forwarded-Encrypted: i=1; AL+hErHKmtVSA8wKgc2X7Z5TtjXO1DurGh8jvx3O4KO9fQtd+MCQNQ0tFaIHWLZjx7wFqYTaXsjRfSe2C5Q6oA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFc8MvxJSm7J0H/yX1I3yFASqceNQVXvAVSTuxHX+PnhJ6i0q6
	1V9fItgfdkZVMXuvzWGUKM6PpUJZ/YpS6jWci+4c3J3hMFV9sur4Wi0dXa5MGUKRjsY4YUJPl7x
	z2sgu7vCua57Ei+PTesoJBE4Om58UoL2SjQUxse3Ob72SWulzuzWVbmNmlQ0OXybi3w==
X-Gm-Gg: AZFdTZdifSe3PuSrHW+8L+IMQ0OJ13i52RyxNvinx7z9d9DoblAGpjdTZFpF9HWJMDV
	U5i7RKOUaSCfNpzFYZjbJPo+na0//4XU/Neecy/T/1EAbvajN6XK3ZLKXQ8UH6LkAKttiG/WHzZ
	cGGq5S2HKA3vIL5oD9Kudg4w7NxZ1K654GQyA7MtUmfUtpWMca2K4aXS1X6S1srIYR3ky2ZZhVa
	9zZNALfFIbwPSBaW/zmlhuzxCcht/YhgqSIxxpCTHs5LEzfLS65+RmUiRL90yligH4ZFatWjRuE
	a4rq21DCcpdWlw3wzYuouT0e2jvfBxU0fKv6dIfvKbvXflKE7m+/971n47+/AEP6r60+r/+GyXA
	BuRr8NPIe+4Lj2LZ6Hn8bLT0SQ/hZP+Y5JO0279va34wnQqPDP8YeLfxzIgQuEwZCu/BYmNxfyj
	aX2TRMPWtbhT5bHfagWyk0hniZMaRAkM3Z4GJNr7VV0sh+qp1H0TDI20IyUGvcxKI0di1p+TmZ
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308127a91.31.1797463149361;
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:6981:a242 with SMTP id 98e67ed59e1d1-3b96981a37emr308105a91.31.1797463148926;
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96d777485sm7499a91.1.2026.12.16.15.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:08 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        David Airlie <airlied@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Marijn Suijten <marijn.suijten@somainline.org>,
        Philipp Stanner <phasta@kernel.org>, Sean Paul <sean@poorly.run>,
        Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH v2 0/7] drm/msm/gem: Various VM_BIND fixes
Date: Wed, 16 Dec 2026 15:18:45 -0800
Message-ID: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/oDhsqm4JzRU
 DPe2R/ztXmjeIFEccqqWHCVKpYooKKFOPsQy4hsJk8mOa12fied91fYQNZW6ft1Yhy09j+QtIc7
 5Zvq1O93AFxiYrQdhJ4t+j0H2ufd2wk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1LZP4MI9AZLn
 JNm+qB0FfOqZt5DIr0bYeX3t7iiKT4t80oeClO7S3A+gzU+JOTzTggN8S1l2Q5+BA+hfERHGes3
 ajrMRPm4Zp8Udkaq1JDnuyD/haWJECqCflblrXmuBP7n6i6RjDyz/BmpjOa+xjTKwqxxrVzna0M
 bawdyKkKQcNfWfegtsmtlg2YlUudeB3wf+Qznqh+IlukUwG1wZ7HJZbjlOteTvpB1pFwXHS4UYH
 3rQBCPrZ5pFqywRa6+YtwjxXycmR64zQC75AO5ny5g4qxB/Z/mSmwu0mhFkDEzG4E3jN9giX2lk
 X2HfHEmVP1uZY6lg0lBZR/2995ERM4vizMjEgIsTiTRViELI5QUuK9u5pl1Zk55H5l3WeBKJkh4
 RCqc1UZNWf2bo/WOGLVBBYoOMLiSPHrKXhOOrEUOg0s7dScfZDVr3WmMAL1JyEG9yTX86+o3cCK
 YePVt3jKI0mUc96oUxQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b231c6e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I43Fi3qS6dOzkz3fjb4A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 8r-ekGe3FxMG09n3xfysSKS4QIPbOyDm
X-Proofpoint-GUID: 8r-ekGe3FxMG09n3xfysSKS4QIPbOyDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

The first two patches are small additions to dma_fence/sync_file used
later in the series.

v2:
- Collect tags
- Use dma_fence_get_stub()
- Link to v1: https://lore.kernel.org/dri-devel/20261215223743.233144-1-robin.clark@oss.qualcomm.com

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

