Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533292;
	b=Y1HhkTRXm7elyOJ3GF/YM/S2GeVr6JwBr8eRQQcx0F0mLGPiX6EZQ+VnSGPEDlm22MOu
	 Zhxr0P4hWIWqP7avgWs/gI50C06LHQthzm5IAotfVHxDEZuX6z9/sz6P+dW6eJZc9tSGr
	 Nk5k0Z3u6GoFpZrlejaKab0aguQjkzNrTOE1mBrD5B9LwFBX9B3yXnf3yMSbJa/3K3AAv
	 Q6dI9s9ZHYQD2NS0ifJnzp02ciwjkbZVSoW1532S8o3ZndMB5kJYB9SfFflXuroEeX03T
	 4xojmcQzuGC4q7X6EBamrf9/K3uNtXEx4cVGAlFNCDw5wAaPzhw2ltLEb2UZODfIriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5lotVV8z9Pl9WAc5lfohLyTAFkBNoglaVTN5kk/vvLo=;
	b=eo5kTmGBnvW/I6sb2K1xMefgv8cbVcIjMFkNKrlpNiDu72nxyq+llDgpf92fjGHzSn9w
	 kdLREiKizVu+5f4NLRoP0dc8Ph5enKMeYH7udGQ9sJTWQzLHF4HohAipYqRAz0L/zgaDq
	 /MAbGiypRUVStBGUYeAYTJXYW7VByVNjEXp0cJBkjk5QdLh0h/Lqx9oLhE5wbgrGcxJPs
	 3JXGfdBsay84TD9m3Q/u+/tdlaCifbTRHDFOcL3g2/uou7YSN6x1QpM64zpqT1N+xCps+
	 7upSw5LFIVWY7dv3sEXwgVnXCD5/ZcrE/zkk8UCOLzAbpCb6EEUHWOqDAiO5PQfdULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZ4ZtPu7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVdDRdua;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EED606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZ4ZtPu7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVdDRdua
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lMI1169682
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5lotVV8z9Pl
	9WAc5lfohLyTAFkBNoglaVTN5kk/vvLo=; b=KZ4ZtPu7eAvlmP36Zjo156NOoHA
	bnFPdr8jZVkvZhHUR3UPxckGQ1iciQZggIUgrSD974wPjL19q3GtBMUoZGW/zwc1
	kpJ9Q4u2zSo3yzDsxcxwyrsosg8Ww9/vuufX1OJifc618uQmo5jsTVnXvJMGwWg/
	Eg+zcrLIBAMWx//aXfRigRCiOcU/vj0U5Pbph3l+Z5g3gUgW5bg9BAdEusW9f68o
	UL0dL4gRUL/TlqenakCFlPBdDGzuJN/tecDZ6TfpvT2j8QQc8vJJ91Awsn15z7ch
	BSfCodpZbdAQPhjlgrVfr3TTR6/dsHN6lBoJdKEtPYjMAxxBKRHiOZ8Tozw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunt1e9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:48:11 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so16318125ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533291; x=1798138091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lotVV8z9Pl9WAc5lfohLyTAFkBNoglaVTN5kk/vvLo=;
        b=JVdDRduaJbs+d/MuvKMh9HHhUVLv+5uR+prah+LO51R1bO0c3o1/RmusL8Woz4hI4i
         al/KU/Mtcm6H7lZiPGGziyQOrWbFJrQkH5w17D6GpHsgdaBCVFQIBZKzAhrZJQ3jo4u/
         VxOWlg9P9mzq305QCNiYT+rFjjOrMu6vCB013tnqf7wenzXBCeJa9SKRIoHoZGqmqv1G
         9l0yNuxbIgwiMxLFyrJNnvx0hAJXVOphFspPlxgQCcmzTrZiNtPsLPrkoe/0YDE6O0Rk
         cvjHEoVmz/kvYNFdKqmhTdn9XQCd5biZKPGTbYnTc7SPrPseKgLPzAO8Nkeu3KscWpva
         wwcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533291; x=1798138091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lotVV8z9Pl9WAc5lfohLyTAFkBNoglaVTN5kk/vvLo=;
        b=keYG8By7mf8atgmRzZx1Asvu/P7qrEOvxH01gLdVkQdJVl6nHL+Mery+FsbgyaMf2I
         8K0YzZBVXM5K2AvZXk6Qb/iIZdaRT3QVsn3ZtYDA5ILPPklYdNQw7VyV5Ye1Lx6oYgr6
         iJmz6EtZDFIhEcrIQfDw/Zi+Dtz91ewpEl6UxlZxB7zBE9srpt1kdj0Ui/KIJWAdBTO7
         2VmqYod1Fs5o3EnBlcaMVTznWMlJNffq7Jls+Zt9sQU47Jcl87u7M8sjy2YsgJoDAHUa
         U0jOpBMEaEedhca/BRvyTzfD2bQCEpPGaMD7HsdVPw2NVeHnJLU3y5tHGGvEbWh4VV3z
         t0Xw==
