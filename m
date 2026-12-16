Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462924;
	b=s3+WkV+25QyKIZ5h62SbhLIqYG3E2NTYVlAkPekkQGyt+6cDP5pNli3PCLrU94yVzYz+
	 Uz17Q+0bfTj5PoQ11sO/rrpdyzamjwh4d6KRoq38UG7/twtsu8LnGDg91Y3/8LuiBV5WW
	 0aUC/w2FKgp2CY006MV0A17zzQ1f0CT+w2FGLLoCvMFJJkCQSdA8HbQ1wbKTCmCylQyQq
	 MfS/uwYypvWjxG8NSkbusaJ+65RSbK/o7bLRPRfSzzK15R8IX0qf2IDgIkmj69IzYaE9+
	 K8aDL9yYOhIqf1HijfEO8k0/1n/2uZ49MyzOgKu8yacWBDRniBpv5I0CRuZK3idD95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=VtqJG6aS3p+OVfbNqsvtMNZtjC4VmpgvOMK8+eDD34OacIK7nK2iXAGe3la33n63N9q+
	 FPNXbsCuSe81a9agMUDuM41ktdIvCp9B1sVvYoxYNWBB/HY/eoqxkaxBjXts9ySqbXuhJ
	 M7zjnnLkZHzF0jtSErX9/ouPJHv2yZRh7AQ8Dn+T11FsXMq/FkaeL6pOZ+oosVpS336L7
	 FvOZtOufdZ3Q/jt6TmXVOhMdra4ybjAPsgLjnQgQyQi9GxLfxYnA2dCV31r4P8gyCYf+c
	 odicz1utdLfOGoIF3F95ynfoaFoPb8icw4BVn7nkj7lv0WHCsBsGENp07LabvQJgIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CDE606A680
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CDE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6wEh3167136
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=Jw5Z93HLdCvafVEz
	LSFABcxwBBvcyBZ5kTs1qKliO+enQKXm3KdPwH83S8cH3JgH9zgGOiKi9rYmx9QN
	vSyesa+LInsQQXk5Op5nrUouDrlYzl/S1WmBVbWnsiW8ZmVr6nq6PZDSy4djbODG
	5rAHpmHOhyU5TxayF1rMT4UxBTNEV6pLjdEfe4V/VdnGFe0rps/zcnkYLJ/lDiaZ
	5o3HoyLf9smrLPo7D2uENfMWWyCyr5NPwIlU2LoAzMBPYyH8i6Ji1zKr9HKzAQAX
	NwrU7g2wSAgrjiXUFVj/FPTqNLZgdDoN1na2mUoGhxE3qVxDTHwDrevwnk/CZXWw
	0C4rkA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so29817085a.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462922; x=1798067722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=KMeC7MXDgcFT/3p2Iif2vupo9yEYckmgSOMGu827aE+sfnQnrh4TqAv6xc832H3DnK
         +iO1miVCy0RsjFJV1cmdcvSEM/RJTyZTwDrLk7T9Py7dgjY0gAyEK/X/0sBE/JkFslIf
         DS2oZiZvZZDwM+96BCL+6OnFwq20p+QiU2/H+3o3zMj3NdsCfH+aBRLYJyX7XQEFHIVJ
         b6Woxls7auIn+2ZfCAOw0b6XN7WR9YcpGPkTGKJbQfyxqT74U5odar9tsAVANKPsV7rs
         XW/pFFe/DEQRsexEjqIzr/OZEZ3iWKMjSSE8FO+B35wcUnkQ8iX4WbaN/Xo3HWlmafZy
         dlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462922; x=1798067722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=rZobcbeZaSBWzyR2Iw/s3aMsyyTiyRUMcyqYg9HHbK4XZEEhlZbEiHoDAkrWDdVO1+
         PKbY9RXNz9mE67QuyjJay8qCsG8vu7pqYNczrz6EMljluyEmEYRmgFQQdj1yjVWDRXeo
         ze19ngOBjUSofs7062cwKaSVMj8MGB4etOOjGA5e3IHt2KNSj1mS+mpoQZZAplXd5HoJ
         w3ShISDnPfmz6DOIzdu6hA+PchrM26UF2AfFzYkB06u94cidwNBO9+DAoautRXFf8Lc+
         8Ouxig2KkqYcyASKqQGL9lxDR38YU0hjnbgVr86M9KrbAlgHaezhlcXRsmGdxnV83fon
         en7A==
X-Gm-Message-State: AB4q+uGwYqSdxFEdl9088QhTQ4rR300xCHawpokd2eAb0j/5LrQunyyA
	zHrdqnZmVsB8XscbN2NhH8J+KYIP4ghVQjT+HVxqAANb11UCka4MBxEK8dNV0U7XWz4MycRqxBI
	auAgRveGF9FQ1HFPUBH7bGIIf+5zbgiGITbw76wg6cAPqGDzJufqAkoEtC8d3EBDHTA==
