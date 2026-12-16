Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462960;
	b=ntXTiPZHTE/NyhFkZosAuPaY+DvzM0WbAFtMf6FQuT3x/LJ43js5ewtslG28ZpFVdTT6
	 M910otxjnUId3NBcczmDWzZIpBkUewgg09qVJZzDYJWrvdpTFXLGIWV3HYNRhYKtSkar1
	 0fyVjU4Gr0AlqYqpYJhZI4139fls/i+bD0WuEqOrsf2Jl2U/qJxX2GCXEHD9sMCShucYP
	 UrAfBzGcOJdzUjscDmZuEd1zgU8vt+76S+9eS6jmg3ycUj4dv0Knnf/cVanU0hw/VkdMO
	 omgU+MCmjHc0jgdCTEtvo73UgokeK0wNVA/DbTsC00J+xWEDVwIoaHSNN+2GXbMWmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
	b=WXKrA/JmwqCHECfTIBwRnjUqjm27FQP7NWW/cVKkJ9LzpuBc4nzcxd3lsQEgccC+FJrP
	 EOdRel4ZKjUBbgzeD7STOatWAPpTKXa6zdiRnJaYR5sQoUWGxMGGxHLWNe9Coeyeo8+H6
	 Bt+XCTBSBEAP3lpi/gOjsWxpDpiqzAfbsbVpPbAdAmMkS0Z/XP38WZ2qsyBbT7GY1jB/b
	 yq/lqaNRz67V30pFOmHFintRxa15yqfWmEsoBWMIjptghJF+4Nzh9fXOFQ7JV80cpYUB+
	 +xRFyEPO7Ss17h24z8jshxYOnxPotmvindhsUeZfijbnah4ek94KnA2Mw7R5AT713YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDIMrC+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E246606A6A5
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E246606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDIMrC+g
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6kpj855418
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=; b=R9z6n6CMVennaR/y
	iHzTQNUKfadQBLQWvlScmi4KkdtxUXvi0Pc7gItnIeEUtPBji6jpAVmWSWeDPQ2p
	kfsIUwU6zcllStqdbc78JWBMEXSa9G1ac+Zk6LJTIHJnNIiBHUEbmz6WZ2bCSlAV
	Hzj59NumXwuLTvDJ7dyxP5lvEI0M6Cxs+Q1KEV0uxODkAKYaMwh9LWIVGzzNdn3U
	IGWyH4TQjELl+dMM3HYhS77OLF6f6NYBvilOKQg06g1TUTJhB/CDgYvUbU8onm2z
	kB/mm+LeFb7j/Q/t8Ktrv7937PLj57uNemosZTjpfPFbHGMfCYAdvLF7wwt7gAMn
	PfRAlg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so37909785a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462959; x=1798067759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=IDIMrC+ghi8tYyKapatsRZXpTOAORhf7gyDlbA2cQ/oohFKQWcU8m4P7zDUvhzldpD
         3gML69gLLx6mD5f0u4g8fuwdZPSfI/1mD+uRn98syDRlWDJpF+LR27tV4VIGfpqqgQC1
         oO+zu6PvdrrfPm0v+RvKmsum0ZteMHac7RpP8tDcxogrLOaA9kW0ql+0bflZFRDtuSiD
         H6FJ7q40lJRdSwifj5iYDVe0A3Me35JE21GuaTr2Rg8c8g68nZlhhRkOQeDCt6ynubVs
         R+xDEWQWKIDOOQcKXYl1WfV1nIfLekDvClejjvggOPDwEwAzKchfKS3YdjeY4KH1uXQU
         fs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462959; x=1798067759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=d1AfVhUuIkOEe8CAGRazbDdrLAXGL0irQ8T85BHG12iiE7SbMc5zGLRFRwrXQA1Il2
         b8j7nxoZfo8Wfl4PpRrwmJ4hPHulw78A2Fzt67ER7Vx7lYPia2dufYAxf+bXswlLvxgR
         RK+EkvgX+SrQlEZ2J7R0Z8ktv9LJ6W+RMd0MHT1ZTe0UywOz+E5AfmYL7hkz0ojtfpUP
         /XgQ8hwnYjGZVjEXD08b9977TI2+fTzn4P0EBTTVzXfKppJHVO7MGAcn+74/++u3b4/l
         BtRv47xvb5ZxqjtaZ0bIfWrfCh0pyQAf2BZ4c0BmvY4R3mMDj6ktgCZLRULc8hzWtTrp
         LBLQ==
X-Gm-Message-State: AB4q+uHzJxMh/X4XBDh62brP+Vkoj9nKpV5SqPtd4n1GvOQLzgUFQqDB
	D07Ms0S3+os9Tjd8qQVfLSDysnHVtxmfLp5F5e4nQctsjGY2ll2ZxOBTyo8z5Kznt2hYLohAVrs
	DOMZM+ZjckjaEPgnLgNZqmCMIWD4qJRSOv3VNGG3qBgUL7ASjbuCcdphlk5KzyY2SbA==
