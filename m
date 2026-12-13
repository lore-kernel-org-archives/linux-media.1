Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126876;
	b=Mo2T1MNfXIQKb0E36tEN8Ho37vDjJRrEyW1i7PtXUXk8JIPDqwahBHKjBJBY22hzWqF2
	 nAD0jjhjgg+uwuoR1PTNTNUhrwEdlVWxUefrLSQJnKJZDik0uIxT5G7IVPjD/48IClTZp
	 aR6TamSgC6a29ZAaWGPWXG8fRIBKfv+bOW0VdjFUvpyO6fIW0KJWmiavIIYzBrvMyDlOz
	 Y6k7ibC1Ikpk1/BfyEgsIRcLGAKI+gg4myff2VSXyHB5ljShDpKKIGkERipPtMgJoog4c
	 CrMReqhgsFI9nHTmVT7yf+Ix+jILJR+qD3ClDGfaKgwxK/QkJ3bylEnfdL0Rx2VlYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
	b=KO3co/gY917VdjiAGNADqPaBTShcBGZbSiUgpYCWtPT/qbxrn//tyCDlauBQ7w3uFXCy
	 wZv7qcz1VmutlAnfwMhDZdag2amFCUvyDm/+dWgD5wp/tL2z5SVO/Yz22hBUrjmlP8Q6+
	 24qGeML0lbBg+U1Gel8ZFnJkbPy9QuJk0LySJ9/vvdOkpIw/r+hm17QVtp3GDp8hDXSAC
	 F1oDajvncIfQ82mUDGQzNPO+RurOO5Va5F/laIX5vDH4vfysIekVP5pBpPVtgWwFq+Z5/
	 22voVs6IBVjBz7ChnJoXIfcHu3PxqMAUdbV37BLnN6B5IzEVdfmxsEXDNjcG9TEwVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="inzYPyA/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2530E606A686
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2530E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyeWDxDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inzYPyA/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaxEf2225417
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=; b=JyeWDxDWlN37gQTi
	xw45XtHLPyulFSIi826ERXRy1BegpYs/FKQjUgTCtvAeoFKiVYSm2muuUS2xQuCK
	K2FA64I4CGvAph3K9IHcUHGPIMVaKuuxJNYcfm28gyWBFXmVtqMtasJ+2VKFmh/8
	1Omu3J+2DOxCiSS3Jnge6ZHIvqUqDawDGYCUEp45QCC4rqH3lpOG/RPuD5O3pCLH
	msvD1t0nKnEG4ihtSWrv55ZW/0fqymqDybNjTlY4670auarPWUok/DNQcQfIQ1tF
	hpnPjIRi3oWlMhzEcpms4IINR4xLP02/AsxbF/XuX4lguTys4ALBMPShcwxgKcVr
	C5ho+g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhug8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso62734271cf.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126873; x=1797731673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=inzYPyA/1oMgUM89au5yqpRngVRe0I6bPNdg7ecFvbwUta5gNoZWGC8GI2vVVhRREx
         ESJ3iEQUm2qR9Rd4mP3zmR2I3dgRKBj/Y8Ayr38VlbQPKDiB6MyhrfiNz1dQMjvDZW4i
         qczWbULZd6WxcHSrM0oL/yL8wchhaUesyHgYy4pme1Y3Mcj7yH0Dh9TSJnE3klHue39m
         xx1OCarlf0Cu5ZkH5AIxu8S/WVaFkNbPQ7JRxSl6ywtKrsseqBxxedsc/SFmz+CY78Wa
         9v/GkGVlPz7Sn89MnNez5dIyZfn1v7T28HK1U1BVri4oPyUh/ekmACxZA/6X7UgJk9EQ
         dGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126873; x=1797731673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MV5xyNW4W8Jh4Nd0BsOqKtudHQ99QZX2iOrU+jksJX4=;
        b=yAbFXX4EkPWNwZRHYtvsaAKFtyjel+WNB/7P4VlOjJqkx9VN/bTiuArKCW6qNT2YjD
         18Th1twZqgJk0fBNiqZstHvokRE1j24IbsgI3Q3W7kpi0D3dzWGKd2ZS0e4wScg/nV8y
         xY9nCuNsqJw0gTrARPkqyaQvJGCGxxJofJLyU5veSRmYfoZrLHPb/PyyfoAKmb8RVwmh
         Dfs8gjKIq9Cgyn/ZK2AjLCJjLt1Awg/QidTQrqoI3OwUn7ouXsv2EWtdExHN7wlg61CT
         lUXTvmYaeOWOPGyGNghZhojyeUfWHfCZ4X7dj3UXep+m9KXlRSCkpLMt954MMt4NUBXk
         Qykg==
X-Gm-Message-State: APuU4Z+RkUVW4U0mUVgPCPybaLp+7h0Yadf5+ePCilcBCJEzncrLCNPd
	wLhWqU+iw8vRab9E2VuBgTB+4ZIFFMnBEMMlWynZvEC+sdyjYZDslEy22UijcvIDo2vGc9Shstt
	Gkba4hJoZXZqVjaicVeWud81eYX3ZGLxuX4bZDswUAq0ACwqXNbIIz1c0jLYCTgKQjA==
