Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463155;
	b=xaflx34r/7mmRp1d1GM+JQkBlXvg/D9m5utqCq81TUcJ7/3oeRKMERB/e7dWY/8RmL/O
	 GQE/5Pjq4B3CilssJYX3wibKN1Tm3AJ87xBV0O7bQzVRFErOMpZvpxKSvxTDs6IdIjWAM
	 3etwAsWoBZc2c1ou6SmsRuNyiDYNyOJImNnHo4pz8AqIK8cKO9bxQ960d6vafnhn7jV7p
	 f7EvDRkiwMDGRSUTJSdn6wHWnzNHHvsfy55bST/H/gg/asfuBWYs6oZnWNak4i0FS5xth
	 uq1oC4zePbPwAyZaBNKAOF4fsBxMLbeKydemvqy8VK+6HoPdeNm3LEI9jSr8/p6TfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
	b=NzENiuHnOL0GnyUgbbAdDz16LsVOxCuQbfttiJcls4Maoh9NCsGJRHD89y9l5hHGE2tA
	 AsYKEGcpJW/5LTR8C3cFMtNV0sv/1Ms4y0XaIAS2rbxFGOsImxJCfWBSEzrVqXd4rMSPa
	 vlzGGZYr/4bNZJCD7QCZfazTLQNL+BvuncqCeu7JSOumq7VBGQvpxUPqt4gL0LiTYYEFP
	 WAYE8mw0oFy/kq2+dtU6jZ04b1PNAHtzVpIT2qV+0jY6ULoVSxJYxuYgzyvEig0UPp5w8
	 dvmjecmmRlM0AvfQCcfaCr7MdcxUvF07luMATlmtEndbMxpUjM3UlB2YC1XGC6LtB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C02A606A33B
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C02A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6v9A1411389
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=; b=HFUVwGSR6r/+imjY
	FAUUtfbnobY4zLC59dUq3vy8gxP4EVZyjfPhrB78l9zYtAOkNLJbyNpTsRx+lCxp
	WGMykSnYIWktT667U2NpT2IQxey6opl64jsApDfTmdEy3CjttntlEJsE/f8Ck1JV
	H/QgvfI3u9YAfCHhi8We7xMQb65CAwMhSCxNr5UNWZMqoA353FhEtqBDHjj979Pf
	zv1Izl9r0RMZEDFzyiPhmYbOprFmWy2RJ5pnB4IB0dLSFuujs3dmV/CvLYCAyHQq
	RAgDGpg4dEvcv5z6ZJ1gH3Gau87Srv9I46Cmum0N3qt/hbhX3REmnEXdx+7kwMI6
	QH6oNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kaew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so55792a91.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463153; x=1798067953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=P3QjoSX+8ULPf5IoDjQiG4uixAeFWJiJLQUElW259zjBAx2eeC8v/iq0V2ToL/bH1I
         IJF6wpsIvp2TLAnwBuAjTfzfxZTYxljsQeYCBDYtHhyQspn/TPDJTMTOAKIYdEbqyGb1
         JECBoeJJ6qjRMcfmtmWKIdVGuNaE6JnBls3J8Sa/zPBClyiZuCQB3fd+IEn7JisI3bRx
         Yww2CqORb/tqbwS4oG4PSh4W2d1Jv3vSXApnXu0UDgkle4t4aQAF0GdD2+Ao7s+FsXIw
         d7YHKehf7EZD18QupG67XrE7LjwaC5ii/8H5LANp4iVfpke18jnkHkuNKjOe5nHL9wFl
         FA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463153; x=1798067953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=uSqKigRBm1Hz1kFN8T7A5XzKz6omos3GttF8PWDnTTxkscvF69HFKE8i/+iCxgXdQl
         Nc2G2m98rmEGsvlJlp7A5AU2BzcUKx33N1sEqyJ7V/uJ0lCPjpZfOmNHt0VVmmuTITIo
         5KTSreXnFC5D3HaP9Rb8ZanUbjW6PeC7Z4z3n3w6UeLo9FRLhT2Q03ORQaMg2wIO/9rd
         xJ7cTm3fjkJUUp7VF2YI5UuR0s3nxQA/6f7A2qiSA0prLiKCTx0N5SuLNQwdvKKwmjfe
         w8MuJ8KG2WUCGzgGqRlRc9ma50p6znt9dCZnKM4Zebegx3Ck39rwBJ+eJH7aZ/MoB+CY
         VbIg==
X-Forwarded-Encrypted: i=1; AL+hErGn4hBz2oBco+xgtOs6S8qW0gzxfsf3OqFsxpQzmVkwiWy4dWsXdPbnSlwMEXVdEUa+HJSD4h0NoK42bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZfdtVU7jPYiqKtt2hUlcTYPSKt3522mVM6Z/m4jfd/NwdQmO5
	igW9vNRr41Ufs1xA6njXKCTyE8LTm3oR7cJ9nWdnsasvmNbEo1ndu/JCaVOevjvkoV67mNno+UM
	AfoSI/Uo7mFJeMuqabrfIg23Q2um9LlpO2n/vdBGEQIZkubj28/+m+iV2nyOV7nQlJg==