X-Gm-Gg: AZFdTZeERLmDL3SuLLtGrQK6ZA+q0RQ3shwHIhqfVMonto/H8iHPYDDRLzI01r2aViH
	4oBSkek9977aq7HdlRp6uXgFbeX+TdXlKRmFPPh/klXNK+j1ISMRZrHaml4kAFpNuMa/p8GZXPv
	jtkCn/IdsLiRW5LHFHsAs3UO+feZHN5pZ+RGAzmv6pN/IOwrP+ibQLtWqOXQrNogrg8TSf8BR8v
	0OXZL2t7rQhi98LEzWjwvWTLdP6W9ivBMnWhPM3TsgobcHR/fn4r7xwyl9qGEH/sqIy6suRO+dc
	5Ootad3ROjsIbWsA5XkM2ucahl5H9s7SwpC7Wm1DgnNlAdY7HAst5kKwFoS0Ywcdgbekd6lhPuX
	iBSOMNF4Fajm2Yu+BxED3Y1ScAaBjas8X/o5g9mOJC6LQA55Fm2pLGHWreVGTOcTnun0ktbEWCR
	mUGLh/IFpHOCO8HEMLP0iAZH30uefRc+vZqZMRMRQAUhb6PUSyrB/FJbISm35KyFd2LpFO89K5
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80924085a.23.1797462958543;
        Wed, 16 Dec 2026 15:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80914885a.23.1797462957927;
        Wed, 16 Dec 2026 15:15:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:56 +0200
Subject: [PATCH 25/27] media: iris: ignore Gen1 flush returns that carry no
 buffer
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
Message-Id: <20261217-iris-gen1-fixes-v1-25-8ee658176c5f@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NyvxqsKF2WyyuemsGsaDqh9dPJZ317B5GHNlS+jsRsU=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydMmH1ogjzctXl+6YW63+q8btAE/90+QTnMeipTcVS
 c9fy76qk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATCW1h/836++0D60faIfba
 637fSxALYuiP/dzgUDt95bJ6Fiap7y/N86KtG2eXW6bLGYbembXs4r/L9qHHrvUvbv/MFvH04Ow
 17hlLbrQY3LRXyHQM63G4XJHT+2NC6GWPww458es6P9U4/MtcunsLg5C99QM50zOS/1bWajMXGH
 ab6p5zN9u5WtKLfXthSdMP489Tgtw27NY0Pd1bXJnPfUJcsncOUwv7gtP/0sr1pDzm7alsfH3un
 Ep184onmUK/662Edq3+8FtUiiGyomf/mt6Ji8snpRtXa03ZvU3czI7lkj77v4U+L6YzX3/qphyz
 04Errau+QuSS2s24W61/JlrEv7zG+XS+TDGvff/G6pYkAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: M-XRvYCzJ7cD_pkmww9waZYh8bK9L7PI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzCHe5EAx1CCq
 e/bv9iFUWo2klCOvMMdAiGIO8azq6gsOH60HjGYL6L7KZbdjCxn3+q6DRx7RO5H4pMwKMJF2nJy
 n44D4mCtUq4sVWPzKVB3WLmyw8/7OG4=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231baf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7Zjl60GyIZZB
 NfuE/UBRV+aSkRRPMtViXL/wkR2vqkDrfEMtrxH71MQ/oKxvaAsKo1ZNTWTCAj9Cmrtf092nybO
 MKsk/XDgsuPJw2dNFPTddWW00++NjHMGhMhkZDldtc5Y8g9APmzdUk+SEv6n+nIeZWtIq+fISfd
 uWMEdD9aQJlSz5HPOokHraQ0KFFrviD2mkNC5EmRCwADkZXuMTqW6T2XVqekZSoJHEWOwkk658p
 kAqOO+PQOudwpSf51Bz2zjDAQegJmGdLtEUE69SwtlFjQ6xYqE+lW1qdSnyYAKMTHY/FMzBO5+4
 LBc56cSW/iOcSJMKHdd2Hlr/knM3k0amS6weUIFhC+XJOTAE+gXVms9pEZN6gMQK6nsyWboN9jf
 Y3q360Kx2lHI4aUA/gOmMJxO8kidoZ/rrvJ0AschD7ORUiy1UN47d2QFkAnOD2HWSQ8vMkI83r5
 C7EJ87l2ZhrvMXpfwEA==
X-Proofpoint-ORIG-GUID: M-XRvYCzJ7cD_pkmww9waZYh8bK9L7PI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the Gen1 firmware is flushed while it holds a decoded frame but no
capture buffer, it returns the frame with a zero buffer address. iris
finds no matching buffer and moves the instance to the error state, so
the teardown fails with "error in ftb done". There is nothing to
complete for such a return; ignore it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index c8b6e198a386..256bf720cf06 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -451,6 +451,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		iris_inst_sub_state_change_drain_last(inst);
 	}
 
+	/* the firmware returns frames it had no buffer for when flushed */
+	if (inst->domain == DECODER && !uncom_pkt->packet_buffer && inst->flush_responses_pending)
+		return;
+
 	if (iris_split_mode_enabled(inst) && inst->domain == DECODER &&
 	    uncom_pkt->stream_id == 0) {
 		buffers = &inst->buffers[BUF_DPB];

-- 
2.47.3

