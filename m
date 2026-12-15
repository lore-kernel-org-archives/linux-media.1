Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374277;
	b=XMyKbgqEjQsOYq6bVdczkuaxg2OTr1aXfBRVfl0G+3miLMVMj/K0V1fGKK/qhLqzYbXq
	 DoEUL5ghJhEJhrMIpdN/U8DowjtItYdA5+WDU5/XDKMxpkNUoUjaGUrQiXtLvzS7gcF6l
	 vMGn0N03U2NslazG49ygpZwxk1BU1rHwWfjmuQ8xTofmUZiGl+Aim9Tawe2a25gYxzKi0
	 PMSzbHF+yzCp0b1RpE2Oq3T4s2CEBifrhrJAk/uzuBZL6f5cI3VTpsCEmND4wAcGNWlxV
	 JxxMcnW92vBwMMB+FEl3PiLdOLO+1z7qSHTmVT3otH890Y1F4diL8gZbq7R8bYopGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
	b=HLB798nG9GsZtB9tDIzudAsV4U6KPthX1mcSARz8d6FDBCN6o9HCzueyChlsSSNhg2qS
	 2bHn2zHkUCb6jC8CF9IisbGFdSvId4XizVRo00pFFmzqrI8lCsm+kvvhOpauXDkcpIdFD
	 kXi5C2d934kVjFaxl7fCLu1WV/oaM1Ta01lc8XPv4tvJXGPGId8uUUen4+/mJzInDEHD6
	 P/U6WJHQTAwMqli3FoA1QL9qZIMkEQWHNKs7AJzyqaUxeYC8TwFgbDKixMgiYk/DCESYo
	 Yf5xVcH3qZAGD+v8S5fl49wttO29uUaHlrYWcK8zWo4FEjmyibDNR8kVleyBU3ynviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A+Xp/DbJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AAE606A326
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AAE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+Xp/DbJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGc7V2352627
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IUj68WNmdog
	FtzlWBeta5fBIQPaSo5VloDejUSy1qsE=; b=m7R3xrOPyTHD1F0sp3qj4KxDTQ2
	04XbWasJA7QMCj43s+XOPxRPXf4QcAkIx0id7GmMUWIMjO3rjIQOGBWpnhRzIwa3
	W4JaUATPwwU+5KnPGdn2Y5DBInZLJ5y2KRNjlVnKh64iRZSFqq08vCf+Q0e87JNF
	5cpr7hmSXgPLy5f6tYLa4jCSkBD2HJDt16SvnZQVgx1h5dExT6oQQL/XX1f6Z8s+
	6AJYeC4SmCeopAoVKyesb+VNo/qF+Iz3fQjxpYW76stHAe8JHMwys1tuRwy7TSuS
	C0iyjIF6n29n6XZ3GR+Q8z6hw7GCe1UAz416F6hM+zXq9FhRk6Yg4XPNKBQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpermhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e798e36558so938471b3a.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374275; x=1797979075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=A+Xp/DbJi2iLzJeQNIiCjqTGW5AKczUcAsbgj6BeUVrH+fIyAEJp2THQHT0DmPyepp
         iC0Y0GhYrbt3R8BMF+inq8QquLbQuwkzmm3qmlfzlSXxR7IfG8Dso1GuV0Cxw/X1Wr3Y
         lhGyGemC5rQJJpbghT8ugM3qWUBmZMUoW97unnZZck+bfdkrelb1K29W8dNKLILLOyqd
         mWTs0RS1PfRK8uFUiAiTZxTU/lJGV0SzSZMOslOKfm5exeCUEUJjKp7eZ9ORQL/zrTit
         IEkCvShx1ZegDADhOD0tjduUzs45ogGa/Nb8q8guqGvUdIXRztrtpRgkLc0KDYNXEIp+
         tRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374275; x=1797979075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=SaZhp4N6pju+2WUdrqrOiVUEKMwHekdPK68rsctumo4wprxhE1hPZZFrKEtDidSMKd
         ZnIuiirdGxVORnQXQSYNs6m+SMaKEJQW6D+DcuTL3P2rGKwhRM9AieE7Fh2MH+lUK1w0
         IEvax8Zll+ufe43uivcMsgNIS/p0fgwDTupeSSmKtqjsctV8Hm5b9dxkpjhEOgsIDBvM
         juQNRH13AA0PnEZHGxHZlapBykhZjsxYT1pRucrg8ibPH8TYredbHRrWIvuSLKuF6W/7
         ynq9wfzGquBCnqci2UTTmJoZo8uU9hO+yqqwzjzmn8JhVyzouzUIsIq986i4sDd96cVi
         dFeQ==
