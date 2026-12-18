Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598194;
	b=I9QCW9b85i4KxVbhvejYfMYUF+lNKrBXo3SoDFqVSrK/2H2Xmw6Cbn2JHVv0l7yHeJHs
	 X9qI+ITW7iezh3J/83ReinIlKFtYKHEYdp7qhzqQVWX1Q0vqc2bQD7mVAv54B+P/nCLFe
	 heAKqI3JrTeKanXgT9M+avvEnjRLgvdJstmY9N2YsIudo9tCp8NuqTnJsZQTYipycUAJ8
	 KLx29KEbV9wSGJxwv0oJcRFRKZulPRFWsyydfIwIQEC7f6IfqpvgLhwJ9ft/2F/1IRQaN
	 YJlORB2QESB7WiUUR25v3F+8BHNuJD7U4dxG0hbWRkS/LWpIQ+LecWp/VAJs/qZEfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
	b=tvCDh9R4FRrzpqlcbOMp2SA9m3emkzyNDX3iNFEqrdBdGMtMDIStN0lqEDsMp8FAIbwG
	 aBci99cZtzMAmhu/jd458J+dY+oh6qkhHh0j93parUOoEorITu6E2szbNTOMCmm21/jOy
	 lMTLBMNIK6FoGOagvkEu46eXwOmUb81FvAyj5cOA2A39Tn4zXUNF1mKnwKeHe0E28hLQL
	 zx64I5mDhdP3KagFb6kHphKOgKvaBcjBSsy4AZ82/JP73xIMJ3UiNVz2BozE2YHvWpqu8
	 p9/nA+Rq49INkiuac7v7qYgf5/nexzkdxEcG4DtWU6mdKkrYKTeLfTMPo3pTR9iwMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdXKKzYl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evXYj+u0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001F9606A6A7
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001F9606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdXKKzYl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evXYj+u0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg5jp2620387
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wV5RplXRStZ8iTZjgIfVCt
	gNwZtaiSjdxPU9kVd2JgY=; b=KdXKKzYloabWdCcJteypHGSRIF31veNKubZgzd
	7UYag8Nu/ylvitEMge87nhyGSQnie08MCiDf2MhDn7zcoTsFpvYglgpGuoxwRelh
	G3KWTqlb6GPDTY3/OMIqszJfXl3dkTX5M7FQSXrrVqrFnZQNhyN2nTLno6jXK61B
	s67XNjPk++l1cFRngr5b18HZNqy4ltOKQeyXMdDNFBiqqUTqxetZBQK9oiyVYDyk
	GBmiY9hfhc0H5zBJz9P/qzhc8dAkkx4WiRZWyLk2YpNNQbSWDRsAr1srfGs97Sg+
	7j5RyqFRi8yX+uAL+Hr6c/SshvvxeHU1PszaQNHu9sWZakaQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abr5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so48232516d6.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598191; x=1798202991; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
        b=evXYj+u0nVW/7+jxbG0XEhwDFph87KFK4432NJClPMSz0z+onaTkPPsgj+Xx+OIRZq
         jaJVODuVJuaShZAzz2zKLcXeWWnxIXlXzhv159c4U8UjSu3NaA3JnXaR02i/b1cH/tJx
         IZL9TUie9BQ3arWDtdJjBBehcGuLf8uqc06nVzIsM8HWYX6dej6cV/ciHY06tpv4kaHu
         1Yq1J8A5eTim2LjlCfCLsPEQykmUilmHzbQCFwccsPuJUPzB4GQBuEG1Kql7sORPSF5C
         H+GwV73rD3DpY1Wk57meGi1UE09JxAdNtvUnaqIzbrBIhwoqqa+r9avjyC2OVXgMLY37
         WPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598191; x=1798202991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
        b=N87ZNsYoZhmxeCDUKpe94HYf3iFqpOFeT7jYLEA/1bmBiQwrkwXDO4my6XEyN/THXr
         /5BOAjyumzu2gHXQ73er9S0iwPEe1qj7p/jWTDRAUNTISyK6lcpLns7j6xonPlS9svlf
         9Lu0fCug+yqst2qq+ZisQtyUNai5rpKP6XerYDRTYSSdKErjcKt1MP+tDZZOtSLDrfe6
         NsPSiD11c8ysuhfzw7N9zgqgq1gsFZHW7QWgvb3EJl2WugsP8RtDd9T3jjSBMZapJ+ly
         b1Fb2XlCMsQZjgF/q0N7JnlbrvAJU411BuXls/snePEZjhYlHBAKGnFE1tqD2H60iXjt
         G4jQ==
X-Gm-Message-State: AB4q+uHzbEDFq/+zVDyaMOQnXJplvq2y8p7NajU6Teady0IIjSCIIw7+
	9rOgTh87EcRnj1bXFg05odd1mJbwrKmjuwjcLdUDrGEAHWQhzz4eqqMNskLrvJDsL3dm6NeqgQI
	QCj8FnElsrT0oz/9BnuMgqj34MZxQoXkkdSDOnx7tknqE5SJKGAo2bgtDrHOGjWuVbg==
