Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946157;
	b=0tNiC3RhZ8kEy2XqYwapZjfWVrBrD1FPwgAclNGCHFzpF/Q5ieyjoJKDJthmlFFcbB1L
	 RIRAPhy0naJa6u8LUwzV+7v6NWaJbVX1lVHK70BvoWJ2pNHtKUgSX6p4WW/83NXmvZtpc
	 HQPD6F5YYjpSCxNQAAEf+jQGire0vrFZzacNd0AVAX/+nLuSO6RXGjGS7ocTtEWsp6rrM
	 CX1OWUbj/7F7wt0TOud2f3D+k0ky1huEgmLmvhKCRkTYQRkPwVbiPtrpCwC0Pm0TEq6L7
	 0LXcnQmgD3cfc9oRKBuCda1WLpUa/Y3pqVvv7Ec1Ayd7EONZ0BNcVn5Vfnv494NZpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
	b=ybCn3HK6Px6Gy3KU3V0RSxWHfrIZeCEmNxtD4fWzKFs2iS1fOGg+bBh3Q4cCOo22AbbO
	 HRxlnvS1mIP/dsfsUlKdk6moPOZThOEiw4bUA6b3IMbduMHsONXZnWqdivLmLoHkCGokr
	 NR2wavSTi1hZIMJAd0tEnB8ersjTAp4mZlL/AIk7O1p80HVqLFxol4d6eurATYzTC+O3R
	 FWhvchvhHKhf7DpdXCt5pvlpYMnHYYoR/eB0/vTf8HAbrDvEDXq1dT0YNGEz3zAPOb51+
	 wyk898og4zrB8Vq4je/+VLzNJjRwE6ZsR2c+38ZtCPObWlDl80Ew1PqPyawLVHObD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H1sN4f/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32588606A33B
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32588606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1sN4f/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtIPl1375837
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9bT5TcLeHXV
	EtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=; b=H1sN4f/JKVBjztjkQ6DioWDYNeY
	TlRmxZ5HN3YXz7LvLzhltbwtXY0amehzcV8EBD65PWrLJVXKFFu9Ql8QGwE3Eohx
	yBl39gnhgHmDHvBE6LvGN/lGcu/tdzsrtQ484ahigHx9APgKJ+IffDPqapPpZlcI
	f7C0vPG4fUsCFNXUD10P5T9G09U6SKXqudsr8CS9msLPYO5F3XEjdHhWAprisgDn
	++Z1BvhIbE2ZG8Nj2hbxPuD27/9eQHodI6mRMHrioxIpqR9cJWaEToMMozemozud
	vi83h/1Gg39hftxOHoH6FmRW+uqDdM0FMtSI2xIS3i0nh+FK2OyvcHna69A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso592915ad.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946154; x=1797550954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=GmRbXwRXj718gCiAC6TJZEgGZemyHDMdCrGN7ymTQrm+3tX2d8kmcLxtJVrbN3ySGi
         BlrhmKtrV/OuHDien7IlgMkrTk3GgMj3eEjVwW3ELytYH8MarUwA5QpUzSK+c+/xBLeG
         NHqFHKTzKk1P8nFRtxiC5guD0kzgiV8Y4E0t4Wz+jQmaTfVNXB1/hYZgEszfkElk0xBZ
         RTIbukAQ1US0NTyce3bBRRv0zJudXsiTtUWEre1rwW+F2zBiVETuldw9ZpP+cdCMkLU5
         aQEHltd3+2RVQAPGsuZPzYxAvk+gSycQ9hNy9n1+poAKtY8GH0ZT08XXSHk08Lrc2ryI
         MS7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946154; x=1797550954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=BIoNLledSW9yt3UuzO1VJlSddoYAofEo50N+a9elBdG6Azr4ZG9BZC5dgeG+iFD2C7
         y5gstNHo2NGleYnkuEy7UEPYhikLp1y/O9s2uKHOFF9GIS//90jJ0t7u4iuK/WiEL66R
         PNdzHtYJymGU2bqKUgZnu3sIArfu6Sgp+DGJZELwiKIOBgGyPxkS7DNT6EhjYikKLajh
         maInSmYxRGRIku3kb0czRrZL2nFgkpWAeEf8YtRhp7/dgQnHwwuSAzyuMki+GUp1BWeD
         fxW6Hnkzig6Q/amyzwn+aY0VBfOagGUzV11YP1No5RVKnsxhAUxaz6UnJqMdZbR/UYFe
         JgJg==