X-Forwarded-Encrypted: i=1; AL+hErFiiXSDVrMZlguygY6cjCcbEtjxlninPHTEM04i6BeqGdKJntRhr/2yaNrUAabqSPcczx4FGChNBDbZRQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXZVu414CEJozX0qc62oBmvfGEHdN/oEJyoVC71vW4MHsOSjjb
	PkVcJ7UqbnUgrpEp6LaJ+BA9w70pz/NLpz4zp9maN20d2AvdzLrExfcdki/2venkLjxRFJe/YDy
	vCNN66I0rQ3TNWc1/X+uvxacLHRcdKiBCtib2spsMdgOo/o5Gjq0JpB0hllptsSb9+A==
X-Gm-Gg: AZFdTZc+J1UGuW0y9QqxlQRehGg+e5SeItHiv6pK0erzIfR1PYjhaaggI0jdtc2op4N
	3IvH4BiGoLcIg4AV32JhPgPSsExHu6zgovcaTwKw9UsG9/TL2JXWX9fB0UpXQMCqErEX5DsBnUn
	6mbi0H0IjS4X5e4hnH5uh7LsuTpBXHnkcpibLnmj7Bh8UARlYSNwBmcybhLQIiX1VGlh5Z4FVaZ
	Z8z/g8tALzVFDppt65Z57aYdAG4wbMWku4X0hnhAIIAw6Ymhyivl5o3zTUbWdHXh4ONpEcimKRL
	R0zIDKX/lgC0L/hCioqUawN3I1I9zx3AC0Wwi++oGD1cOJoo5iLMfCq44Ow7/NQmU1HUFWRDqGr
	G0K3DcpheBfoFMrKMo1JPtwzSkb16bPvo0vbMqpYso37Ezhth0C0bc2VB6+zA163aVjU8lB8mtn
	EkYxTR6An2bqJEs6eMjvLJA7YXCJJPP0fUqtkqeIoOPviUQFyV8nu17lXofG/4
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134449b3a.30.1797374274688;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134443b3a.30.1797374274199;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8885f3cfsm3065291b3a.32.2026.12.15.14.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:53 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Tue, 15 Dec 2026 14:37:33 -0800
Message-ID: <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21c143 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=GxDa2rdL_yf8__fSuBgA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX22Tf9lciL+G5
 g5g2+XMGlLncD6bCdr4SvEZY9ejdD7ym4weyRppdl9RiaVwBLMPWyvpz+9g91+klk2AUSJR/Vp7
 4qihf4vyI5f6N2keIr//kADFvnR4CvmouGHw2SoczbHXPSMBENNI3kGkEzJYFkAMeRgLZODV1DY
 Ph9pAlwDHu87p49FhTsX5LVPPGdwKVJgyYsAUSM4rv9M7Bcm62r3KMShoUIog+Pq4BtuxT+Tawz
 iCJ3mgzODsBIpTJpf78p2eeIXi+hMFAfigDpocjLr5GOcPjTHBDXPIW7xMwZoQIREockvCi8AUC
 vX3WBD1GNd2j1Ha4JbOvM2mAT/E1Hb2g+AkEdbeneSjqsZbXMuL1XO8P/dMySWJttjoAhOL6vpY
 9RoYpnQh2ElVoeAX/V8AWAkm46IWPLiIXyIve/mN8gLJ2tB2gABR/ID+CCEaBj1ePgtSL0T3fh9
 ZkW/Ph5oIGWBZ/AwO0Q==
X-Proofpoint-ORIG-GUID: y6MMqnGQt1X3Zzx87GyGKCGnF4IAg4tN
X-Proofpoint-GUID: y6MMqnGQt1X3Zzx87GyGKCGnF4IAg4tN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX7mXucjrR0EW+
 5S+tu+22tb79DEN3+joOJ2SqlJDLL8BS0RshpHNPN2PfG4Gb8UHTqkm73IPxBKCKb/ssJCY1plO
 Oludz6+C1ybBQ00/vk0b91SK/GvbvOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

