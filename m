Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922500;
	b=UfL4T3Al98oZR9dWNPLtIVSvcsfneGviZIS4CaDytOc8ujEs7AElCDJORUAnZWjSDvj6
	 5zzQoKMPoEnSaQPkSI/3CCFj4gycGq0slc1rZolviiP8LhKJj3USJnYtFdMhsHbRiXX9s
	 TK/nizzT5bg6WHyDg8KXoRqDkHGhN4Gey03eajRY5CLpLlui5hGJ5bV8RaMlqomlYygkn
	 p+lrdL7KKOZL5JHNh7FDdRjiHadJ7YVkvY6666LR6a50ierM38GA3V+8gFh8sRWBUnIgp
	 J7jPzkKK8jxUGW0Ajz6AloQxT5GunA8hGWNt3X8k30IpW19E6TR8r9afQIMGh6+4/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
	b=H8WHmZvDCPycVU6yxzmJRHrDs1yVdMd6p8OC/JcHL47J0AHI+OgdW1nlqIk+ljosICB0
	 G1ciDTrBz+W6RkM/OCKQ4OpHkuJtXV85I8ZSVrcQx62AWZA6VmnjL0EvEcn5RdggNrw35
	 KOqgHYug9nu55hlNKOUVqaqXl30MDE261b/8FdKzdtAMTdZSTl510+n2avQUROstiec+G
	 btwbGaJimIk3hR3/AvprcygKRUeyWVB7p63RttXw9fdDe5+tJY28E7Fb/vlCIu9DCrZcC
	 jgN/NX6Kcb44Q+g+iVXmj7+zVSwPEW1ZCcot43c5cOBf+jU4uTk7GvqtYyWQ9iaNDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FA3606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaRMinJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ECKQDYA7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VVOZ2289455
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=; b=WaRMinJg56QIlxoj
	1cXiG7lYMHZ/3jRrrQDrtKZei6Sf1kdjO2x31i+N3CaXJfZith1ADFQ20iJ2j0nu
	TUOJ18yVknV4ZvBhFL40xjvlyzakzByeWR4Jt5GDvawclXoIdulvG2tzNzK5Mfo/
	inUuyXqB62NZG6y8UhKsEscjFvRJvDyJQ39SNp8deo8HudDIsaBHLmlxyHgdXFNq
	hcLh8/MiBslBDrl2SeHm6M5w+bIZHJSRwjHiFnbG1l+goSy9SJG2yRw+vrYIwK0v
	ID7fv5jZtSziouS0U56nClfys9BVg3GH4ut7q1GaG3XeZlOgVoL8MV1i7DhDpcgg
	ncj1Xg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6hs4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f533b196e9so7486665ad.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922497; x=1798527297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=ECKQDYA71Ce60bkdKdZ7rBHp9Vgv5D+ZIdAcSXNQNjc8DJ1tRalzqSu7b5f9z464t/
         tDvfY4vqowFPazbY2F8FfH+94rA39dx3kOPPWZDc/XkS3hInw27rOp2lEdMP5KumpGD4
         LDR/Z6T5u6PV3vNCHJqBEbvTOxPC4Z7aR4rk6vR0195qVpCVIxYo8c5mNreOUjxRTIfl
         oUwhwBQxhovmAeLJrtnDdBp0K601CkR1rZO0isEbtLlrnDcyxFU4t2YSUuny8fjRM/52
         W47jaIm9Dxg6DQncaVwv31JG2Yzoaad75XEtZkijaKqpUhjdMzgYF67nEAkFp8PN5iXy
         KB3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922497; x=1798527297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/v+VZ/iE6xAg4FHNCwrsjgTbGmtJsUJlofoHCi6+dI=;
        b=NLQ1sJbau951Xb608asxkS/YRf4CdnlBRyIujsmgqicrLpOzR/AtDwHajzueZFDyfQ
         qbW+ZShavVPvtlrdLoy2laI1RYvKilT8gaIjhkKyJa9FDRTKVUnfzvxw3ptryejyjNDL
         pluKavkdryEyMHCpmZ48YAGLbljIveuqlZjidR1gsl82yXCBvt2w+5KGeuWRIAKW9ps5
         RD7BJxJjrD0H+ypWBhIfyIBAd4yvZ+2LOuqEfp4KO8RTgGH09tyumPoJM66Bv+QgNI9X
         xIpg7q2LHfdwnCF6V8vnKsgc8jAiZ0ancENGP0lf7Pgxa6qA2fhpLOI6d78NfibU70tf
         Z+4w==