X-Forwarded-Encrypted: i=1; AL+hErFq7dXg8K6vueMt3v8Qyim5zEBRdlK73QqcX6MwDP/WXr1bOdn+n2wf9AbmdWjYEzk3kXl+q3zi5//qiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbTmTO2+BqZKXuApP+ZmRBkAuJ0Gi8cCKV2S109idf6kZx8sla
	dEsdlxK3ciVW9nen6YXwInzSoVTpsRW9/z3CQimo2fzERMIz+uMQwdl2dI6YoiZgIeRB1Jdn2dY
	aNiUhaIcvjx+GLI94ELUVDDfj/Tga3i9AX3NhNDqOjVf+vs7a5SUt4CXpQ4gOmxfjZw==
X-Gm-Gg: AZFdTZfEPRrAtCYCErjGBEp2GzJQ22735ZBkTKtejMOedsOSs3TTC3Mej2K8msswnDh
	gMj0EarhLh+um5sxAEjE2LGUJNNM/JQMwESOouJaBEbOZOJnMrZvPmWlLmEYDwUgmJN/UjPMjnM
	9ot7mWcSxcfuGqFR2ldwSYjwvpx74wJGEH0seejGDxjzE2ZdIqdMMLdgnktVohobSVeli/UYZq5
	VVdOlEEgPRv8ksrOKryhBQoQBOVoVcMJMEgOyXawIkqWQgv+p4ZZSX78L5nYqW+6KGce3tiExTc
	dRzOFguiAf0mn61Dmgmd3NbiqKHaz4x4DxEQwCSEICu4yMMFVOnbO4kNUEWXKsy7SmXCMfuiPXz
	y+70SROpzHX11m48mxO9Cn/ZHb658tK/TCvAcU7Z77lILUY2bHGLEOZDNV9tDZo2IgfvCmfTaTF
	OTclMSLu++z4Ox
X-Received: by 2002:a17:902:ecd0:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f548cab298mr27933615ad.18.1797533290614;
        Thu, 17 Dec 2026 10:48:10 -0800 (PST)
X-Received: by 2002:a17:902:ecd0:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f548cab298mr27933355ad.18.1797533290072;
        Thu, 17 Dec 2026 10:48:10 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:09 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 11/36] media: qcom: av1e: Boot the VPU
Date: Fri, 18 Dec 2026 00:15:59 +0530
Message-ID: <20261217184700.2460913-12-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX6Irujche90jl
 d1knQsX4IbZ7rblZyTXIcx8s6Sljfy3W+Z9GxZguCs9YawsTEFt31kZbIvhnQ/43zye6v7miJia
 f7+PHlefCvDMpYI4phvMK2VMoJtHyYs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX0z/he6MyNNnH
 cxkLmiqcMD2gcoDT7+szxzJfbQ15bN5zUvObNiTKFHkpzHvVcLMEUwYPinMePZD+2HZvhXyXWbv
 M4ubiHAX5M9qVIFn+omJON8A4LpZoxAhKdR5/KK3W1Dwz8AS5/U2jzMEfKGqAQhMBsavfkrJ0KR
 giuE8OnCO7dEkbhExTvyjZz560pzcHjH8q2q1tZUnzLtzvFsHWhzAFBluvEbTGQ5deHX7sMui0w
 iEuQyiA09SstW5UpClkN1CmM8QmPxsh2isYDrMnV6gyNBMM77lsfOgP99S2JZSAfu9LsG+XUu54
 KxKPy98nZKC1+UcfYtk8TuLLx2bFsnbGWTm/jNG31QVxoQE/2JOAD2to4xSTtdLZHi1Cwf9WQnm
 8GSALE8SoQzMY5hpntubEbDS4Lplv9qoeW4ctrNSvEH/849o4sd88zUuUElzGbvOknkO3DP9uOl
 sZQ9GZKLofvMWOfqk6w==
