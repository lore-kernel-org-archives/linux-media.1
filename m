Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267642;
	b=nLA9BxemWsfyuDLGElFp8lsTYhaoMbyPPwKp8D8aoxAGfWtZhcYfTDbB2Z8Nd55GvLL2
	 V3ENJ5dV6AJKO/kp9Gxvnss5m8Jdbjx+7YMhncpXRde0h3+GLzO4AmJn/h2v7l1a0bh1J
	 A9/5kJJHBnsgaaZyvm9B11YQc1Rgkcvz2cZnXrGYpqlwYF2iLYCYuC1YdYlCW1UlV2jns
	 FyGShnURb68LCUqmEA3/+whbk2euEbN8ILsj2tbp2AGK7PlfdKaigAENGjCvkctFanc0G
	 8GAEQ7EXG6QZWP8dVjMkQRr7CUwouhd9vAghleB9hAXcqUvJwaccOokbOzi0N9aA6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
	b=0Uof9I0M63voTAA5SALc6NXpQ5YvHHIvkeYy/E/jA5upPGrVCWzjiW4yjm9ZCnrWXH/K
	 lJbwd6glrUgRcLSDzFohSDemrSF+s8gQHgJOuaeVr+FrlGgCflySFV4ytybvGdzXnVG4X
	 wsQYTRFsEisbkmKjgB76ccHGNa8OCe7KWn5fXpjdJgdXFwwIreuGcDb7v9PoLm0cqygyv
	 2DSzCq4lBrPf8ERYTHxPIqDxNsiu6xba5JsOLptC+1woEn/8t6DmQiFofNkykKYjHdnqy
	 J6KGHkptK0TIyUocP1YEIk+EohGdzS5pVoIRxgSMTmfxaVCmytJr8/UtdnV4kIogO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQtUGwsC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMLbexsj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A84A606A329
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 17:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A84A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQtUGwsC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMLbexsj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB8w03972172
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 17:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4uTg9ZT5Xc14AfE08alZKg
	eAn3c4DhKGY0V80QBT7hM=; b=oQtUGwsCsItuqmLA0LggZQtoK9GTo3FI1SRg3W
	BCTN49vocCDwJas9soZUVIgolrrWXo/8AETbT/gr/ZX5P+f4QYWHqDCD3N/lYjJk
	jexhoxUDOG/GhfoYk9T+lC6DoHFpOBNl46EMMmtbH9CaGE/30qCTaob6od2GWuEr
	rxWWKG0Gr9H6ay0MHjsCQ5scKzHM84jl4WIWHvZRSCXn7nCo5j5uZYuIWXMwfTEA
	FgK2q2bc/SobrHSvs623ExL5xkgSJzyCaj/9t6BUkAbGaD2z1aNe7tCez3XANUwx
	Myn6S30HNuLtJhMGX182/7tTIXso/QAXHrt41q6KSQsMcGpg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99xkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 17:00:40 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db179783f3so2935151137.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267639; x=1797872439; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
        b=DMLbexsjeVkHYNHBzKCDEIuUAZFrIxmMIP34eIvJr9vSHRcKrpYfC1UvK58uQ7ePHa
         wBxXc8t7In/856I6pE9R35RvNmfNT49nxhM/hF5PtKiyzuMNFDFgcPvUTVQhfpMNkrC7
         G4RuGn/ovMBDAj1Bh/vuyrLm0z2SVPjMkd8R5eQ7D6zn7QNkDWMYOsJVuDMccT2MC2Rj
         CPI/BT0osbv5L/xJrUNkXxb1RSgrMnIemyApGvzMbYz4DRwpxIJakOFY4EsQMR6xB5Su
         R9pt/cEIWP4NTZdK/6HqEthrgfbGzRmAiC01qiNK5eoF1vKkU+zT4++mRgnOQwzDXYt6
         KjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267639; x=1797872439;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4uTg9ZT5Xc14AfE08alZKgeAn3c4DhKGY0V80QBT7hM=;
        b=TQDgyzCFmX5JcfPHsGx9RF0A71OrXJOjqFX3JV0Y11m0MPNt7fHr1NsOsF6rODyQbG
         mjH4rZKfS3BWsbiy28uHx4VDOSnY+xAmV/1s4+uQzRUUwQQ0Ykvgwv2Ln30RRja13auY
         eBoq4DSCR1SzfD4OmxUgytBq6uUBP8M38w/AnhzVW31GfySnHnm9g0/7T/WVv2kt0xIB
         urlj2Y72zFiGYwPw+dRuj1EmB/KJ0ELoeMpHuBM+McY05DotjCdCt8QTHspc7c03XBGO
         VlJMKHqDXzD2ocAN1XYbAwvRp7uzej0w+0jiMOIYXzIMRlkI8g4xLNbx8nzjwx6zF/3M
         6I/A==
