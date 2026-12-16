Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462915;
	b=dQMdNdTHHIOAzHvUBqX8T5M18JfhDAr/qjL54RNG/3IX4xvFIuiXYuJZq+i2F4Z1zbYt
	 5KmHLtZqJ4MDCpA63ojkTIEkfKR6hucqXdSQ0ouOyoc4CH4mWI9LQDQkbIAGYg29FAZys
	 roq+NUPBAH0nUm+vFCkUR3nptiTekz3k1Vb/Q5bZ7qiYcV15cDltfxItTGJfoZCBtiMWO
	 qoT80XcMhU1W4rhA+UM+SmyfpkkqbnNmF37ym5ykueMUoAk/5Pxm2QaCEc7vtXvUKhnh+
	 VKXmhYF8IzCdgqn+bSa2MEk0XtYJZe3CsKI4kzvxjvJ7JqBAci7mS4cjtqEyCm+qQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=esbux0+uQ6inqWfy3Cm6H3mNcp9o6MFjj4l/xTuZ1yI=;
	b=sjnCED/KrB9OE9cJ+28zSGBQ1Cfchl/Zw2ATFqXZacqFj1OZoXTE+w1KluIFknMpA7nI
	 h0z56NiZCvY5te3VboLaetnc1XlbmjRJgDpBJ7NGsXB2YoY4kYSMHVQfKAYL7M/+PqT2b
	 sr48mO81OpvqFfNw7u1RoeWyNt8K0u7ffkTMUXFU2/81nQRf2DnmlrG0CxR7VgbTVJXTg
	 vHU2vU5s9RFR2dm/N7AnpctfFMd+75bf5bSgjb0X9rk9gurJtSBQZODsGwmSlJSF4PfE/
	 Z0Jbn7nMRbayo0jm6JgjAxu5q86tI+3xeZ57eIagO4sGGse+zWMGicEDsr3v4c0OBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9HvKBMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gEuMRX03;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA41606A692
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA41606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9HvKBMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gEuMRX03
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jT93166637
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esbux0+uQ6inqWfy3Cm6H3mNcp9o6MFjj4l/xTuZ1yI=; b=H9HvKBMGlFF8JBhT
	3zRaS4B72eB2FiK6gLsONXw8/pxwy0ul/0hIn8jKGR0aUrsMH8lIe3WPsz/B4CpJ
	c3TM7F02KUp8j8YT0TI1aCeEv6FTtImngrgCJnIFfHGoanESHhV8saGajcmLs0NE
	51xh7s+jIHFk6zv7eM2aCdmg2D/qnWirUEbwkg15uY01XmIiKzZqxQnhKd2BEmf+
	QEufgTqHw/Hb4mcsV0t/p/1hI3NU8KxZ2W+GeepVWwtUiVPz00OuPUCEJjjZ5hqE
	3OEvIZzBGdplVWUvxRfjPMBtSKOJmZ5oW+I4PY3j7eBHCLyyUjLvxvnQV/X5ey+r
	ls4AqQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so35741685a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462913; x=1798067713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esbux0+uQ6inqWfy3Cm6H3mNcp9o6MFjj4l/xTuZ1yI=;
        b=gEuMRX03LLlOR5Z3C6ZvQGaMFnKczi767Bls4q7nb7CieF2SnZYF4QxaFzgs06ZENo
         91mBptyeHW74wNmt0/30IqnnD/OmXyayftBEf5PGbGOIK4IRrmM7cVC4PG93LBX4H0ru
         FUL83mX6/tKosEy3SxhmZeP+3fuUbw92+r/wuj/oaAm0o72SZkQtMdDoScx0t0L9v8Te
         iG3twjbgYCYI0QefKyVeg5w4NGm+O9ldwG3WNVywelFBqNv2laUhYqWyUVFnQHeZoOHi
         u+6W8/7HplJpNFRE7VSX+Bg/RDt+yVYRbD4xTS4zqCb7T/k4oyouENeVN7OyTyMOKGnY
         cg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462913; x=1798067713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esbux0+uQ6inqWfy3Cm6H3mNcp9o6MFjj4l/xTuZ1yI=;
        b=QZLpsRoxSFdJRKErGwhdQQmS+iOdx9zl/90mZgR+aQ9+0EH/4Zzr53A6Vemb0h0SmE
         2nUatbtkb+6hbDf0yXjw31fdkKhCIpTr+j8ZM8Lmejf2AF2tD0LmwWLHo9d9yffWib9D
         LolTWiwVQU7SgGs9QNXfiyZxSJtTgS/hcqNxOtwz/D5U2kdzPc4+M7+miNhfa6HpwOCd
         s+/bUmSwGRBaWtG+CZaWOuNzcAjfpaxMFS4ECuPJhJNqCmJwkY2pQOHRUKU7Olr9huN1
         vvOD9r5fHm+BqxHSM1V1fHBuTREJE/XQyk8ReuNS0v8aJFjsl8IaSsnxtE8PajnPzT7I
         2fUA==
