Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595000;
	b=NQLmfFcKS+3ZSatb0SexyR+mWpt0vGs1c/ZSfQ/LfZ4EhcRP4Pen4/lh7uq0rWlLXJcF
	 hP9G5yl35N3SZB6eC+F9GFVae6OWhrEhKENhz+ZMtHv3K5b+3OJzLecGdYwPXx8cwG1Fi
	 JllPJkdcs5S6VaVNDHEmslJow5MtJg4PHKjmUc+v5IXQrNLqgEqkua60RmznpqzZVvEcB
	 JQ8f1DG4p8/p+k0MCiRszgKPJq4wi2wIITt+CQau4lF28+0hKgB9G/wv8TCYy2ZWftdGy
	 QUn/QHLizESfb/9ZM2EpZK6wm3iLCT0Xs+vAilk3xVojNDG/RE9bURQgfwOmiqsPlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
	b=48VmyHda10Me0H/D7dsoGd28JG3FxvRphv0p0Jc0SwX2B4TlXRYrTkA4jg/vVpSHeG6O
	 wFksBROiemF/L/ghdaAIR+Idxvm7ZMoOk7eWNq/u9koM2tQ61hO8jXLTXqDobnf6+3ihm
	 BBPUuSQ0xL2VGHwIFxbgH3EGqeNVu2yMyEACtNDEbHn6hT+W8oae+vGDSR4vMVThMOXYq
	 zhXZ30WXxVui7OSTcUdi/4wFpWHn7KFsusgnraeQmMvnsp7CZUxOtd49m+BXGiMErcbTm
	 G+urGbcxbKr60LZLtG5caH5pbKkfxU7v4VV+55YuvsIRF48TnuV/LW7tP0UnH618EnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaZUfrer;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C09606C34C
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C09606C34C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaZUfrer
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfm2f3727561
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=; b=AyV8IRychJwwQ2V8
	UExOmVynl8ly87KiPxl4eRx3puQqzJf1zbA1UgnIjg/EgVuc8uoiyTTFdaMnFrMS
	9POx6D5MG0JqEWCFK2TM+Z49WD82+GKDrUWNvlAU9Mox9GjPQLQUeSJKwo1aZEaL
	33muwhw7jGxX0DFqkh4niwoD5MRU8xZC1bTm7fiXzqZA8xhQCLXUN/0hDawja7Rz
	Iq1015z0EN405YvxtWiNDKZn3ZHjlSiKKu4zCaN7J3Vjw3XL7nwFminbk9HNSYDV
	pFraKhAeBlwUX3enm2ivzBa55cDfNZJmIZt2cTGWVGdH0rXl1AW4dRzM0fe3y3z/
	/iynDg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so334286585a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594998; x=1798199798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=NaZUfrerc07N90LfgUASHEmYlo+XXOzeoTJ0GRwmH6a6rtOZi15A3Xw+XZ4hk9GM1+
         8JzLt0blvf0cTUk1ivJxoyoQa3SzT24mYkfJQisiB2I+yGUKBXrYZjPNjpZdSsgzQ+um
         C+R43tNiyG0gbwP62nNx72InjXqTuxG1hylLemLDezj1/QkWv/RaSAahCYsQhbnmYT1H
         0y39r2FtVLwNSsKQXXkWMr7fjKDWtcGszkbQ/RXRtW+5Ye/aTkCFuKDuoPPHxqtuEAap
         NTOgul1U3Ip5uTUEdhwMCmcOKfPHj9vwNTcx8BJdZlUs0/+PlC8YB1AIRsY1hRj1DoSh
         x6RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594998; x=1798199798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=15C0oIfKmaawRYbwAG2bOKnipkbrmhcjEixrf8hiZcBpmzgF73DF78xjRZ5eCMx+i8
         9QlM+T8Vhhf4/T1gkgxsCVaKYZ26b0u+UcEyK1DYxdZ3k7EIErrrSmMfukOqP4bQpX9f
         6Zwtk+G82+Ux1VN+X/ajph7qGTXhVmTZx1i18lJH0rKxoQ8Vie/4QsMa7FCwOdEXjonb
         vLIf1fFWQDZrC87g0iLLelJrgf3eokLAlxwQnMpeRf6TsLuStIospG6DIzl1dhVVKJLh
         of3xKbSMfW5PQehNtSd5LHX92tH/7aTkCNNb1Z2FdnjfJSMXdBgZfWrzrDh+sG2w7lbl
         UypA==
