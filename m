Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908759;
	b=Xwni7heEkJM/oJSiZVy9i7SNr/KA3HN/pX9rZmBHiVGOKnNEpqlIS0XKVfyicXG4xrKH
	 OBO+SQQ5QxiUOggbekj6EXAAO0en0MY2Jc2GKtFnolBtAgAOKxtZQ+lhMEmJOdihFyfTQ
	 UWO+y4oZLQfBxouOqt2nBh6ODKwO4MVTiCIEdusn9NXbXQLqDZeFRSwE4Z3eXfz0mkZ6J
	 mud3ICc1YxI5TKnb/zaRWvyasfgqAwWQ7bTE6wnLaCJQiUZ40bJCUHKk/WKkI/8XDDRXc
	 ILNo3KPLUj+v0sleRaGi+7858FjcOxVPm6+pqvHdwdOtG23eJOOI9MUylFTdaUb4Xjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
	b=AKsHVsddzjKRl+voz9ZUyjJS6zTeoYM0OCs7bM4PYDtVAGfRcyoP314sOpzry9mZkRN3
	 2waie11JXikj+kLcLZLN9Ar1Ic2M+moDjUiPei7GR1zLppVfpMBqIQzCZnzchoAXH8ZVy
	 c2KVmRDOAGeUIBbUBAOAfuG0KJOwsoZ3pLuxiKrxw3fEbAer211JBXldo7wZEtNkQw+oT
	 6mZDiNJy/+Rk/iqBRUEqIYXZDcByiVg3xsccHvoNhpbcVCJ+ALFyE1zAn/CGmvCW1RsJj
	 A2t5KYAsg4cdZmRXN9uAPs/ZLhLnfEo/HqxN68iRJSiFtyIavHWO8bqP5W2FTFIq7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtESsFMb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVyw+MZo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149A7606A6A9
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 149A7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtESsFMb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVyw+MZo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0jsqn509322
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=; b=FtESsFMbC377do6W
	1B2zCWGNKJChq3u01BMRKO9QQVOG+O7npwIRFszMxjshccXhI2aWHURH6h/QrYuL
	6MTYWlftNh0Ixj/pnlSmYX+8YG4ntg58VFw2BbKz3rebZ8y3iVpMK+IzcNI+zTYd
	C5aDJWXU8OA5kOfQDnPN2fR/etd36wsSddeGIwuwHTY6zO9rwYBb2+AgpS2+NT8w
	D6EJRBRoCujFWRZATz12bZsd4+R/sIiDkllUN/yt18tJNClXo/jXMWhJi51ErkSr
	3byV73Tk070Qmhybm5DH6EW5HB4RBl2Ljl1KihhzFiJwiNV/+haIimDhiNrQ7VJE
	onHPzg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnguvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:05:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75e01so40149685a.3
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908756; x=1798513556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
        b=FVyw+MZowzHoxdxAWKR5j9671/o8+nVS3yRtSViieJ/Qr5oPdD9OGxbX3Jwi4QY513
         rNIfMhziWPbyZYW6yvcRMRlm8pk6PAZqQbFbLTzMLjLOfiwoK2BV7+yePEcZWcUZv3Vc
         0wEFIn169hVts9ka8hX9i0CJeIX/ncLfwHCMayJxiGylGMmpENGJ1/OdJO8ffQ3NtSmT
         tpXHn3/bfwVxGNfMtAJPyLc1ggijTtBp4PAHajq0axlcyICPcs+91c2CuxxL4nhgYNxa
         kMS4C4gmshgB6QZeNcqBA4fOXcrCAO4EofKKjEQdoxpXOshPiN5dqPeYmEAcH1vF/nws
         GAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908756; x=1798513556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
        b=Xx2r1yuyM1fTRoeK9oc4YXVgo6cAsB4LvqUOY2ikjsT0IPXgH8KEyE2bWvQs80iqKa
         YxxNaBFMvH2EwDk5/qwDQ7PChelxWmjrTA0A2KKyJhNim10TNE3SEwFpy+w5JJf0ZFa6
         QpDD7+zeKbLcAk6CZKAUc6uEf3vlykulaJ0Pj8SKYH0650p3pHKOI33ofB51cm8Hujg9
         Y4i5VPMz88eddSarH2dWNdmRxewH9Imw4IbRMBiMgMSNjUtW8oJGNpCJoASNMTSKJ7ik
         BCJA9MSG6D0j5cvmU9t4wzqdz/NPlEJgb+ZlZ9zWMxOsdzUU0TPaEjth08WNbpHmh04h
         pW+g==
