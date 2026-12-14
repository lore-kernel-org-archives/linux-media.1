Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279359;
	b=X9592xPh2Tk3eLo2ETpo8anS9RFIXgNMScvKnLXBJrUfwEEjPBPfGkEJ+3+kjX0PH4TD
	 7Bsb/KjrefguIqEwKxt35EPK5qe5d5VMCaocgqVZWgnkL4a3oOxcagmIkhSpMgqDHTmHt
	 lMkEbDb/uc/EYagxwMDPMkkCyC7l49GTzcq5vgHtyKg1dcYnP7GGI+icUEVnYyUZQ4Gi9
	 WxwC3uk+cFKHiXWqwEFssFfKONunMUdLVwdpCqicTuya++QI6d2JzdH/h7iv5mZJZePBs
	 OzJCjKTo5kSIMdk4AhJz3UKTXG/GS4Bx8FvoNtR2jhlGJsXoaS+DyDvxzhYU6NAnllg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
	b=eXbmTyS5fCwA1Z9DeDSIDYXL222KvB0qr1U3PmxjSANWFlLp2e7u540FJ/YTulaTNdq9
	 PywBWAiw2nBzEE4w1fNutxSCn4SEYVvVhcTyTQlI4CeQ2Gmufx1GKXSSk44K5z9Ya9fmG
	 jctq5mVrY90/m2+PGMMWe8yvJD5B8px4E0g03OKzqkxapvCE24pXbdL5lDVDVrlT8yj+X
	 33s76VtmEAW7uuWRYm9Siocv8gtJD7/M7JHrkc94aaDCmfAZCeA45R8DLRTikgJlwTCld
	 VbCDc/ymHClLq6Vdtjj+8Mm1oQN1n/Gpnd4Cw80VFf35veiI7b/W0dvOLj6KrgM1j9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C079E606A33F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C079E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEKAEbZ2406805
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hQlXqb74EkW
	bgghjEFphY4qGGMIlZwCzslzwyY67ahg=; b=ZOMxSAajIk72JU2ILXaEJegMRzV
	rzvCFn07lrKiih29HDpViw3nNXCCYnbUu3r8xsPqG/Nhkc7+povN/bbQReaqwgjO
	7Aixl1taaymsFSroxWqin2tMsqx6ETdM7+u609rd+VGrOuXsqHIS7TeYTlJnpRHc
	luBrt1HXCBgHim1BBJXmVRNdaCTJ5AO6blHG4Iuiy1/PX5/PY2E6xfXXb7tTsVWk
	4ppwQy0BnF6FfPEfHFHQTpqMbFAsTe6qQ798ar8tSNXxQYvCSdcI6yIWWG++0/9v
	Gz7sN89wulot+TS1ks38d7QVS3C5OuXmc07VdeJIomAWfkMF7RZoM6HIK7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fa9u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 20:15:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3554796a91.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279357; x=1797884157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=bzE9AZL3wQSZfGgwqE/m9/s16lnCCLA9lcmoZ2z9w0bsmiY1gYfWY7kNWyt9MGTSJV
         GgEf9tixA6DbNuMHJbWA5h3Oxbmt+A9In0REs5xmScyhuBtenLsV/nhiFsYMd7kJWHYQ
         rgkI7iYHysx1spEMQ2c6kjWLv6sHUr6GMecrdCx7hpbr1ftqr+olPL1D0/B1of2AKCUs
         ToAKHdJ438MUCZwdkyo5OckmzI4e92B64NpgZvkoRsAZjlz62JAH4SeRrXs4W8Ywx/9O
         JPkNXSnNa7rSxH7uwXMBf1+pn3hyGn29o5EN2RMW1ljaGp28nEpqo2oMxG8KYfDquSWZ
         FRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279357; x=1797884157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=j781pX80Cf/g+lD6WZdNQCxu3AsclrZ7lC0NtYC4Yd/gwfpJ6UiaZCyBZdv5XfjX/s
         R513fwFRTPaINxOC8ylGEqUheif6R5jkf6BBUX54NF4usnyTZwensrwwbqEMbxavNh0U
         jdgCJY1xP+qayd04Qc8mkEq19oiLasdzbX/n0gvgqP8DNPxorE1j669OuC3wRbQ1UePo
         xjTxQr6jaIKnjUV+MjrXuXV15uLqJFfK45ugYkHDsTlgoczSZmJkAJTp9ewyXiBWVaGO
         7W9Y336hm4wkEqALcZytm026+4CjIFcLTWhsTUfUaJiSo+U0tqZpZsXbzoH7y7PTidnS
         rgPQ==
