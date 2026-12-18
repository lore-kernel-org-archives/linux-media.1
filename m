Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594979;
	b=EOS+bRwtIg3cczo6VWWlEoFkRszn2hP0567Z+L7mhUEUPYLe4eubaN5Q5N9wjbku8YPe
	 cRZQ+34E6SK+dG0QkRjKidQ0hveybsqIH/1zrf6e8sfxP9yYfQHA6vllyCEl+0wqfxxe9
	 zaRK+YGKxbVzhXLA3Hbr4Ep4R2NwRO6WmBTlrRSS85qMn5eGcanpVfWQnT5Yh6SJPewMH
	 rP8U3I6CfJsHlJFoB5SjuYqEGGSXXUcuDLRXtaAd0bgA0J0vyf8WYWtX1bqrxRqH6mXKH
	 oH/B9zrNSkFikqsCBFMmf7ljjD2Mk5sT7z0AlJSOjvwvFgTkrmVltC0PnaiYKcNpEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
	b=Rg/+2NZL99ONhP/E0bezvAcrRulzxoJiq7yOZVO/BdbY9T+QIWrIoEyl/supuZjTnauZ
	 wpFtRAS0fQN9TlPHg6LnecJmmruWHkDSp34uVvtEh6e/fqBjviOpRfgk3/7BQEx3jXGkz
	 yZd+uqH6PHsL/dC2259WH72QTKPxhA/mT8QmoVimaR3ujD68IKNlRkFnwWeTorVAmdGqS
	 ls23R1lLJ4uwjl8H1loBnCoT2DVhraaJg0wrYxlSI5haZtLWavLMgpSo1eTrug3bfnRV6
	 iIEe5SGu9WgU0PrFGJsf852Mf+9tj57JzjvVC9oHzaAHRtUAKF6UuQf1ncm4MPd+QMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ej/TGQsw";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5C7606A6A5
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5C7606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ej/TGQsw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdRt471301
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=; b=mnxwKceEPiT+VdHh
	yE749ckd5zEYlFoy7z18XcwBB9zDvC1NVBOPYkdENAsJpG8MNrA20MwUgQkv4VzD
	D1K8GAHRH8ZDg5FTtx9z2VOrvGwoPPvd5iXIYS9ICrZdwE6e9EM8t3NG6Ro2BsQo
	v+VjwVITqrhnpc3CireuY0dTbfCjdd5PWUsjNoxewj0J90rt1M15BQvDMMP+nJtu
	LYwZ2j3hdolKEvf+6LBmQ/s6sAMsFSFcoUXX4sJ3+IEaPYnde2N+98oNK5Tm2bI7
	FHah/m0FszLdz+ChBlKTXXOj4ScSHyuWBwBsdxGa3FLyhQhKXIXWu6j1q+l1+DYJ
	x440AA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9tcf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so359486985a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594977; x=1798199777; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=ej/TGQsw6tBBcVkfQ1CbVYyDExtj7Mtm8r2m/+3YSRsZOo5ZKBD9VyS5dKyqAK9K6N
         9mfxVNSCP4MtyVKXVWpaePRrtRzSF471+jWD3MFj7CFptPxeiQWZVKIm8CBOJXIIUFeR
         0MOoq/dRIta+D99UtDZ8dKjMPL0pNW83gjQQqf5nn0vZQQw+ZHeRNU17dLlWnd9LRb+0
         f6MCEy5xVNCmylzoV2IhTPoAYHrRrtkZ62o9kbHsX/absgyvwBy8gX3C2NTmP9RykIDO
         lnRVusxX8dEDwxccvkaalQ9w7msi5LvF6hbFOLWQFY5RhTaez3M40/EeZ1Nl+3OdJZwx
         KMGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594977; x=1798199777;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=TRHXNL6PLP9DN0n8HcuCRKdHyQTAdYAKsfscOsd1qn5uU+unAQI+vvQ70JyMAAin+O
         nfVL7naZu1omWhhAsflJafTDH6zjxzILfGenl2NT7/Sm6gR1GrZ85e28lhI936bbyDwR
         m01TXPbZ/vz4tQr8U4h2c4Pqxft+r5DiQYIjF5n6DRmYOnuuoiHZ91r/S9wd0csPd0LT
         r2fcx5aGFXSDr4pMk50zdH3jSZJIun6t95cZ7pUYsaBgVUM0UIiF6+WEZtiy1ZHudn4q
         oQlDcsLfFcFFhTgcT520w6OdYRbyxPuep+Qv5kbbuY8ANblY6su/SLk1rTzLred6MOMe
         G9lw==
X-Gm-Message-State: AB4q+uE0NItlQb7vHzSgU/MwdnI6dnilPDAI4FMG0ahTuPrVPjMSEMTQ
	vULAxYVVykoZJmdOXA+7vptwK7T2Pc9E8gxuOEKl/VFQRBKqELbTWBqC07FNnqdoB+/cIPAAI82
	R5WK81q9WMVglOTOCUhb6/TRgGhqC+4MxtXpQ1B/8JTfd0tUEiu15vWyJ2CplYcsI0g==
