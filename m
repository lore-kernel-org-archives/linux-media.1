Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593231;
	b=n1KfQgXxRAYuSdTtgdaGRXCi1c035gXDmLcSe9FYBfUrB2JIq2bvqjqqu08D0j20U7Co
	 A0Iy9KhiWByyb5XamjIzCdv5LlitrtrP30QZpIJK7n39B/VudPtPsHg3Y/PyxOILzKWVT
	 7ouS9KAn8GFKpXp4TicJHNnQ7kXGPlO83vjEAJcNjdxwp21+MDfHFEJi7VugjkdjkI7w/
	 8SpR4uUBiajj7FZOFG7hGUwbldQGPnD7F/ziwiTRyexR+IDNUe00L7nZhEp5vgS+kz2wP
	 WmJ2r2dhx88wZDeusavAdIkerF0Sq1zp2AZP/jzE8puaR9KjteJT8mF97rCLmKOfbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
	b=v/eKquLfNX4YD6e5TJe95kS9AiYVJ91QnawWyr8pBcjCzswKGpDCNTtg491ZqI+265/3
	 Y7YmV+ikKFQS3cti+H4ksrobHaYll2h5m658tTgKDihdjCfzKRAXzF6SW17IaLuBiR74h
	 cYFzKZn06v2FPmsim+0MMlHpwdH3b646WS37fXOdVvS1JEUOFg1FQHBp7FuNkQvpNVRqf
	 LDxQzTIgaes57X8qlKvvfrTjPLQEBGklLpeBmwzJiebZHOYZBXykBUI6aiG196LiaAnPB
	 We9pH9y8RTHbGF8ZryYmy8EJ7Oz9XpI2qQGMTMDNVnkUrokgIwy+jmHVppHikiBLSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJZ20bAa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1AA606A687
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1AA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJZ20bAa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pv9i2852096
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=; b=NmdhqISEqWW6aWD1
	A3WZ92Y2UZ8UtqWTBUZVEiPXKSnfhFDd5xgNiVo46lZT6tTuuCd3rS0LNiWnSuvg
	wnsV2Y/4u0tCIPh/AA4JkpylQoCxzlAh/VBt5sMFMt2g4CzcWdmtqsKBBRkemz5h
	8eQTJiM8ZenDeNA/EVTPEt9sCutoukUfWjf/zQWgpE3xQeTSqvxFtmSl/0wh0k2l
	9Ahl6DbDqFGwYy7eEIMkoX5XqsgXNWvxpfshRW3xSJGK28lz7BIp5yG/QiM+Je0r
	tadYjc2jGsxTaQictukoHe4P2kL2pw19nzJ1BXNqDf2cn2MRp3zT6Tf7i/WHgXMt
	QXRgWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9663-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:27:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so502906785a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593230; x=1798198030; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=FJZ20bAaF6V6w10+mbGn97RXTo4gPu8FJl48NyuX8zGh/nqtkWUQIzNk+GTaX5TvCP
         sNs+ZTrgYnHDkh6fTmHgsEDInOI3k4BRrEDujPGZmF/B5KVSfrjE8G48mM9Cb9EZYpvk
         DmkzwDtng4MSc1yesFhX3KsHTQYZeKcS1Za0FIJScdSU11Nlv2n3CiVAxCzKAkUgL5zh
         MpovE/QMvxvobPDBQQZ+dW4oazTBrhdU7z9eUM5QVGXkF/vj3I0+i7TVoUxIO6wcKd74
         pxpAnaXv1eg56tEX+E08yfopogt+gIxZ/whVq0nqtOOu5tGcUZ2B9qSrLAqwsh5uttZ8
         AtuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593230; x=1798198030;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=xzCtqfGxbBZBC4VzYLITT4/NgGNi8qJtGTf5f7XalhZ5KSWF9BAXDDo2URYLQRBgJH
         JLUN/3RIe2sUyARAwNhY+zvNNGyNDAJCziR3mkoXtxnpa7XfNGCp7VBkfdmAUMfHI/Bt
         TOppLN/dpg/SHxQPIcwzi71oY1RMqN5W6e0pCjbR0fkoQg1qoEjdJysXvcY30Q7Bgkwa
         zxjHEdLhzWlgwac8bgDzAVNRGz7ERMO0xV/nsk0dyFP3gggu1OobWzReXo+HsAd4djtj
         xoJ5v1mOUQ2LNPyaQgvvGaemXKPv/3kfKQKA4s21kDYdxkARwIEOhcfWzeXJ00ghVD9g
         jxjw==
X-Gm-Message-State: AB4q+uEj+b+NMVw4v1AJ1JbtigmDghDw4x7TNBZ3cWSSOrZkgyljyAQl
	jxNOo/kLvnRtg65mkipduz3TMyxR+25VKBnwALuPgyxzVO2hauNL5WHr9KkXH24YxVM4zz3KwXZ
	FOuGn5f5UBZP4O0kHVecBcdDLOfW/tQzXgVRjG9oNjLIXFpcfqR43hJrpFcDC+exvIA==
