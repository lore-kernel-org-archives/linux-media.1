Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462927;
	b=5DqATaUg4G8+c0hdOerdqxTIAmIIkJ+NOhBxHha+7X2NS3D6cZxPMfEFCKajVxzElihY
	 ZJpLi6zzttY50t2B3EUFHi6V2HLe+C5FuvQom7dYBTSMziS0t+QwKEovIOmoA5cYSKgcf
	 He4jVmy2oUQl90yp6kHQWcOJP94kFoaO+1AJabmzaMQbKE0LEwDenXFYnqtoPpUECV/dE
	 CntvFtAOjPc9e7iAor4dcAch/wCuRleKd51TTKObPgUA8FypvQWgwZ2sDvcfSItUaykFC
	 sB/CR1ZzazlMfwhQsSYSL0QrpD415fggRcoj3smn327LSeSM+hEstl3QzEN2drw2Nyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=4g68MQp0yUsVJAJoE9EAsQNamYOnNz22u9mmk6ZunrOG2YCSoXoKIDb/cpZC5KxQWatW
	 0PvtWVLRHjuryWe+xXgPI9wrC/U1uhZg+WrshARQXnt/Ix6UkpYaPG7+iG0CWnzSOD+4C
	 rqzXECGJeOjvz4vP9b0db/RMnn70zXcepXcJKpnZGvHmHe06oiEIc5amgJxRqkmuTqNnq
	 csaT/lPOHkQOQLBkxAKG5Q13wSq0wEil92jwOqPhpX/1xjSGQvsxDug5Y+Kio+ZDohqYe
	 rQnonxPrMVSPpj2FJSwl8O6mwZB0UAbJtphLqwCEVfW5Nh1vCX2PSCFMEGqBg1oUOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E57F606A68C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E57F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWqYoU2L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YyiAghXm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fET325212
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=YWqYoU2LVxOEDkh+
	cT0gZXIbFAecsWSt12TYVhUJfDNIzWI0izsTIAvWSOo/C/uQgfZbFgFTj+MCw1Yw
	fh6ZnEy+MH95VFe+imdpGuX4XHpdxwl6sYWC8okkzaczsn0QbkOA1840chipUiC6
	9Xpj9oeiHUqDAkGrwzd6sV/UrbFuvfxCdQKc3Ziavavk7TRzIlDQw72VSIYBHEAk
	9aZJ0gLhYriEV7uyPGEY1q6bcwZMhzXmuOEAqTMWVz9zNJyoFRtkvK+UWXq3CBoq
	J2YLm2HWdAb2oDvDoHX3VDI8xi2P6kxXr1kQPvT1IYIu0spJxL2oXF2ssi1Agswe
	UuLNPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso29857985a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462925; x=1798067725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=YyiAghXmazxtQQbHkXNTc5bRWFHk896BhpZqHK2M+AOB8QdFZGAqOfeNJU5CL2DP2K
         F+t7vN+PLuh9Dd5SaSRvzf3yheyUj/8P1AfXiLQz2TD5ZzphXdFgPwwAp3/R2K09Sx0h
         IUosnI8T0McWFluHD8zOpCic28hcbFAZpPvXauBRX1vg9KK8dFty5q8ttpDa47WApuYP
         GGP0y5prc2c0QR7rndJeofp20IqzG6tTWolc+yp+60UfcYnsMBELhCibRpKEJ8KTpGC9
         mBclmTQMiQcQXMb7GrCySPvFlbOvPSHUxYok0jR1p6/xjui7eGLIfH+29+VbGse018WM
         lInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462925; x=1798067725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=PgCRtYh+l0PBxMYMJnkbANO/mAvpDHqQ5M0iKfeH0VQK6lVZkOvWVJMQvSyzp1Er7e
         JpusgZr1I05AVOz9fuCUBxidGCasBECR2QWZXDQfoZqHlxFkLgnnxYbclSGW3bc6Vs+Q
         7dFV2B4JSvW4sav6vgfmf/gy8uH84/ZV7keY7hQOiR0V245zB43gw12TQmQ/7fCUOWmo
         QH7K0b9DrA0uvmmA3bxwJbahsb0u6vPuJtiN6URMoR/kFhpJVtLo2RKoor2aPZA+eudU
         5SugCrrRdsjB3dWmtUBCLcwiEE8YIhYvvIlnfEvAqCwHwzRmIvkC+ZQJegAcpMDncq9G
         zc1Q==
