Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316837;
	b=hkmNDrO8AFhuo1VIBTJY+oUo3tYc6s2AktqIQ+yJKLwGpcmaeMMpTipM25OKMXPVtqOv
	 0QEovic9xnCklGKSfdukgXsMomc2Y9tcD/nedViP95sOUQTU15w/HNqXZUP9rYhDwk422
	 zcDiLT630XfPFVIKdXW+guxb0hU2e9mzaw1xj5KminNYM0S4obmfwekeqcIh/qHXi87+v
	 sYTILEjLLTVC471clVTx8bdXafWEy2zS/ZXZC88d0Bj2AHcsi70sAvqGucQ8r5fQh0Eee
	 OwzUlS7mrREybEUXQyerRut2B6o9bsC6jlGXmuTNHLXIfTZWSL7b0/ruhjWvG/IHnbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
	b=d47rNqqmCyXQS8s4cZ0S5FKJ2kr6CI+CQI7K2WQznBmCaPGF1oY91CDAH2Yh8kbjUGSL
	 SVESJxJ16NE8IATyzeqGbYoUkNcdP2VGGvsmtzAqCGbGr21yDiOkGFyxbnOJPiLOodEna
	 I+wpbRzrKmHcCzTpH8PG65hLh3OoeRiISO5f5PZ4+xTTS8QRdS3NGQwGMZBcKyBshUU41
	 AyNtrMoZhCdtcQj9eD7G+gffGZ2YMava1FJ3CSe8bvWuD70fg8MsPpBa8FPEAwRe9RvzD
	 aBCn2lVsqPB8B+G0s8Ybdold4s4WlKH46mWGx3LUTrMEq8zYFVvBgF9fxci+ECkc97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lpLv/Wbs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCvFrK6V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D52860A3825
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D52860A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpLv/Wbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCvFrK6V
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmU54953800
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=; b=lpLv/WbsBEyMCNs/
	kadIk9ayNtUwUtiJf5+MkHb0GVrxG33hL6WTLXjhpn3aAO8yP+A9jYOWKTcxBX4P
	BmO6WSA6HCua/3yTCCRh6lLEeIY+RxzB8ruVDqUjfsZ5PH2Moms6BXq/8IikJd7r
	tNxarKHWWs5w9gHfFCq4goUlkX2QePCkeuNwDQGvfCKkgL70b+0iqhVw2+PWqTHC
	jml6chOtoZyPAmCFPXviMyBDdFl3hOR0ZR20nkh5Bi36ah13nf159VmQgIU5m2UV
	9Ta9oBXIJ9TNOxuiho01pkjEdLwnt4WzB09THE8Xqww5WKjrfmzPoxXX1zIBgfRm
	f8JPWw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnsqnk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:56 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so811416d6.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316835; x=1796921635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
        b=PCvFrK6VkD9l76mos9AqbIeU+OQRwwPEFGKEoGptq0HbMelVyTdrs9X6EUFFbw70By
         ckueAdz4PHKsy/dBFEnSCxPp5sPkfPgTEuoTUAPP1jXy+WiAWkVFTJIXgaq+CCl8Oss0
         iUBHIEKCjQWryVNVhU5k7bfQ3agMov9iJNI2emziQmEizjjlD7kxgv9BA7ILtFjsjkTG
         2a8YvRJMjciZKHFXbxIyQGUifOsvO3E7A7gJhAI5TXnZW9SavkHiVrJja4+3xuJy4GZd
         z/TXm3O27hqHkKlSMaVo4seIg22yEoh+C1PacNWg+R/T64AT9gPQUO6G1ak1WiRdJGVk
         M9nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316835; x=1796921635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
        b=CynuQn63k7xkmbZeLzL6A1JNO0+dsxt28w86YGdbuS7Rpcmabe7+IfRnpN1nFb/qxI
         pHjB4Mjd4o3qjEwraS6NewEqXPCWIMDkmsXfgleA6EzFd0Xy1vGG70IWnaWvN5b2sdkM
         bjtPOl96Jq30wXBCkEziTm7XwMCJIIgFwGbd+EWzAe/kZstvf0UUsRi2UlF++X+rco1S
         0K7VAF6acXql1hwnDrK299BVzwh3lqR6KNqIiJxWoIyvCrKfSkfW0vrAUW5Gby2LMbsf
         fXoPvRsX0M3TsayjVDpyc/nBdOWB3TDr25UN+rSQtpxB80mOGpZ8UVf2NDDD4f0J6OL0
         8vZQ==
