Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463153;
	b=kB51gNnPGeVE29lETd1ktxrdSUKirPRP++75a8B+i3lQEsHxxAGzsIc5sZ/bbNLIuKBU
	 TH7Qj+wDqEiLSTrPSrOJ/XPF3Mb7gabj31IIlMGq9+Z7tcqyKl2cB37xdUYHruvPkLtIr
	 uvoy6rS/uK3Gz2JtWdwR7WbYib7ZR4Qk5r9FH/jGUXnowgncvu2pyO1/YNch7uC/KZUWw
	 /zv8mhfk+IFYXNmtDS0n/AdGeaCBXEeGa7yLPQjodZlJ+wfeewBbSZxt0zEFrLi5Wg1E/
	 yo5LDmtZ2vbMLFxbQI1pavETgUcBM4pHYfuq4rwE0P+3ttWqhyFD/I4Y/pcdaRzb8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
	b=iyiGtXLt99qf0ZHnzlmTm7zNRkEwnZAma3mqXOxD65iOjMRnQmoguFNE4rVl1Lx2gjrk
	 XCSM0cuaOlxtcHEP/dxhvcbzkrTbYR7kOgHvChkgFL8ZRvWZdh+S1npFomFu3nPu0yIiZ
	 gJj1tugR04b2jnhKfwwmOpNJJEyu0oopKyDEhE5ZK3lhuPzlLjTBTlbdk+sKhKQAb6OLd
	 L1vjBpyY1CPjqiv2EPtAvcjJb9LLz3RpZWecc+SScYF3vtnoLOHgqnLMsT+wFVpvhaMMi
	 ANf0cQ6oKnrK+QvrK0Tnp3bkb9rO17norBJxzfKVzP7thsJCqofKaN5wRXuZtqLMh8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0548606A32C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0548606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q2J1ctlv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H96tW904
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6pTp1238872
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=; b=Q2J1ctlvyD6JanjF
	iyV71D9H0Wx8OScILh3s+KmBoDu7UqBM5nCHe4Hyle3zwPgz1xsK//O2yR9biiZg
	f0EhMVbZSDnRSPZQT+1QJkq6FMZCKmhk5GxjVEadNb1fSH1ET8CkprNDe5IZC2l4
	xnXqFvSt65aghlFk2tf66m0SmxyHNFyYi9uqo1YYWEITA6g/cUsUWeyk+d1kqmy1
	16kIshvpzR6az+U/JlQXbkjZocvvNuXZSYR7JEJzzT5RWnrXAeIe6LP60NQ229wA
	IyIDR8b0Ja6aP8uor7JpaJtLI5jOL28vhJdWcNJ84ju1684orF/RvJgHl5OJ/UGj
	kN8D5A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e12f4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so1858405ad.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463151; x=1798067951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=H96tW904BtqxWQdRvSFcjqZ+ZTg1xV1HpeeJZZ4u2C+EwCyUiz6vyrLEUQ0uj6cQEB
         Wiy1zrNgBNZA467eDZ3tl5CkoMV2GJZjg/vfnak8ZY3dKNGkFUQqxhELjUhXH3Jd21qF
         ZOgJoD/OKV0gyAcAVuSZIezZpwPTP9LE4zUkMsq3RDo7LY9CygZwidYqB5l7OKzzMHVT
         qCY4yNaOjLtHNyjfepQ/FPVDVYEcZKydCEpkK+3k0/PVH/Q9iTFiMh9NSiWDuxNBDtoQ
         s7z0ggm3EiyCjHHD+CruCGVVzPTmoMBamRF19WgOKghudw/iJQNuGVnybj8cwWeufGPn
         h39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463151; x=1798067951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in/dgnZE0If9Wl+AhD5AWuCJ4simUx2LaiQYl35bcfY=;
        b=p4eqA5gWS0lFPlPQ5qLfjTbTLzyjeNZcOTJ82BCuzzUm2gtTvUybAH/VmoFp+s2PKx
         y9mIX+9zahgqC52JLr0woIgkpqotbP84MDjFKuXfnD1wcLQenTGf1WByUIf+0uX98yNf
         kyzOpTKysRUvpoYnyO4LUHNiSKFQZighgEOeR49187ouJaDBzg9Wqri6u4nDIYUtisW1
         mnCC1iZ25rgZvIxWLKkkPeJFFqbJze+/FY87/MgnTRAacT6/K3iuc4sTokKIlAa5MPEd
         f/h05Vjk+u5Ab0QcjKHOGZLFtHOJWPa5Qup47VF9uyUHQ/h4pwlgC/gcys3Q6TM/F481
         yNOQ==
