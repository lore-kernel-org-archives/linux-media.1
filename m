Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594959;
	b=nKBqB+PGcXOP77FtlUg3J1py/KHN5X2uzXnFuDVLWOpprbt24u6NTsjXgv22Fzb7M5yD
	 KknT+Uaisa5nDwa7Xioa4Mp2gtmUWy67jfkdc8Vl/Af7T35MpjkBg3eD/eTP19+LtG0wb
	 lvAEyT45yAisuiH2/+7w3tRYYlQmmpysEYah6nxBR69qvAMkpZYQh3KmgPSb6/xqupKpl
	 JtKGvQ9JeU9CfWW6qi5N+sUVSsxy30cSd0LWPVByl5BdI2qtaqeqfCyztawKmf9sFtcE/
	 owybSrMSDc20v0AFoUsv0D1RcVXyRksQnASHxma+I6NFcIEDqplwvfdM/U0CsGB9y6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
	b=f0PV5DMRl63UMl+io2fPr6SE3w6v4UKLXB2yOaqFK8I82ky7cI7HkMrVyGn41OV281Oc
	 bL0pKzvtnYqFd5x+krGDVrbaiE5KA7tqaSH/GFEyYUfPpTtmk3GjK6cE/EIXKObsAyQFD
	 1VckcBiOCL2JKuDdBE95ckgZ+mEso3i14+g43NThOGUKizhLl8M2r5ENv2xeHCII/+lyi
	 H90MB/adk3XnhCieF0F4PW7emyDCB343Hec95qiLGcGGAYPtqSRUClyXX0RCWOO/YJZn/
	 3OKKZYsuNQssNkkkaj77ZggUWrnV3p8fvm+yeUb91G7kCLBzdDSDTXuEeudHk5HjflA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SnEWwHL1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W25uWhbs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ACB606A69A
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ACB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SnEWwHL1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W25uWhbs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6aK173565
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=; b=SnEWwHL1hHJHd+p5
	fSHkaLmYopz4C76Pgjtu/pF/wjcM/IEHP+g6408N27TFWs8M9fphYqxRT/dq/0T0
	N9vxC5jiarRKt43X4n0v8a8KTMLP6VoNi7CF2Vo7Ndi1MiIyGyybY/qRk3ZAx+AL
	P/z6fgRJtNnDiNucGyvAhYB+B5Hcmgl4nrnc1u6o+MBF2Xw35PzA6XNSXKDQMAT1
	phY8RPMHj8IR8Iw3ktLuIJZOKRUgUzvApQS8RvNKk0x+NXjYXXnoeQ9AJIHZdLf5
	gWSPEOwL5dFlNXSb/eKKOcIxk7ArT5xieh/zeRQpdd0Rzx5OHAcwUvTTaUUYDAxF
	edLZMg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso122311885a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594957; x=1798199757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
        b=W25uWhbseuEyUNpmzb9kJMiOgb0Rs4TkDvtpCTE0/EhQjSO5r0lriucLIUEboZ5BYL
         HzO3SL4jYra8hcZVfhY8EKv4ZVPr0sk08RdWB41n9JzdtVRg4WRlFAHOoHKalPQa2VWM
         uN2YTJ5Hs3X+rLY0AEC4ZW5HwADl83vOmQkl7KC9IJCP8Tgw0wkR8vgLvPpo2fcPeUkB
         /Fv+0zqhW6mlqW77vqC9B89NmitV0nBJkDqZncQceBJJ5e3wQhlcE9kpeTg6anD0RQBl
         zIMzlMIPBw6gggKOWSx5LdpJ+Ms5fu/Qkruq/nHWspZjwdHVPHMGaFjWYKr26npRI1pJ
         wQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594957; x=1798199757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
        b=IhWr5B05Ashrr+4R2wNx5VcnK/KenSDbjDCMVS+8t2xxcMIH/Tssk0yxepunoZA8zX
         ny3mwaw+nybD67eJCN6HgeVWpwhi1i6qkRiYA7oLA/ks+xuTDhZof0lULIvjSaTcq5ac
         4cHi7kvP1XOuUOf4qUuVW68lvHO11fL9etsv4zzRDn8mP6Gp8+q4rg7IdvyKppJ7oEJD
         JjK0PHZuPx8XTl5jca2J5bIv75gxT9lCCbFZkJVwWbCukS09QX8jlSx0n+ORk0dDRw8B
         UxqaheH0gsK02NhGOem7xk1ArwzoiYHPkmOxoli90934V4qi7EYSO8bIUF88ordArw/z
         e0rw==