X-Gm-Message-State: APuU4Z8HEgR++j3OiU43jrlXY9s1Rcc3TmzMnl4hh9MFSTzKYZH6igqq
	xUZ3xrQuBmBpaFciGZ/4O+xJOJJvXCjnYnvVA4aO809yU7mU9RwDtmdzC2Ap08+n/frKihMzS0k
	8fzHENzzfqNtQrys30yOxXIqf4NmzIegUTOih1ZL4sMPltiaWr/kVx84oZjQS3kOt3Q==
X-Gm-Gg: AZFdTZeCE4zmA+tqDP5VutWofAXBPzI1x4/nsuzyNAZi6iERklbp27wqXOGIjn9sw1w
	BGaHbAxLcIDsE5JlQebCX0WKhcMZah9xMWJ4Q794ALf6H2SJoMwPFDtg9K5jcUrrDVo43Y/7laD
	Hate1pvAxKwd+SJbkvDcvx3PYrMERvAdnBikc7K9Xfol7fRzuUZpT0uLdlftk8Xb/eGnOV5+kjp
	X7K5nviJvGiCCMLldpXYqTkwW8PBD+Xs5gPgDoJeTj5Z2MEP08gld9UKYVNLD2pDw0tdCUSt+pf
	xi79Buh5KYNBJb8cCFmehQSk24TMzm2qFdwhNFqPN85l4P4ipKLxltPLt+w4d3X5+3syMCw6jIT
	NjF14ZkXtksit0BHlVf0UX0U9iGfZ5zdkvPk5YK7FNrvK3ukPbectt1B9YF7AB8dvPKHWbUh9VI
	8hqIJ0DiuyleCBhSH6nQE6rYHqSpS79JMO8xVr0dmey9fSSAt+c0u1YkXkMoizZcOPftCXe1uGA
	JS6dTz+mIKuUrnurMlhcRVcHHs1
X-Received: by 2002:a05:620a:1313:b0:93f:23ef:d6ad with SMTP id af79cd13be357-949ba6c7823mr8076363285a.0.1796316835433;
        Thu, 03 Dec 2026 08:53:55 -0800 (PST)
X-Received: by 2002:a05:620a:1313:b0:93f:23ef:d6ad with SMTP id af79cd13be357-949ba6c7823mr8076357285a.0.1796316834716;
        Thu, 03 Dec 2026 08:53:54 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:54 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:46 +0100
Subject: [PATCH v4 11/14] media: qcom: camss: Stamp the buffer the write
 master is filling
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
Message-Id: <20261203-camss-hw-ts-v4-11-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: DLZrTSLqr3EtChR_TwAUzzdJsK-aseai
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX9rqEfkz+nSny
 ie5aDGarQy+kBMMeBDcibZ6PMwt2FHXp9vFUjyDmsFnKCIT0zKiwFzKhXA1U9sarn+1X0sOMDQt
 aj3zIcYOnXiJxp2PL645xiAKhkBoKjw=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b119ea4 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=fSfWydCY38xOE7IzwkwA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX6PEtq7yqWrPh
 N8XGT05qjIG+cvrydoWuBXzz58JCBL3vcgpke03HpuIHQWt9FJeQX2D4gWJD+rsS1aM1xUKhs5o
 6MaIh77gaXi7qYvbsMQLDmmSD4WpoS7jB8qibbXSGHJ2nPXlEVTTS0cgW1xHooRuNx3LesV0t7Y
 +bbjvcAYgOIEFRvIg4GICF4zZ38ojxcin++Vovp+LfrQBa8vQOeBXLg9JbBZXxaVMDf463TSk+I
 J2F24UKSbSa2k1vppfAJHOfWu1vnUmaPyENRci581Sn08IZNkwlt6qtjQNYRE4BCmYwUzywmJpz
 q2BOlz5d7iq+H/zrPsZzGgATqBu6m2a6wlsJgK/LsJprs0UAIl2BqHTUcjob73JoOTARogn0j94
 83eYi68ionKxE/s+jPiQn6UAbndeJJtyoMAvxCEvBf1aRBUrc/7w0irv57eJlAPfpjocAUpUhU0
 Afm9sfZHvnKVTh7wdfA==
X-Proofpoint-GUID: DLZrTSLqr3EtChR_TwAUzzdJsK-aseai
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The SOF timestamp is read at buf done and applied to the buffer that
just completed, which assumes the frame that last started is the frame
being handed back. With two buffers in flight that is one frame out: the
buffer completing was started by the previous SOF, not the one whose
timestamp is still on record.