X-Gm-Gg: AZFdTZd3u/iPcIwN90B+cLff5DdoQeZRXIQAczXp8ua8TEBGoPB5bDwEUOeo4v1PngA
	5UWc0TPrcpXwRwUg+utglZ48sNUO4GKigxItg7E1RlTMRqUgpLbGWjGdedpsVwku2z8D0osTC5P
	SsqC7Ot8Z8gHvMBzEGsJbq8koKPBn5MN94i47AYYrk3Zb9gv0a490VVmmG703SyqNRGm4DfiEuz
	Xk41dOAm7FaasGFi0crXvx8aEfvOwptue7AxEFqykSoWErhrqKA54Cgmz9BRlUFTb0c+VdNFywe
	3lQSReu4K5XKf2ZWiHhTPZNPaMf9OpOSzXKt3Y1/1NYIgL+Ut+XhSfFbWNcu1fB4pb7MvlKmus7
	q+0uV0jwSYr6eJSmT+cSn+4uN/73cmW6ZAnsFyTbqQdt/MeOkELTEkHbUiCoZxDQBR5NkKsMoAw
	k8tUq9NAhLDKFB421Wu0htJ/4IPbSwhNWFHIHpb09TC92gOU3QCQa0dpm92TIs1mYiLsn9/fU=
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334782a91.14.1797463152985;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334759a91.14.1797463152441;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm4152353a91.0.2026.12.16.15.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:11 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Wed, 16 Dec 2026 15:18:47 -0800
Message-ID: <20261216231856.42175-3-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: czu-LPt9EKVf0pN8HiqSZGcwowZcIi6Z
X-Proofpoint-GUID: czu-LPt9EKVf0pN8HiqSZGcwowZcIi6Z
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c72 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=GxDa2rdL_yf8__fSuBgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXy1H4VJe7fZQT
 ndEGwAT+f6s2HlqL+zsAvO5SGVBbUyOYDpLV8COJQG9X2pnGvlk4GLl9R/QsVqw3iFMiFkfFCvB
 z3cRWLvmNgPGbPCdAJY1JVsms1xD1X0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxTaRhE1rXYMW
 jW6RKMbTZIhpoE3yoz6KFbxeHYefxVcIQiLrARPDY9+R4QnPSpJkiDSnrCeeIi+pw76QdA+OQEK
 pDbrBkqVUMfgMXuRalwfYgZhxAUfpdROyzGcMjVwZbu0Tw0EPybJCsnUd2+KdoY0hFRFDn433bK
 7gJmSHF4PfScfndJckLe+vIBqqtaCWp+r+QzgYQZoEoCLw0rAkednqcf58cDgJt+4BaRXX0bsw1
 Akebeu5ZIDayGNFgX7osVbLihSjvPHCSvqw69GvOxfs6dLZkhkeIVNcIZL+ZwSOO4tdRbuETDfB
 1LVUMfOnHmWn/USyf7aBi2e9VHxu/v/nq7s4nqfE82pSwYZhMkrOWI5NNL2rPamhJwiD2TiKRtz
 vjAdqdxQm0tFr99VRw4Xxv/1DU7OnZEuIyrBKOyXp3j0RnipGLEaF+hyhbzMIns0xqFjCWMCJwq
 GE0xSdd+DQcj7Vkq5kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
 include/linux/sync_file.h   |  2 ++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e4a..18244bb68914 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -20,7 +20,17 @@
 
 static const struct file_operations sync_file_fops;
 
-static struct sync_file *sync_file_alloc(void)
+/**
+ * sync_file_alloc() - create an uninitialized sync_file
+ *
+ * Creates an uninitialized sync_file.  The sync_file must be initialized
+ * with sync_file_init() before it is exposed to userspace.
+ *
+ * This is useful for drivers that need to move potential failure points
+ * to prior to arming a fence, as the allocation step can fail, but
+ * sync_file_init() will not.
+ */
+struct sync_file *sync_file_alloc(void)
 {
 	struct sync_file *sync_file;
 
@@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
 	kfree(sync_file);
 	return NULL;
 }
+EXPORT_SYMBOL(sync_file_alloc);
+
+/**
+ * sync_file_init() - initialize a previous allocated sync_file
+ * @sync_file:	previously allocated, but unintialized sync_file
+ * @fence:	fence to add to the sync_fence
+ *
+ * An unitialized sync_file created with sync_file_alloc() must be initialized
+ * with sync_file_init().
+ */
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
+{
+	WARN_ON(sync_file->fence);
+	sync_file->fence = dma_fence_get(fence);
+}
+EXPORT_SYMBOL(sync_file_init);
 
 static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
 {
@@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
 	if (!sync_file)
 		return NULL;
 
-	sync_file->fence = dma_fence_get(fence);
+	sync_file_init(sync_file, fence);
 
 	return sync_file;
 }
diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
index 790ca021203a..da0ab3dc1d1b 100644
--- a/include/linux/sync_file.h
+++ b/include/linux/sync_file.h
@@ -55,6 +55,8 @@ struct sync_file {
 
 #define POLL_ENABLED 0
 
+struct sync_file *sync_file_alloc(void);
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
 struct sync_file *sync_file_create(struct dma_fence *fence);
 struct dma_fence *sync_file_get_fence(int fd);
 char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);
-- 
2.56.1