X-Gm-Message-State: AB4q+uGJRTCaobXQCt6R7xd1Am6rK8QEL3JwLYWIEX1FkqsxnBsJ0Rc+
	j6Z8y9Cx2cfRzQul+kyDNRRSEUrhcJKBTQlP7KF5nYlcELsUO6ztEGpXBDtECnIbc7Rp4Z6YwYk
	+r6NAiKyqiM/Bx7C/Mhp292wpHUwxB/zV7wa/539C+Xr+oudPes0LYTVeuMMVTUlkxw==
X-Gm-Gg: AZFdTZcGzcD+jN2gaDXb44lE096mbp++gg01yH3lYVnuHit0Ah+ddooOU/MSqluw8h+
	+o9rwVjZxBlKergELjsCGMtlwQTrXN86HMLpBI7aWLdByP74k07PmLw1H7Al+TH5gSZxTeXHq1w
	gb8RiX7I1vIG23EJmWQpuI6LzEJEvZXdG52kXmyf2SgWUYzGU3zN2GzVk1ObPnOdTy0mXtKUwn1
	JDvAM/u8SqTdjtVCqkpolcEkjiJeE2jxidQ/6GT55pzmJ9+i7MLfPediUxMUwmSahJo0qHxjDHZ
	3vFcNudFizPWyunQVrCAWgY9IJGDaurBFnXm1xCIA8GGnUYhYXvQO9MeMws3bdcOaeSvLhrvaHx
	fGSqj932QtWBa+eeRGFS+IzCmNLEU4n33kf1jh34+F8IfV/nxqX1s6zcdWYrTC2cFqljCquRxC+
	UcU8LV/exMcYohhHqPM/oi7wWS95bQMblIAvTntZyK4bNaCA6b2cdMakUNGHIEZ5Hg93/I2+yK
X-Received: by 2002:a05:620a:9345:b0:94f:9bbd:3f7 with SMTP id af79cd13be357-94f9bccc82emr535845085a.42.1797594957058;
        Fri, 18 Dec 2026 03:55:57 -0800 (PST)
X-Received: by 2002:a05:620a:9345:b0:94f:9bbd:3f7 with SMTP id af79cd13be357-94f9bccc82emr535840985a.42.1797594956494;
        Fri, 18 Dec 2026 03:55:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:29 +0200
Subject: [PATCH v2 06/26] media: iris: don't wait for the interrupt thread
 with the core lock held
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
Message-Id: <20261218-iris-gen1-fixes-v2-6-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9215;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3QJBeiKga8YumbOQYZyoFiLt7PjvulwkEIG2JszCg8g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR80KpisuOX2VvZrv5Liwpq13SYDmGPrzjYrb
 vCJNGLAtdCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNAAKCRCLPIo+Aiko
 1eZCCACGclI2endgDwwPZnWDS/x761Zb3K/L/TsPpRaAGUgGeLq98Lcn8pFOcigfvxG7jBKKduj
 LK/nAlcA1EEHUfKif7ayw/kRorFqtPDlmnOTt3/BTpTjuBrSM/uMPrjDCOt21pEjsNRyo/h1L2W
 9jGFfX+3ZOmudQ/1DivIUmiiyYo1d2lVuBkPEQuxz+mxQXUhx7pDXs/MEJbinwYBsPGTmrr1NmD
 goq9GnpXS6oLVjFPwHkIvx7u9F+8f0AaGwSj3QoBUfuL18Mp2s9KBoxdWZVoRS91UHGw7Old/1J
 gxGj70eWOYP/5CgQUNUaPDd2twXL7F5VCjTO0nMXvAnCh+QF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: nKOqbkXg5g1BkN_FEDSuPqrVExEwQEgx
