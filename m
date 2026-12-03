Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293349;
	b=DaG2gOutDjYBS6/6NmWGtFKmbOpFllLhHOAY3Fn1/PP7xUfUhzeQ5g56oKb56nStK99m
	 GfV3a630v5syZy1IMGFgihQI05XTizsiNAJu/Se2IWSJvmAlybjX68ti7iF1UKoM4INiw
	 3aNibXJ9z9Qswmd76GZP+E07f92CeWThtoJoMS8iYlxe/0B6roYCjza3TjenzL5zhttsP
	 R7yqtxOa/9lYs9BXSAgC7u6wajBAY/F29wU1/3rAFUvz/DTxkfoI+bSWUcXviD4glos9v
	 UjVEv+FgdEG5IpkWSFF1XNw1KI3AX1Ljr27AI4WOw27iQqPVYzHfMJjWuWYm8TQxF9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
	b=FmNitGSEbuRuZzUwinlyAep5fW04ubHI5p0hl8oXQWthUoRB2zpotBMIXdFhZSP9JiWP
	 iNwZ0ak3NA0DWny9KpFSoqwR6rlu/jmS3a5RhexBRNoUw8RFr2aMknUZ3bEW8aCHHcSyI
	 ksHc3HMxjcz6RAVjYRi84CGVYeD9nVwLRBGBoYoCbogKdG01zwJWFyqyb88KAdmgffO1H
	 JOjBxYZiOZo2zE1qMsJJFC//hcto/qMdCvqw2IEiM+F6j/g47s8SXHnO6evBtyt/nDcW4
	 uIus2JolAMrs1IQuzAPxocM+yezwVVohThHKOIt4Ul4T3Q6JK9HuGoEVeIZAi6NJPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25A8606A330
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25A8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGZWl3323983
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oHRXqiAKjRR0Z8aUzQclPN
	sBo9fMpUiduRC1RDyJLxE=; b=U82n5D7nAzGKlsEkftpxV7uUuQbym6Qjb5Go/+
	iM6cUbss3DRz+N6fdTQRGrJuUbVo9NczLqh8ap69mWf+TqPY1EYXYXCheMHiXYng
	mO71Tx9jIrLRXZ9drhGQninUFwoCF2c5pSIOGnsRx/oNbeUp2HaW+3ffgtPKjqpJ
	1Lw+GBLElKcHvKff4CGxIiECK632ZI5pTnjNP9haJ20b7yDQElqf6xzdqQl4TPpp
	MnnILg4eY8HI3U0uJVvQ5hJxSpofDSibA6pciRqBzCxH6C8cS7joULq6OEkoibVF
	fi8kJheLy1ie1dVyQRQiJ5Q3ahP15whi2wlqdqjUNSLccdZg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79b2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:22:27 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0e347ac3fso4513749a12.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293347; x=1796898147; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=Cl2gXvJuT7owt7GrDVyKH3qfEz0EOAFz3pTzExE8abNZ4MrhNiFQ5UftDDlZN2Clmf
         VACPCZ93oC2SXQgsf7q3/yxvatUi1VVYLzV6uUYxIInR+ANoa4V34Rrzqpjofcd+Cpef
         Q3qI0Hgmhs6sjFG1Al221sY+VQZ9WfmxkJRzwhUWgeC+05ItNF9X0BoNMXn4wwheko2z
         fWyxz6TRYghBTh70AKWeVBx9flZTdPy7EbsGmlEG8d6fr+ReFK3Bb2EEJXm/qs2uZNBV
         c8ozYfO4deDpTs4NDKFF6OC1+UmQJNEd37mFHMWJSh/qW7Oisp9R+yFS8YnCDFynw2ll
         5pYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293347; x=1796898147;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=0b7xLQf1r5N5LGjb5/kyQXy8MjZKD5LKPJXG2AnM2pXptCyOCUm/AITbx8/sfC2QMs
         h7RxJPzlsNDMJYsmhdJ4GxS5ZFMjRZoW1W42SjOUInITGbZ0PS5yNT2mpnpU1vTyHBFd
         u4WvQfS2xaAnqkifG97z3CCAl6N24SQPpH/R1kTcGypAsyHNnXmL3EAHHiVEk3FRQbT0
         21219b3I+uyUE/Jr06FTUNRAD5cJzzG95Ub+HiQBVoxKxvrSMatle0GtcJbS9oGt+g6J
         bHffQVIUYASA1HFoTT9GpG7TGo/+1DwkoOP1trT6K9v/2i7B7oDq2HbVwvbX1y6hr81C
         VDGQ==
X-Gm-Message-State: APuU4Z9stm0Ii+yc/hA00CFgSILAJaCYTy7Ak3UcrkWSv8UkkPq0uCIu
	5u+dIGqvIkp1F0mlQCP/Jt4xiEwGqLncX/bLNw+wsNsFQqqTNNh0XiUkEELLK/f3oGQkuJV+cC7
	bDHdnUUFbiqlxBkvCp9N7PTUUQua22tFjTgWWl74Rq02nhDCkCreWZzK4/wlfhNfsbQ==