X-Gm-Gg: AZFdTZfsk6BBZbGEnlP8ZENr7VA5O+QwKU8csuT6+QtpjPTy20rck+WMqjq/OCuzFSg
	9B3/0KwD61ANRb6oYUHOe7SxbdRDgMSH7cgccLimpBaoEv532ZgP+kvaAepWA7rJ+SApqgYbLo2
	YnXaeWFhsWjoCuXoijoIJqwYw/RWJNgw/IuTazrTL8OsnGiP6jpZuMwl8Bf7ZEt+GS2kZGVhvBD
	UjkQ/9eaqQ7lhGskwdOreXqFRFpBrtaRxo9aK+8BtUX78APNsxT4Sd9kCt6FlAlbagmioj6ao/a
	Ahki5mmUiwCWkpZaaU+1KS+qePxcs+ApWzPQYEZUMeUvijfiR+t+JhK+GaYSzXqZ3ju1KGsEWao
	4hXlu8gO07anNEOm5wWVJK/ALQcIfbqpYj4Uqr125HnVk7THgwTnUDLwkzdj3GSJKSOuCHd488w
	FU+7JADITUltWf1QYND/gzD5wWP9u/+PyZDry3CNZKY3Wd/gDufAsm2cneAtids8o65YyHOm+z
X-Received: by 2002:a05:6214:524a:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9245335f46emr98491546d6.13.1797598191077;
        Fri, 18 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:a05:6214:524a:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9245335f46emr98490996d6.13.1797598190468;
        Fri, 18 Dec 2026 04:49:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm2410605e87.26.2026.12.18.04.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:49:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] media: venus: fix stale deferred buffers and add
 G_PARM to the decoder
Date: Fri, 18 Dec 2026 14:49:41 +0200
Message-Id: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOUrJWsC/yXMQQqDMBBG4avIrB1IUinaqxQXqf7VEUwloyKId
 zfV5bd4bydFFCi9sp0iVlH5hQSbZ9T0PnRgaZPJGfe0zpa8IizKHU8+jgxvXFlUsN48KCVTxFe
 2a/eub+vyGdDM/wcdxwlJUHwFcAAAAA==
X-Change-ID: 20261218-venus-g-parm-ea02849e1a03
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wtL9ajKY1CvdjBZNG19s3zSPiUNauK4UIh3yQ3w8l9U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJSvoB0qRja0nqfMWsZ9NevlI1GOvjR8kK+lIe
 NaqnHKjNoKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUr6AAKCRCLPIo+Aiko
 1RrUB/4p+cobN1PgkA6bjgFe7QuHsN4qxfJku9nHFCkRDgtNi2Bm47BTofGv04Jzz570KOEn1gR
 AB9wLrwbomNxqSiXrpi1XZ5gmhPW80ZXp/4i5dhXZK/5KVCX9XfrRzGCxnS+0HBeMd1vCjP6StD
 6yyjh3X26NCMD4QDYws9/5Xgd/kNq0s8hjvjMzsJBF/EZNHt6mk9QWRITrf/MVcEkS4ehKXr8AM
 WGswdam60SM+qzlu0cQA1bhkWUEg7kubesHffSVrIf03IY4KP4lr/jmVnO7WpxfUhe3FoAUvVOX
 xEweFwAnEUEmc8odODSCiaGrgxF9XCrYA3vMGOZgpRYBh6wK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b252bef cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=YzWdbir7Nyllv7gvJjIA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXwDcD1y4JqlhL
 qmEa32nGKpKgEAADPW8937BwJQfQPsZ3qtbOvyVupn9pYO0T6ukTNNGyvDUHgxT0g+LCACjDZTV
 AFzJnIQl1ftTWS8Y+h2oRZYoJ11pFyc=
X-Proofpoint-GUID: YxV3vJemu1X77xkTnIQNPy0-b_5X2AJY
X-Proofpoint-ORIG-GUID: YxV3vJemu1X77xkTnIQNPy0-b_5X2AJY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXwymtPCD0JcX/
 /lrqmQ4FOSoKsWTIjr/+bWPy7t18Eg6XvmqI5csUsj/imIPa17Q+tJaxQIxxg2DZ/izKPSyPnKR
 iY0SZBDOHow0CCQiOFQ4LeUUron86pPDjC/ausNb7GLr54mrlleYTbs1FRxBNFO+P1ki5Q2xsdi
 pjVrKVzDqhppiF3F9fVCfttCy/5Maeki9WtdXr6lmw9e7MFT7PcBzMlezjc9mMEvMCYLebkZjQP
 D+SNTiO/XDDY6EPPeKGLgJWBgdaDhAWLy6+/cTMWEENZG6QUml5CqZZ3J79DugIvurolclalsj9
 0q2eTSm1uJK8t7xMbxtv4cJLsLgxt1ebgHxqx5OW4WAmwx6cg4VZEvq9KeUAd4jd/e46LdCZkJ1
 DoDGYwwQCbtQpOt7ejY5O0j6ZIGgi+YpfOShr+HtNODSdj9KfehF7ftpoz6nH+tABkMKopR9qy3
 IhwQe2z6LnX7wjRax/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

Two venus decoder fixes found while running the fluster conformance
suites on db410c, db820c and sc7180. Neither depends on the other.

Stopping a stream leaves the buffers whose processing was deferred on a
list, and the deferred work later hands them back to vb2 a second time:
a vb2 WARNING, or an oops once the buffers have been freed. Conformance
runs start and stop many short streams, which makes this likely.

The decoder implements VIDIOC_S_PARM but not VIDIOC_G_PARM, so GStreamer
never passes it the stream frame rate, and every stream is clocked as if
it ran at 30 fps.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      media: venus: drop deferred buffers when streaming stops
      media: venus: vdec: implement VIDIOC_G_PARM

 drivers/media/platform/qcom/venus/helpers.c |  2 ++
 drivers/media/platform/qcom/venus/vdec.c    | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-venus-g-parm-ea02849e1a03

Best regards,
--  
With best wishes
Dmitry

