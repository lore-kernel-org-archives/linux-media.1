Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942988;
	b=18Ep0Y6hPz+y+N2/WoDQpDYjopy91Y1tiGe8eblrBKuIbXX2VsUFJ/gpmCXte8vUhIrA
	 MVUxRTVDCtamDh9T59n0Se5LsmiFq7YX82xLZiIShICo2XudUsU2EqFcgCErXygEPsMaJ
	 pnKr9vKWqyQZP/5E+3HSDxWyiHmtjy5cHkR9p8YWhiuCAn/bN/Jpzzdc1xE6qvtGDjsDC
	 +Lr6U7jW5u2m6W9IRqfHm7un+Tucm1TW/yvbeAAzxVmHeSDJkfoRpcVSR7f3DScUVKX/J
	 Bd2r0UJF5BGMcejfoqZ3bMfksv9joAtKbgJB+XYR1mJxprko79pb4SX9w7M/bcPLwxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
	b=uaEqsOVKp1+nPmMz82UM/XcMQxM0rIB7NLqmumXcwxRvg40TnqqrebIsc0A9sn6Efv5F
	 55/B4Nai9b0KftDGtbWu5R8KKUQoeGqZmKSvi5SEuwYVZACD1+dfbONMs9U7RRJyl90t2
	 LHMyqWqe91GMHAUodbecoz4Gkn7NtUD0foYTLg6Ptotacq8IUzWFG2WGPFXWfzWE41g+r
	 iRvXdmUM59xnXUVcHTAzxWbeQh05iNu21A1itXc4Fc7KQjmFEVsN5WgqdeWmo9Z5dKOLR
	 t9SJwLhRknNfu6+7+dqbGUvP5JFSfXBkiJexyzEbGRtGKuU+C9e9dERx82e+B5PQRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c8/tVRld";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y204xRCr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4057606A33B
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4057606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c8/tVRld;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y204xRCr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaQgn3724630
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=; b=c8/tVRldJ7W3kjYY
	UqgbhPpN6WYFHUaPt0rOsBd09vJX6klCCZQUYeu9AQjx3blCwcmwtvuN8PTZWvTX
	QR20AgXTu6T8YDSosn6W5VricHoWxdRip19zL/pcVJdni4k5ORCPWLVwhqsapJX+
	g1U9TPVBO/WByzDbRdiQ5KSJ7HGLBtbtsx2jddqPH/OSYfdY344rJeaI9JROXn65
	5+DIt22/WQPH0SIywIA+QnGPCoE7VNvgtZMtBijhuJVwB7YwwdFyuJipmDW+Ri+m
	CwtFVOTZ1Jay4w0f4qWXoEtz2TmV2p379vwtnSy9CRfIdXSg8c2L1XdM7sR99h6q
	ztuYJQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugas4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so102421385a.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942986; x=1798547786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
        b=Y204xRCrmrP875FijsmIAR9sl44dTML6gRbi2C7acfTa8m93BzfE5JXzJ2YzwqxeZK
         NJ8N4wy4dGav9pLT1B7HHFZLFaz8Q1IXVvoapk6Vi5dVwYhX+oXOz2LpAStqtor2/uXs
         WUc85f2aPMwc+RrI+UCQ+Z749U5HyXqm1JUzIrbgY30+IRsNbtw9hE05e4+83scSN5pO
         NK3prrhqAEMtx5YVVjuiKI6o036RqOqdZWDw10EnZwnGI8lpWjFvmoQrxm+8TsNOYRup
         M/tKeaI69ySbvw8rBuQ8YcDiMCtHmRBo4mJtaUqLT9+gnFBgDbWFEuQH80lrsR86shmg
         tIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942986; x=1798547786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
        b=xI66wB87dSGhh5ysxCuG4I3YVndpWOh6yh+6kuEZkcpE8QttHSgHIT67W6nDZiT7qR
         LudFMzx701lBYu3lGqp7i45gPgxeo2s5FIT+cnqu2dY2FZNsYL7gzRlWbbYicjegSeX8
         lcIMeD4tb22S+WF6TTEOVq7hInEYQ19fshNF46nu9URvlNzIzdDC6OrFOqN8t+QnAQnI
         /AuqlgRlyUU0Otu9oqJkFl6B3c82jjDtra2EdbUZzQGE3cufSWfxnL2wmR6/d/530AHZ
         UaNgTOZi6y1/COhcKCO3AWrf4WgCWf7+5NhD4CMytJN3PUZ2uaB1h52eMQrQh2lbG+A+
         zJ+g==