Describe the buffer from the frame start instead. Ask the write master
which address it is filling, match it against the buffers the output
holds and stamp that one, leaving vfe_buf_done() to describe only
buffers nobody got to, which keeps hardware without an address report
working as before. A zero timestamp is the sentinel for that, which vb2
guarantees by clearing it on every queue.

Buffers are filled in order, so a frame starting into the second slot
while the first has never been described means that first frame start
never reached us. Say so rather than describing the wrong buffer.

Suggested-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe.c | 70 ++++++++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss-vfe.h |  2 +
 2 files changed, 66 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb..0d06728e54456ea56923611cf9c19f3a0cacec98 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -473,12 +473,15 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	if (line->sof) {
-		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
-		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	} else {
-		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
-		ready_buf->vb.sequence = output->sequence++;
+	/* Tag TS/seq info now if not already done */
+	if (!ready_buf->vb.vb2_buf.timestamp) {
+		if (line->sof) {
+			ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+			ready_buf->vb.sequence = atomic_read(&line->sof->seq);
+		} else {
+			ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
+			ready_buf->vb.sequence = output->sequence++;
+		}
 	}
 
 	index = 0;
@@ -509,6 +512,55 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 }
 
+/* Retrieve the buffer starting at a given address. */
+static struct camss_buffer *vfe_wm_curr_buf(struct vfe_device *vfe,
+					    struct vfe_output *output, u32 addr)
+{
+	lockdep_assert_held(&vfe->output_lock);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(output->buf); i++)
+		if (output->buf[i] && output->buf[i]->addr[0] == addr)
+			return output->buf[i];
+
+	return NULL;
+}
+
+/* On SOF, associate the current buffer with the seq number and timestamp. */
+static void vfe_sof_notify(void *priv)
+{
+	struct vfe_line *line = priv;
+	struct vfe_output *output = &line->output;
+	struct vfe_device *vfe = to_vfe(line);
+	struct camss_buffer *buf;
+	u32 addr;
+
+	guard(spinlock_irqsave)(&vfe->output_lock);
+
+	if (output->state != VFE_OUTPUT_ON)
+		return;
+
+	addr = vfe->res->hw_ops->vfe_wm_curr_addr(vfe, output->wm_idx[0]);
+	if (!addr)
+		return;
+
+	buf = vfe_wm_curr_buf(vfe, output, addr);
+	if (!buf) {
+		dev_warn_ratelimited(vfe->camss->dev,
+				     "VFE:%d line:%d SOF while no buffer ready at 0x%x\n",
+				     vfe->id, line->id, addr);
+		return;
+	}
+
+	/* Buffers are filled in order */
+	if (buf == output->buf[1] && output->buf[0] &&
+	    !output->buf[0]->vb.vb2_buf.timestamp)
+		dev_warn_ratelimited(vfe->camss->dev, "VFE:%d line:%d missed SOF\n",
+				     vfe->id, line->id);
+
+	buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+	buf->vb.sequence = atomic_read(&line->sof->seq);
+}
+
 int vfe_enable_output_v2(struct vfe_line *line)
 {
 	struct vfe_device *vfe = to_vfe(line);
@@ -569,6 +621,9 @@ int vfe_enable_output_v2(struct vfe_line *line)
 			ops->reg_update(vfe, line->id);
 	}
 
+	if (line->sof && ops->vfe_wm_curr_addr)
+		csid_set_sof_notify(line->sof, vfe_sof_notify, line);
+
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 
 	return 0;
@@ -849,6 +904,9 @@ int vfe_disable(struct vfe_line *line)
 	struct vfe_device *vfe = to_vfe(line);
 	int ret = 0;
 
+	if (line->sof)
+		csid_set_sof_notify(line->sof, NULL, NULL);
+
 	vfe_disable_output(line);
 
 	vfe_put_output(line);
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index b0921e348f2c73a5533c196400c70da187be2cee..ca2d47219545ea91b1bbf1a616bb0b4b36b507d6 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -122,6 +122,8 @@ struct vfe_hw_ops {
 			     struct vfe_line *line);
 	void (*vfe_wm_stop)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_buf_done)(struct vfe_device *vfe, int port_id);
+	/* Address of the frame the write master is filling, 0 if unsupported */
+	u32 (*vfe_wm_curr_addr)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_wm_update)(struct vfe_device *vfe, u8 wm, u32 addr,
 			      struct vfe_line *line);
 };

-- 
2.34.1