X-Forwarded-Encrypted: i=1; AL+hErESmI7ZyBpkpQXxQKlKFGDhKWYNY79tPxjlJ1kGuTLkCPPBcntHeu60TzylAR1jC3nXZDFGtCLPfiSqGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJi1F3YbgQ6oHxQj/fBPYPFLxmPswGsHa7CidAkkY3cVRHX8Eo
	2VTTc0I+j2sNm6uYPxAsNPf4KAeBzZqXs+/y3f5HqI8tTcRAIT2w5HxeZ6D1Dulz630Ko5nfhn3
	JB0s9xPrYTLPIpDr+n9SHNO/41YKIlraMybEpKhyWcGt0TYWsdf02uuEtWsCNluyQ/Q==
X-Gm-Gg: AZFdTZdlSjEum7NOM39LmkzA44B5fFhkuXjG/MAI8sD+SSXd6tmuj5wWXgFqr6Th6j/
	zAG1N6w+v9GZ3c1++eUqy5hscSCU6tEiHxQG4vBJ1ExmB/P9oj2a3voiQJK8iKcqGm3yzPVOEx1
	y8nX7TwQGh0pkq69EKILazaJDrmlKckGN7JlWSrZHgoX6LREbx3cpWqs7jXqWPPwNY8evcYH199
	fScK4r6WYBvBcDZuLAB1S3dwHJfn6z8lAE9Wtduzwpdi2RqkJTyS1U5YS8SxeF32Colw01rzb0O
	HKgPIjN4VKycXM5Orxf9i6fy0VlTbQ81KwzA2SlkHrfSBRTfOoHFnMVNxNF8NOsk/eVESG8AnrP
	FN3OO/kdnZd8MwQz0Ke29S2MbWdPXHV+e8YxH9sCK2JKxqRuyQaquj2yJ8Tu2CvgcrQ1RiPxcwS
	+coZJfyKLpmQAlEM28MtGa7blaLErUpl2DzsvUfAbUkM/kwxHXaRRozMHQpRn2
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69962a91.48.1797279356865;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69947a91.48.1797279356405;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm1366910a91.11.2026.12.14.12.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 2/7] dma-buf: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:37 -0800
Message-ID: <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX5ymNcSQvpVlG
 DNFeddvUMdAULODsLbG0MmfTgAIIiiruy+n/v1IP/GDzPiBewA7rWdKmX6j8QOMnFNrBG/o9/Fv
 d0ccsmbtwUZ6qIUnAuTwy/d/4OYa63XWWTaOUOMa6AbHWIlgvfOPKq1yuSWTMzeaeGsXuq8rpt+
 lfscrUCTduD3kaQfg8z87WWUTowtcW70KGSaZ6A++QEBZ2HNX+V97LXIO1uB2IU8EPPBgfN/UtE
 TF6u2I7OsmOSpQReuBI8DL6FtC/v9xQTQ8oH1e/dneulsbIjE17BKhaI8LvIZGRpADhd+mEfLtT
 e405ErHmHVpVHpNsHxntbCrACbHHTATa4qz/sT+w2KYqsNBs/1pzgINo8Puj0mFThaEE4qpwYJP
 unNtZqpt+0EXNgEaW+6YEs2c8FpMxgkaO81RHwGqRKaAo1AlnVVTAQTrxjVb/VBaojtSgN1tN3S
 lJ2Z8uEpXNZnZF2yexQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX9lqhsADhPqaA
 z5t4YEKMKacbAhE4zaeLdVZzY+Gb7nFPmhndPb/FOWem8+UEW9UeVecNqncbud8CxNSKJaR6uVJ
 VoSixwI5DI3Tb7iCJaizM5zo/Mjso9g=
X-Proofpoint-ORIG-GUID: -4WuSXPiiZfPMXtkgEovPENuxEwYa-TU
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b204e7d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VOolQKjqcHa52rGnd3QA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: -4WuSXPiiZfPMXtkgEovPENuxEwYa-TU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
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