X-Forwarded-Encrypted: i=1; AL+hErFJX6v43V5HJ75GP7wKG/u8+3lETwyCZkCgDJnYBQTxcNwFt04S4rYCWaAk2o1dRYf5rNhYBhsupdjkIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7k7hf5/e8Q+QqHXW6HSLJxc/RsLTGJIkP2YOTXf47bo1+Z/g5
	6tojvehn0RWGTe80SDBYvURRUav38Y0df/Qu73sdCw2u9UFIHqsPAVbSO3Vkv+/xzR2lkFzSDgI
	hHqN4T8nZy5dMjlbc6gbXPfDc01dcKogUGyacmOdF1gsqlKIHKQCXzDdow/ss5QIJ4A==
X-Gm-Gg: AZFdTZcOZmKmJa3VwiPobfPzsiS/lPomccNVgR/BLT4fd9ekL/7R3dIfoozk4q8otvp
	dXORZVw8qXZrv8g1ACFWx6QRvE39jCq7hihCxREG0mpTKMlYTZaH5s5QCYqo/tAaxz5aKXFRtgS
	Z4Ri5jn/oZ11KCCguxFUXXs38LvUiqHRDJc0aJtle+lHirctTPkbREkQsL4a+UdldinPu0AtzYx
	wdUeNJDcZfG4hgROxxjiEzeI2u5wx/gjDPulclLsnJ9pUJgFYZK3kq6Z17x2iqX9J9Dr4mNmsu/
	cPwh0sNuUIUK9CawQLiiAOmKG/fF6V11SqMY85SwGQdS+eLJkEKwK6BANwWx7kCy0aFgtpkJimH
	uxzefZ4aP3YRkmAK0o+96GxsizkW2v9n5rnzVl6PJSYiuJV/Ewa5SCW9FGpDhCFNDwHHVZABk5P
	gFf0MGRqAdJP7M6tfBIT9myefhqzLk5yzofiQfOOLqFpqBR3/1vdQqnSOCPEq3jBkIh9Lp1t6x
X-Received: by 2002:a05:620a:aa01:b0:943:faab:aabe with SMTP id af79cd13be357-9562cf8e65emr234740585a.62.1797942986030;
        Tue, 22 Dec 2026 04:36:26 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:943:faab:aabe with SMTP id af79cd13be357-9562cf8e65emr234737685a.62.1797942985531;
        Tue, 22 Dec 2026 04:36:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:36:16 +0200
