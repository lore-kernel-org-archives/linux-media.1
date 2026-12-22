Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908763;
	b=PPGiRcSuSEIU0TQsjC+WVa8niu5GZRlmVBU9FY9NwmAbMh0H/2yWLHTGiVliDPo+R2dW
	 dL/W7mbvYoq3MOP+sL9BOtUTQhzQg+y5Md6aAVQS2Xe/BUJt5AO7rMvlRQ+e9I5qi0bMa
	 k79IRT8Jo+1Tv/7RQSsa7oU5FFCZL+O8/J9tovWE+X7yBj3XTgzujBvzZDpgHQPZ2pX25
	 UxfsA9BAMfJbgjZb2wNM6zdm57pMJGQf7PrwF2JuM4xM6v0DwrgsKtM+1p6raxEWwnK/A
	 u61b2UztE1XINx0TSPMBaARd3YMbIR19gFOnsrq116BtqQFVQYgFHr+RZigrnntk84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
	b=FzyKd7HSHhR063OAgHW0x2P8UFThXC07wtH9g+92n41Ctu4HINtMi57C1oCPvD2Bp6sM
	 BVGc5lT0laLHXa4RJFyFK3taSvpwPXprvOl8NexzRvmEDR4yTMSGll6xcg4GrWbJTQi+f
	 RRejk36qwrxnCe1J3nTWBNYRrbV9VGXJXgRMp/sMKBa7ecKUycBytzrz5gywXhdUWSjCy
	 RGzbDW49sNz772rg2HmAC+rUaIimpsK5AuKHYs8BYa9WERKYrtDeLtVUU8qRghwaUCjxN
	 U5+9Wfp/qlEBAwwx2lQSKWsa8So+fhecb23pHqLc0s96XnOH3BEWt1If7IZ9kZX/3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cVu/I63p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F9B606A698
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F9B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVu/I63p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k2Ru509977
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=; b=cVu/I63pFQEgiQce
	DQiAvYh8Owls1/+D0Ai36oFJdZlNA/LJjpCEeuTWrmPxhRMNLeRCOKrWKxIoA34p
	/ibtoWmB6qIOHfsqNNElLsRT7RtxHZIhWXgYi8yhfSmD/ZQvF1dfk+f+SLFqZ4hj
	QGvGWXEn9bxpyZF3VasIbfhLzH7/cav8EWh55lyA9IGiuaOUSowjheLO1yn5m9Qs
	lc0ADRAXbnc6WQDK2i6SwJXUdt6vcUXAa8upfVxuokIH6w7vSmNZrr+FbQ/hD6WW
	6kkNJOP9rOD+TeK40OlI8kvynQlS3486ryltFynJXATajxKuekotG0HRwZk4ocnH
	JKdlBg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnguw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9547fb7cacbso67929985a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908761; x=1798513561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=UewLJ6aMMkFH3qnzQF2iQsZ9l/G/angBROdoCn39TGrQrwGBnnQbVTVduVowV82fEp
         ugSe+3TKcwSQILQ0V5wLiHCkWmI1KKQKJc1++JIgPRkbEVaiqG9SKdOLWePJOaPO+11S
         4Tx9orT9yMrCEcvzIQ0fMu73XE2lu5w9d4Zs89f6ANtVxTN9AB6xzBXTVcCYkyHlVqfy
         J42qgAAA4s9cJRs70RdB0lGVo5qiUtyob8AjoVg8zrUzZuA8laf/U2yTK0yQMg5bxZeV
         6mPMeUkQR15rz7ATJp4vd8nAXAJoahKzRsVqmbWjH9gFRLgURiEv+r1nbN1sF2pEcpRD
         cKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908761; x=1798513561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=f6n8Bl+FAHEbjBxH/YQh/xbUUxdoP8sTbuUsEJCyJSznyGAnb46IEQBIAn5MlmOLJ3
         RBdYd8N6U3QelXm7o+MBkgdcgycm0m4MBxzOBFyg0xXe1aN7ttpZ2VpW3rTNk4L3o9be
         oqf5VIOn92Ck2haO7qi+rWsc7cy9u49kBtN1Om7aGweHfZYJ+st/buj4tnlNBHFPqti1
         259m0xEn2hqR0ON4vUCC9KaxzzCkxKBCjjv4xIxz9BHRh5AIJx9Lsl+4bE8gqSuFvPhp
         xzMUqKp88/fzHa3UaiEOgIxCa1C5G6b21oKODItB+elJiDGzCRtD/qY2pr6DHyI9U1I+
         02dQ==
X-Gm-Message-State: AB4q+uEcwcrtAf5qBcS+uChheZmQqleU5SiysvtaWITICuoIifElTOHR
	mhvaQUMZeT7xRLb3CatwOA8FmVPJoa9l2JFSED6lh+YafGFptHbwmkZgrJzp9xdK3zknDFlFo2b
	+rPgIylr+nJnouQvOP4CODbp92cxAVKlGyS7nHESzN7r7J7QKWe7rNshJtD/RxCVNJw==
