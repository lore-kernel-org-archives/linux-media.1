Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316833;
	b=gDp3U/kWYDcpiJQgeXmYAL5OYXpZNVX/iW1xMTSs37E0A3/V2MXigYb4XIIFs5cV8JTt
	 QkA+pGn7myoz8Tpj1vFeJvvXJKW9aco82OAFd1enOehjn1wQHMmL8zR6FJ53OE6pVR4V1
	 /ERTcf4Ioud3ie1wtcqNArtEBlomDrw8MzHQbe2cKWaoO1+AHRVhUyZCuflOudpCFaZhQ
	 S5c79Eo0Y2RqBHQmZnBK3r02C7eoL66tyuzTyx0x2Q4zVbSxfNAjJ7xlfPHzgalnvCO6d
	 XnSGmRRgyk9l9KX1+LZjrxQWrRJDWcTSmQ1jFxlM0lRUNBdTOkk9XT4dkg6CuHRgoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
	b=2kR99JAVtoa57hvA6svPqj78qZbevSUAFUiEhJULMG2vpNNE6i+I/Xewz868ZDJBChtj
	 NjdvFk4R2q7Hmn9XD+O2MQWwpOe+zKJYhIBNUzql54Se5oEnHJg2BtKbCjGmgIsQxfKBl
	 W6dsjiKIqF2swDUMC50FQMRZbsvq6ghPwx7aEu7ki4ff0xjO2M9tHb9qcT6e7pluaXyig
	 XnF/3y0PqaZKj2X0Vn/zYEFckdd8vX0FmwGJK8rJI6wYjZyxrxMIXuJPeC+M9nfXD29oE
	 9KBobMPIwPUHORqact6KA3PFfmRFlS3sh2Zd+QRLGXJLdmXQ56hlacIiWUnfbhvJwlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA85660A263E
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA85660A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWyet8bS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXNUUv0H
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmcB4953989
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=; b=EWyet8bSxbRWY+Ij
	Bl2If7f+xzNbwjzP3ObRKSw6DEyMWrP5iWyTXmxTt/9t+K02B5/Th5wm7QCNnN+q
	F+n6qQfgY+euU6EhtiXaep/yIXLl1dcFBrmRsoXY7hRwKhfs8S9390ISpVw1HPPC
	D8uiNbx6iMHLZhqZ2EFFGwc1124mqkgyRgS7nrIvnx1bKZNt/xXOr2lEJqjhk6BM
	06UsoLGyupRU9snFwd0VhxOmdzmIWqts2Pr7T0+uRJQi9rk4lmi6GEXqjn5sc6ze
	YgiGRyqwecnk8xy5tJggVf7yyFlXCqz/edpZdHOuZGuIJXjlmIfZSAfM18IABDnU
	eZXbXg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnsqn4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:51 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e6e78e025so7244573241.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316831; x=1796921631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=PXNUUv0HWQPu491VwRBpDQ9qSg9XGXX/5LXVr70XUNtQfCzI3KpVldbP4K/5TAOK+v
         1psar2fDY4qKEc6pcNGW5Yo19ZblA2ag3YknYuLimSfEyevrTs8p9lls+Au9ADKnK+b7
         dIDm3vwUFkaBiE1g3rA2OdaG/fOzccnxAzuq0nHDZrnCHeiKEdY8VCsOBAliDLxVBdl3
         qn1L9/Y0wjeVEo0Ph6FnNhVPBkMCUeDLmnB+oyCSMcpLnTSitjWXR3q1QEGsWxmF7Yvq
         +2nzVxeoq2CUQNDM2FJFBUUJsOTzvB8hHtUO+zc9/JIYg20DWQasWaG+yu2PTJnXXoEs
         GFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316831; x=1796921631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUtwo4fiTLxJXhpEAvRFz9fPVaPW52hv9zeUYpfQgwM=;
        b=yRVRZF794SK8nsegYbaJ8Ww8m8bhp9fVMZNnPj6+YYb4yykvYxxqwEgE7pXK0KzkhF
         RNGcscm6kjAN3BVvDkG3nHsE3Eo6j1AhpUQ6WQeO+EWqfes9CWFoBrSVGIrf/cETpQ5h
         0pJ1+pcFiSYu1rrmUwPDijInsVLUJEAS5yaePBPFcbG37dZNB0YeYa6LuxTgsXJr4lUL
         S/lZ10lSrrA+rL9oBhFOp5oPIlvYUvAWzy162QK2nEgXbT9e50OgCFjC7tBn+holLoE3
         3fM5kgB2LtNIINGIeb/n7xtLLh7w271T2RTAqzDvuq/KTfpiE5PN32tFaFxd47SGjW5/
         QvWg==
