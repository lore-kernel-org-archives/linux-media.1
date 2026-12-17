Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530407;
	b=Z9cPrcWS7EKgWFOHzKfCoCJYbT1gApETv7l0B6q6OmsiF877vad4rJ4sh360a9AYzjQv
	 zDyrcAAu7agUf38M7l14biU3gfKtOMTvVpHMn/lAajrraoVBr6B12F80zKL3j5oCNEMYO
	 2825pl/xJrelLC4mJGybRPiyQ0lCYIFV/uZ9G4IiQF6RZyMSpD3NZMikvzJwpMMQ9DNt0
	 iM1SX2QC7jdYeGcbIVhxvXCiBGLVHMp13LG2MfzPiNJOADmPdGnXJhcHOKgAIFfA2ozwY
	 0KkhJjXrQsBfSHsY36GSxljJwK21pY4jE+0ZBsNKsHQwSfcVeVQ5a5Hj+6s/fDUoOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=sslStyKwLKG1/OK4y8fVarWaahvvQk7fdODoLbPuvljMjnSK+f/L/HUT2/mHGEySWmHA
	 w9OF8OrAaNESSdLlMjxq8jiKrKSvX/8xZnibz/KcA1Mo0Chrm2va+6+fVTDrZnM1O1C5r
	 CgpQdkAQdqCDaD4um+2IzmZknEhJE+qwA4EOMnpJpVzw0W6IF+o84VQLGXhbDiTs9fOGz
	 PwLzU4P1in9E02bpoOKFVTrqtPnL63+Evlf1z/GcIUCvGJ9q6XWS9N282kAISH7SJTJOU
	 t5ygyg8q1OgvjmktkNkkzZI2f7cQyPW/wxn5Axdw/7Dv4ftqsyihrPg5ThMybnFD3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f6pcXx/K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5E2606A689
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5E2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6pcXx/K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8VZg2713787
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=f6pcXx/KZcK1bWdP
	i+/hFBW5ukgidznbI9N/WM1a3V1y979a5knJHhQ5nHFDuV42R1L4le7zBhwiEiir
	iqzNtVknxwwxXHOBdwElWRAZvXfuEmbKLJLS/O/APKTKTrpV7TOCFsdNct4/us4Y
	I6lk1HyXJLAmraNfzB0OaTs327VbgkmypxhScDlLfCFFkzrSIuTRFdKRjXK52zkn
	cpJ0OPdFZ/EtqEldCbhN4fKdHWtHtRHfgweNDlnLsRvY69iEKU6jEuXvOaZ5TSv1
	/APot91dUkgJHtwK6iVTEMzfTLSt1G9cI0W1P6mm9oDMG45scUZHTU6PEhPoO1Xw
	oFeDPQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtxxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so739196a91.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530404; x=1798135204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=cwUfb2nNURBOo7letO67pgIxeC8e5fFiThkZROqfEpQGZip1iZVWezirfHvFYrnmsc
         R3Po1bKo3J6Uw6gG0676wf8qCTVBOtEAgYAGfp5KdI/vmwpp4jGg+7MAx852/ipW4b55
         b70V3kHxBDHq9Fiv23jRPZRsTn1t91JiBVQTU9YnzxV9Ycvkiuw1v6O6xuJsNJqtiq59
         B9eO8gNs9IKqietiRhlglvVxcY0mZT3N5oi51TiQ6CHErLjM3/qON77xXkSbZ5v88Ibj
         MHp3ugh5j2K5ybj3PrTJvAQjpW32zWIlArxxUdmIit/Ux8rfBWiAACQWvVl2Du2Ytdgm
         DLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530404; x=1798135204;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=I32enf1Pu1Bfr9IiTUHMAFAmMbM8hPs6eqnVLAiPvB3fBrFvV4kd+LSheUu3XQLrk4
         WLrxbLeHxjHWFa1DdAD8VOx3f9il5Z7Enlm+3Ui7jiXzKD/qD4h66i6ldTWTWf/AuZvF
         cRQSaP6yUlx5aBm5vXPZrjBFKnnFAXPNoO4zH7aw/DzmUqFm18Kl6V2zDdzeV+kiDydY
         qlDmN57WZdGxU54TaAea8hzObGdO8mDsaeJR/UBgp04PgRmLN6ewYysuJiQNrC+jSnxa
         BuSJ5rGAdhiYkh0fPMeryXtrjtgxr4+6QBKVbfMDNfO7sAu+3bOdnV6gvYpr2cTbmDKo
         T5fA==