X-Gm-Message-State: AB4q+uG5/pI5GnFMOnifwXc9EeXB8u0WqoHTzI9iHLEiS6iOTRuYtwV9
	TFuNCOUXgWMUEcUXhy/m7Vt5UozODW4RU2X/sN2lgzDq7oKgqNC3I6/MgkNPmopLxMo9GzOm7Kq
	v1uCsZiiJTZ3MAP/q8UnTexX8UpthJ5D02BGSs1zHYyOCFgQg46I5Hb7gbldqje0XDA==
X-Gm-Gg: AZFdTZfxqdxxCg4AxRXSODt1dyM4OT9rLVsE8AhwfxDTbzEOFH/4w5PJrHLlA0ZXWbn
	C8ne8uJmI0nsCmAJQ5glhd18o+mWaOnIAEo2STvoWJB7Uosmbvy9Ah3yKCBfks/cjX9MbNTh/Cu
	dXlkzJQ0Lnf80lSJ9AJTjq/dTy+eDoZA7aR0Og9P3LqA5zYpP/NPqCBwJ7JDyX4gpNwGZQSKOfM
	ljtFms/2GmFgPGStJhQVMoqV0FFZfSGUtPu2D1aXNE0yUBl3HR8XWBOZIPu/aJW9MR+xhPQ1+oG
	YcIl1jMepxhGHz4oWWf3LrqjLvW2Le4S4OIKnLup3cXsLG5xBlvFd2uO+4buNcE9bZorXM4VnVX
	z2c6Hh8VuxDsxb0SNM+SvKbRabcV95lyuAhHVyNYN5nFQlDfRM5ydlR7BQGLPEN6zqx+GOjmKd/
	Z74uY8oOEv1iKKMlNbNrkPaZGo9/aKq4uOPTqdkD6gS8vHNG3TfE9jdoIIINjrDLcdNbWN3+yw
X-Received: by 2002:a05:620a:6cc3:b0:94a:b4d:b085 with SMTP id af79cd13be357-94d7d0823f2mr689324885a.11.1797462912699;
        Wed, 16 Dec 2026 15:15:12 -0800 (PST)
X-Received: by 2002:a05:620a:6cc3:b0:94a:b4d:b085 with SMTP id af79cd13be357-94d7d0823f2mr689317485a.11.1797462912199;
        Wed, 16 Dec 2026 15:15:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:35 +0200
Subject: [PATCH 04/27] media: iris: don't free the m2m context while the
 session is still live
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
Message-Id: <20261217-iris-gen1-fixes-v1-4-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4775;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fGJy41k0BwIpCV9egr4dc/Vftt6DTWOHcZbI/5xKXQo=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydMIDGdE57DI3Gd7v/7dQwbk+cr4VW9XqIvEba1ydX
 Kxv5ph1MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAi20LY/8oLrKwuub6crXPZ
 ktX1kSeuGqyp/2u/5IFZoruQlEHhSo7KpB9TvPTZ7tWt3vSV862ca5V4WL1Zf/JFd+bT1Q/+tdr
 eSbnrtjg17OOiKVZnzzSUfji6YuZLc5Np29gb5twOcpp7hvnolcM5T7dwGocctt5b2GSgl1nyit
 9x6eaEtM9b7vzr0djX0Ji9M/5s1MY6PwPn+eIeDxIOFHsK7T9axbA75lG2qZ3y2bjKNrdeB979r
 xX062pvbwyOZ8yJl/P7+/LtPs17/8JmJTkof2Aq9Y/L/32332bFI115x5NxIsUzY0un6/o5OXe3
 dj789Dqqkz86RZfXmjnK60TUtU0CCzJkL3em82pcr5cCAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: B_UhGFwE0FIP06ZYZe68gNmZO3L3bbR6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxZY5bgzLAg+F
 MX+3ZcduusQpqmnhgEgF8jjmZJ81+D++cAJ2arUDaGXE6JR/SsYhVeRw0BhwoZk1/TD6tzuOMNx
 a6d5cuzF98WkAVZduf8+BnFMeEXh8dw+9cxZ3hMynMYfSuXJMGFFsG4X23HVZFWVolV7p0MLTTN
 KjNT10iCvsTUBiHsKo2JCaSrmiYeYO9qsXiKxlbtG2WL07yqSYvxxN7n6ELCSq7sp88gRkkZXXQ
 zs/A+cdQ/1URP4AAfqnAxizgSnbW4dfU0+Eude+1SJiru36zjINY7XR3Bv0Ea7zG3/SxCteruSN
 tOkkprxMh0h9gaR9tqbYt5EqxWywyAZkbI9y5hDzx9uIRVQfc1lL8I5uWCTkeodZhMPBvdu/w+B
 Vl00F/L2/+hc5ikZPipkrRT7wupNHz5YQtffwTAIFy9YjzZ6GXMyECKAZhHj3aHn5Yg6KbTVe5e
 VqPdDzgsP+kZM9AUesw==