X-Gm-Message-State: AB4q+uE4Ig/EIrjnhUtWnCroKJcRY4Wzo1Tst1jXEy52OqdHXLx375xn
	F0PSTCUAWHCMc6nd1MJk4lbR3GnUUOgtkTpTmu9YxV4GD+bXOqAXOCJ/2ANCfPBVmHVNTQVqAg/
	T+9WyutlF5QhezS+6EtnzI4FMIU1XNQQq9MNblULJBpHSU476z61p9/nPHlqkWWNNHg==
X-Gm-Gg: AZFdTZfWuX2Etux3VgFoGK0Ca0P6CNQ2dkJj7JK1XQ+zkrnbiqoGWpjRICqKdvPPx29
	3sDy1JMdzxKtSyhRuTkOyLz2M52hBTuMDYdjP6ZESLbk0fRc48kd44NvNEL8onUWQQKb0zgqZ90
	WBU/hSRaCgIa76LmUQA8RyX4/vA2xi7J93BrxU7jdGJkYpclo6Gp0AnKf5wGYewp3keUzELkbqz
	tXDyf0r+2UHXUwKWx7bmQpcCcerynONKbznxP9kKqBDcPLUsKgR4kU+1+uROhk5ZTmF4PDdX+/K
	TxT8GTbejottMde3S55hCwj3+MrZ1x4c0iom0LrFVRHXPoPnzqcMQ+xip3B421smpJNhUOFB51F
	ofdD47jGeH3/wtDN64aHnWhibGrKhr4eJGqGKYOoVPK1BPk8uJxTGJ8cQeW/fcMtouIkfde4iFz
	IVzFXDSKgmuVNV7j6y1P8QpSHh6h8ABU/LJ9ZzObr7vrbWO5klMQU6ZeUHSzHa4zBskBPWi0rw
X-Received: by 2002:a05:620a:4084:b0:954:778b:dbb8 with SMTP id af79cd13be357-9562e5cf5f9mr97546585a.62.1797908756228;
        Mon, 21 Dec 2026 19:05:56 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:954:778b:dbb8 with SMTP id af79cd13be357-9562e5cf5f9mr97541485a.62.1797908755621;
        Mon, 21 Dec 2026 19:05:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:35 +0200
Subject: [PATCH v2 3/7] media: venus: vdec: track the OPB size per HFI
 buffer type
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
Message-Id: <20261222-venus-8996-v2-3-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2721;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2XuBdxjEVQDllDGz/HsRpfAiPdS31f3hYTMZvnzl5Lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekDb/Q44MZtiVyxWZou016l5B8Gx00z3P5Am
 9WmuYys5b2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpAwAKCRCLPIo+Aiko
 1QoeB/9VfQvaB9yXXSs5muq7M94DO92JgCxWiJME0BKAtF6P2pPgR3eur0HecSLbjPSUYjovCq0
 ZyfBE3xElO6HNUYvh9UsXyrcp0eFSfXyqP602xlUm7OzoWi6sHBy4JdAa8RLWy5q4umLDTe+dvg
 zCgR9z1MqqXBAlnpmAWAiUX1k8ph8YrPoUhEk19QHjWjgPYge3+0oS4TtbeOh09USGlCg70TGIa
 ILG5bFamJ024GRcl7HCpOkrbZ9Aeo2ZOXZqfpnQkBKOYEc9qAQ/OossYAG7HzH74RZVagIGyAEi
 nsX03LD5fVYuk8KkTmKFjIb7LvkEwhJ5FPLz7hT6/vUSaD5G
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: NinmrEsMG9pS05y9QkqBSgH2zR_Qgu2k
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29e915 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=o0UZF9YD7MhAr3eeQVEA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXxiQfMEwnqkV9
 +r1z2/OCaLlcxolpsO+wcfelj+oxvQKsOUAaqsFVuDMZDfpGGunmud/DHAuFw/GmJPAy6B+dMJD
 EVg/ur7hP5xH6PeRzIGC+StdZc8Lsfo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX+maBbD84O/ax
 0ilwd9NM/r9K3x/ZHyBqFesjRVxNFMk+bURp6N0vlqsir4NKHQWbO1T5xbmsEUi7K2UIqW4BKqz
 GP1P1hvMhuUxRKRpdxjt9QrkvTHmIltrYUalHPflguqpJBM8rruj52b83/RErBeEjsIkZm08Y3i
 ssyjIp34rwjkirfDc3fjrYJxaVj3DfJ4Ibo0vOdxPKGNsK86ReDzEotVkoTTTdFG54MjdcEXKgK
 B0OAoqLaORQhvuHgLyItaFLRAtmNesrKlMaGMd3IyHJv5M1bbR/Ec0uBTkODbt+G/4EqGncAthR
 E8eZ3G/2TQ8VYxq0joD1RPLWKmL53olERUIlXwIFd2EjVeQd9U7wfdesdaKWW/2ICDcIlqJSlLn
 VDUEt4oMoOb9oO5124ouqQq/zoEI/K1CxbQc8DnF2FHfehYn+Dl3Z4P9kWwEU2hybYTSjbudDws
 6n2VnxB8DCCtaLsBIVw==