X-Gm-Gg: AZFdTZcef6ysy9yHmutHCIwgpoMNV+7NZMHxA1Kj+MBAZ0KvLU2khILSdQHK7u36AMf
	roPc6Q2S/ZC2MU17elfezBJngFZ7W+/3AdpujOMcYTYyrbDFz66gWNhWcRTid5znvadhPTlpCDf
	1Ll8BuDmWFTQJRFzZRhSPnND5dTY9s+LzwVlD7vCtWwbsZ4Uld55TXZjbbNs4gWAz0L+Wp/R06s
	4h0iT4Mr++fGSFLNhBLNN0IQHmq9RbZhAM4TzZJodJvu0g1e7sRq4skMFqKABWGzjLTieNbpOk+
	ZsXUh+7zzyWbwHX7Eay9ZvHJung7lv10AybICJxy3CVlp2/PGDifN1K9iurwGW5MwrrFDMbIaq5
	JSVro4ywJDMw2+hqmz4WrLWFgshjDB6eUR7RoJMWqWXHfKmOmOGcz0RExlWn0I8sjK4fqthvuRW
	l+4lW0K3iTCgj9fIAL/MSu0YOa8Tr48Kb+itBJ2KKBUhtnNq3UicrBsfYDmidhPv8Zo2oSrNMJ
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73450285a.31.1797462922258;
        Wed, 16 Dec 2026 15:15:22 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73445085a.31.1797462921736;
        Wed, 16 Dec 2026 15:15:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:40 +0200
Subject: [PATCH 09/27] media: iris: flush the Gen1 decoder before stopping
 the session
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
Message-Id: <20261217-iris-gen1-fixes-v1-9-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtmMi8ucCY3IkjMilyYZRjowmLOnMon2uo3T
 CG5FGSTH+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZgAKCRCLPIo+Aiko
 1ZhYCACcLo1Rnme8ZuNsl29vHqnvmaFcyBrWRRvJWcbLCCu9Vfzhh+gRZkmFyl0Zg7XWtq7ujV7
 ncnPu2kku1bD7FeKv0TjPo4fW6Dl+q2q2qlFU36hpyieu9lEH4cXQj5+P3gyEs0wCNGTzWgs2cv
 Fir8eN0DP+hiiYK5iN1I8ih7uBuZiYlt8JVbDeCvRJVJ/8EnKgaQjQgTm0h3mXxqxqKozyoRtti
 uCq5GOpA7FRDfupyfA4+wDN3nbucC3q9D/Gr7jm94zLHLwHVLwMwD3UbtpumLIWveyeuegTARYH
 rIgdpmLM06HTz5rwDK1oMCo/i1IuZ/mK1038mw+xRoEAr29D
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: BZ7d92uguILbpUM99ZUMp6VaCWPmn1AL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxfY6NIE0Q3Zy
 3UVcNQY5MJwXQ6A+szI1YQpI/Wdw8vNwW9DKaJXhMtvYMePN82q+5H6+h89onoPgbubLwGR0Ka5
 gqkmJd4PVqj2T0SmK8oM1ByKGmjG7rCWPR2NuEUweasYz2oMLp9HUOcmkbweISR2rmiXiBxLV1o
 gc6g7h512zuue4flM969KuT03lxRYHoO/NNzzxQvCn2Mf4r3Va9W+B945h5DryQZUSHK525xBBW
 2U44QoDf1GahBboNgCI4vCSTB16/vCWaJM81oz2oe58Mcou2esgDLkJ4TbwFj/Uj5Bbj6/mlu8I
 gXR4hwd4ETOXvW9UItS7h4DaIzN7Yve+L0k4qYPjhWNJt28CTd98L8c1YtyTxk36vB/uu6TkVVC
 5q7YSoKlmVaj+1S2+mOjnGSfioT1lIfnX/GHC3gmQlXc1dLlgEbAEHImCcgQ0rMFWSy+/5fLEOL
 lv1JyegO9L1BBshFKJA==
X-Proofpoint-GUID: BZ7d92uguILbpUM99ZUMp6VaCWPmn1AL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2GkOZc4qVFYB
 Zt2uCm4uDUAHbw5DUkRjdKjlgnMcfrYPtPRLhBXobbNbdgaA+ilQFfYrE5hLpjmEIGzYvLHkRoq
 KlfGLK2yUi8TscBwINtPhJH4OCxUsF4=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b8b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Decoding vp90-2-05-resize.ivf with FFmpeg on RB3 Gen2 crashes the
firmware (Err_Fatal in video_decoder.c) when the client stops
streaming. FFmpeg stops the capture queue first: the driver flushes the
output buffers and the instance drops out of STREAMING. When the output
queue is stopped next, the driver goes straight to SESSION_STOP and
RELEASE_RESOURCES, while the firmware is still holding input buffers.
It returns them in response to STOP and then dies.

Flush everything before stopping the session, as the venus driver does
whenever the output queue is stopped.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 20b1497e5bba..3b006c7d51c4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -211,6 +211,19 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, true);
 			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_ALL;
+
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
+			if (!ret) {
+				inst->flush_responses_pending++;
+				iris_wait_for_session_response(inst, true);
+			}
+
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
 			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);

-- 
2.47.3