X-Proofpoint-GUID: nKOqbkXg5g1BkN_FEDSuPqrVExEwQEgx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7oQpGeRVcMJa
 cKjch2ncwdPJbJLm5+mnMm3n8k0mQ32bXiNuqUY4IfryGMiZIwCaVxG+C2J4jSIPEbYwBHAjing
 bTY+8vsYAJbE118XAHvrKGFIF+JuGYHGx0NIJtwIDMsHxrBEBKoqLpLsWsAX1ucyablmlrFIFq8
 dDNwpMLy+rrCmpWbY7SjN0ulCHqJLb8Wu19heGu7IxcYp6FY8gzHi62oX4FXK+oluushffiN1ML
 L/xEthmg0qw8J6IMOSG0h6+8X9IFzAJzxQJCKqeqTdpQ0W45JBnvNw+gEI1ogUf4Nf28oLjDsQ6
 vXPet1MHHu0G1GzOwz49yf2nuLO0mrVu/WcQcmfKk+g2daHohJh2utZK+YWbm4A3GnSm/EI4/pT
 h8Ux+a8XIVAVV2xlRad8ygtEhKisfomdo6D/Hh72+qjzeP8R8fPl4p/cxaG3tdQKJpUCrTwbPuP
 vUqa04izFh3nM3Skk5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6mfXvs4r3K8D
 Is9QzNcM1Md//wvpGJPN4UDpH1APFI3rPJL0YL0GFF9jSB1tGu6DOf33z7EWYO1EMwtP7mmYzR1
 /k3XHuExEP/yLfJq4fF7XGD/qx3fDEY=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f4e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=Kb5ArSUYdVQ7MMHu:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MFF3j01A5g2EZ9OQpkEA:9 a=QEXdDO2ut3YA:10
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

After a firmware crash on QRB2210 RB1 the system error handler never
finished: iris_core_deinit() sat in disable_irq() and the interrupt
thread sat in mutex_lock(&core->lock). Every caller of
iris_vpu_power_off() holds core->lock, and since disable_irq() replaced
disable_irq_nosync() there, powering off waits for a pending interrupt
thread, which needs core->lock before it can do anything. Runtime
suspend can hit the same deadlock whenever the firmware raises an
interrupt as the core is being suspended. Not taking the lock in the
interrupt thread wouldn't be enough either: reading the message queue
takes core->lock too, and a response may send a command, which resumes
the device and waits for the suspend in progress.

Go back to disable_irq_nosync() and stop the interrupt thread from
touching the hardware once it has been powered off instead. The thread
already takes core->lock before reading the interrupt status, and all
power on and off paths hold it, so a flag set and cleared there tells
the thread whether it may access the registers.

The thread can now still be running after the power-off, so don't let it
report an error for a core that has been shut down, and don't power off
the core a second time when it reports one for a suspended core. Wait for
it in iris_core_deinit() once the lock has been dropped, so that it can't
run into the next firmware boot or the removal of the driver.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c           | 18 ++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_core.h           |  3 +++
 drivers/media/platform/qcom/iris/iris_hfi_common.c     |  3 ++-
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c  | 10 +---------
 .../media/platform/qcom/iris/iris_hfi_gen2_response.c  | 12 +-----------
 drivers/media/platform/qcom/iris/iris_probe.c          |  2 +-
 drivers/media/platform/qcom/iris/iris_vpu_common.c     |  7 ++++++-
 7 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index 6f300f27f636..eadada66cc49 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -3,11 +3,13 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/interrupt.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_core.h"
 #include "iris_ctrls.h"
 #include "iris_firmware.h"
+#include "iris_instance.h"
 #include "iris_state.h"
 #include "iris_vpu_common.h"
 
@@ -29,10 +31,26 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	synchronize_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
 