X-Proofpoint-GUID: TfZtCviN27inT9rb-WmyHDCCA6GycZri
X-Proofpoint-ORIG-GUID: TfZtCviN27inT9rb-WmyHDCCA6GycZri
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b242e6b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=tKaO33RjSTbwvHZAeOQA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

After the firmware is loaded, boot the VCPU with the INIT_VPU register
command, which also hands the firmware the addresses of the HFI queue
table and of the SFR buffer. Then read the firmware and product
identification with GET_VPU_INFO. Both commands are written to the
command I/O space of the VPU and polled for completion; the host does
not need the interrupt yet. INIT_VPU unmasks the VPU source in the TOP
interrupt mask, so that the interrupt is there once the driver takes it.

At remove, mask and clear the VPU interrupt and soft reset the VPU and
V-CPU through the AON NOC reset handshake before the firmware is
unloaded and the block is powered down.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  |  38 ++-
 drivers/media/platform/qcom/av1e/av1e_core.h  |   9 +
 .../platform/qcom/av1e/av1e_vpu_common.c      | 275 ++++++++++++++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      |   5 +
 .../qcom/av1e/av1e_vpu_register_defines.h     |  75 +++++
 5 files changed, 401 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 637211428946..39b8b2c3d216 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -17,17 +17,53 @@
 #include "av1e_hfi_queue.h"
 #include "av1e_vpu_common.h"
 
+/* Load the firmware and boot the VPU: INIT_VPU, then GET_VPU_INFO */
 static int av1e_core_vpu_init(struct av1e_core *core, const struct firmware *fw)
 {
+	int ret;
+
 	av1e_vpu_init_top_regs(core);
 
-	return av1e_fw_load(core, fw);
+	av1e_vpu_init_cmd_io_space(core);
+
+	ret = av1e_fw_load(core, fw);
+	if (ret)
+		return ret;
+
+	ret = av1e_vpu_init_vpu(core);
+	if (ret) {
+		dev_err(core->dev, "INIT_VPU failed %d\n", ret);
+		/* The VPU interrupts are already enabled */
+		goto err_deinit_vpu;
+	}
+
+	ret = av1e_vpu_get_vpu_info(core);
+	if (ret) {
+		dev_err(core->dev, "GET_VPU_INFO failed %d\n", ret);
+		goto err_deinit_vpu;
+	}
+
+	return 0;
+
+err_deinit_vpu:
+	av1e_vpu_deinit_vpu(core);
+	av1e_fw_unload(core);
+
+	return ret;
 }
 