X-Forwarded-Encrypted: i=1; AL+hErEB4+Krtv/IC5NtrbgVm21cNxPKCzc9ILE3cZNj/F/a8f9hR4JMx7S7XA8F3jsuFPhLkYqGJWSaZ7Dwrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNSf4XiPwMuTkSfY/Vbiq/rqgFY8Kj4+EL/z7jLXXuqxzYCW7V
	tiUgNGgiAQPo77AbUwFUyuE5QEj8jHlF/+S4KiRt5DTea44AFyqczxU6Zfwk/Cww/quFrFqvpUk
	8VLm8pyRZ6emW+kt+bE84S4V8ObWIIzZY+zHFkS4SsJxkRCFfgjdKFcJtc0A9Y6mCVQ==
X-Gm-Gg: AZFdTZek09+ZHfijlC4LfO91tC5FrDsuLLsiezWXAYPF4AtugGiqN7u9GBmN5AXYnGu
	dohl8hXEnH3Y6SUMkN3SXepTmn7rLFGM7QIIIaSJHwIVq8hg+hdvKGwOgSRZsd+ftIAphrgrWZC
	JyL5JwliMRsGd90kLrJuSwaPcFhTzwQuX/HSB2Sxuqw7kOgKdHzntYIVqefSgeP6O72vZdGUL9r
	zU2Th/hLiQIkZ4LAGisrCHQjvg8OXFDzg1fLFE7FhyXvH4eHKiN7ABUocL39bmHUOIRI1dwDL3R
	fmMTNBU+cZ7ced3DELIVr0xzBW29kCfGg3yFgyFBOtIym8bNSBptr7P2umu8yuU2el8dlfgv4d9
	35ERBatiBCtTrkaEzI1HSLcAJz5u7OVf6MU5VzIaS88JaQijNx4VI9v7XB/9W0fUYEcyoPsvRbZ
	cn+DXEVXn7CDEE7ZiK3TrtzYyF6InWlx9utM99HIhnKjfrh8lwQRFj1nCnSYFNM36ZNTLxxqPmX
	NV7fh1kDLueAg==
X-Received: by 2002:a05:6102:808e:b0:7c3:2b19:6267 with SMTP id ada2fe7eead31-7db8e1f1744mr3801983137.32.1797267639085;
        Mon, 14 Dec 2026 09:00:39 -0800 (PST)
X-Received: by 2002:a05:6102:808e:b0:7c3:2b19:6267 with SMTP id ada2fe7eead31-7db8e1f1744mr3801961137.32.1797267638451;
        Mon, 14 Dec 2026 09:00:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm10921896f8f.59.2026.12.14.09.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:00:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:00:37 +0100
Subject: [PATCH] media: videobuf2: dma-contig: Sync non-coherent buffers on
 CPU access
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-non-coherent-fix-v1-1-797ff380c36c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPbvQhFhSX6V4aOJYt4eNJCoF8
 d2btsdvYP6DCrKgUN8clLFLkaQVpm0ozg99gmWsJnuxV2ONY03KMc3I0JUnebMHupvzPtjJUb0
 tGXX+Je/D32ULL8T126Hz/ADHxHsYdAAAAA==
