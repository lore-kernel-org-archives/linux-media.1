Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587894;
	b=Tz049bEnP1YfhfOq/KU2MfJyNOAtw5L7BQbnj5Ug7In0nJAcxjChadikmHm4dBiu9sbi
	 8S1DJQ7SLXCMvuoPayjrSJgIwVC598OrkXc2jnbc8tkrDvPDk8EtiDeZmQNnfFRmXr0Zm
	 ZAyUPWDZtQbVdBM+ASW6d/sgjBoBKE6ek9IZHeBzwIgJ1Zpvq60iUsJQliy/nOWZlHeG/
	 xJhFG+QWZkqRaEceB/qn2GguPXZQvGgEceivHuenrMRN+4rbSXETkb2ooKmMnixe7ZIzy
	 wGvdqS0tRf3IVvEC5yRE4uijVhqA1n+AQYJf0eKAFU3IOWVlBe7gajRKR+ujfMnXImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
	b=3aJMAnRzyuI2cWTDDM+Osvx0/FG9WPZS4b0v7cVzBO1dGLlOazywD/iZoEDiCNf3MkEL
	 uj3rbTZhEhR5Jkbj1puuo7ixtkQDZMIel6JsL3SaxmC+a0IztMNn6YcGeZ/UD2HTtUU11
	 Hd2vFkDLDsnhlv1fI6ssvAZhhX/qIWaQyKODdS81Wrp/7nZaafoGbk+EmookVoSlgFXN8
	 ZbcOWQcbpMHQS6o+yWKZMMW+BucSAaf/IXtF2USyCZr/m2PS6uEKVKbCiwxI2yk2JGHIr
	 H0BcunAhN0BfUSqr0maxg6efI9mGV9maHrEIjm1Zj+n9tmEIQ/tB9Yw2Xyp7yn7VPpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MI8+/4wi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7870606A333
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7870606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MI8+/4wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrBF3124912
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=; b=MI8+/4wiQ+Cq2UGO
	Ox+Wjo7SwxQDIYmTytCPdXlr8eB8uQu96GcuCT7BIxeHjlgvTDt/dkz9sxQsnPwh
	TALS3+Ai8pnHYarAn9TU2TCLZp3LbCpUwBDu+ffgQy2yaU+VdZ9/OJQqvzs0gr0C
	n3bC3AKLUi528wYhuR4AVnMVvLeH5+KCp9z+8iFYdfqkTLIjzkQkPajgb31AjWjG
	gmPUgWxuY6a1+63C6PtSnhGlvDXe/9Pw/kn1YqwqS2J/xwzIaf6eo2JsI6K5PFsd
	E5P/RtW4T9y97X9do0G6+wU9i6/Cq6NzZ2d9aufQsv6UxlVlovZUxoDhx1bIE9v4
	UKf90g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8ua5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5574bcc63so14912745ad.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587892; x=1798192692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=Kq0sSIhX1G8+L/X8kUodkRQVYzQZnUNIa3+WudQe80GQVJxD72DxPvRhLgD6686bHq
         D6TATB2dTz/rLA+3mE6F3YddgqcMHWtXRo1RTVrVnNAE7PcypBbN5YFUOT6WJbJZRjs5
         INGXfJx0ZAWM//tyfvAkxoZaKm0Z/b/X7SxcoUSGagiDC7qpvdK1ceSSTLSOMB9paT5a
         35eJSaaR/o8hmJc/4mhc+MYjZIMxfDiPxj4p7kMQ6mcs0d1iLtTMGLTd4cDrDHZkBXwI
         xoEjVHL4xR4AXtPltC0tZlwT9Y7s7j0fRb9DpD01RTDHOgHRczR/XW54r7allM5b+jo7
         cQkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587892; x=1798192692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=O6AyN87sY0uXJ7L2K03AZqmIaAXur2CjgOro3zWMQAz/GQGiYhX06JNo+PqR9Aff0O
         CoJoawTnPp/YTYIBwFXK+/vcCHXqciVD94we4b5WsNBL4GpyZrxcCxZad/dE9gL+bPuA
         +YK4wY/JcxUPgqWhhJSRcq8ha0Y6yezQSD5DrP5f00g/gKBqLXA5nX47wZbUh87Z5fNO
         w+JuXbirDNLgv+dmcstVjgcPIfDdvvgXpI2CAsA9V24lFiB2XYgU5+E6TWS4frx6SKe6
         D+d0g5rDr7ZhUJVDZ3oflSOjKaOQ9qL69xOVcLVv3553wMSN3E7vcz7X0qIniILpMhgN
         akHw==
X-Gm-Message-State: AB4q+uFEG5LnjGR2wlsijNsB1w2/fQKpP5j6BUZP41sSjzUGF/LqJqBA
	Lx5eLjlSRj6vvfb4k1fhqWPzeV1ufZq40POpNitmJOQvHarWEfyzxkKL/YofoAGIuXOF1fU/XfQ
	FQDeutL1i+4WXnYma0/snQg1A8gv3H1/nhIEWwSzUkYQVV1RymGUVneLtuQWCY1DDxA==