X-Forwarded-Encrypted: i=1; AL+hErEG37+ZZBcZhRXYaDR+luLs3xyCnkRTRXfNanOfFI4SQJBAGzkmOO74MRLH4iFu8QSX5Usyttv8TpYJnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Im/76tQc0mMpxYwuXQxavLKuvCN20QjE3FNN142ZdQ6Owzjt
	b3jqnsnC/mMQ8cf2kq795EzerBhypz9JMlALLu2ciHUm+VyEGrWQwMnEyjkjl8/FAGTSKsQznmf
	N6uwRMOMCc/2gZbGyGOHGH8FtPKDeHKoutX9Z3rvaSzNjIu83AiBjQW9j8Pu2klI8rA==
X-Gm-Gg: AZFdTZdx3vYiT2vNTEuxXou8fsW2T9U8VWfa/YZWrHEvTUmaHOhsgLFUI6vx1PFnMy3
	7ABdCFQEAri29pw1epH8Jb5L3vrU1QxAa9LaHqK9yWz73VWo4rxhReEDIUOKmkO8qUsqegx3XoD
	iO1C3uPCxx7GSBDBqmLQ5H0cEIm1xysmunWoC/ioyNhtsqioOjTN/bbOkD4C+6xq8qZg5DTkBXF
	PfSewC45kExx3n+FlqSh8BbU+/dIF0O6zHEDZj0ngDMcNxSQNXRaPwDSDnjGmSf75gmjLUQRfrN
	tYqz0IbfyhDxkX+SMW2AnJF9vSgl4TqTUn7hYJ4h7MKxpE4+IhupM8OXRTzks+oNkDx3IJggcB0
	cY52JDDznaOUPSfI3vcZVBuJB0g+EYQMvhDHzPQdfjbnmt0/6SxnML1TH9Dnvp+v9GlZv3WOQRe
	ikDuYlbPEH65gC3A21/f63SqM0EdMRc7XcSxsMNOuc0finKd1lk1n3WzrQnl4q
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298565ad.44.1796946153621;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298445ad.44.1796946153182;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d513csm3155155ad.10.2026.12.10.15.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:32 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 2/7] dma-buf: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:09 -0800
Message-ID: <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX9aYXk0ysfXLq
 WgOymE8UaiLarlNSewvSPOsPX2hiDseWaxKi+A6/M0Y89uiQjJrV0KXa65b0sfoSq/hksAJwT/L
 o2oZbcOD99TaaZIqwaR5+B8ORhqH/f5ZD6Jh9WOqxOgiD1W/z8UD3+o9fxKWZDz9kHhMuQgAcpz
 PolsWgn9UmZddHbhGYYO0+/pSdxDj7IONybTUxrNdDdh7l3qTIvHx9Vya1Y+r7LCJtKS7Mjj89o
 ktQMXu+3dB4g9qTa4wFm7Q1b01Z9iZCg2ZPPiejWsUCsjXnxnpekAY9LUu6zZXXKjm/xuh3KRmP
 2WRiuxcWp1MfJwb1mvm5yMpLyJpNOKVZHu6+YdbrjguWJdvm8Tpje3ibPE9gqDHqv3xMmZj/qXc
 dPXsxL3skTRaBVUHfs47YMHux1CxAjzUXmCiMj9+QsuNxtBhe4FvDCwmp6T2qzNW/6gMtv5AHxA
 22BkIZc9SYsOz8pUKzw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38eb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VOolQKjqcHa52rGnd3QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: BR2B2y5CQkRXTzGS7zDRrIr5DYY_6hL5
X-Proofpoint-GUID: BR2B2y5CQkRXTzGS7zDRrIr5DYY_6hL5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX0OPZRKLX6iFs
 0dRTUPRAb1Yt0Gg/rLcTV/43FQ6I6ELz73rovWteff2z+rVnfAlrYeGPMCBTv065KpJVRxHWhsi
 wLBWLLMejlJeLYilRk90fDOho+NXItA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