X-Gm-Message-State: AB4q+uHWT3wk/5LBs+pnqmthzhwquSGvosGw2Wj2YvzQ2UQJRG1UN4oO
	NGM+1mu5f3Aw2MgpQROJD2vSfz0kQoEuysl/qGVQ2+CmPezg4vi42BdDWjrnEgTrh3/M2oCQX+I
	9PZDJPKcLk+ATQpnj+4ysQU1tcbkInPnpkXX+KOfUzMFsn3xzTfCGZbP5qZ6+1n/b6m+MQfiifw
	==
X-Gm-Gg: AZFdTZeVSLihG9BP6wIIGsqnrv40Ah2wUySgj200BIR4p2dJda0aerLmshA49DML+Sx
	TWwlB75KAwYb6bY/hQRfcqJKHLHx+qUE3Cgv9wERdRMlzR991KGZAO7aGsjHwaHwKFj0LYL6nzN
	yQm/bhDuJCAP/i8g8+7Rbj4k47dPRQ2sEyWajYhhXdu519fs7Mk9ysKaXu+O5pAv1psYsttHfU7
	1/jATBX77JGM03UfHE68qtCcjenqJDAZz8GT64vV6jXnTS2vPCTV1Y8Ui8KzPfXYKOsqY9/45a9
	P2epe6DCiuOb8UpK0t0rzZzic65OAa1WE+c7YgpwxtStMu4cGtlLEqHrEtUf+nhbreHulwRKZkX
	Ca1DHiWD+jIgBQrPVdBSqULZFe0N5EDxbYOGD3ASk1sKgZamZw9DNVwpD1065d/K9awTg2wsyC8
	8Iiko7THPdxQT6gs4KX+X+GKvy8s/WKlvYx5eiqJPiU+mlPls32RAp4DAORPBt6vTHfZ2soeld
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017758485a.61.1797594997577;
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017754185a.61.1797594996903;
        Fri, 18 Dec 2026 03:56:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:48 +0200
Subject: [PATCH v2 25/26] media: iris: ignore Gen1 flush returns that carry
 no buffer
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
Message-Id: <20261218-iris-gen1-fixes-v2-25-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDP211mkP4o5vuho8aetkxmwDhRdI6felG4KZ4SoMII=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+BJuCrtnEGz5c6cjw+w6BlcGWC5ea6SL/D
 w5kurv7ikaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1RdpB/40/iCGodLqGw5yb087f5npr3C65XFkCCsNRdMIq819xUR/j1nBgw3XaGme+JU6hXcGeLr
 5qnQ7OZYXsB4OuRSCxApKWiIHWA0iZMrPpYa7XP6SoGqHilWD1NqFzbjjnS0NtuvMqJ1njUMypU
 zf7piUZ/HhBYwfxyf6OWPP6X/EGFb1gwT6Y4Pn96mujXBOaedapV0391xVqcgsjbGYSZw+YBuMS
 nYB229e/2fBiWa/VsAb1GG3FsmaSeW7Bg/qod0EiLAUnOBKYuqaHdMgUilGfJuqPSXj+KbQqJEm
 y0SxtE862bVq18aFSvxbV2FKmXtSZ+WX9N5iAZV4okwAGW0/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX70+mqhFXmX8j
 wL71rqHQOJ8TfvlYEMJ7r3Qf186rfQNsdW9K3pQB4NMdVSG1H9GkBBViahk/jAGxIgLE/SgoYOJ
 TG2vEWSf3LkHhjAQz9aXYfWY1FmTv3MF7Q7IW03wCg8HutqCMXrQ4Bc8BGsyonaY8Ogwb4IU70X
 i1yfEw0YIbAVownihGmgOSksnFhvrh+M99mLwmntsVG7KOOWADRYzC713gDR57Tvq+jxOCkSXmt
 PegF2BlWm/EU7RJaLxPZrdTWFrt/KuonIsyM1MjUZJydHiWP4hkP5b1Pb1UtJHm0gMWNAQhFUqo
 j5OubMAHaIW1SHaarkzOq/JhGWJwHOXS5Qgs+mqmbx7fDQMsI/7MdF3Cpi15r9XAGfndsMjYkip
 aq6waQXuVIwR1wpI3xbIJlKdsT59P3RotmLVdQarMUppd5nIwR80VX8sTtAJOAi24l2K0id1vut
 RCoXie7M/QR5Ptp8kSQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f76 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: XLKFOT5MYJ-u2iU9XeR-DaryCh2hZPNg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6mgvrrl6u28Q
 8INLubAdKjry8iYNdG8oexxmbLemd+yuIfOVK+cdy8ICbLWLXYgBZctDF9Ba52upoQaJi5M4WPk
 sQsz6WcUmkhKykFh2V4K4JI5Vvmt8qg=
X-Proofpoint-GUID: XLKFOT5MYJ-u2iU9XeR-DaryCh2hZPNg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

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
index 069d7f9deb9e..e08da01b0958 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -437,6 +437,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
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