X-Gm-Gg: AZFdTZfMqy+aRBrFfC6t9xXGXBf+g+ft7yyPR7HY/BxIdRtQDwn2f6aMlzUCiIEQXIV
	cHXahWgy+ztjpiHDxwD10DbZhaFw6nmsT1nbwKr8ZeyOTukMds2uF/0PlA7NzEqCwQvXen3zEX9
	WZmdy5rKzylk4TTLE1/Vm0dv1R9hBvNfbD1/+/rUwVQwXut6N6vM2Hmt4hpAOeZ8pLI3Q3Pyp+9
	8XgCINCUCVtt8FVekUXVn79h0HODw2C+KobppfyB5UhZZA2T0sA5aiVQedNsKYuhspjAUsHpPu5
	narGDx2GKy5qGAu3arbOv6Sqc+qRWLRCuWytPy45tIFCWX2p+jt6UvHsH6krElS6ENAboPiPVn7
	IZaDYL5Ag0YuHSMp9d8MB9jsqn1JRdqCm3oezn8VLvi82QFoElS4sxBeDmDCgGKDUED9Zyzxd4v
	cqOADDik0RtLUddnzK/USbxlCEbZQR6hgrnhHtrq568kibS13aKfi0RIwrmlLPoE/6bRaQqOuU
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103089485a.4.1797908761121;
        Mon, 21 Dec 2026 19:06:01 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103085285a.4.1797908760590;
        Mon, 21 Dec 2026 19:06:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:37 +0200
Subject: [PATCH v2 5/7] media: venus: vdec: stay in split mode once a
 session has entered it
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
Message-Id: <20261222-venus-8996-v2-5-08c60b614b83@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1870;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UFWLfDS4ES8ytUKN1julZoJf6pRoId41MdM3hUAB8WQ=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsp6QSg7i58uu2GLLgojcuHL7gTIb6uwdyJMTFIz0GyqmWKj
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKekEAAoJEIs8ij4CKSjVTgAH/jlv
 g3HbIzlPmFXQ1bzKqz8gQeNtuL7Q5zJpmSVutGz+DliC8zRkGVbV23bs4YlgRd9HozhsDb74GRA
 +zCXi2V/vDPQ25QfKCW11oqRNOYEegMHG7qz/At+UhSU3PVOVNbZ935/ML0v5wCj9v+VVSDJvsU
 mnW/5NQbExZBr1gOmpmrGpXjxz6MV/v1FL+XcrUUXu+Fm4xtsBKF6yV2sOHDkuSvvYgcc0gRkYI
 AETdoDXvec+vqxV3NqTQckuKrzZ3qozWt6DaFjlViRh7fO94lLwdJ6XENB37mXKXT4wq+YUDbuZ
 9CeQ0F8Qq+OTpvER9qiZkaKTnw5RHHgDhSw4UTM=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: vAGG-GY8qm2kDTcduZnw8PyU_-Th4sGL
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b29e91a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=u1_7pvm1po45IwlhK90A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXw5ShrwE8+kTb
 nNBQiBwM7f0z1o9W2XobUEb8GEeF/73Smm8Mdf1fvCzLj58iAqnC3bkDvxe+ByKPSoU3MKQJ2Kt
 SgT1EIKH48lwfA92A6HX2XV2CMN+QdE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX/u8NJsA9owS9
 ns0P5tPlHdocX26uAyEMw2iRtFY5CUsFUW4oLimLfTv11y9lX6aFFTEZATofeFaPQU6dfqx727h
 P839BLSUC/pwbXkCCNX2AqQ4E4Bx6gA4Ac3F5eyo4R+0xE66bxjK7A33O4J7GJqxU7KR37Taqda
 aKjXug12mCu1/yZr8CAomOl1IbU2iHBbAYCcrzRrUDoyCe6kZj1xigOj1DIOlVkcayOx35K9rFN
 qEJUmhnDVwPTgjxHGEWAoNTY2tcmgZhLadm8soS8SvK+L1MyRXKt5kZ4TeKhpZXhb809WenIB0N
 1daIaQLcqC5caBSJJ8UxkfzWiy5AG5dFlakNma/SQG2c+YKnAbU7YdrXXqs1Ymw3uoNb68K07H6
 F9pBohqcNjFaLe1FyqOroooP/fc9IFov/C9wbxcDWjfubGUjnk568nFSf0COUeSg2lKDBNiLvJU
 O7mxw/CcKRypgC6o9rQ==
X-Proofpoint-GUID: vAGG-GY8qm2kDTcduZnw8PyU_-Th4sGL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

On Venus 3xx the decoder only uses split mode, with a UBWC DPB on
OUTPUT and the linear frames on OUTPUT2, above 1080p. A stream whose
resolution crosses that threshold therefore leaves split mode when it
shrinks and re-enters it when it grows again. The VP9 resize vectors
(vp90-2-14-resize-*fp-tiles*) switch between 432x240 and 4096x2304 that
way several times per stream.

The firmware does not survive re-entering split mode within a session.
Its two-stage lockstep pipeline is not re-armed: it reports a NULL VPP
frame info and starts VPP on the poison handle 0xdeaddead, after which
the decode either fails or the firmware writes to IOVA 0 and triggers
an SMMU fault.

Once a session has used OUTPUT2, keep it in split mode for the rest of
its life. The smaller resolutions decode fine that way. On MSM8996 this
makes 24 more fluster VP9 vectors pass, with no change in the H.264,
HEVC, VP8 and MPEG-2 results. Always using split mode instead is not
an option, as it breaks field and MBAFF H.264 streams.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index c012f550cd31..5116eecc8573 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -792,6 +792,13 @@ static int vdec_output_conf(struct venus_inst *inst)
 	if (width > 1920 && height > ALIGN(1080, 32))
 		ubwc = true;
 
+	/*
+	 * The firmware cannot re-enter split mode within a session once
+	 * OUTPUT2 was disabled.
+	 */
+	if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+		ubwc = true;
+
 	/* For Venus v4/v6 UBWC format is mandatory */
 	if (IS_V4(core) || IS_V6(core))
 		ubwc = true;

-- 
2.47.3