+/*
+ * The firmware is always unloaded, even when DEINIT fails, so the TZ side is
+ * never left half torn down.
+ */
 static void av1e_core_vpu_deinit(struct av1e_core *core)
 {
 	int ret;
 
+	ret = av1e_vpu_deinit_vpu(core);
+	if (ret)
+		dev_err(core->dev, "VPU deinit failed %d\n", ret);
+
 	ret = av1e_fw_unload(core);
 	if (ret)
 		dev_err(core->dev, "PIL unload failed %d\n", ret);
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 5d4935894a43..24a9ea64243c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -72,6 +72,15 @@ struct av1e_hfi_data {
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
 struct av1e_vpu_info {
 	u32 hw_version;
+	u32 fw_version;
+	u32 product_name;
+	u32 product_version;
+	u32 conf_feature;
+	u32 conf_date;
+	u32 conf_revision;
+	u32 conf_type;
+	u32 product_id;
+	u32 customer_id;
 };
 
 /* Clocks, named in av1e_clk_names[] */
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
index 05bba0311e89..70ecfc4c6fad 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -7,12 +7,15 @@
 
 #include <linux/bitfield.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 
 #include "av1e_core.h"
 #include "av1e_resources.h"
 #include "av1e_vpu_common.h"
 #include "av1e_vpu_register_defines.h"
 
+#define AV1E_REG_POLL_TIMEOUT_US	(AV1E_REG_READ_SLEEP_US * AV1E_REG_READ_MAX_TRIES)
+
 static void __iomem *av1e_reg(struct av1e_core *core, u32 offset)
 {
 	if (offset >= AV1E_WRAPPER_TOP_PS_AV1E_BASE)
@@ -23,6 +26,125 @@ static void __iomem *av1e_reg(struct av1e_core *core, u32 offset)
 	return core->reg_base + offset;
 }
 
+/*
+ * Checks if VCPU is busy or free to accept a command, not VPU status.
+ */
+static bool av1e_vpu_is_vcpu_cmd_status_free(struct av1e_core *core)
+{
+	u32 val;
+	int ret;
+
+	ret = readl_poll_timeout(av1e_reg(core, AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS), val,
+				 !(val & AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS_BMSK),
+				 AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
+	if (ret) {
+		dev_err(core->dev, "VCPU CMD status busy (0x%x)\n", val);
+		return false;
+	}
+
+	return true;
+}
+
+/*
+ * Checks if the command written executed successfully, returns the failure
+ * reason otherwise.
+ */
+static bool av1e_vpu_is_cmd_succeeded(struct av1e_core *core, u32 *fail_reason)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_CMD_COMMON_RET_SUCCESS));
+	if (!(val & AV1E_CMD_COMMON_RET_SUCCESS_RUN_CMD_STATUS_BMSK)) {
+		*fail_reason = readl(av1e_reg(core, AV1E_CMD_COMMON_RET_FAIL_REASON));
+		return false;
+	}
+
+	return true;
+}
+
+static void av1e_vpu_int_enable(struct av1e_core *core)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_ENABLE));
+	val |= AV1E_CONTROL_REG_VPU_VINT_ENABLE_CMD_DONE_BMSK;
+	writel(val, av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_ENABLE));
+}
+
+static void av1e_vpu_int_disable(struct av1e_core *core)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_ENABLE));
+	val &= ~AV1E_CONTROL_REG_VPU_VINT_ENABLE_CMD_DONE_BMSK;
+	writel(val, av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_ENABLE));
+}
+
+static void av1e_vpu_int_mask(struct av1e_core *core)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+	val &= ~AV1E_TOP_AV1E_IRQ_MASK_WAVE6VPU_MASK_BMSK;
+	writel(val, av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+}
+
+static void av1e_vpu_int_unmask(struct av1e_core *core)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+	val |= AV1E_TOP_AV1E_IRQ_MASK_WAVE6VPU_MASK_BMSK;
+	writel(val, av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+}
+
+static void av1e_vpu_int_clear(struct av1e_core *core)
+{
+	u32 val;
+
+	writel(AV1E_TOP_AV1E_IRQ_CLR_WAVE6VPU_CLR_BMSK, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CLR));
+	writel(AV1E_TOP_AV1E_IRQ_CMD_CLR_BMSK, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CMD));
+	writel(0, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CLR));
+
+	val = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
+	val |= AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK;
+	writel(val, av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_REASON_CLR));
+
+	writel(AV1E_CONTROL_REG_VPU_VINT_CLEAR_VINTCLR_BMSK,
+	       av1e_reg(core, AV1E_CONTROL_REG_VPU_VINT_CLEAR));
+}
+
+/*
+ * Soft reset of VPU and V-CPU through the AON NOC reset handshake, before the
+ * block is powered down.
+ */
+static int av1e_vpu_soft_reset(struct av1e_core *core)
+{
+	u32 ack_sel = AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_ACKSEL_BMSK;
+	u32 rst_req = AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_RSTREQ_BMSK;
+	u32 val;
+	int ret;
+
+	writel(ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
+	writel(rst_req | ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
+
+	ret = readl_poll_timeout(av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW), val,
+				 val & AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW_AV1E_RSTACK_BMSK,
+				 AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
+	if (ret)
+		dev_err(core->dev, "failed to get reset ack for soft reset\n");
+
+	writel(ack_sel, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
+	writel(0, av1e_reg(core, AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW));
+
+	return ret;
+}
+
+void av1e_vpu_host_int_req(struct av1e_core *core)
+{
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VPU_HOST_INT_REQ));
+}
+
 void av1e_vpu_init_top_regs(struct av1e_core *core)
 {
 	struct av1e_vpu_info *info = &core->vpu_info;
@@ -55,6 +177,159 @@ void av1e_vpu_init_top_regs(struct av1e_core *core)
 		readl(av1e_reg(core, AV1E_TOP_AV1E_NOC_CFG)));
 }
 
