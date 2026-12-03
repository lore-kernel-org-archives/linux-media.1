Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281172;
	b=ICFoDPkkFm8uQ5CXLdjPJY2eVCSQ5EFINp4NSrxgO14qIi1NAS/5HlIyRtDFbtJhqIxR
	 t/ny/y6lfz35X6atdKvb2YTp1EqPbUuFElRFiQVKQK/CRjr1W3o0Dt+pL+msN2k05utTK
	 /AQiYGpvZnK0vNB41pcxXLFJoLJIPW1IcYvFqN4glVIq/WyIaOq8hCb/ddR1XBRD1fuCp
	 XpVePgER7cssBmGHfLeWCxQc9M6VgH6XojKZUDXufoTfmoClviRoz776kMiUQGugW/twO
	 Pi+YZhcSP6oFvpgdWjO+JXyOgHsCuaxt9H5esdKiwsxxgdznAKCIuXVsDBoNr1OZCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
	b=qlIOujDoyv7cUwJa0X1cEKrZX4BXCBtkYOH1ekZ2TrjritjS5Rw3L9ABfQG5Y2122WAu
	 wO+WRJRnkNe3fcwXN4cYN3C5K+LuEc5USN+c2uER+tcQFjw37IpCJqR2jNL7qWF2N2YbW
	 QkkcMpoxf6xIrbQn/YNC4z8LMZDb6NJ9MllCESgKIa09drELRUBxJ5JA1RSND5Zy4zBK2
	 x1XYztIwWqKTgQDc6DvSy5ZHmHmoAAW1A/Bsr9TpJVWCA6bzfy46PzRv34e/hz8b+cX/p
	 S+v9GSjF4qVsRE+IEShZ+0WzIluHz10im0IA2uAMBX86EzWB57WzigUk11Fyzy/dRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bV1d8Z5y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F7606A332
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98F7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzXkFx3c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bV1d8Z5y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jubt2205452
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 06:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=; b=pzXkFx3cta9hnHzW
	3H3Dx1Ah6meuNUc1X3T3G6VPH55hHiRH9VFqtV179qV6W2YQRbKeA2r/ypYruIPE
	OWuaaem9fsQCpWWz/P5v5C7WaGH2ekaP1Pdm4WevkP0pRgOGX2ZJT8Dtc4j8Mf63
	0nrKjixI68ZzHoQq+bdRTJh+pTcVth/X8sc1oiEZ+59ldWiHNwUNC6IPIZeOOAsx
	IKTm5kihFgrDCiol/JNoieIaLZrnhlIaQ3psuEre6G/3+3qey4VcpnMbbDqcz4SE
	FHBkR8fZWlDmclbvMoE82AWGUUteU2aV/Ugs842X+nO5oTUVzURCHZy3vmS6gRYr
	j7+i2w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g8ceh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 06:59:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso11979760a91.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281170; x=1796885970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=bV1d8Z5yFn50huNbl/g/Vce8dHoDY+GHGpM2qrhtamCqSBIRfCs/EiH7OSAVgiagyk
         z/kd/epbSjqPU+p2mkQ/R/k2QLJPGnB3B5ICFibRlzNJLK1TI32QPKy9oSD7j8/N4VR2
         WP7T8Nax62dACktygL1+bkEpq+H2QWb/w8An7NPT5Meo3x0/ZFhVtJPRGtDRCX8fd5wM
         wXQk6bFpJmTH6XTQjmPCw7jV0mqTxpXCu6HZ3JySfZZbydxCeYQnRqqypolByVS/YuFp
         1UcOEh70n1amGYsGnHGa2skmUdAho3x0Fay3f63yy8x8XEstmsy0kf+atycQBog1gBcS
         PUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281170; x=1796885970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECQP51sICgesDfR9oOxAXwCGlOrHaIeZowX+jnu55sc=;
        b=hi986pn+aJTIOF2v9QX33qul+AMI7wETyeCCCLcl8450zFwQen7nAlkR29Za/HO7hs
         zdI6BVogIpZWRzURAViFEvZF9aaMtRQJZx97g/p8/YY+dTTNahD7MEvm6hikCYQxVJ99
         vQjcPe4n/QLFcfxIn03N8ZqztR3fam+DQ5bO+vNH5UObs2bjMdW5rrAWm559YBUnp0BO
         250RYj6WWmjOpMudnzwFH62TCQ9TL0lNb1LaWhIkaSeHB4qnoSeNYOdoJozAEASXBhvJ
         a8Qpb2sviboqusuZ8HZm7eVEplDcw7U7c8hp8Q2FZfUYA9DXGQ9H19c17X+rnOe/H2ou
         HHzA==
