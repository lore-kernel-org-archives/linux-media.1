Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374274;
	b=xVBae6KWDiNXbZDFSgXQNmi63P4SjZcObybIonPiKg/2EeybsQUwqHVcT6aPz0jUkTvW
	 hxb7al9Ve1lpvmr1z67Xt1wg2oj2QITyNLphRp+uwAHzFbzruKdetNAxADxpC/RWxELyu
	 LU9W7xFXc1TX+vE2MRTrJFjeSl0Pqi/DE5hBywzzR5vy5b4w9WffMbYK9RrEXj2C6M8QM
	 /LCMzLBU/W+iuazk++SI1YlYunS5BR4l49fyatwNHZy0md039pLZy4naMTwayL2efIU27
	 qXEYkx1gfOP5TbnMWggYkUQC4EBgHA4OrTOuKrrjQQvRpRvfaSi9Ko5x/eOA4IaoL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
	b=OYXJKu3Z/LldfEdYoeK4zPcBjaARzQ/wBEdHIFgVed4cvrURV+XejsLKAlvDIaGm+XRA
	 1l84A+W4Yy6zqG7jAtEGYewrdeZVG9hC1GUNsAnz/OT0Z6gwJAdZVkiDjdkHIVIeugPj/
	 smIZ6KJ/wVHHWAgWNwRcxy66C/YGcKfkAY+utPQV2rOASj42VkTs9KMfQtcq3W1qYODPR
	 psG/0VSJBrxVOOHax2JsbdKwXxPzqlNPhW9FYqa6QI0BQYJUyddK63oKPdACAfEEIWbLC
	 01OeEZLuq+p56JY7HzTN+ljiIMsEQS5WDMNwMLO3papSV76VNT+tPT/OSMkHei8F0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7071E606A337
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7071E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBWehR3g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BriGjwAr
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGgS51982848
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=uERK016HrBY
	4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=; b=iBWehR3g2yIgkJM1czvG2G/UA8g
	g4LLNHTkM/OT5ymnA4lXFrVnE6Bi2OvLcq7Sv0LzWHbMrjw0EG/PDNkGu+D4ozS9
	tHKsk4BVDp+PkW7bcNS3sP/VjW3OyTcD0037g9y7iqdG1f15TMAaMYHN+X4LlwKT
	utGDoQbyKJIVWVX5k2Q+R1yWcFnALYSyxnYrkrywGRRzKkDrqT7idMAS7VaSKd7R
	54fj/bKA6pAxDLcHij18ABCcBNTlNwZBgDBkSdjEqmtRyYHIHmUkW8k/a5lfVbRR
	uES8U7QHZK5jA9vYD0s7A1RpaVgOF/ysP/w4nQBABWyDrMW7XVCHK/BRKsA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0c63r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:53 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso12521425ad.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374273; x=1797979073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=BriGjwArdtFkKFiT4curkoUhv4ixcI6+lMxfU8EvG22BU1jLl0uCLIeYRdneo09gDe
         mm9JM1Ubu4u9OkWAySeWsuC1NQCX21YmX/9gY7eAjzGJ7LiILPQT/THgDamcOlaq3JLE
         J6BihE6cuFYJ+hgq5osoiEzbuCBUbdgaxdB4LObbQvNwy0BQgVhpVMqLIQ8Dz8BBXMin
         h3FCvbCjmt8cdeNfwSD8LEtPN3/D/UhOb+StNdgnaMXIKSA2SD/SsNOvxzDUMnXtZ4vl
         uLq/r/X8Y86Hcb9m592q7XwcQ3OIImh+uCJQWVY0gz1nCBzJ9uWGZCqHTwGaE5lG7iid
         zVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374273; x=1797979073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uERK016HrBY4lwCaM6ePxDkSKWq9Nte+kb4J5LjRfwc=;
        b=Err97p90/LSWu29uYbgmI9Ht6jmKfSuOVYW3HcW4YRvKvevedsvFRLaJl0ypUZmY1d
         O6IMrSWqB7TmdhDkmVUP3cVY7VxSVgd2QyZZNUYqAxTLtPf0boOvrBS56RX+bolqWO9W
         z188fyFjx9AdSl0WJgfaeuzTEh7fv+OmRRJj4dOdPwsb1U3zazom3l87eT/XvQt+DD3X
         uR6kUGlrwMfEHtq+ngr7jOxbD0ndP3D99InsYY4S+owr5y4HL2Dc5R3MruulzgYKmBTt
         2xmkwiTfAs5NuHQaloRlna/qVafEEaWP9B/qqq5ylDrWYc3dZUdIaJ/wCSsAj9RUVAbQ
         pGmg==