X-Gm-Gg: AZFdTZeFPubD+mxHui6dQGhg/bfLXvMbvgXOD2UBR7FbUhPKwc/aQiltKVSQiaYdngq
	T2GQX1TYqsz1apY1GJbrZ+tiD8+9MZ57b2ZahkHcuOY0OXHacVH9tSWj7uwAPYEMV80ghTtYWu9
	ZkrjnPQJEQh1SOrsv4TNNVG46a1mLIepqnPkAvUJVF9FqWir8SBIcYSaRTIHWppLQYjWJF6FHhG
	WhKw+RMi/+Ycvfyw3vc4Y/8Vnf9lPv6IRDA51/L8Y+lixm+xuw/ilzMO4xDe1A7/NiMcywAiuMn
	bdXcc6GIwB6URLFax6NftL1INjztiAa3X6l0A/9MLG78drGSuTO4pr5uF4dqO9eXw4XPeeNKWjI
	9bsg+DMhKiMTMKWTUwyd04a977P63GTKR2V7CcSB7UNJ+DFlztMiSCpXzyWM8eGdLlMVHWh0l9O
	lO6JrpnVKpUbG1w0zMWdIyEkez8cRdBfVrIhNYf/0x9awK/YsD62d5fdv6LUYLYX6TUWFirPcF
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348753585a.43.1797594976520;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348750485a.43.1797594976095;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:37 +0200
Subject: [PATCH v2 14/26] media: iris: free the DPBs the Gen1 firmware
 returns after a resolution change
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
Message-Id: <20261218-iris-gen1-fixes-v2-14-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2296;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=15VMOIn7CKsXERVQEtj5TiCcx1za795NlPZyZl5ffqs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84Euj7UK3RXb4xGH3iaqt32zNDTL9Uux1Ic
 eQEjY/mSHCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1QQTB/9T/tfQQp+yBSGUwQjCvjPvAJ1/Ij4RgFoHNwA1mF12BUiH4RLUg0sVb9lR7qmAnfTlBmO
 r7GImTS36SHmbBobTHHUjFAAvWk5VJ4hFFx5gmmYhos6aASDnu50Loab231AfT/zQ+FYql6UyGy
 HV1n5ZxTxvohCRv4fqUctLDF+BdKhDr3TBcuVLyaasPhKFZW/ALs5f04Ek9w5bUxOuTeGR4OrCY
 Ox+IHO6Ydb9Bvng9hUpLgB3/d2RQHnWnwFAnum8Zp486EAvM5x2IYZw3p48ybM/Sxx2wX4QNXPs
 /0lT5DTQ5oE6xAyK16Uhg6ZWOttMKXrMmsDcatCgWt0jkz0m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0ZCthyCyoaFT
 MZH5U0bstM9U0Y/n8m+RKkC6CHdTyxf9ovHVnFetB05ELeHP+XkPG/SXv3QGVIoqft26/TeHT8H
 1ka5StgCAIYQwxyAF/uGlf0WLyi5lFc=
X-Proofpoint-GUID: o3eZDva4mEuVkm63ogVwOY2XMZInG0zI
X-Proofpoint-ORIG-GUID: o3eZDva4mEuVkm63ogVwOY2XMZInG0zI
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f61 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+peE44pr1qh0
 zp3IK9ldtZvHuNawHyjoIvKaSFA4uQhloTpwbcbb32c8fbSP6D+8LUGiKJ3UZKfodTxwUjN7T1H
 9nJi6FpUafao+mbAfKENcL5cCoWw06OKw9hLJAVyaEZvdOZrA7riExDZ3f+0XBw7ZtSQu3UruNA
 tzZNxDZnj+4x72J3TA+Fci+B9u0KNYPjXSKAIBeXiLHHgUrgu+mC6Bx0butXwHQXwnF/rkY2HR+
 XtIOtRpKmBWaxvvTEa+GaMdlbWUHhaob9pc1p1014lz/1ka+jtQCg+zGOxbFsQwtRj33nHhn1dn
 +beiuMk2P8UjxDo0GhEhJ/N6OCv/NTLaIAA/FmOvQ3CDixcUUhsYVQ/IY0+VwVJUGT+RuH8zNVP
 raTL8rj3HCzdc2/u+uC2MWRfyTHIpVenpAmrj3HCIRnFKwYUl4NjNPUWxL1Kl/wxKxa7mtFktJ3
 xFzBIz7o2DTVbcuzHRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7f32c16f75a9..94c40209c32a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -447,8 +447,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -473,6 +472,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 
 	if (buf->type == BUF_DPB) {
 		buf->attr &= ~BUF_ATTR_QUEUED;
+		if (buf->buffer_size < inst->buffers[BUF_DPB].size)
+			iris_destroy_internal_buffer(inst, buf);
 		return;
 	}
 

-- 
2.47.3