X-Gm-Gg: AZFdTZehYiPlGSTTPnURF/TJVd++ld7Bs6MTbjdGSzMtDq/9BR5Pew5jVu3WUhXSPaR
	JQjLUyX2N2QCJ3CPfAqdNjukxrNP8kr1UotnpOwkP9LMznl3WKazOF7vG3IjRkyCdUfDFossYfx
	L7it9M2u64dgTc3AICq78cEVRBojSQuJfYk0dWEY04ccAo1QMvl7yrJwz7Qk8pFN3boD3f4CYjR
	mxMs/HzMeZnIgccvaUYJuc+OhH8cSDg+vchAmWpO4F8pUrYti+QVvQN3UC8QgnS28d2tUAs90nZ
	V44oq1S3d2cYVCR5vTalxIzZVFRtguR5lIN8aFPNNxZecz17rBcjjvFqQnp+MItdDAwZ9ZvrRti
	qNztMqkCGyT5PBDGoRdjI25z/2eDjiFWHviprA2Ec9N9/2gFNnRH/7iBPinQlnTRdg60d7OcTrQ
	g+JRD8
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252895ad.20.1796293346804;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252385ad.20.1796293346146;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:25 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH 0/4] media: iris: Fix core init failure recovery and
 iris_open error handling
Date: Thu, 03 Dec 2026 15:52:04 +0530
Message-Id: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMxCEWsC/yXMwQqDQAyE4VeRnBtwIwj1VaSH7Tq26WFXkrYI4
 ru7tsePYf6NHKZwGpqNDF91LbkiXBpKz5gfYJ2qSVrpQ+haVlPnVAxcFmSGWTGedYXz3KdOpqv
 EKEI1sBh+Q/2Pt7/9c38hvc8i7fsBqQBsNn4AAAA=
X-Change-ID: 20261130-iris-core-open-error-fixes-f6c32d92aa22
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1425;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=cZX/VQyFV6uQhLeO+Fr3ErwtWKZaR59LlrscI6+r6NA=;
 b=SGBSVCN60CLOXQbAqI3PXObXx0EaAzg3eFrx14GfXKD8o4ONSjpv1DBL7LPvBHot0+Ma2dzAP
 FUkqBivCEjrCoalLa2+X/o31YaEUo/WYv+07L7+iC00h13Ep3OHUDo7
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX+eM1cCWWBNaQ
 Wrshwx6VkthoD2N2qUg6kkCMNPoGn8K/PTw0aQBJD7Oa4TbWa5ZtESOegPzXqFlExkuBBXbaWB0
 Wtcyf0yloGBFGbxUUS+GiVuhsx/3c5GCgS7LkS9vG81HptIridOVNkyLtniHnnDLTlpAcoKjiyD
 20pDSd3aKrH5DnkeYYbwUF1EVXRqMHpwOCyOU/FisPuyV2l4Da/W/iXJlsMx5vNb6pltKoglfOo
 ZpYkwPUk5PN422LrJmxXG2ahkmi18POyrDP1yb8QUn3rMz+pcv3i4pLO/whpGVaU8zNgRX+gP1P
 h9JWkv5XSnGHOLmpuh0d9FsEBnkKURhRJeE3FcMTKcdKokFn8zUPG7R9CBs/RFF2EfMEUfqa/af
 1Q2zvVIV326NX8uAgvxyzlS35sPjRhnzPss8dX8PdDnrs/7uE9Ze1OUEGqdPZaBUwMZlItyaEO5
 3L2jQPN47Sg3V6b5AyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX8EMQmPgkPU/T
 L+8mWs0LYSz2eMY/2xVJIXGllSM1yICv0fzuBOQXxKz3gswmHDTXn7oCmpnR7rhV2+FzHs4vQ6f
 buH3pGqhq5zIB/TJ5pWx5FEYQqw9E8M=
X-Proofpoint-ORIG-GUID: XJgxp85lhe1lFJvlbwYdKOfeW84tfNDA
X-Proofpoint-GUID: XJgxp85lhe1lFJvlbwYdKOfeW84tfNDA
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1142e3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VtsdGAVJt_niEtcScVAA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

This series fixes a few issues in the iris driver when the core is
brought up and an instance is created in open.

 1. Tear the core down when the firmware does not become ready in time,
    so the next open starts from a clean state.
 2. Fix a NULL dereference and memory leaks on the iris_open error
    paths.
 3. Return the real error when the m2m setup in iris_open fails.
 4. Drop duplicate defines.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Gourav Kumar (4):
      media: iris: Tear the core down when the firmware does not become ready
      media: iris: Fix NULL dereference and leaks in the iris_open error handling
      media: iris: Return the real error when the m2m setup in iris_open fails
      media: iris: Drop duplicate defines

 drivers/media/platform/qcom/iris/iris_buffer.c     |  3 ---
 drivers/media/platform/qcom/iris/iris_core.c       |  6 +++++-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 ++
 drivers/media/platform/qcom/iris/iris_venc.c       |  5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c       | 17 +++++++++--------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  6 ------
 6 files changed, 17 insertions(+), 22 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261130-iris-core-open-error-fixes-f6c32d92aa22

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>