X-Proofpoint-GUID: NinmrEsMG9pS05y9QkqBSgH2zR_Qgu2k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

Decoding a VP9 stream that changes resolution mid-stream fails as soon as
the resolution shrinks: every VIDIOC_QBUF on the CAPTURE queue returns
-EINVAL, GStreamer gives up with "Failed to allocate required memory" and
the stream stops.

The CAPTURE queue exposes the output picture buffer (OPB).  Which HFI
buffer carries the OPB depends on whether the decoder runs in multi-stream
mode: with a UBWC DPB the OPB is HFI_BUFFER_OUTPUT2 and the DPB is
HFI_BUFFER_OUTPUT, otherwise the OPB is HFI_BUFFER_OUTPUT.
venus_helper_get_opb_size() follows inst->opb_buftype and returns
inst->output2_buf_size or inst->output_buf_size accordingly, and
venus_helper_vb2_buf_prepare() rejects every CAPTURE buffer smaller than
the value it returns.

vdec_queue_setup() however always stored the size computed for the new
resolution in inst->output_buf_size.  When the OPB is OUTPUT2 that write
lands in the DPB slot instead, so the size the new buffers are validated
against is the one vdec_output_conf() computed for the previous
resolution - at VIDIOC_REQBUFS and VIDIOC_QBUF time vdec_output_conf()
has not yet run for the new one.  On a shrinking resolution change the
stale size is larger than the buffers just allocated and all of them are
rejected.

Store the computed size in the field venus_helper_get_opb_size() reads.

Venus 1xx/3xx select a UBWC DPB only above 1920x1088, so there only
streams crossing that boundary downwards are affected.  Venus 4xx/6xx
always use a UBWC DPB and are affected by every resolution change.

Tested with the fluster VP9-TEST-VECTORS resize vectors, GStreamer-VP9-V4L2
decoder.  On DB820c (MSM8996) 12/52 -> 26/52 vectors pass, on RB3 (SDM845)
0/62 -> 36/62, with no vector regressing on either board.

Fixes: f012b23d64e9 ("media: venus: implementing multi-stream support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 0ad2ea719f8e..c1d508c3525f 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -1009,7 +1009,10 @@ static int vdec_queue_setup(struct vb2_queue *q,
 		sizes[0] = venus_helper_get_framesz(inst->fmt_cap->pixfmt,
 						    inst->width,
 						    inst->height);
-		inst->output_buf_size = sizes[0];
+		if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+			inst->output2_buf_size = sizes[0];
+		else
+			inst->output_buf_size = sizes[0];
 		*num_buffers = max(*num_buffers, out_num);
 		inst->num_output_bufs = *num_buffers;
 

-- 
2.47.3