+void iris_core_set_error(struct iris_core *core)
+{
+	struct iris_inst *inst;
+
+	mutex_lock(&core->lock);
+	if (core->state != IRIS_CORE_DEINIT) {
+		core->state = IRIS_CORE_ERROR;
+		list_for_each_entry(inst, &core->instances, list)
+			iris_inst_change_state(inst, IRIS_INST_ERROR);
+		schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	}
+	mutex_unlock(&core->lock);
+}
+
 static int iris_wait_for_system_response(struct iris_core *core)
 {
 	int ret;
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 134fbe60a7ff..19e6214a31ec 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -78,6 +78,7 @@ struct qcom_ubwc_cfg_data;
  * @hfi_sys_ops: iris HFI system ops
  * @core_init_done: structure of signal completion for system response
  * @intr_status: interrupt status
+ * @hw_powered: the hardware is powered up, its registers can be accessed
  * @sys_error_handler: a delayed work for handling system fatal error
  * @instances: a list_head of all instances
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
@@ -125,6 +126,7 @@ struct iris_core {
 	const struct iris_hfi_sys_ops		*hfi_sys_ops;
 	struct completion			core_init_done;
 	u32					intr_status;
+	bool					hw_powered;
 	struct delayed_work			sys_error_handler;
 	struct list_head			instances;
 	/* encoder and decoder have overlapping caps, so two different arrays are required */
@@ -135,5 +137,6 @@ struct iris_core {
 
 int iris_core_init(struct iris_core *core);
 void iris_core_deinit(struct iris_core *core);
+void iris_core_set_error(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d03fdc..7ae38a2d1b94 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -106,7 +106,8 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 
 	mutex_lock(&core->lock);
 	pm_runtime_mark_last_busy(core->dev);
-	iris_vpu_clear_interrupt(core);
+	if (core->hw_powered)
+		iris_vpu_clear_interrupt(core);
 	mutex_unlock(&core->lock);
 
 	if (core->hfi_sys_ops)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index d384d4a5c28b..73fb9884098e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -220,21 +220,13 @@ static void
 iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
 {
 	struct hfi_msg_event_notify_pkt *pkt = packet;
-	struct iris_inst *instance;
 
 	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
 		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
 			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
 			pkt->event_data2);
 
-	core->state = IRIS_CORE_ERROR;
-
-	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list)
-		iris_inst_change_state(instance, IRIS_INST_ERROR);
-	mutex_unlock(&core->lock);
-
-	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	iris_core_set_error(core);
 }
 
 static void
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f928c27cfe08..9bd3b005b054 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -275,19 +275,10 @@ static int iris_hfi_gen2_handle_session_error(struct iris_inst *inst,
 static int iris_hfi_gen2_handle_system_error(struct iris_core *core,
 					     struct iris_hfi_packet *pkt)
 {
-	struct iris_inst *instance;
-
 	if (pkt)
 		dev_err(core->dev, "received system error of type %#x\n", pkt->type);
 
-	core->state = IRIS_CORE_ERROR;
-
-	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list)
-		iris_inst_change_state(instance, IRIS_INST_ERROR);
-	mutex_unlock(&core->lock);
-
-	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	iris_core_set_error(core);
 
 	return 0;
 }
@@ -1067,7 +1058,6 @@ void iris_hfi_gen2_response_handler(struct iris_core *core)
 		struct iris_hfi_packet pkt = {.type = HFI_SYS_ERROR_WD_TIMEOUT};
 
 		dev_err(core->dev, "cpu watchdog error received\n");
-		core->state = IRIS_CORE_ERROR;
 		iris_hfi_gen2_handle_system_error(core, &pkt);
 
 		return;
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..6f02bb629867 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -251,7 +251,7 @@ static void iris_remove(struct platform_device *pdev)
 	if (!core)
 		return;
 
-	cancel_delayed_work_sync(&core->sys_error_handler);
+	disable_delayed_work_sync(&core->sys_error_handler);
 
 	iris_core_deinit(core);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..1ae81d0c2b6b 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -234,13 +234,17 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	if (!core->hw_powered)
+		return;
+
+	core->hw_powered = false;
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -525,6 +529,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->hw_powered = true;
 	enable_irq(core->irq);
 
 	return 0;

-- 
2.47.3