X-Forwarded-Encrypted: i=1; AL+hErFfDMTlE4zr8WkLboXPGiPqmeVvSyjeea6TXWc5Td42TRmaYa3pMzHflK3XL0/e7ks3hRf9/xLvy+FPug==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHT33s/qootoytiOll9R2UoUD/R5YDQ5QVozRPOFQZNcPorK9B
	O50kVxyI7qVTBYfo9fmtERQjAGmf6znWmVizrUv3ufkRp62UysKFwvACClNpxFa/eu6qO1JY4r8
	TcTW4FAerVj73Gn1fy2IP/5rQspCmUW9WK4mYX+QzsofhuW7neKf9N7n31D6QCcHM1Q==
X-Gm-Gg: AZFdTZffCJTryF/bhe/V83k+MLeqawJ8sQSKg3+/V6YYFqwrih+D7IMgUioTTA3r6A7
	u+ulriFnBRHHEDzIwKNWvsjvr4ZzmUzV+U5CxOWUtIjV+2rArPXnrHFsFU8z9Fr2NEnUN+shAUu
	soLBcMiADVPj2k/rs6nVQKu8pgLVPF36Ws5W5icSrltQVzl3elxYrtT0scaQBSwdC2hsNpVnwkr
	pC58UwA29Ol69I7ZZLDiUR9tUd+CinQ9mcpM98KRHSycnYMEPGqX/TGXSBvtnLXq9vsgAFUR3eu
	rc7TpqX6tTKUBmGdpI155Q/5Xd1vafDODS5O+9jLbqAwXNET3VOFioN8Azg0ep15TmY2k7bW727
	1IY6lDqVHy/YdhUeJsc+v9FfKxbTTj8V9v1UEodP5/7uX7aTGrW6HlMvRWPDcgkIyG1BYjynnrP
	nvI6mquEzODihTnH8xZpcZbiUpoH2HGtKfVNZKwzwVvodCTlijTAs+Nms4FJTys9dXWlS+DCE=
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr544305ad.7.1797463150746;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
X-Received: by 2002:a17:902:ffd0:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f5488e072dmr543315ad.7.1797463150244;
        Wed, 16 Dec 2026 15:19:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f540212798sm4300915ad.8.2026.12.16.15.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 1/7] dma-buf/dma-fence: Add cleanup helper
Date: Wed, 16 Dec 2026 15:18:46 -0800
Message-ID: <20261216231856.42175-2-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231c6f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=nmAfNrW_VNmcky8pOgQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: Np30aDz_m6KEwQYDhMwUA4ubcQjp3OWK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwhM8aOQ9ULIG
 KQTaucxnLqCEpWg/UQALuF1igzRBWesIDIKTI54qjGdzbuJRYYr+Vy3PZvgqV6AjdFPbDggvA1M
 SKY8qjBP1elNm+8hQEEmOw61XSipc1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXw1Zd35G1m+2z
 3CXlxUNCOg1q9Wa4YlM5YCkaaEtdVLqWg38PB/Di3741p6g1P+DGUMZFpbk7fR7HGf4jJcLt3nS
 WWjI6UeuDza2RRf0ZysK4Qz6OJZ3Sts5OOCRf942zwpkT+dqEp6YdONGpkOfBrqdPN+lnBy8Oe+
 WUW/koWRF2RGXzFBocpZ+lGBysQJ3s6ENiDM4BkS1HUh2p6jJs+gbtMiJjfrtgR4OZ1pPqdnaQe
 gfC8B2UKghWvXWE26ysHoqCVOXTbxNECgoMhyYh/Gv7jizlAg1y8zVgPHciKJLrM86AsmwGsHhG
 PWjifFvEu9UDtm+rimqnmOCKRaJVnLq+aAZ2iEnnN1X28Ucox3RtngCp+J7/nx6U4jswLsEXdZr
 DRhweAO6CZtBvRuHq367J6F07IAvoa+kGQ1kzVXE5EJECF4SClhiXt+rS4gyYdY02ZjPv37kFYQ
 PS9S1SJ4nqhk2jtdf5w==
X-Proofpoint-ORIG-GUID: Np30aDz_m6KEwQYDhMwUA4ubcQjp3OWK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Make error handling vs refcnting paths easier by allowing a dma_fence to
be annotated with __free(dma_fence).

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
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