X-Proofpoint-GUID: B_UhGFwE0FIP06ZYZe68gNmZO3L3bbR6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1CF0QGiPKPQ7
 Qvf/UUpTqDRuX/1oQW9rD9HAHlfTC+3qAe+zGGbc0t/+WLGlnEkh/51VUuCjQC0iDr4Cb4ez73d
 6bfmKAffTeUj/X1DeJJCtbPJYPbLhXw=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b82 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=i0sOMkRxlSKI2BPF8OAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

A firmware session error that arrives while the instance is being
closed can oops in vb2_queue_error() on freed memory. iris_close()
releases the m2m context, and with it both vb2 queues, before it takes
the instance lock and long before the session leaves the core's
instance list. The response handler still finds the instance, waits for
the lock and then calls iris_vb2_queue_error() on queues that are gone.
On RB3 Gen2 this happens when FFmpeg closes the device while a crashed
session is still reporting errors.

Stop streaming on both queues first, so the firmware still gets its
flush and stop while everything is in place. Then close and unlist the
session under the lock, and only free the controls and the m2m context
after that. Response handlers that got the instance before it was
unlisted now find it off the list once they get the lock, and leave it
alone.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  7 ++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c |  4 ++++
 drivers/media/platform/qcom/iris/iris_vidc.c              | 10 +++++++---
 3 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 66992c1a212b..63fddf658f3f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -710,7 +710,8 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		inst = iris_get_instance(core, pkt->shdr.session_id);
 		if (inst) {
 			mutex_lock(&inst->lock);
-			iris_hfi_gen1_session_event_notify(inst, hdr);
+			if (!list_empty(&inst->list))
+				iris_hfi_gen1_session_event_notify(inst, hdr);
 			mutex_unlock(&inst->lock);
 			iris_inst_put(inst);
 		} else {
@@ -729,6 +730,9 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		}
 
 		mutex_lock(&inst->lock);
+		if (list_empty(&inst->list))
+			goto unlock;
+
 		if (hdr->pkt_type == HFI_MSG_SESSION_EMPTY_BUFFER) {
 			iris_hfi_gen1_session_etb_done(inst, hdr);
 		} else if (hdr->pkt_type == HFI_MSG_SESSION_FILL_BUFFER) {
@@ -749,6 +753,7 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 				complete(&inst->completion);
 			}
 		}
+unlock:
 		mutex_unlock(&inst->lock);
 		iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f45b75575a3e..fc02e1368860 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -980,6 +980,9 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 		return -EINVAL;
 
 	mutex_lock(&inst->lock);
+	if (list_empty(&inst->list))
+		goto unlock;
+
 	inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	memset(&inst_hfi_gen2->hfi_frame_info, 0, sizeof(struct iris_hfi_frame_info));
 
@@ -1015,6 +1018,7 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 	if (dequeue)
 		iris_hfi_gen2_handle_dequeue_buffers(inst);
 
+unlock:
 	mutex_unlock(&inst->lock);
 	iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c4505..0f4513864684 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -303,10 +303,11 @@ static void iris_check_num_queued_internal_buffers(struct iris_inst *inst, u32 p
 int iris_close(struct file *filp)
 {
 	struct iris_inst *inst = iris_get_inst(filp);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 
-	v4l2_ctrl_handler_free(&inst->ctrl_handler);
-	v4l2_m2m_ctx_release(inst->m2m_ctx);
-	v4l2_m2m_release(inst->m2m_dev);
+	vb2_streamoff(dst_q, dst_q->type);
+	vb2_streamoff(src_q, src_q->type);
 	mutex_lock(&inst->lock);
 	iris_session_close(inst);
 	iris_inst_change_state(inst, IRIS_INST_DEINIT);
@@ -317,6 +318,9 @@ int iris_close(struct file *filp)
 	iris_check_num_queued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 	iris_remove_session(inst);
 	mutex_unlock(&inst->lock);
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+	v4l2_m2m_ctx_release(inst->m2m_ctx);
+	v4l2_m2m_release(inst->m2m_dev);
 	iris_inst_put(inst);
 
 	return 0;

-- 
2.47.3

