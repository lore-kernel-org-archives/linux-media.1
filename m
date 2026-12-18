Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594980;
	b=p+BMoeWfS052RgQ2vPAkim5vg8A/LMz8SxnSdbWxz5eG2Cwmtv6/9VX+UJz0nZm6HFW4
	 ArN/w9+b6iMXDQWHzKqb7EIGOE7ZXINwJugIm7VevWDG9E6ut/7pbpQIwPxe45P28goHW
	 Lij1EDL3HFrOd+83/ONNk96Q2W71kBBseUGgTfyhwF1PVoP/ZHnVQtNtkIX8moPUTKWSd
	 T4EgYmA4KsxDFXsgXFAqRpeu4tio/xNq4xQKZF5RT8hiCJsPxvIlCp9djJgIwvptvPzW1
	 vB4z/BAYql5cTGV3Lmh4kZOI2EP1pqPGhGCsSr6GTt5VYQbjPTNHpO71ffrqQEjW0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
	b=fEYw8cLO3+lqDx7FDSjPIiaDMPva+qy0LFUcX7OXyaEgmejcSV+P7udiYIRZER4g72he
	 8k38Ojo2oOqDw1MeXDVhyWqdHDYDEozT6tqirL3upAvr9tL5mf0ZTX94Ni/YzZ3Sf0XA/
	 Xx9/FuPN39YpPkz8vxWLrAqZjPml6fb6NGA59EliNNmuz6bB9GwQRZ//nxgxjzQ2Cil6H
	 qto0mnxkAlv7hT9nKhyh6Vy5eYBgmF+2RpdmBUPqpTp7HZq6QDcgvVsj1dmXc/XSTAohD
	 pY59Co+cp0x447TW+SZufiBXxby41OsHnxBxhFZciBriwLCfWmeGx3b51Vtd4Mms+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E3460A261F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E3460A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfvhJ1523930
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=; b=TO0kX1F8P/oQqCVD
	7QNWuBrDnshL8QgPFgdd3KN3wkQ36KZ5VJ0y2EZctxU7tq5EUiKMEXa+s2nzF5+R
	tEsGgmEV+zknKy42XJy6n68x9Ci3FiuZzukUX2Jf7K+nyHpJHqbcuHLcWFBcD1EP
	V9SKS3TFNs6ErXda9mTYwHmHyBVbFUWUyB0yBM8Wr7a80KhKc4vV1s2/XrdWaAWM
	OyvnR488oX4scYXqgto4c+KTzMqErWlqV+D7Fp3PAgCO0YWUCh3iXjdltt4V6ki5
	hMgYl1dlvDP1We+JY1HrvEK0aZ3IPctyq8ea11fzVanN6Jx7WvD1y88raapa+Fb0
	XnFBsw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so445466285a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594978; x=1798199778; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=bB5mp0cQkFlQTlDaEHXzqgivnPpUUtTmSod/oV0GgmY6KSRd4mIZtjlxSmc6uDzdm8
         Qm0o6GOoLVlQTyWxO1xH7fDShNcmd2zU9L0X2F3XOh8jr1maQqFeQWwT6ijluKqk/cP7
         D7nn+RvUeMcvjTaN0y6V9KZeLljsmjubRBpWcAR4+IRbeZbyfw01gl8YAaVOtkqbCpaV
         Zv0ZHOprHPr+QvaaifAHHQkBGh5v7pcOTNxscPh0YsWRK8QGiCjSjcetsRKX6flTc1Il
         ucSyyBJz6gHWlVQnNi05YBd9VAKXzkxEzLDozTW5jwnLEPhnUXonkQKp9bi2Dd4/WR1s
         uOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594978; x=1798199778;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=ewsLeQjfd0OfNKrGWgjSx00T6yDW/gLbyetul3jI9SCkczQa+bjXn8YpvQecUTAyBj
         Gu6B7S/zAsCd/J7gGS8UqukO6UwcbOOtK2/G3YSw5iVgSvAI6zAb2gO58WgW/jEhgfAm
         4auwaWRS6od43e5g4Pqj4RuEv0plowYafL+xgwNFFpT/L9H2zTonpxlfwYuj3lofZ9Sh
         LXOa8kp5VtlnZAoM+JiZZivdyM9R95c33wlQJT38YQbxzzj1SnPRRH1eoEO2Xt0RvevC
         h1udCfE5wUdXIGDjgNCXHZWuctXEjGzHojxnIbMWo8Srqb6a5HBpTyuAD5ensSUSp+kQ
         VoFA==
X-Gm-Message-State: AB4q+uG6vV67T+TvOmVUem+qrAdYEv6RG0Rv+JwJXmKWwx/1Rlye2Kvt
	dtqxwvrT/4gFdjWwaqPK53Z1Tl4KHyDfL6x+9SCAK+1a9369bIf28Mt0tHh1QpgyUnob0OzO59t
	6Po5i0e/UuIBjrGqt37BKcOpEc6JxuaxKWOt59gQWeFoCr5WxyPxtcOgzBe6fUYIwX7x53Yvqpg
	==