+/*
+ * Initialize command IO space (0x200 - 0x5ff of the VPU register space).
+ */
+void av1e_vpu_init_cmd_io_space(struct av1e_core *core)
+{
+	static const u32 regs[] = {
+		AV1E_CMD_COMMON_COMMAND,
+		AV1E_CMD_COMMON_CMD_OPTION,
+		AV1E_CMD_COMMON_RET_SUCCESS,
+		AV1E_CMD_COMMON_RET_FAIL_REASON,
+		AV1E_CMD_COMMON_CMD_INSTANCE_INFO,
+		AV1E_INIT_VPU_CMD_INIT_HW_OPTION,
+		AV1E_INIT_VPU_CMD_INIT_QTABLE_BASE,
+		AV1E_INIT_VPU_CMD_INIT_SFR_BASE,
+		AV1E_GET_VPU_INFO_RET_FW_VERSION,
+		AV1E_GET_VPU_INFO_RET_PRODUCT_NAME,
+		AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION,
+		AV1E_GET_VPU_INFO_RET_STD_DEF0,
+		AV1E_GET_VPU_INFO_RET_STD_DEF1,
+		AV1E_GET_VPU_INFO_RET_CONF_FEATURE,
+		AV1E_GET_VPU_INFO_RET_CONF_DATE,
+		AV1E_GET_VPU_INFO_RET_CONF_REVISION,
+		AV1E_GET_VPU_INFO_RET_CONF_TYPE,
+		AV1E_GET_VPU_INFO_RET_PRODUCT_ID,
+		AV1E_GET_VPU_INFO_RET_CUSTOMER_ID,
+	};
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(regs); i++)
+		writel(0x0, av1e_reg(core, regs[i]));
+}
+
+/* Program the queue table and SFR base of the boot commands */
+static void av1e_vpu_set_qtable_sfr_base(struct av1e_core *core)
+{
+	writel(0x0, av1e_reg(core, AV1E_CONTROL_REG_VPU_REMAP_CTRL));
+	writel(0x0, av1e_reg(core, AV1E_INIT_VPU_CMD_INIT_HW_OPTION));
+	writel(core->hfi.alloc_daddr, av1e_reg(core, AV1E_INIT_VPU_CMD_INIT_QTABLE_BASE));
+	writel(core->hfi.sfr_buffer.engine_addr, av1e_reg(core, AV1E_INIT_VPU_CMD_INIT_SFR_BASE));
+}
+
+/*
+ * Common tail of the register commands: wait for the VCPU to consume the
+ * command, then check RET_SUCCESS.
+ */
+static int av1e_vpu_wait_cmd_done(struct av1e_core *core, const char *name)
+{
+	u32 fail_reason = 0;
+
+	if (!av1e_vpu_is_vcpu_cmd_status_free(core)) {
+		dev_err(core->dev, "VCPU didn't consume %s cmd\n", name);
+		return -EBUSY;
+	}
+
+	if (!av1e_vpu_is_cmd_succeeded(core, &fail_reason)) {
+		dev_err(core->dev, "%s failed, fail reason 0x%x\n", name, fail_reason);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+/* INIT_VPU boots the VCPU after the PIL load */
+int av1e_vpu_init_vpu(struct av1e_core *core)
+{
+	int ret;
+
+	av1e_vpu_set_qtable_sfr_base(core);
+	av1e_vpu_int_unmask(core);
+	av1e_vpu_int_enable(core);
+
+	if (!av1e_vpu_is_vcpu_cmd_status_free(core)) {
+		dev_err(core->dev, "VCPU not free to accept INIT_VPU cmd\n");
+		return -EBUSY;
+	}
+
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS));
+	writel(AV1E_HWIO_INIT_VPU_CMD, av1e_reg(core, AV1E_CMD_COMMON_COMMAND));
+	/* Cleared again right before the core start */
+	writel(0x0, av1e_reg(core, AV1E_CONTROL_REG_VPU_REMAP_CTRL));
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VPU_REMAP_CORE_START));
+
+	ret = av1e_vpu_wait_cmd_done(core, "INIT_VPU");
+	if (ret)
+		return ret;
+
+	/* core->vpu_info is filled from GET_VPU_INFO, these are only logged */
+	dev_dbg(core->dev, "INIT_VPU product 0x%x/0x%x conf date 0x%x rev 0x%x type 0x%x\n",
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_PRODUCT_NAME)) &
+		AV1E_CONTROL_REG_RET_PRODUCT_NAME_BMSK,
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_PRODUCT_VERSION)) &
+		AV1E_CONTROL_REG_RET_PRODUCT_VERSION_BMSK,
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_CONF_DATE)),
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_CONF_REVISION)),
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_CONF_TYPE)));
+	dev_dbg(core->dev, "VCORE0_CFG 0x%x VCORE_PRESENT 0x%x UART status 0x%x tx 0x%x\n",
+		readl(av1e_reg(core, AV1E_CONTROL_REG_RET_VCORE0_CFG)),
+		readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_RET_VCORE_PRESENT)),
+		readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_DBG_SW_UART_STATUS)),
+		readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_DBG_SW_UART_TX)));
+
+	return 0;
+}
+
+int av1e_vpu_deinit_vpu(struct av1e_core *core)
+{
+	av1e_vpu_int_clear(core);
+	av1e_vpu_int_disable(core);
+	av1e_vpu_int_mask(core);
+
+	return av1e_vpu_soft_reset(core);
+}
+
+int av1e_vpu_get_vpu_info(struct av1e_core *core)
+{
+	struct av1e_vpu_info *info = &core->vpu_info;
+	int ret;
+
+	if (!av1e_vpu_is_vcpu_cmd_status_free(core)) {
+		dev_err(core->dev, "VCPU not free to send GET_VPU_INFO cmd\n");
+		return -EBUSY;
+	}
+
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS));
+	writel(0x0, av1e_reg(core, AV1E_CMD_COMMON_CMD_INSTANCE_INFO));
+	writel(0x0, av1e_reg(core, AV1E_CMD_COMMON_CMD_OPTION));
+	writel(AV1E_HWIO_GET_VPU_INFO_CMD, av1e_reg(core, AV1E_CMD_COMMON_COMMAND));
+	av1e_vpu_host_int_req(core);
+
+	ret = av1e_vpu_wait_cmd_done(core, "GET_VPU_INFO");
+	if (ret)
+		return ret;
+
+	info->fw_version = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_FW_VERSION));
+	info->product_name = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_PRODUCT_NAME)) &
+			     AV1E_GET_VPU_INFO_RET_PRODUCT_NAME_BMSK;
+	info->product_version = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION)) &
+				AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION_BMSK;
+	info->conf_feature = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_CONF_FEATURE));
+	info->conf_date = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_CONF_DATE));
+	info->conf_revision = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_CONF_REVISION));
+	info->conf_type = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_CONF_TYPE));
+	info->product_id = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_PRODUCT_ID));
+	info->customer_id = readl(av1e_reg(core, AV1E_GET_VPU_INFO_RET_CUSTOMER_ID));
+
+	dev_info(core->dev,
+		 "fw version 0x%x product 0x%x/0x%x conf feature 0x%x date 0x%x rev 0x%x type 0x%x\n",
+		 info->fw_version, info->product_name, info->product_version,
+		 info->conf_feature, info->conf_date, info->conf_revision, info->conf_type);
+
+	return 0;
+}
+
 /*
  * Bus vote, MMCX/MXC rails, OPP, AV1ECC core GDSC, then clocks. The block
  * registers are only accessible once all of these are on.
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
index 667239e422f6..9b051889178c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -10,7 +10,12 @@
 
 struct av1e_core;
 
+void av1e_vpu_host_int_req(struct av1e_core *core);
 void av1e_vpu_init_top_regs(struct av1e_core *core);
+void av1e_vpu_init_cmd_io_space(struct av1e_core *core);
+int av1e_vpu_init_vpu(struct av1e_core *core);
+int av1e_vpu_deinit_vpu(struct av1e_core *core);
+int av1e_vpu_get_vpu_info(struct av1e_core *core);
 int av1e_vpu_power_on(struct av1e_core *core);
 void av1e_vpu_power_off(struct av1e_core *core);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
index c6e88d41eecb..f95ee940640a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -61,6 +61,9 @@
 #define AV1E_TOP_AV1E_IRQ_STATUS_AXIRRESP_DECERR_IRQ_BMSK	0x4
 #define AV1E_TOP_AV1E_IRQ_STATUS_AV1ENOC_IRQ_BMSK	0x2
 #define AV1E_TOP_AV1E_IRQ_STATUS_WAVE6VPU_IRQ_BMSK	0x1
+#define AV1E_TOP_AV1E_IRQ_CMD				(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x3c)
+#define AV1E_TOP_AV1E_IRQ_CMD_CLR_BMSK			0x10000
+#define AV1E_TOP_AV1E_IRQ_CMD_SET_BMSK			0x1
 #define AV1E_TOP_AV1E_AXI_BURST_BREAKUP			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x44)
 #define AV1E_TOP_AV1E_AXI_BURST_BREAKUP_WR_EN_BMSK	0x10000
 #define AV1E_TOP_AV1E_AXI_BURST_BREAKUP_RD_EN_BMSK	0x1
@@ -69,8 +72,80 @@
 #define AV1E_TOP_AV1E_NOC_CFG_NON_SECURE_BMSK		0x100
 #define AV1E_TOP_AV1E_NOC_CFG_TOPO_ID_BMSK		0x1f
 
+#define AV1E_WRAPPER_TOP_AV1E_NOC_BASE			0x4000
+#define AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW		(AV1E_WRAPPER_TOP_AV1E_NOC_BASE + 0x8008)
+#define AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_ACKSEL_BMSK	0x100
+#define AV1E_NOC_AV1E_AON_NOC_RESET_REQ_LOW_AV1E_RSTREQ_BMSK	0x1
+#define AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW		(AV1E_WRAPPER_TOP_AV1E_NOC_BASE + 0x8010)
+#define AV1E_NOC_AV1E_AON_NOC_RESET_ACK_LOW_AV1E_RSTACK_BMSK	0x1
+
 #define AV1E_WRAPPER_TOP_AV1E_UBWC_RD_BASE		0x40000
 
 #define AV1E_WRAPPER_TOP_PS_AV1E_BASE			0x100000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x34)
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK	0x8000
+#define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_DBG_MSG_NOTIFY_BMSK	0x2000
+#define AV1E_CONTROL_REG_VPU_HOST_INT_REQ		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x38)
+#define AV1E_CONTROL_REG_VPU_VINT_CLEAR			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x3c)
+#define AV1E_CONTROL_REG_VPU_VINT_CLEAR_VINTCLR_BMSK	0x1
+#define AV1E_CONTROL_REG_VPU_VINT_ENABLE		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x48)
+#define AV1E_CONTROL_REG_VPU_VINT_ENABLE_CMD_DONE_BMSK	0x8000
+#define AV1E_CONTROL_REG_VPU_VINT_ENABLE_DBG_MSG_NOTIFY_BMSK	0x2000
+#define AV1E_CONTROL_REG_VPU_REMAP_CTRL			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x60)
+#define AV1E_CONTROL_REG_VPU_REMAP_CTRL_ENDIAN_BMSK	0xf0000
+#define AV1E_CONTROL_REG_VPU_REMAP_CTRL_REMAP_IDX_BMSK	0x3000
+#define AV1E_CONTROL_REG_VPU_REMAP_CTRL_REMAP_PSIZE_BMSK	0x1ff
+#define AV1E_CONTROL_REG_VPU_REMAP_CORE_START		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x6c)
+#define AV1E_CONTROL_REG_VPU_REMAP_CORE_START_BMSK	0x1
+#define AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x70)
+#define AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS_BMSK	0x1
+#define AV1E_CONTROL_REG_RET_PRODUCT_NAME		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x90)
+#define AV1E_CONTROL_REG_RET_PRODUCT_NAME_BMSK		0xf
+#define AV1E_CONTROL_REG_RET_PRODUCT_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x94)
+#define AV1E_CONTROL_REG_RET_PRODUCT_VERSION_BMSK	0xf
+#define AV1E_CONTROL_REG_RET_CONF_DATE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xa4)
+#define AV1E_CONTROL_REG_RET_CONF_REVISION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xa8)
+#define AV1E_CONTROL_REG_RET_CONF_TYPE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xac)
+#define AV1E_CONTROL_REG_RET_VCORE0_CFG			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xb0)
+#define AV1E_CONTROL_REG_VPU_RET_VCORE_PRESENT		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xc0)
+#define AV1E_CONTROL_REG_VPU_RET_VCORE_PRESENT_VCORE_PRESENT_BMSK	0xf
+#define AV1E_CONTROL_REG_VPU_DBG_SW_UART_STATUS		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xf0)
+#define AV1E_CONTROL_REG_VPU_DBG_SW_UART_STATUS_VPU_DBG_SW_UART_STATUS_BMSK	0xf
+#define AV1E_CONTROL_REG_VPU_DBG_SW_UART_TX		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0xf4)
+#define AV1E_CONTROL_REG_VPU_DBG_SW_UART_TX_VPU_DBG_SW_UART_TX_BMSK	0xf
+#define AV1E_CMD_COMMON_COMMAND				(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x200)
+#define AV1E_CMD_COMMON_CMD_OPTION			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x204)
+#define AV1E_CMD_COMMON_RET_SUCCESS			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x208)
+#define AV1E_CMD_COMMON_RET_SUCCESS_RUN_CMD_STATUS_BMSK	0x1
+#define AV1E_CMD_COMMON_RET_FAIL_REASON			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x20c)
+#define AV1E_CMD_COMMON_RET_FAIL_REASON_FAIL_REASON_BMSK	0xffffffff
+#define AV1E_CMD_COMMON_CMD_INSTANCE_INFO		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x210)
+#define AV1E_INIT_VPU_CMD_INIT_HW_OPTION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x22c)
+
+#define AV1E_INIT_VPU_CMD_INIT_QTABLE_BASE		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x230)
+
+#define AV1E_INIT_VPU_CMD_INIT_SFR_BASE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x234)
+#define AV1E_GET_VPU_INFO_RET_FW_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x300)
+#define AV1E_GET_VPU_INFO_RET_PRODUCT_NAME		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x304)
+#define AV1E_GET_VPU_INFO_RET_PRODUCT_NAME_BMSK		0xf
+#define AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x308)
+#define AV1E_GET_VPU_INFO_RET_PRODUCT_VERSION_BMSK	0xf
+#define AV1E_GET_VPU_INFO_RET_STD_DEF0			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x30c)
+#define AV1E_GET_VPU_INFO_RET_STD_DEF1			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x310)
+#define AV1E_GET_VPU_INFO_RET_CONF_FEATURE		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x314)
+#define AV1E_GET_VPU_INFO_RET_CONF_DATE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x318)
+#define AV1E_GET_VPU_INFO_RET_CONF_REVISION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x31c)
+#define AV1E_GET_VPU_INFO_RET_CONF_TYPE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x320)
+#define AV1E_GET_VPU_INFO_RET_PRODUCT_ID		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x324)
+#define AV1E_GET_VPU_INFO_RET_CUSTOMER_ID		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x328)
+
+/* Commands, written to AV1E_CMD_COMMON_COMMAND */
+#define AV1E_HWIO_INIT_VPU_CMD				0x0001
+#define AV1E_HWIO_WAKEUP_VPU_CMD			0x0002
+#define AV1E_HWIO_SLEEP_VPU_CMD				0x0004
+#define AV1E_HWIO_GET_VPU_INFO_CMD			0x4000
+
+#define AV1E_REG_READ_SLEEP_US				10
+#define AV1E_REG_READ_MAX_TRIES				2000
 
 #endif
-- 
2.43.0

