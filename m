Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594965;
	b=EuFvQAk7QZdHQDTv4xwCuc9hHdcOPPDRIJ83WxUtija8n8RdzKIyHHHep315OlfynHwq
	 8G+LHRbrM68pd8PW6QYpWmH81dC+rkCbzBc+y/NHXENYC5RkrHrbahiICU5c4Tdbjt5JD
	 hiGUxwO6CpyCocphMdPQVMIPx6AkMIs1FLfFHfTfIfu2BbtpmhUK7TjpeHVBjv3k/jzO2
	 pYCNkjlXbXrjfijHzlIarUg9alfE5vVXzpJWDsnNHlPWd1bRV47qfHr+5+dADNs/jhPnb
	 npQi+wVancXAPKS36nXXaMdDIZhIomt883OQaLdm91je38saeSYK0NXxiQKKyNj07FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=4dy3wutHFBBZKxWzSqH5ALfr4im0N6pPNzWf0SCRYPaLELgpqQOw+Sf/ernquqAWd+4u
	 VCkM0uDzuWzcRtW1TrXL2i+wzL0YaeElKwJcyYaQrhCATwhRzO0RpAJYP7VMkmjruHqKb
	 iPbBJUtioobL3v1hTxWU4HGSTAl3Fx9o5RjUf+Uu+JQ5jfAMk/e58NBck9/h6MYgvYfdg
	 zAdHl4i/c6yrY9zpU9nQJmVI6lt3TrXfs9g+8oV3U5iw3AWMpzZHd/+j8tIAKyJYAwtU2
	 AFtcHXzuTI8i1fI1iMXFbMqMJvGCVMnq3q8zbpIO8pYZouLMlKHtai8Nt6S8XeQaoXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036F4606A688
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036F4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2he173377
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=OsekbJZTmfRx7hVG
	DXz1WwQqe073y/nBtKnbWWhYIjSlkHi9kKuGQunWowNnJ7fpF+qzpW5YOZjDixVI
	CE84MpqygDfTEItNJQBJLMlpLt4b3CCfEFW3AD4AL2yVh8VenXXjctxgZVZoaFH1
	8EWoZqPobzKqyqv0PkgAfAyBQLa8fe7j2s8ODg6ddwBw4aakIqIl97ajdhDfvXUQ
	ISEpKXNQHO4yYpgKMFcbhPhDIV1Q8+ohKHsJpURl3Iaw28UbZsP0u0FkP4ijmEGZ
	dyNLCneNuWNYnAHNqZj7ILSkp+3EneU2UkMKz0YhvOYISjntXDTgpFpxugBDqu3p
	ur7Mrg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmdg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b03c45677so386075285a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594963; x=1798199763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=AzJA9GaKSDTLoetnui40vdJ/mG9BZ+TxG3abdT6G04RBCsb19ahUthbeVqsTRX1Arc
         IDXHirHFBND+q0P4+WTusq4qmLbyJlvlkEyA56Cyf5Z1tci9jgQh7CzQQNsTmrVmbYIR
         4/d7v83RzaI/sC6ksGjYAX8j8RW4dqfGcMQGfX59tZyjz0MVQR5ohXv6a5OsDHPddhnz
         XjXCvMmhQy3NhbmagLgU8g3OU0ehJKVwcnglWUHPytENFCIXxTVodll54IdswbCeHcbS
         yPsoZzd+Z8JwG9vWUow57Wr2Kc/9gS760ldCMQebY9BwdoImKR782MPTb0+it+9dtlE9
         34Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594963; x=1798199763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=tvdwnN3x6l6h/MTVQrshklRJJLGkqkiqrysMWhQ7jbWJxo4rDzrWZCHCetJGQYf6h5
         DOMlxmftTofkKLTREIOu8sZs9ThzFkqpq/hyttAVpe33q/LzLT8bqtOjjYHxoATwwH1S
         V23Epl+VS8RsreCq7On1ABlUSs9Lx8GqZfeEnCjBgy4NF60SRSrDo1Bj0wOAzdrq0GAP
         qVbbRuQaLgi8tmJ6C472wD9eUp/MBYV3m1CbpausCkg9OaAGnQFlj9CPwnl/ufikpGcJ
         8qkw9foFGFOj+2h+qDcQIz0+EUSz8DdIlDzA8tYBbeZOnORegBnItPa+JErLHm42ecSm
         JKZw==