X-Forwarded-Encrypted: i=1; AL+hErHbA5K7Gof0l7RiVzY0JmhdSyTOFec81zQZvJcl8Ova1UQVa3BKtbuaObN4/XJUMbvarBKRaYpcQWbOxg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VEha8cEqtBH2K0yf9dddEXIaDKZOGHhBLFX61pzAYVDRYK3h9
	WN1pHvWdAlt2pnoH7s/HlnxAHl2khQIn4UA6ziUH5AKvi62hiuWfk3a9Vlcfg951BHGxCQhjp/3
	Rk6MMA3MDJ9k0Rc8PRxcBU1AgTj8P/nf1MuJy1kHlmoOedbJ+B/5JDnvbl7WamfQhTQ==
X-Gm-Gg: AZFdTZc0+C6tz7CHJFQWmtPryC6VXJQlCPM7Pt/c2lYiEyH5+DWmYmCyp+0ATt6PI14
	Z4Yppln0+wvX/wZpm/tg4+9s522OJuSBlkTxL+2LU7l7GFdvYt2sII0LZdCzBA3gae39bDbPLzb
	4Y5JfMptZp4DTsEnRAVvwFOTmhg/A1s0UVKV9uf/ydrKBNWLm29rXn5SK2gR74flkk0+pjLYfAf
	bSa5PKSx9ixe9Kr/yi0Ao2IuC4BMgvc1hp8baejhUXl+XBa80/UOAC1znrQCBtsX9knnOIGMEVB
	YkVm8wtSbN7c98pvca5g/MUqASY/MxKTwX9CyWBSBTYS8O/SGPsFFqBeA30SPVSLDUsZSdfS9mD
	ErdJnxCD2+j7OdEdfI+MpnC+4dzYumHwyP04FFQm0/r+nvKAXyYJKPXwugajJyUfo6+s0em1y4O
	H9+FkLUZA=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356294a91.34.1796281170501;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3b41c9080fdmr42356272a91.34.1796281170052;
        Wed, 02 Dec 2026 22:59:30 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:29 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:29:05 +0530
Subject: [PATCH v4 1/3] Revert "media: qcom: iris: use disable_irq() during
 power-off"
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
Message-Id: <20261203-fix-disable-irq-safely-v4-1-2774a9e036b2@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
In-Reply-To: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=1475;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=YXMWNeV1pkqXZzNjOFu43kvMcBuSWjdiPLEN2L97reM=;
 b=GcmYDFWmEe0ztZle2w1Jwb2rcb1k5X59VPjmEfI4TeM9TcaqNtAgQPcB1UPFv4bMRcrEBSVwS
 klz5eU6rwpvD+mJuNpdVtS7KD+7dGLA1Pg91Uk505Lz5I6FBhvKtoLC
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-ORIG-GUID: eEjvDlndpaquA4jMfA6UqE652gamFOgJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX9D+LJaft+nDA
 uJaGlZ7iZ2vAss16qobZJ5GOO6WGGBJHByWqJa6IC5YTW4M+sT5L7WOulNrL+hflJQ4Se7M6xV0
 tFLK3wnEBLT+YMJb4/kPiIDbg3pam9XHZbFDeAe7hV+KRqf/PwPNuGg19jwQArmtNgkNwgaHk4H
 bGU7YdfJ49eODbKqK4nuIC94t3/ChJj/8MSi7oloG7usbn6dLI/DFZ8mjcHFpgz0b1UOf/vbfEW
 jGb+4hBfC1363JAK5/vtGiOo+SEazBcPSRJP+atYMn8V128vJGNST/2crR3OPNOEarOmQD4s7ZX
 lm2MXSD5NgDyDTvmrpOLv5O1CyXDK1Z2cHKXCfz4kEf1lsIa276u/brJlH0QITGSjH7xtGa7H60
 r17uDg8CwATPzgEXvbcg+ThXAQKVxYXo8g+kRIWDHyCbCCEtNgDYWIOW3RKFvTnjgHGnuhJZK+i
 8hvjZSmnqZLNSSO0MuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfXw+PTf+TYRwCy
 jMXZmsH2ndgeXQNvom3EIizaiwdnJ3imEaLQI/0fb81pE+n33RHaGXdeYsmUQ89rV3X522uGEwk
 X0/naN3b173QGRjuGI/NUfFAcAPaw9I=
X-Proofpoint-GUID: eEjvDlndpaquA4jMfA6UqE652gamFOgJ
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b111353 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=f9qQdqNCIvW5R771ZgcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

iris_vpu_power_off() is always called with core->lock held. Its callers
are core init, core deinit and the runtime PM suspend and resume
callbacks, and each of them takes core->lock before calling it.

The threaded IRQ handler also requires core->lock to proceed. If the
handler is woken and queued around the same time power-off is entered,
it cannot acquire core->lock because it is held by the power-off caller.
disable_irq() waits for the handler to complete, resulting in a
deadlock.

Fixes: b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 243bd845349f..1e183fc4e58c 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -240,7 +240,7 @@ void iris_vpu_power_off(struct iris_core *core)
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)

-- 
2.34.1