X-Gm-Gg: AZFdTZe6ESXKQtaafimQ33aiwc+NdH3iuICIoboH1gA76gt2ky2sIWZ/VZLrBWZ2GJG
	rEnDpfzQKQ58bQ3yrVHqrfHM/JVHR2j07A0ncbWJjnva3A9P2g/KisK0FFV7Bdnenf0GDgCwbLu
	2o90aXRTSLTiRO05yKoJPY6PbDDlgWXfSnNdikkBmm34YxI50ILomSYOKelHplrGiWMo1HpyaLA
	fvW6Wj5DVgxf9CCIhpM+jvrCKC/nypR7lpLIh6kGmluhSggkuSx9pI7iQCQPFbtLfJx8oUsxUA3
	tjedwZX3/H5CPm9VHne+fsoN6J0S62iWvCindTn/kngjTCNLpWJZbDadKeDJ0+Bvd1RCE0mZ9Jt
	1dpE4Yj7cjKR7Y3cwxArrlj6hmqA+7sg9nt5efCz9gNt0Rnbtucr5wg8se+mvFI301PGLT46XQa
	p3hpdHnAN8MOfQZ9gpKRH3/5FqSoCJ9nlolvYDKErRCEbdHT81uXy3ejJoUvp8P+rCPk6qqU+P
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880386585a.19.1797594978485;
        Fri, 18 Dec 2026 03:56:18 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880383285a.19.1797594977897;
        Fri, 18 Dec 2026 03:56:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:38 +0200
Subject: [PATCH v2 15/26] media: iris: fail the queues on content the
 decoder can't handle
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
Message-Id: <20261218-iris-gen1-fixes-v2-15-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i+SZGqQ53vW4WTJ//i1mTHuzy/PFMfwyKMJ5bB1lQAU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84RO5auDe6eKmvI3bynoO2r/LlaAFK+HNMx
 PqVpZnWB+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1aO6B/sGm2P/R5gdGLLKh1piFiBVfZpcgmdF6yiDdkwd/y8AucEIWUsEQxCiqVAlmCrZL81ie1v
 gjF36c6HYRpkrM/7T4Qbdh2wSQw8+lZ7rDgBqgB/YUxUuCEzdGHzLn9s+20IpDMW59t4LV5hgaI
 SM9W4I1gybhxO6AeDbH8sMGlJPaUS/2OxJCBazEom/6aGEed3W1UYXAA2P/mk/G8kuE9Go8a+e4
 wkbRBjlvR7b8sJkC6/XOH4VHAvtGS941AjmZ1ibohjjcRvSUF+zXagbDNzaEFdedwjN+gqbf+JW
 d4+rglsXhZgveaEnPfjwHqNONooArM/499Klvz0KuIpM+Wxr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f63 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: uYcGqPOy-Iyz2gSbp23ijX9ROkcf4jZI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzTaRd2ce+OoD
 QUra2tI1FF7Kkl4t4I507DtTiON4pTulV8grmpTMvnFkoryN0YzNXtzcu8GIat+Rnxh1QJLktBr
 V10Ay+B7q90dcP6qo26Q6iCWRC5gBawm4Y5XTQxmwNPvB7PF87+8QTxfCj9QrzVbk3uqudaGkj+
 3plSTacAx9yIBVFZe+JDcOgJv9btiJpx/f4JfXT83MSWm5w5lMgwBEHMgsNR78Atd3gm/NKhcDB
 wtwH73hv6k0sE0h3X3BcfLs+pTAK7UGlRUSibL0mcnQgV9A0j4ijcLiTghoVGfdU22sOkfoOGWe
 NLXMUDQYrNi/kBblwtNW1BhTFFaUce1aKeu5IJnRaiJIJoVcqLeO6nn2GCuYT+2tH1MLQCJtHVX
 vuR4oz7SMarzva3em0LIWUJ4pCzHxtlUM5wZ4cbkRAjAWpyScFjHywXkqSVBBEVa5Uv85ogj6WF
 dOwEACjrDwVGjcVhYBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3F5smXPnraIL
 mgQ5ElmRdieGOZ5y/IiKCAR0YEjyvAgjYlu1Jp5G+7aEdA7aCmKloVKUhuB5ZPHwlOd/pz0n70M
 hu6WmXKFFC2HF4g1x9NlzUNWZzvg/6M=
X-Proofpoint-GUID: uYcGqPOy-Iyz2gSbp23ijX9ROkcf4jZI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

A stream iris refuses at the sequence change, 4:2:2, 4:4:4 or 12-bit
HEVC, or interlaced H.264, can leave the client waiting for frames that
never come. The firmware reports the stream properties, the driver logs
"unsupported content" and moves the instance to the error state, but
nothing of that reaches userspace: the source change event is sent as
usual and the queues keep working. FFmpeg then waits until it times
out, on RB1 for interlaced H.264 and on RB3 Gen2 with Gen1 firmware for
the HEVC RExt streams.

Mark both vb2 queues as failed, like the session error handler does,
so that the client gets -EIO and EPOLLERR right away. A player can then
fall back to another decoder instead of stalling.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 94c40209c32a..5c39260df833 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,6 +170,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 9bd3b005b054..45440cd288e3 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -649,6 +649,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