X-Gm-Message-State: AB4q+uHM4KcQKkxfo3xSyfPDs1ZSFLjtgMgAibFgVKhJetuFlFrYlgKb
	/dS3yCBius5Jmw79fLYw/j4J8M4ot1azdBoSRJ2UvxqgotxYOh0vcYs2l3KSLRDoZIL92iqjL3X
	60zdxchK3zEbY5CcxoSGa2+di1eNE1e0NgWa0l2KafjTz53kImdqHe9t1utWNeDFMoQ==
X-Gm-Gg: AZFdTZcSyL3O351uWrieJYYdE57Ix9cR3jNcEwyZ5yn3geQUGEMMDY7JYCD1KsBtJtP
	MO3cxySwIjwtbmanFWba69Wlhue0AedFZVSi+h6Q+gVVyIYQh/vL0wgSEU85UumdFhpcEUdQwBt
	eIjpbZB61DV2heDBg3IzLMf4EO0EPm+TTyxkXtkxO+gKsexWHnSbg1jgu4jxlpx+dYJ/9DWTFZu
	iIvr/8ol3++uhFiPwCtAJU9EG7pYqt1fSLX6WbenLop8QznbdKfb3PEkYYZrnbK8W5KdPZXguWp
	DrX6DhCMpxmowUn9ozSBz8qmb4qg2QHTMydvhxPTje1wF+Fx/2EWoYU2DgNhqllO9myrS7Zgxfe
	g9b6zH9Q+o7V6OUpvIinRx4aRw87WjXePjS+fjPjAK+LTCtnsz6Ce+nfLCwIynyLMbjImIU/FRQ
	peH6C4w6pbMHxIURmv+/STcOALZhYZ8kbl7rG3TtVp71bMU2Nu/KgRntq8M8XsR2i+jqCf/5tj
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950194385a.65.1797594963230;
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950190085a.65.1797594962761;
        Fri, 18 Dec 2026 03:56:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:32 +0200
Subject: [PATCH v2 09/26] media: iris: flush the Gen1 decoder before
 stopping the session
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
Message-Id: <20261218-iris-gen1-fixes-v2-9-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR81fUvaCltCgCdlnX/0kAvN4ijpjVG8tfziM
 SEMiXIOyYuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNQAKCRCLPIo+Aiko
 1R+5CACQmeQA6dbfb3Be8gQR31IY4AeTxThdjtpHVnNYpZVgDsQLzSqHJ3D1E6FshW8k4E6oZkP
 Z9G7Cv1A7Nu5Gs7GgEvz3pismmLf5gogO+zh73iqBAoD/9OA8hCGqDvdX8IuBFfriIk0D9lpJyc
 8lW4ogCicWMlN/cGaPM8muSIDQumj8ODF/brZc4HF2vGqJWGEA9QbYQmWZgcAPMJ9q1mwpRS7Dt
 UiPBclGERyjXoCeK/JZrPapzKymz0OTYut+j5F8Yy6aQNj/NzXDFsqrLwGby+2sl/eRG+sottFS
 j5dKaFcq9PGsCvfJQX2Pg7dbx071U79yF73NkodSppFQ+Oh3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: TCNomhuBqUHKz0gLyUIfBzwmerVgNEiH
X-Proofpoint-GUID: TCNomhuBqUHKz0gLyUIfBzwmerVgNEiH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1qWuPRJ1XrOk
 3IugunSzx6HKyDJR1ZBRYH5nuu6cUblZha/knHFphWEpbUcc1hKnd239n1C6uAkMtw8kAxCkjqS
 Tstg57h+WWevNhqWnIiV6fnS6B9QhET6rDQ3gaK0wcXqrlkwBHQfKs34ATL0alG4/cEeND5Xt6J
 ia6Y9PcelVqu61e9jjyipRFkW6Amx8c4J2tZwkoDyLdii0FI5mwmSEx1H2ajUpnAUDbI91/gAzc
 MTaR7g0xilgakZCyma9pUICPePS7WonpjxtM20QpFpy3jq+sObM2mD8g7kQSsVxaHYiHbXNa/Ot
 aaqLRMw6IG/hWMM82fnltRecmUX2gJyh2UEwA5hcWCYuA8w1rOzVTaWhpa/K8jn5A94T/vEcf5G
 xVnvtpfe2xPxhA0x/t7spry66nX+LnNEPXShlgWRCqndvIg+VThn4CTXfm+XA5I70i+n4V0aFDW
 3XafJpXytMhfGwQszgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4GWLusfVPNdm
 wjt9hIKEtbb+S7ppV/+Rj3U4D5gSKRcxgqzF3NxCAazSHKA3iEgdYqMp3J9audg/T2UlvFeM2Ff
 nHg6N6CKTT+2pT2TIQcKHYa9AMGd9YY=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f54 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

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