X-Gm-Gg: AZFdTZeMrrDGJk7A0wqUbA4Y8GIfErDI9bcpMVBd/G9e3tuWLgUP1Z4vSmP8qpYsUBU
	BVXSKsPE4UEIHr0Ryf49r9/QCsMeYrrAv28MBr49nfWUCqedOG+6zuJAVuZB8zE8YyqtUdHqCq2
	3W+r7U61t8iPUKjIHH8r4fFu7G/NaGas7MOaDCbDMU4TUWw3uhoUCElVxqp2YYcfssn1yyt8m0e
	4guA+fhY8fkihGGl5a9509gpTEg3beb9TzJMnR2cIlDXxRhsvYsU+rI5g2vcbobY1+NxbPxrvgk
	5Ay74trKfwmQSZnc+BygA9LnwYFZ6u0AJmiJJRFUX3KCaKA1WSF5FKbOQJdcxZePjjrhE8RBUjM
	rlLRg5sLYnICUzLJtMJaljtrq+NYYDEuv5dYD+6On2pd2s0VErlHEKbDr2SNjHJpfe4psrs4XWV
	WHshxq0xj5dw3MuGqkUw==
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775303a91.5.1797587892291;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775274a91.5.1797587891771;
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:32 +0530
Subject: [PATCH v4 3/3] media: iris: Use firmware reported count for output
 buffers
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
Message-Id: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1594;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=VJsHY/r3qlt04oAJxoRVZR+Qq82SmRAqQm7MypxH+/E=;
 b=KwhxPtGRV4o0lXQ27phXzxA9j6OlHYm2PprBN7qFsTjFwv2hnN1bK5cL5MpnVIb9cfSeGZNNR
 Dn4FSYK/X7BCFaexpMZqb3eToik4U+Yr8+UPyFrV278/KshTOFyEHKD
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXw6Udw2TIzodu
 +rd/zSp4GdGrEYNRdyCTrIrJbHiRUonJGI9eJqAyVJZLBzpMuCD+k1/kBHfxiLLZGdZb/YjvgPs
 vn4S8AFFjuxKs27aR7yg3KzLOOxTsAqy9KX40EwfkDx1r3LPddA6KoS817cznXNpzmgp7EQkXEr
 WWCwSot4EccOd24pDOOuaONU/RGEoBIBMGspzzy5oTdiyu8crWKQnJ0AmKLRJH7ljW7BH9tNYfn
 hYH/UUD11bmsAOLvPwbP5I8QP/UJHmPZHiwMLATq47Po+S8h/27FgY2Mtus0uHeBhv3vA1nRBsa
 tqPbPMEG20Yj6fbawOYBXYRgGoUyicgDkLG2QrgkZUrGh36BcA6LFn0WE+qRAYcA7ktNXpkIAJk
 72tQ3rQDc21u7NMYCuw0caDpOrs6wo/EAQy7nUc64CGH+X4hvNFxPpWFb+P7Zj8hTHBJRGBVZkd
 X9neaRWwaVP66csZzcg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ngQ_FiyG7nPeVDEeuhEA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: j1v640nPy1vXzcQLkV7Z7PWoTtgtCuwr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+zUnePHvDjMV
 mSc8RTAGHyKDILlvtz27FNNs5BMyCvNz1HygYvb5h2q3zHWBL41wNAqNjQXjG22P0Kkuon3czC6
 WEojNOhwSAidW9Ihj8N1BeojhF6wIFA=
X-Proofpoint-GUID: j1v640nPy1vXzcQLkV7Z7PWoTtgtCuwr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Once the firmware reports its minimum output buffer count, the driver
caps it at 4 for VP9 and AV1. The firmware reported count can be
greater than 4 after a seek. The driver then reports a lower minimum
output buffer count than the firmware needs, the firmware reports
insufficient output buffers and the seek fails.

Use the firmware reported minimum count without capping it.

Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
Cc: stable@vger.kernel.org
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 574df1b8e62c..9845d18978c4 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
 	int output_min_count = 4;
 
 	/* fw_min_count > 0 indicates reconfig event has already arrived */
-	if (inst->fw_min_count) {
-		if (iris_split_mode_enabled(inst) &&
-		    (inst->codec == V4L2_PIX_FMT_VP9 ||
-		     inst->codec == V4L2_PIX_FMT_AV1))
-			return min_t(u32, 4, inst->fw_min_count);
-		else
-			return inst->fw_min_count;
-	}
+	if (inst->fw_min_count)
+		return inst->fw_min_count;
 
 	if (inst->codec == V4L2_PIX_FMT_VP9)
 		output_min_count = 9;

-- 
2.34.1