X-Gm-Message-State: AB4q+uEkFA3zZF6MpQErAGz0MtaHuEWmQ6Qfi7YkbFrN7/9k+IzdNGmm
	9VwHHZAohA1HE9l7K/nlxShfAHP7uWXgux08wtKzBTmjiGA5eWfm4bHHMt2r0wveiZe8ElmtBqp
	F5btS8t4CSZmf0evSwMjuzOVNyB7rAeel/5TblvqFlL5P6Fk8TB2iAhUuEeAJogKaEA==
X-Gm-Gg: AZFdTZe7kfRU9IQ3JRRRDthKUpKBQ6/mcMMzUhce+JEnHV7/cxyop9ak2khzK5X0Veb
	qg4gvpqEVOiiiwp8lTjd3hI3DDYra9A5iieVQHX40MIaigUbrQkRcSkad/epY5xBt+5uCFK8VVV
	o8pqK06AhdNeEibHGSp57NTMG8s2myi3/NFXSfqZUxPz9xd5jTWIEeSjKEh6ZTG26bUyJ30pEuA
	3sJEUEmiAUN8zhYmYzHmZcR4Uy06GrVu8d/wMOiqdouowHcdQjLE5/n59sYAw8yBskDe1zfWt9v
	2Q9aCJzWuw9jPdCEIEtVum6qho8yOxGybvHkNP+tSVw7coUZ7OqsLgPSmj9vICFd8PQJhLW+4bk
	0cSYQIiuYJ43q9RcsuL06XLGoOAqE/AQcDBF3HLTMi7yN/r9Sr0I0Y/czqJ2EiMcVu12MT2Pf2G
	LAdq7fnWXo0zJ1vWX/a2kHOpDB5/uF7KfvG9u4XCnqA/daGBFF464cE2YNflL18DeNGYDHjNAH
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538171285a.73.1797462924848;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
X-Received: by 2002:a05:620a:a505:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94d80fe396dmr538166585a.73.1797462924331;
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:41 +0200
Subject: [PATCH 10/27] media: iris: send a single CONTINUE when resuming a
 Gen1 decoder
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
Message-Id: <20261217-iris-gen1-fixes-v1-10-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtnMFrEgwcsZDz3KH66Baod3UY3t+SFfYCjp
 ccW8QAc+EOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZwAKCRCLPIo+Aiko
 1YUHB/0bzydpsIJ6S3HKBnb4h0Z9aCbHZkRxZlK7Z5nuaZEqXb3BbZ9AV+Q8ESiIKyT+SZQ3d/H
 JWBRKLupWTbQqqDoKobJH6CYDF/KfieBTk2VI/0xYsEjSdnmxsTNIp7m7CebOktlXfM3V25C8nD
 trghG9fdux6jKvUBE2/sPpy8qBSTURU6T4iyaDlB00G6jMnSA/5+mTZ0AitCUtb3U3O/H100I1V
 Ns62F7nKdK7xrLdwcyFycSBrUQXNYtyMBSD/ktTjbd097RdVPyGYzaDKsAmQWsbuPrq825GQZCE
 Df3FYx6G3ffSfCq0ncrXF0SGRezB12TBAb6OHxIe33e+mtpu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: l2SFcYKfIw7tc9ngvHkzHPKIYuxPmTem
X-Proofpoint-GUID: l2SFcYKfIw7tc9ngvHkzHPKIYuxPmTem
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8ZFN7IH/GwWv
 C6Sgb+r7pfXUDwBU5+DWbeCtkEfwFxEJVSdygJGrVL5+kBZwb5jS+9VPVJ0ZLuJb8uQgE3DpPSA
 Bgx0zgJa4gRqojREkAKDQtIMto/f2vM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX01JFmSADecxk
 h2w3Aw/N2MnEnQUxIXZEBDh2taVpqvvAeeDRuFPejDTYj8kTMpcN2WhptjssYEhDUe8h8InR6Q0
 7dPRiVRwUspaVrCahRPaTA0vOxPzWqcbjH9emtjR8zs6uUOF2whudN+Or8UheTQDIFHfPsIAM6R
 nAwMhzHANVxvCNWfhUzFe3vTNCEPwkP6k1+lZ0eZudwkvFtdEBoaP9re0cg/QL6TwakcGx0t3t0
 rkUK6u4U/jOKZG2Q3VjRnQFYgVsaWEKfdnxG2h0hF7E7zgsrpose7FGvMhRlrR3MBZtxy+B4mew
 AjfTSW5JGs6LtB5JwZZir25KIWlVJ7t/VEmIXeT+29WzsiKQHIQnVDchcinpgSsqPImr9tyexkj
 KYkxBaiak1Q/yoVA+va7FhNbBHO6ryxUV7LCuwaE4qmmUSUpzORNx2HXdkVyjsWpsP1zlOlSyJ1
 1VG4TBOP1BY437b0idg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