X-Change-ID: 20261214-non-coherent-fix-8ee59488b2f4
To: Marek Szyprowski <m.szyprowski@samsung.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sergey Senozhatsky <senozhatsky@chromium.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, bryan.odonoghue@linaro.org,
        stable@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b2020b8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-3Zume3jI7Wj-hRSok4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: DcXpU9Tv7Yz3jUwPoQ2li5QnzQszhtnL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXxmrVEFAp4F+N
 /p3XsWBpANpuOYFOxJgApGkR85k7ocJvz/u3ftHg7iOmMU2c2NdeIFxkVvEJk5oIFXlmPg80HYP
 DttyAf+BuBrhHFhjcvil2AZC6zxLzEoLeAotjweovBlY4V6VfGSNQZrcx+wxC93U+aqbmxrzSPq
 b0pidY9qziNPQA7vWduOKShizGkRPZckNH1jhZwbSLmAQxI2uYFmomd1YcM2AJ+ooqFSXoZZz6t
 Ydb/h+UN9Nr15FQLhsI+8XpDSnTaXN1xIZAuzCfxSVWvmUjkoXhWSMqWR5emafadwm599BWtVNT
 KVVXxDNRt5g+e8M3cqFictCGbFUq0IX0r2TAkU1SI7Rhc7bHDGFGQat5k29taCPzXhQyNMv4a5r
 UCpR4RvAsYsbbY6VdPmVx1F96zEGw7IEcyZNqzShSdYRX95Qr6oA1xmt5/xhmUDYkVzQK5f2Mrp
 QAU4puyk5PFt25B0IRw==
X-Proofpoint-ORIG-GUID: DcXpU9Tv7Yz3jUwPoQ2li5QnzQszhtnL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7Uc4fOtxoUVa
 RV1ED1jDmW/tW1H3o44O0VH0TkeoM2D4QTyXRhbgQ/Rlas6MGVf9pb+x4ST07e7TA237emKDBJ8
 yhbHeTQBUCfvFu7l5cgqKwJg+CfY+ok=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067

The begin_cpu_access() and end_cpu_access() dma-buf operations of
vb2-dma-contig are no-ops since commit 129134e5415d ("media:
media/v4l2: remove V4L2_FLAG_MEMORY_NON_CONSISTENT flag"). When
support for non-coherent memory was reintroduced with
V4L2_MEMORY_FLAG_NON_COHERENT, cache maintenance was only
implemented in the vb2 prepare and finish operations, called when
buffers are queued and dequeued.

This is not sufficient when userspace skips that cache maintenance
with the V4L2_BUF_FLAG_NO_CACHE_INVALIDATE or
V4L2_BUF_FLAG_NO_CACHE_CLEAN buffer flags, and synchronizes the
caches with DMA_BUF_IOCTL_SYNC when the buffer content is actually
accessed by the CPU, as required by the dma-buf API. Since the sync
ioctl is a no-op, the CPU may read stale data, or the device may
miss CPU writes.

Implement the begin_cpu_access() and end_cpu_access() operations
for non-coherent buffers, mirroring the vb2 finish and prepare
operations. Coherent buffers don't need any cache maintenance and
are left unchanged.

Fixes: de27891f675e ("media: videobuf2: handle non-contiguous DMA allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/common/videobuf2/videobuf2-dma-contig.c    | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/media/common/videobuf2/videobuf2-dma-contig.c b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
index d4f5e06ee04f..ceb3e6d24475 100644
--- a/drivers/media/common/videobuf2/videobuf2-dma-contig.c
+++ b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
@@ -428,6 +428,16 @@ static int
 vb2_dc_dmabuf_ops_begin_cpu_access(struct dma_buf *dbuf,
 				   enum dma_data_direction direction)
 {
+	struct vb2_dc_buf *buf = dbuf->priv;
+
+	if (!buf->non_coherent_mem)
+		return 0;
+
+	if (buf->vaddr)
+		invalidate_kernel_vmap_range(buf->vaddr, buf->size);
+
+	dma_sync_sgtable_for_cpu(buf->dev, buf->dma_sgt, buf->dma_dir);
+
 	return 0;
 }
 
@@ -435,6 +445,16 @@ static int
 vb2_dc_dmabuf_ops_end_cpu_access(struct dma_buf *dbuf,
 				 enum dma_data_direction direction)
 {
+	struct vb2_dc_buf *buf = dbuf->priv;
+
+	if (!buf->non_coherent_mem)
+		return 0;
+
+	if (buf->vaddr)
+		flush_kernel_vmap_range(buf->vaddr, buf->size);
+
+	dma_sync_sgtable_for_device(buf->dev, buf->dma_sgt, buf->dma_dir);
+
 	return 0;
 }
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261214-non-coherent-fix-8ee59488b2f4

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