X-Forwarded-Encrypted: i=1; AL+hErHZHIwRIbD7Z6W0j51FqZDidYPqoUC+qOHVIR9Fz+sZGnjcUzqyLppxmJx5TWq3Zfq9TGVaegib2ddsag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFH12NxH4t76vz+2rShZftbbZM3Rblsy0CO2R8KJGVE/hPGhcil
	XcRS5YshzF1NS/9z4RUpzs8uDiffkvqsc9gFJNuntjOZuApvVJxCFZOaYGLsyFsz7hkpm8+cYc2
	kz1+lCHfIjRpcJjObVVwHq8AUuyObnqIoxfFI1b27nzATOedPrhydqDPZMLCjfw1SEg==
X-Gm-Gg: AZFdTZcaRPBkLcfOiDzmx3rHYBCmJLpQatr/5hSeZroL8JPf4ZSoxnt7NAzzF4gt2Vn
	vKb5mn4p63ECyLYzDDl4mSulBcR7DZ1GI5e1FWAr9+JTy6LrM/PvtIJmdU2qdMzYjM0+lcsOrpU
	n0P4CIipxtoefZ02u0DhfXnHpyaG6PJrnfYN39klz1Y+yz7xxmPcGBdbpYvYgbgu071hZqR9tPH
	ovi0HJQE6dyA4qBGwUaF0SE9F4QQKgzhE2fAgCGUSWE75SiPneyrKmNgxgqA++Ixz9GYc64htqh
	c3rgLxToI1sJcI12NouruTVDRBKZ7Xw9hSALb7UhNp+DVRBQVRtZxQYs8dheKl1UXTX/NnrZ/7z
	6/DleEWnsLo8AMAW3FO7CXf9q/yer5Zz7szEm+RqMmBRJGhz8TiulW3cbqIEl/Ui2QJacI7kUqs
	eFJUleaboHleMNll0THdXitGv7e8ga3rUKNPzdbEK3BS/WtegG7AOM/rXT9Xxl
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426655ad.54.1797374272893;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
X-Received: by 2002:a17:902:da85:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f51ff03619mr6426425ad.54.1797374272381;
        Tue, 15 Dec 2026 14:37:52 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm29602775ad.13.2026.12.15.14.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:51 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Tue, 15 Dec 2026 14:37:32 -0800
Message-ID: <20261215223743.233144-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXzH8muK5C+i/U
 ko2ZK1SmzMT1d5J/pWaJ0hWfk+Mv86CUqa7TqegV5ccqFa4Rarv/+R0uZKAVbg8oa2vNfU9i1DE
 edgDIFjXjlKnJgxg4Q2x88NvL389M+nA1R/ILTVZDzbAzm0yOwMFxHkS6i3SQQd1SNsbTjLpuhL
 z6xYydUQeSKFmisZKdXIy6npWEYH3H9+MAcqDsKXPSLX5C1hUiD2iNtg6Q10/zkRikB0C8tK6Oz
 Bq5H1NbdR6gOZJIg9G0q7GUFFiushf9Y6Iu7W3u9GlgitUwOYUTFZFxFNwrNeQs0eMfSM1UeJ+p
 6VAzseOT4P9k0SqdvMMAEUuIlGJJ2Q4gjKsY2ADY/Kr6dDK0CbJpf7Oy4BYqBZOLZGmxp2FGkUU
 oDD4Oh1RqE24cw/koGbZ5L9dwrRqnOLiEGXQ+pZK7+iyxGnRvtG1iBB3jUvDWl2oRk0xFjtPHVn
 AsEp9UadXkwg8XfBNWQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21c141 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=nmAfNrW_VNmcky8pOgQA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX8NV3CMFbGkSz
 gFPVpNL3cL2thmjvcgLxXoAfdSRoIdIU6BB2WUg8LXhWRiifzZ8r6sppecTbEl40P0A7SM1gHWc
 ROQi4DhZqJHS9ywjAon8Q75U6PbcZZQ=
X-Proofpoint-ORIG-GUID: FIahcQO8KbwYvcDf_NKWZI5vYEqRo7To
X-Proofpoint-GUID: FIahcQO8KbwYvcDf_NKWZI5vYEqRo7To
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/linux/dma-fence.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
index dd07d128adc3..93c04555495c 100644
--- a/include/linux/dma-fence.h
+++ b/include/linux/dma-fence.h
@@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *fence)
 		kref_put(&fence->refcount, dma_fence_release);
 }
 
+DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dma_fence_put(_T))
+
 /**
  * dma_fence_get - increases refcount of the fence
  * @fence: fence to increase refcount of
-- 
2.56.1