X-Gm-Message-State: AB4q+uFW7+tWpqyRCHGexigs9I09ghq2mwm12WJ3L3lBtXycadj8yb5q
	sDTvHYYIyUqk1Tv0SKnZcVqtfqn0Ix8AXJ2WsksElxHFcB4Sn+NqT6Ir0ndln4eGe1zHv55X7HL
	3d38bvB3VgPS3Za+2hkDYz9AVvIgXA4GHxpa2lBa7fRKQJbsUbrK7FDrdvRPHTJVH8Q==
X-Gm-Gg: AZFdTZfRTPQ775rVShaMeFoIfEWdPhUYEGG+qRs0T+hIFsb01xPIe+yDQhLXOdEFepE
	6vOlk7x3JdQ+dZYEEkN2wFlPBQ2V5T1G0Wdzp9v8rUfPUlIxIN1OIC4zQgK/zRUZmLTdWrDc4zt
	VEY8sCpfKNDEw+By+TS98oAZ/zQbc6Bpff+ozh1+LrEokVIdISeXVyWSLuXmIwl8S+K7fGFF0Xa
	ITQbCKdDij2I8HsNM6SuiT8AbdicsB5dOUVHGvM25Ht7r8682Wf1P9Rb1eQwUglamB0GRHQsVtD
	2LOcY9Yr3MMyUnmHU7uZoXAMAxu22nuYeZJw6tUfLeRei0leIaQA0YQnux0HWNQ+D2/Em+mGNUa
	feekQdqBLja6TP5PV8aRQjFlImpgeUFvG4NfIq12rkCT8jutwqRM/gvCwhlPMV67G/Ob8GTJh1M
	SMegQjS3fE6zYQoHo=
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315445ad.28.1797922497539;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr9315105ad.28.1797922497068;
        Mon, 21 Dec 2026 22:54:57 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:56 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:22 +0530
Subject: [PATCH v2 4/5] media: iris: Return the real error when the m2m
 setup in iris_open fails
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-4-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1609;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pcRrX8IcSidne+UKibZbrA+TMhZGjh5hVpMoZ/YVSsI=;
 b=n6oqyiJuUcXztJoynljxIZHZhF5irLZHCfWd3WTj73qPaLUgfdLA6QcHOXfc+XIURd31uDXQB
 reisD25SrkxDdZ2BFMNy4rel5+mvjqNQFtkF0xU4Q9Oaplm+MM0AVWm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a1ec2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2ieEgxwOkrQc
 s20YW+QFAEsppI4XYB8SvZwQOo6YWh6CrU+nA+yjgvvibMVbJrKEghFLimqnbYm397Ikqk92QWk
 va2s2Nw0IsnB3khmx7xNBC8KKHbZTs4=
X-Proofpoint-ORIG-GUID: wX6SFmPe9bGZgcVfbmo1C_-dApWA9NJb
X-Proofpoint-GUID: wX6SFmPe9bGZgcVfbmo1C_-dApWA9NJb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX5I0+DXG+FxSc
 Z/UB0mH2uNTHmtNHMs0GPhkjb5jTKfV/lSetllXGD0vTTEAMd5ZYX1+BHfeJaqHl/nA9HyGgSTT
 wEAIXu4rBUKM+ctUQywDN9fk8LLLeTfV1Jt1j+oh5ncfb2NM6REj6JLn331vksLkuyleOMXbv1i
 T2lt93PSqh/S9RPnTtaQcuFjvxNf4cu3dLE8fSng3RKxnVPIt7nhybMo33iBUCSKzgHxO8Va//n
 uQ3BLPhbt3TwjLfzev75s+N6qx4ruyAg916FRa+29kyFmCkmy42MpVWeCTSk202/P78eKkbQJq8
 o2yvauc++qkHhoZ6f6xl1ZJdg3Nx42E49OHv1mMztZaZsFnnyXweiyRbdYFjpUpVS2pSDAX3LZ9
 5T388kPjr7CncrBnzEe/PTb8+CF6RN6xFer00Gw+KqVwbCEOrpt6nPlafSPLlurKXvmxRmObCYG
 at5FntBCfQpy3J4PvAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index c4a311bb522fa..cf44ed80bf9a1 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -204,14 +204,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1