X-Gm-Message-State: APuU4Z92QGoWNW2Fb+oxj4JVCyIPUjsyScTldO4e1OOQXW9lY6/Y91e7
	3D3kqlceXkUOwBlsQIPSyL/9w1aPBO3FilN/Nuusgel93ia2jtORRxwI16KNeUWwp2jNgsay4R1
	qG4g2iQ66Z18SKe0JUQCRG+mHz711oCF4MPOhsn8YjbplTS0EEa2SqWnX1CheFnf9xw==
X-Gm-Gg: AZFdTZdxPTwZ2s/+24b/+psIC80MHP6VcSfcus/n8YQi9m7/q2XoUqBZZ702pZDJYlU
	91LQYc3gh+mcMV4WG4wmu+p2nDRGvpeixwjFWBOFufZx6H+hLGO1kE7BJg644ugjAaGZA766egd
	czjXcJWg1OeGZmUfHro3/Y9O0eMdPEnYwuuIA2pspCSARk4D3vZ40FH+iGMGsCNwNcz1zynOjBK
	OONWLtC+KGyxnabRP4DfrtY5FteNiWJG5HwY3WG9nTpVjwBqit6czmj/XjgtFhPdjqJ6ztDyiEn
	awOsd0hsQfd4WN1eJ93mZzrRQbkPXkD++rMMB3OQyVgPoyEpQHDcsNvTZE6OSehaKgmaAcukKtf
	1iOALa9XayLMdz6R7VqVgCyFR/ENewSog9s4fIuFoRr6nFovbYINCFmGz5vCnAxzvEeWy/76y9b
	io7LE08Z6j5Dgg1SLSMsKrcdOlhfnpJlZjnwhZD8w/i7B6FxbWE6H8OWCelLGRBCfQAGc08twap
	P57EehxwywzSwpmDwP4TW/j/Jvb
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308360137.10.1796316831053;
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
X-Received: by 2002:a05:6102:374d:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7d7393ff678mr32308337137.10.1796316830577;
        Thu, 03 Dec 2026 08:53:50 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:43 +0100
Subject: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: 4HWplxD84G77XO6JinUT9Bv5nJ6TuNDu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5b1Zo7qF3K5B
 T3MuUw2Afrtyku9qrWagXWwGrqBgcH6XMum5DgmuBBBljBViGRyVF+wLbwkYK2g8xOJOFADjPTx
 Yer8ZkoJi4b0/gAsxUSK/MonuIfAnpg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b119e9f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX72FwA6Y9ywDH
 0dyUu+cy7rGfpibmBKFMYVsCMtFgqh1W0T6oUHPoXFEfE2UlTY5abTFHwz95MRFk9+ufogFMIZh
 L6mw18M5AoMfQ+vt3hOlS7oDFLizaSKZ+sUQ5dMFAW1lvGR9jpc/k2hf6WIT6skyupFT9tTk6lD
 pgLPG+ikElAAmeS/qOdG+/xeXIF7siC1HXgL8soENDGOYZJHdmYPq5Y64ZaejUZLz6zOSY4JfTQ
 jtURyUVwNJ2lb5xfvCJgTzTKuHk/2+RxPYhim79cJOI21VEXArUIYFuyskWL7BB+29bVi1BvFC8
 wix/KaBulqNG4l9a4Qd3ccD+hzrFiW+dusAXhX2xz418jcvtQYaSgdPwweOyfEhL9vVI8SwpKMc
 F4xBJQurVw3pmqar+T4rqRfFrgWXke9U73dEkBKmEooJdOJP06jTg+o/JosZ9gyuMo9PuCr1zOm
 sI2DdMwPkWQcwfw9FCA==
X-Proofpoint-GUID: 4HWplxD84G77XO6JinUT9Bv5nJ6TuNDu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 75f83601da8ef671d8a9f63e8df264729bf256f2..25840100a6565aef25140c7c472cd302573c9477 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 73320bffcd48936372a2b2c4f79b09d3575bdcec..87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -474,11 +473,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