X-Gm-Gg: AZFdTZfCCX6bb54I6PwSSWr23b+tZpl6445CT426EsTyINDK302qTvs0xq+4MmoFuYV
	lv39wOgEeT/r4NP7DelLziMr3jYsZN4F7Efp++Bk+OeH/XbPbDS0e5IeH7KltMuw+dgvEDK08hg
	AN1QqtEAV9BwoZgz7XCcAISKAiSCyxSb7U9TMh5rdqWav6CNQxjqq5RM4sVFq6E/fY3W3Hp4X31
	dTt4wEja9a5oKbSKDg/CspfEFqvzC7zcj3P1Eu4ichc+NFkoDYPItB4MJKqht/6ylYuksj78eh0
	/pHdpnprZASImW+kgvVn/2pVsVaNgi2e0PhtMOsKfVbxJ6dWjpdVLctCP1QnS4j6wRK5v1Wp5Jj
	Ihu2+CxAgbVfARJXZAZBbHvwhUuT2CPISn3+R77lBweKJT1J+tSyo+OB7P8dJNhDkEbU0et99/I
	DE4gRK1Gszkkm6PIAW6fwxNk5xMGIOawTvOug3DRgrkebzOZU2ahZsMgFsqHIaBA==
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408211cf.70.1797126873553;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:164d:b0:55b:fd16:a2b0 with SMTP id d75a77b69052e-55ea9db587amr52408071cf.70.1797126873161;
        Sat, 12 Dec 2026 17:54:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:00 +0200
Subject: [PATCH v3 07/15] media: iris: support read-only controls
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
Message-Id: <20261213-iris-vp8-v3-7-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2327;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ke99eJjIGG9GCoYHQRkgxav+dIHvhAwNXHRO2eZs/CU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq38YPdLUNYIlrVqUlrD1O3iQ50ixsXRxLFN
 7mGML/OxXCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36twAKCRCLPIo+Aiko
 1eK+CACq122gVsyb9Wwi8HqCZiLY6C1pdfMon5k7Q1rbzOfeij1jk7jPCdWl2F6alPDUfpOZmQ3
 eOQgNLQcyiSNYcHF15DYqJZOJmon0podQJhRiSuYxABPS89nwVmLeV+0GDaFDopwTEtNteWB3fw
 054xlsBZj4VWAERR/XG53rCE86XnZ+NsLcpgXIWf/04lbBVmxsyDsaLB0Ka3ABlkwc+HKDbtFpg
 qK7/53oC7TTmdFYdfAOyLbMfxUGghC288qYGYH9cbPU9tBrjiuYhTtTZT6PybP1yEhAoqOTBe2H
 0Ha1rr5nYin/tFlbx4xEW1tZ97xeGUARpeH0GBsgq81Y/wwf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXwNvniCxyvtN/
 EfceAHbW6TVs2XG6oU8rjCyC6sq/Qw7xzj+7138JDnuyEwdrAKUDynBh4kcyxs+gi4w0QI3RUfj
 1Uwl+cAUH1iygTaM6bGtQde5qswLA6wW24Ff2vzDFdGGqZHQsIc24aP+CMepCMHKV9RpX1ddzAJ
 yUMmI6yUH1HWSiVPC5+jK9hfd164S+r18gwi0DLrwnNNZQb+ET6AY7JDMDlyGmurmSVznJ6jjOV
 1fgTDbXEHfxiMZzlFWO9iiCqbovN+Aolbdctze4ryR9WcTjj6uuQbqmAxmHTDSfMOQLLpwTYM61
 wY9mGo9hBssvbH0RFOTEuL4HHlouE1ApNBxr/dNB3aa9U1/+LR45gHlxYcnfyfRyCjPqmcJYY3z
 QmqRKjEWVDnCKVCWPHVUX6LSRm2IRIufTMa+HIlvSuMd+GC9FvqTA+Hx4rAX8VMJj1hu01YmktC
 RDKv4wDZNAa90jwxoXw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dfada cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zz1aA_tLVwifCAq67G8A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: NYwOQxjtiAZ-Zh_O4SrNHlMZ0OsyCip6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2YzVwg4qOEnu
 sq//Bw6Cyy6MF/iawkSesWvgEpd+NoyOxK8fubKFbswMhojHUPq+oZggarx/yKvQkPj+IRI/1Ac
 BRihF9WZVMHhH3YfiPU1ndST9TP8WXk=
X-Proofpoint-ORIG-GUID: NYwOQxjtiAZ-Zh_O4SrNHlMZ0OsyCip6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Some decoder controls describe the bitstream rather than configure the
decoder, for example the profile and level of the stream being decoded.
Userspace cannot meaningfully set them, and the driver needs to update
them from the parameters reported by the firmware.

Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
read-only. The V4L2 core already rejects writes from userspace to such
controls, so the only updates reaching the s_ctrl handler come from the
driver itself: store the value without the streaming-state checks that
apply to client-set controls, and without marking it as set by the client.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..f1903e028ea8 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	if (!iris_valid_cap_id(cap_id))
 		return -EINVAL;
 
+	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
+		inst->fw_caps[cap_id].value = ctrl->val;
+		return 0;
+	}
+
 	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	if (vb2_is_streaming(q) &&
 	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
@@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
 			goto error;
 		}
 
+		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
+			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 		ctrl_idx++;
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 30cfa3d793b2..47bca539d50d 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_READ_ONLY		= BIT(7),
 };
 
 struct platform_inst_fw_cap {

-- 
2.47.3