X-Forwarded-Encrypted: i=1; AL+hErGBP2xT3XLXLY13VrphYWhZvl7KseudL4OUeANl8k5t/hVxgBAqt23ntbu+32LLCauUSAwxnYIJkQqAMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2B2knYmzEiHYhVtYP/ez35BYQHMs4hhL1azp6r7zYubg4ftJc
	K9sYTEscaeNWft3yenwkIh4n53ZdabhW/QsQgC+DW3K/AjDfDfo0JVrfBZiw2kXXGJF7FQdo4uD
	kKAt1aERe5qiJXJxBODYVIDbppcs3mUKJZFjb6ssbZpNUmh3Q0TI1tu5p0MWWPPH5wQ==
X-Gm-Gg: AZFdTZenhv6TKLHrhlaPFp13ysqy8HRf4l+ZIjUgXb/c8zhyw5e2F+Sg0ry7dGDqFUm
	ocpMfvDeuZ6fW+LVnyCEPWXsBiB7/OYkoQXNBciSw1+JZ9QQu3l+Jg54B6P6Tdnno6K4Be/2Sda
	8GUtKLx4gwIdnMEypZ5JMNQB5PMiN0vnVL4ybbTp86+rHrpsFkDGe/Ll5EnywBL4+XNDYbwT5MD
	+4Bo1dLEVDEBmtAWqBWkE2vMfjU/NNHQKurlY5WAEAhx9xuCIfLUOajwy/B5QkUcdhq1ZfjWv5v
	dySsT/QOtmlTzzhQ5uiATTAXCZAE76uWul66wpmqVgs+cGpc7wm/yelctMte5wiZU12XgrXbUN9
	0r/lVBcefQtxLKzDeWLfN3hzsVfoqROH96yaHHQHG9Mdf0eHNgf9PvGW2Na9IGsgpjszcLQ3r48
	v1t9l4mEeORnYScipzU03bClOC632N2OKjO/68vQhkaMUAdj282a8SdNGqYZ68pPoMhNpuFhMI
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874605a91.8.1797530403842;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874582a91.8.1797530403318;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11372413a91.1.2026.12.17.10.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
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
Subject: [PATCH v6 2/7] dma-buf: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:48 -0800
Message-ID: <20261217175957.31567-3-robin.clark@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242325 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: OS6ggliovra1iRJtmfNlMkabbTFv5dYI
X-Proofpoint-GUID: OS6ggliovra1iRJtmfNlMkabbTFv5dYI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX/ysOwsnQeC6g
 Aa6ceXs+iWXMcWSqE9eXHEaRSIX74ih0R39cn0sAjRpYYIyKSwZyIv6c3SvL4obggw3UMp+FGcG
 BLN7ZCntwQJ3xYCvHst7Uy78Fnuy2OBMdpSGerBZeFqoo2ldknLhQ51KK+qSAG7pIOmj/fr1s51
 A1RSiywMCDXkyIUxL2g14U0Il2Ixq/6GStYvJ8YpydN1vKL75fJ7AI6KCNHEqg2Ty47xWu/9JaV
 ctxR0ItdNV0BLRdVjPvdkJyW7UdjqHSSBmBvWleUgwhDXQ9s0ScY8ViIfnBGLRq/Sp178G+rWaK
 2ATEFz8bzXxF43ztYxAYjSYKMTKZ+R7A1ryhCLImGOn3RKtHxu8xnbsple1NwxGkoLB+OWB6ffh
 JuUpkewnxA/pSoDIekE5VOCQyzi9NP2Tqlb6Ce15j/kUtNMjS5VdydLqb/WyC+xwcIFPUGTuLA/
 kriPZUA9t72d14/5ZUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX4ZlSBOnDtP96
 4/9jzqqJ8UJv322vnyf5YIxl+UwA86hEjkV9F2T3ZpAKIaG/ud9MihI0WaE07CJy9V4dQeBh+1d
 UoIu2I/R11k2r1RR+JzHQW2r3+6gtsU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