Subject: [PATCH 1/3] media: venus: fix H.264 encoding on HFI 1xx and 3xx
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
Message-Id: <20261222-venus-venc-v1-1-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
In-Reply-To: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1742;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lr5uL8Fy3wM9/55dnX6QmbnOv/FvT4dRoovOR2wMl80=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7ED68HuTkj0qkAc8ifZGL7lX5mdPLsDIRGI
 47LKy/HFJSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuxAAKCRCLPIo+Aiko
 1TvxB/9c9P0E85OW1t/g92uAQemNLC8RSHpqcTtOajEKPsU1Tc/0ueHHyp1l7TgWDjUv53cr3Ig
 rSvShURbBr2UzhF6av4m4ntKQFi/x8lnt/dLR+wiffEvzwmCIh3BQhqBA9IzhxkRoEieXHcQgcP
 PJlGMWxvUchWrK+/ZSeKHqckbGSwtVLIMA9RcvFBAq5y4ouvk6q48vAYintlOUE/oR0azq1TEWb
 6g3BwKWpNpTuRr5B5xR64ewb4rDUVIQ5RCW2gffuNH56/3dq9wtLmRZCwHNtYhsS1T31bjKL3+i
 TeQu3l29bqHRtEHSKH3keDpn6CEVEcwXiglh2guXwTTev8ry
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Zqqfqm-CAb_Xt9IatgtiKSVL8qVzL4lj
X-Proofpoint-ORIG-GUID: Zqqfqm-CAb_Xt9IatgtiKSVL8qVzL4lj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX1z4O8XVmOWks
 fOZ1A2dTm2H99uLiVCH0IhxXel/jtmDz1bASWnUjIKzPy2OosZU7zGu6KhHPIBn8lJYvLZUzFs3
 QvG+N1csLNhGtUKDN9p5+tc4b6kX5bw=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a6ecb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=xYJanfeXbqToccHvap0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX8lBc7Gzhhr3z
 wMqIy4ECjizlaa+KG2DCPsAZGPssbnwYtrgfhBxM4xm130xzt8MF4g1g5ktZenoCNgmmkbIZd8g
 tXadmSCiiK9BuBtmevrSKjb8imsGZvQIuH4qfbQHY4TRNqmI2ZX+V7HBZgDBkQFuuu1nUZ9gIan
 /EGIaQHWbrHSsqJHjtYO7S2Qm0hx+BT58n0S0h94O7YpaoS2uAVkXwRc4v6LtLSgks5cWzy9Ggq
 /32VAIUWd6tN+c5ti+BTjoXxJrg+8zzxz1QS466LBwkgJYE2BNyLC+6v0tyIfszTZTsLDe1AOJl
 YPWcofkLxJDClrmehYlTBcudf/rCEfpm92ZxgJGCcs4RarzHqSAlYxqMMhLMUbLhaEintSgWSRK
 c7CdZtykw4h2F1K51eZASy13nSd3q+J7u8aIxTBMq5BVzAir9K20dqc1MQvvJ1gC6/D6N5MvPA/
 GF9DW7D7hYmK6eJf1bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220034

The H.264 8x8 transform property is set for every H.264 encoder
session, but only the HFI 4xx packetization knows about it. On HFI 1xx
and 3xx setting it fails with -EINVAL, so venc_set_properties() fails
and H.264 encoding can't be started.

HFI 3xx firmware supports the property, pass it through. There is no
sign of HFI 1xx firmware supporting it, skip it there.

Fixes: bfee75f73c37 ("media: venus: venc: add support for V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM control")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/hfi_cmds.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/hfi_cmds.c b/drivers/media/platform/qcom/venus/hfi_cmds.c
index 3ae063094e3e..f70fb93c9cb6 100644
--- a/drivers/media/platform/qcom/venus/hfi_cmds.c
+++ b/drivers/media/platform/qcom/venus/hfi_cmds.c
@@ -1065,6 +1065,7 @@ static int pkt_session_set_property_1x(struct hfi_session_set_property_pkt *pkt,
 		break;
 	}
 	case HFI_PROPERTY_PARAM_VENC_HDR10_PQ_SEI:
+	case HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8:
 		return -ENOTSUPP;
 
 	/* FOLLOWING PROPERTIES ARE NOT IMPLEMENTED IN CORE YET */
@@ -1174,6 +1175,13 @@ pkt_session_set_property_3xx(struct hfi_session_set_property_pkt *pkt,
 		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*intra);
 		break;
 	}
+	case HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8: {
+		struct hfi_h264_8x8_transform *in = pdata, *tm = prop_data;
+
+		tm->enable_type = in->enable_type;
+		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*tm);
+		break;
+	}
 	case HFI_PROPERTY_PARAM_VDEC_CONTINUE_DATA_TRANSFER:
 		/* for 3xx fw version session_continue is used */
 		break;

-- 
2.47.3