X-Gm-Gg: AZFdTZcRAQ/RlK7rFRqi1fPA12z4IYC6nEJHMVAeDVjao+y6HJIeXnkTt3FPWn2j3Jo
	CjIpC++qv9t9ERwOLb8DYcTGnQivw26YvGyDG2Ejyt1WBKgororDYb/23Zf1odXV8EBPzrwIypP
	bsrFdISS6XhMUpP/KUojWmi0070fHy6b7LDyUcJP7VpvFWSXkylorRy3ENp/mXQt10roc84fGFq
	hnLcSAfNwU/4NnJ0aE5J6olmixUtJdvM+fjogGERAWX+qVtC4TKYa0tZsGOJVyUSsPok37ZUNpn
	ITEEU/24+42+tFZ8JmFwqgqiUV0kb5e123KBp8mWWNfdWHLvd79uFzxgNA5ENJlEpaiXQrgNN7F
	d7e02DWS8Wr/YNwmOiZKys4k2Ea0EZ0h9nirQ6okol+4n5pBTnTd9iaMEDGInZKzzC9TsA06p+W
	Xh9LnU7pvAfyH3Z3ZJHJCYF61PmI5+62lbjiUoH6fdQO9tL5TTEXWa9Bv8b9C4Dq2Fp1OCRifl
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643253185a.77.1797593229924;
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643251485a.77.1797593229465;
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:45 +0200
Subject: [PATCH 04/11] media: iris: select the video core for HFI Gen1
 encoder sessions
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
Message-Id: <20261218-iris-sc7180-v1-4-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1193;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sZqYqU3FjBDijtWycGbYqJDi8GdqTF3eZvcLN+WEEU4=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslGH/ISok5ofTrHNDHj+Klk3Ve9i/uHqZ+mA1b1vLntE3f/
 4kBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJRh/AAoJEIs8ij4CKSjVovEH/jug
 FsKCuS3WZZP7DE0q5tQ9GWJm92rCw85SQwcwwTt5sWyKOJF2uCW6+X7N0iiAyamEN0KY4C7QIXJ
 J94UY1Ek+CtXImd/qJcgkojNH1NbRsaXAPl/EaB8aLyTesgZ36+lBSda2OD7rAzqK9b0gyinuQj
 /GOl8mSPqb8YDGNEb81iez+mFEwaI70jOg3pVIpMBFWK76R92YyFQ+Mc/dPtTuBVlP1ffAbsEOw
 SrJWuz3+H3a6u/YnDjyDm8gcbjLH2pjD+Y8a9JsuXaWlXY83aYTNkYQQ4R47Ws5ulX4L2kbYXDh
 MMD1k1xgNNY2Ki2oTK3y4oup4MSY6ePKvRZWRuY=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: D0nxw6e1f8zO3pCHBusLteWddRcQsxw9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX0sjM/mDi/ZHQ
 Nf7yAVO0nCDiCxRb7jnMSYt+NMhVTzZKAF7u0jgZzfe6yfG9ZGj8htRWr7h8Sue6TZYY1MPjK/u
 AhZG499I1kBAIxD3Z0DhENGSBDSbvGc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX7EM9YEQAjnrr
 ZXHIH5Td7n4WXFdJd4CyUTCvtSRHYbjF0A7PCsKxagRqRM2WbcNZ68z5Ul4b5pEQxOt0qqBjnwA
 feeAPJ7BeNAgxiFsVqGHhooejiytzliEom3LCGHU0tozYyg6GlIgm0oGru98Qio1AFFCoM0Ir4c
 xBtmIcwdlZw+V0kEabikXp8fzORZdJqpRPn3adkKCS9nEZ7w5ED3fwUJ7O7+R1WEEn00d6hUi0T
 hxxdsfTRWN+OcQNT+lHJ6q6xBlTic2LvMduqfmhLTlWJOBhkPCECWz8vlcvqQhw4eQd1X/7dT6e
 BGrPia0FMZTthwKjvN32Idh4KmI/pZs/UD9XljrHJInmvpTFBOhdE8K+Dyn0io+9lkNtCv0XozJ
 v7M49fvvfgAqJr3ZPT69tf6kRMaxPk7ax5slALH3jRyNhCOlTLekpskMtXwRgaTKJVXq1t+z0W2
 1wGLj96kY4dtMF/fcvg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25188e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ClRbyBwZYeV4lDUphtoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: D0nxw6e1f8zO3pCHBusLteWddRcQsxw9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

Only decoder sessions can set HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE. On
SDM845 the firmware then runs encoder sessions on the second codec core,
which is not powered, and the encoder hangs on the first frame.

Accept the property in the encoder configuration, the same way as for
the decoder.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..54abd4550117 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1084,6 +1084,8 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 	};
 
 	static const struct iris_hfi_prop_type_handle venc_prop_type_handle_inp_arr[] = {
+		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_CONFIG_FRAME_RATE,
 			iris_hfi_gen1_set_frame_rate},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,

-- 
2.47.3

