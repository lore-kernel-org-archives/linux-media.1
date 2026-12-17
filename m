Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533409;
	b=tHwpJQKcsaSBPUsacCvCIL1DnyzAqljdVz/n9JXs6R0ft3AEFdqgucQDw2NdcUUTZkes
	 KjPISolzHzMIblnri887rx/NJZPHgLjs+mJIQBtLLkH+MyjfBqpB7TCuyE5oHar76v76y
	 OyBUfd0p87r/TzobX82L7zNyZP5DkjH6iu7gtGIWu8dS6j3Tivbhh8biqUqjtqSexHdFv
	 3ffHG2JhdsPFQsaIiOXdIetGIJOGTAmQ0hlwgrk+QyCOb6me+u5UH08lcfYXQoL7LgJ9u
	 u6l1jafcb8sOdZEc31lb2y9FcJH5jikeCwbBjC/qxIN9B1kwD6aOoTiq0dxbVVQaxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6fpuhjV8cN7MEFdgNdzUX4DvJFnm1RI5Uj1J2mtrzBI=;
	b=ZZuctjTPArJyuNYKFfVoIEzV8eOt4vRiCvQbJskRHx7+sDMW4rNQze092zcRHnCzQbWt
	 oAtWSElm/HYg37IRW/PkAb63v+DumaNeES9ENmmrU7DQfzhOShIvSpR8XR8PU7JKeLASZ
	 Xu+heuN44rEgO9/UKQj+KcpQE7SMZ8nLZs5/o8zSFDidVSSGrjD+Dt9YOxX/UoQqYQcQ6
	 hPdJWKPRjITa4xY7GxTPIDJ5i7hff919E/Bq/0zjcxQUvwcpib70VX5XGtdsv8yjm1Ka4
	 Q4/zbzJXu+6G74KWj66VOcDrHuv1uFCQX6NolvxNrrV2tAMhzfdi7NX4BJFRf26MELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+epqstC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtoewXRO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A9D607262B
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A9D607262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+epqstC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtoewXRO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZI31801390
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6fpuhjV8cN7
	MEFdgNdzUX4DvJFnm1RI5Uj1J2mtrzBI=; b=L+epqstCtrxoxYkExOBxLGl+378
	Jr+zMbvt01HEZ8SW3w8hJPW7EUl+v51jLRvuNJ2Ktv/a6n+nq+maDrtXBSwe7Vl+
	4qCu9ro6C447oRTPz6bQiNp80TVZFu+kasFvfl3nQAiWRFZ42fhdfLqbYy5Dvxz2
	Hq/no71kmPd8kxRiMuQacjEpO/CKPdrfoVzdUjrbzOvHhDkhFuShxD5fcpLnXGrf
	UV8rkq8FCYavQOTT+NUiG8+z9Dh6yeajQ0SDAXMnYQYfYf3UXZpS404FLLFGQr1U
	rONy15hhJU69Ghqs1w/BiuprfUtHlIWc0WjSsksk8XsHSppvbUXdKeiz82A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rxna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040056fd0so8783125ad.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533407; x=1798138207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fpuhjV8cN7MEFdgNdzUX4DvJFnm1RI5Uj1J2mtrzBI=;
        b=LtoewXROBI2nkbquHXaGAOQU2UGf1sHaz+jZGigXUwc0J3XLIuZSvhD9PnpYOV3l7z
         ERuP0/5M9r9R5cd2Mr4Ri1FaTfuNAEHOT/C2DicnyBWS+66980H1gnIDZ3wZ3nZU3kNd
         /h+0aH9+ml0n5sfuHVAwA7qnySPiTOe/rfP/awHbLThlY/uXtc7XO32b4yZUzC55sIMH
         Dx0OP8kIMz15919WOBWXdE9C0mgvz9f0yDBsLVBTOKW6mwiw01Z6rhxsa4H+NNRqzVG5
         Sh52yN8HQYY9azH3makljmfLHuk4iEBm5j8jMHb7MQKb1rdRkd/oBYhtoJ3mjIVoWrd4
         j4OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533407; x=1798138207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fpuhjV8cN7MEFdgNdzUX4DvJFnm1RI5Uj1J2mtrzBI=;
        b=ckmwNtUPjR10SRbG68amuy2KLepfNkhWTr/ytAlfhDvOpq8+ICy2y06lh/Bphblbui
         TKzQywZd6hd7zWvbgLgb3jQPLgsAHBDP7kjSei9H/YeQEcbBwydsf80oJVSxyZUZpZkn
         QLULON0jqLIqz8dQOKsWL6x/w7ZXPZAVxWOskX2rY2VxnEKrG9IoR0SEKcKmv+czkrNi
         TP5n8wnKRRs5F883ZRHJzXfJEpa/uEaZdEAEdeU6NFjB0vaIWnkRARgy100FD3TuJlNm
         n/2mErQzODuVaZqCm5u5PRNyt89MH/UVVszFJNuwLtEg0ZS/Qpig3u/M9kBE81ov3fpM
         cXug==
X-Forwarded-Encrypted: i=1; AL+hErHNtDct1F9+1Ln3A3rhN+t8cJjnPh4XinEierIdQpRixlr0pdfhGyFFZUWuZJmfFSpFIzvYQeRI+VJH2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFb2UuJlSY5hc/oUOWB15zUvd0oTrbSzsE6P/zh9kAwbPSPk+lK
	1LKAQEhs2IcGVB/l+pbApJixZ+NCGJpb568a1fn94Kn0BQFVzsKv5m+PjOakDyaX4esNByEq3g1
	5twVy45B3cbFAWYFoahB8lH+8iiAd3HwasyWkQw8omTk7GX27a0Kn9VnZAWkQlB0FPg==
X-Gm-Gg: AZFdTZcjMHR7GuS1zrmp1LCEK+hjz67s7ixKfDicN1koN9LHdUD0jEXLmSPpsXlT9he
	+vq2i/NVz9V//rNfO7VEoaySpoG7aAmpNqdUEowfIUherPBFrNpNdP/YmngTpZXQBYEWUuC4FgT
	Cn5u8t52Ho2LDCY6NaBpuRXxJR2RohoZDIBxTFS+Of1Ui8TQPTgWcqXz5jb95oSRe/a5GkFyYv1
	z9oxzc/dfONtAEyYbzCbvAZtXb+3k3JDLIGG0KUb3lI97TBe5wrPDjrw3bdUitIc1+mjVM127Lp
	zyQ451+hXkA7sO25iMlIVDEVamA8OFj2F9eRNv+g6NtRkFVzJzSIr6+GNmNMVC04OAhDUWnkVFo
	OKqxFsE+P9oFfeqKntVJkqiOXtRodqLlvi/6GFGtFNQSNSCvCGc0P3XpNVtcon4zhN08Q1YB7+K
	cgAqauLUIuJV7q
X-Received: by 2002:a17:902:7792:b0:2f2:93e:717e with SMTP id d9443c01a7336-2f53b455449mr24178715ad.20.1797533407206;
        Thu, 17 Dec 2026 10:50:07 -0800 (PST)
X-Received: by 2002:a17:902:7792:b0:2f2:93e:717e with SMTP id d9443c01a7336-2f53b455449mr24178495ad.20.1797533406641;
        Thu, 17 Dec 2026 10:50:06 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:06 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 30/36] media: qcom: av1e: Detect a hung firmware
Date: Fri, 18 Dec 2026 00:16:18 +0530
Message-ID: <20261217184700.2460913-31-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ZsjbMJ3At84ZklvCZKjkCKP5U8-bJ1EV
X-Proofpoint-GUID: ZsjbMJ3At84ZklvCZKjkCKP5U8-bJ1EV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXynnkTTgwEyax
 KfngcJU5hHdkMYh9r5JfeANejVVEik85syLpMkZA6cO4sNU5q+w8uiHzhNK/+954dlG2CBE5eMU
 VBppFEFZ/RwnKuUqh2S4/x1hY22/Ybeg033z6+gWObS6/SfNHWxIjmlNp2z3RbS6jW62i4mnrNV
 ZIrqZK/Z6xnt1GYjjAJE0cXIJWvm36G496B7TfbbLz6ygB64r06vNI6zf5uiuZdwGIK50PZJ4Zf
 2kUfFeYGHTBh3ypdPEXZFBHHMNxJbYYmw5CLURsVlr7zK7suRQnZTXe+t0Sop/SFy25+8Xqw0OO
 +sUTD9Z6f74v/xk078lKS3x9QeT+jcvFTUyXabRPrWxMCVriJArO7Cmsj88WON134bx0Lgh3azZ
 bOiPafPzJKgGlRPgLrnA5piVyzhygv/QprPGMnEMVWEhbDn7CQv5TTVCF4cLmDBYJm/R29jXVzI
 tOcWIVYPAtQVBly8uOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX0E3AcM3ce9aG
 69ua7C0Pg2ezppERWv+rrlxVfD1v4ShqIBahVq7J+7o1Ru7nx7nhb8OQC5zR+VWKdPcG3QYiThL
 y2kOtnf6m71M/TIg7ByUSQ5JxnT2bdU=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b242ee0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VoH1bZ3dxXheAhbsX0IA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Nothing waits for an ENC_FRAME, so a firmware that stops taking
commands with frames queued would leave the application blocked in
DQBUF. Arm a hang check with every submission and push it out whenever
a fence completes, the core is failed when no fence completes for
AV1E_SESS_TIMEOUT_MS while submissions are outstanding. A firmware that
took the frames and returns none is not caught, it may hold frames
until more input or a DRAIN comes. A DRAIN whose response does not come
within the timeout, restarted by every frame returned meanwhile, fails
the core too.

The fence, OPEN and CLOSE timeouts and a corrupt sync buffer fail the
core as well, so all of them go through the reset.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 52 +++++++++++++++++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  4 ++
 .../media/platform/qcom/av1e/av1e_session.c   | 57 +++++++++++++++++--
 .../media/platform/qcom/av1e/av1e_session.h   |  4 ++
 4 files changed, 113 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 809d914dc18e..fa590150d75b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -160,6 +160,8 @@ static void av1e_core_teardown(struct av1e_core *core, bool fw_alive)
 	int ret;
 
 	av1e_core_set_irq(core, false);
+	/* Does not take @lock */
+	cancel_delayed_work_sync(&core->hang_work);
 
 	if (fw_alive) {
 		av1e_core_vpu_deinit(core);
@@ -235,9 +237,58 @@ static void av1e_core_reset_work(struct work_struct *work)
 	av1e_core_reset_failed(container_of(work, struct av1e_core, reset_work));
 }
 
+static bool av1e_core_fw_idle(struct av1e_core *core)
+{
+	return READ_ONCE(core->last_fence_id) == READ_ONCE(core->completed_fence_id) ||
+	       READ_ONCE(core->state) != AV1E_CORE_INIT;
+}
+
+/*
+ * Nothing waits for an ENC_FRAME, a FW that stops with frames queued would
+ * leave the application blocked in DQBUF. Armed by av1e_core_kick_hang_check().
+ * This catches a FW that stops taking commands. One that took the frames and
+ * returns none is not caught, it may hold frames until more input or a DRAIN.
+ */
+static void av1e_core_hang_work(struct work_struct *work)
+{
+	struct av1e_core *core = container_of(to_delayed_work(work), struct av1e_core,
+					      hang_work);
+
+	if (!av1e_core_fw_idle(core))
+		av1e_core_fatal(core, "no fence completed");
+}
+
+/*
+ * Arm the hang check for a new submission, or restart it when a fence
+ * completed (@progress). Not under @lock, the IRQ thread calls it.
+ */
+void av1e_core_kick_hang_check(struct av1e_core *core, bool progress)
+{
+	unsigned long delay = msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS);
+
+	if (READ_ONCE(core->state) != AV1E_CORE_INIT)
+		return;
+
+	/* The fence ids before the pending bit, pairs with the barrier below */
+	smp_mb();
+
+	if (!progress) {
+		queue_delayed_work(system_freezable_wq, &core->hang_work, delay);
+	} else if (av1e_core_fw_idle(core)) {
+		cancel_delayed_work(&core->hang_work);
+		/* A submission in between found the work still pending, arm it for that */
+		smp_mb();
+		if (!av1e_core_fw_idle(core))
+			mod_delayed_work(system_freezable_wq, &core->hang_work, delay);
+	} else {
+		mod_delayed_work(system_freezable_wq, &core->hang_work, delay);
+	}
+}
+
 void av1e_core_init_recovery(struct av1e_core *core)
 {
 	INIT_WORK(&core->reset_work, av1e_core_reset_work);
+	INIT_DELAYED_WORK(&core->hang_work, av1e_core_hang_work);
 }
 
 /*
@@ -341,6 +392,7 @@ void av1e_core_deinit(struct av1e_core *core)
 	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
 	 */
 	av1e_core_set_irq(core, false);
+	cancel_delayed_work_sync(&core->hang_work);
 	state = cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
 	if (state == AV1E_CORE_ERROR)
 		av1e_core_reset(core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index f114bfd5935a..b15b6aa49ba4 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -220,6 +220,8 @@ struct av1e_soc_data {
  * @dead_bufs: buffers of sessions stopped while the FW had failed, it may
  *	still write to them. Freed once the core is reset, under @lock.
  * @reset_work: resets a core in AV1E_CORE_ERROR, queued by av1e_core_fatal().
+ * @hang_work: fails the core when no fence completes for the HW timeout
+ *	while submissions are outstanding.
  * @reset_window/@reset_count: resets in the current AV1E_RESET_WINDOW_MS,
  *	under @lock.
  * @gave_up: too many resets, the core is left off until the next probe.
@@ -267,6 +269,7 @@ struct av1e_core {
 	struct list_head dead_bufs;
 	u32 boot_id;
 	struct work_struct reset_work;
+	struct delayed_work hang_work;
 	unsigned long reset_window;
 	u32 reset_count;
 	bool gave_up;
@@ -277,5 +280,6 @@ void av1e_core_deinit(struct av1e_core *core);
 void av1e_core_fatal(struct av1e_core *core, const char *reason);
 void av1e_core_reset_failed(struct av1e_core *core);
 void av1e_core_init_recovery(struct av1e_core *core);
+void av1e_core_kick_hang_check(struct av1e_core *core, bool progress);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index fd52d2e126f6..8443d74c4a7a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -118,6 +118,7 @@ static int av1e_session_wait_fence(struct av1e_session *sess, u32 fence_id)
 	if (!ret) {
 		dev_err(core->dev, "timeout waiting for fence %u, completed %u\n", fence_id,
 			READ_ONCE(core->completed_fence_id));
+		av1e_core_fatal(core, "fence timeout");
 		return -ETIMEDOUT;
 	}
 
@@ -153,6 +154,7 @@ static int av1e_session_submit(struct av1e_session *sess, av1e_session_cmd_fn fn
 		mutex_lock(&core->lock);
 		if (!wait) {
 			dev_err(core->dev, "session %u: no free fence\n", sess->id);
+			av1e_core_fatal(core, "fence queue stuck");
 			ret = -ETIMEDOUT;
 			goto unlock;
 		}
@@ -190,6 +192,7 @@ static int av1e_session_submit(struct av1e_session *sess, av1e_session_cmd_fn fn
 	if (!ret_close) {
 		core->curr_sync_id = sync_id;
 		av1e_vpu_host_int_req(core);
+		av1e_core_kick_hang_check(core, false);
 	}
 
 	if (!ret)
@@ -666,6 +669,21 @@ static int av1e_session_alloc_buffers(struct av1e_session *sess)
 	return ret;
 }
 
+/*
+ * The DRAIN response only comes after the frames before it, its fence is
+ * done long before. No response and no frame for the HW timeout: the FW hung.
+ */
+static void av1e_session_drain_work(struct work_struct *work)
+{
+	struct av1e_session *sess = container_of(to_delayed_work(work), struct av1e_session,
+						 drain_work);
+
+	if (av1e_session_get_state(sess) == AV1E_SESS_DRAINING && av1e_session_alive(sess)) {
+		dev_err(sess->core->dev, "session %u: no DRAIN response\n", sess->id);
+		av1e_core_fatal(sess->core, "drain timeout");
+	}
+}
+
 void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
 		       const struct av1e_session_ops *ops, void *priv)
 {
@@ -676,6 +694,7 @@ void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
 	sess->state = AV1E_SESS_INACTIVE;
 	INIT_LIST_HEAD(&sess->list);
 	init_waitqueue_head(&sess->state_wq);
+	INIT_DELAYED_WORK(&sess->drain_work, av1e_session_drain_work);
 }
 
 /* Allocate the session id and add the session to core->sessions */
@@ -715,6 +734,8 @@ void av1e_session_destroy(struct av1e_session *sess)
 
 	/* The IRQ thread may still be using the session it looked up */
 	synchronize_irq(core->irq);
+	/* Nothing finds the session now, the drain timeout cannot come back */
+	cancel_delayed_work_sync(&sess->drain_work);
 
 	ida_free(&core->sess_ida, sess->id);
 	sess->id = 0;
@@ -761,8 +782,10 @@ int av1e_session_start(struct av1e_session *sess)
 	if (state != AV1E_SESS_STARTED) {
 		dev_err(core->dev, "session %u: start failed, state %d\n", sess->id, state);
 		ret = -EIO;
-		if (state == AV1E_SESS_STARTING)
+		if (state == AV1E_SESS_STARTING) {
+			av1e_core_fatal(core, "no OPEN response");
 			ret = -ETIMEDOUT;
+		}
 		goto err_stop;
 	}
 
@@ -786,7 +809,7 @@ int av1e_session_stop(struct av1e_session *sess)
 {
 	struct av1e_core *core = sess->core;
 	enum av1e_session_state state;
-	bool fw_alive;
+	bool fw_alive, sent = false;
 	int ret = 0, i;
 
 	state = av1e_session_get_state(sess);
@@ -799,6 +822,7 @@ int av1e_session_stop(struct av1e_session *sess)
 
 		ret = av1e_session_submit(sess, av1e_session_cmd_stop, NULL);
 		if (!ret) {
+			sent = true;
 			/* A session error on the way does not end it, the CLOSE still comes */
 			wait_event_timeout(sess->state_wq,
 					   av1e_session_get_state(sess) == AV1E_SESS_STOPPED ||
@@ -810,11 +834,22 @@ int av1e_session_stop(struct av1e_session *sess)
 		state = av1e_session_get_state(sess);
 		if (state != AV1E_SESS_STOPPED) {
 			dev_err(core->dev, "session %u: stop failed, state %d\n", sess->id, state);
+			/*
+			 * The FW keeps the session either way, only a reset drops it.
+			 * A core reset and booted again since then has no such session.
+			 */
+			if ((state == AV1E_SESS_STOPPING || state == AV1E_SESS_ERROR) &&
+			    av1e_session_alive(sess))
+				av1e_core_fatal(core,
+						sent ? "no CLOSE response" : "CLOSE not sent");
 			if (!ret)
 				ret = -EIO;
 		}
 	}
 
+	/* Out of DRAINING, nothing arms the timeout again. Does not take core->lock */
+	cancel_delayed_work_sync(&sess->drain_work);
+
 	/*
 	 * The FW of a failed core may still be encoding, into buffers the
 	 * caller hands back to user space next. Stop it first.
@@ -887,8 +922,13 @@ int av1e_session_drain(struct av1e_session *sess)
 
 	/* A stop, an error or the DRAIN response since then keeps its state */
 	spin_lock(&sess->core->sess_lock);
-	if (ret && sess->state == AV1E_SESS_DRAINING)
-		sess->state = prev;
+	if (sess->state == AV1E_SESS_DRAINING) {
+		if (ret)
+			sess->state = prev;
+		else
+			queue_delayed_work(system_freezable_wq, &sess->drain_work,
+					   msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+	}
 	spin_unlock(&sess->core->sess_lock);
 	if (ret)
 		wake_up_all(&sess->state_wq);
@@ -912,12 +952,14 @@ void av1e_session_process_fence(struct av1e_core *core)
 
 	if (sync_id > core->hfi.queue_info.max_dma_queue_entries) {
 		dev_err(core->dev, "invalid sync id %u\n", sync_id);
+		av1e_core_fatal(core, "sync buffer corrupt");
 		return;
 	}
 
 	if (fence != READ_ONCE(core->completed_fence_id)) {
 		dev_dbg(core->dev, "fence %u sync %u completed\n", fence, sync_id);
 		WRITE_ONCE(core->completed_fence_id, fence);
+		av1e_core_kick_hang_check(core, true);
 		wake_up_all(&core->fence_wq);
 	}
 }
@@ -1032,6 +1074,12 @@ void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *p
 			dev_err(core->dev, "session %u: encode error 0x%x flags 0x%x tag %u\n",
 				sess_id, pkt->enc_frame_done.error_type, flags,
 				pkt->enc_frame_done.tag);
+		/* The FW is still working through the frames before the drain */
+		spin_lock(&core->sess_lock);
+		if (sess->state == AV1E_SESS_DRAINING)
+			mod_delayed_work(system_freezable_wq, &sess->drain_work,
+					 msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS));
+		spin_unlock(&core->sess_lock);
 		if (sess->ops && sess->ops->frame_done)
 			sess->ops->frame_done(sess, &pkt->enc_frame_done, !ok);
 		/* The buffer is returned first, then a broken session fails */
@@ -1059,6 +1107,7 @@ void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *p
 			av1e_session_error(sess);
 			break;
 		}
+		cancel_delayed_work(&sess->drain_work);
 		if (!av1e_session_transition(sess, AV1E_SESS_DRAINING, AV1E_SESS_DRAINED)) {
 			/* A stop ends the drain, the FW still answers it */
 			enum av1e_session_state state = av1e_session_get_state(sess);
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index 9d99c40ed355..9ed2584cb629 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -9,6 +9,7 @@
 #include <linux/list.h>
 #include <linux/types.h>
 #include <linux/wait.h>
+#include <linux/workqueue.h>
 
 struct av1e_core;
 struct av1e_hfi_cmd_encode_frame_done;
@@ -140,6 +141,8 @@ struct av1e_session_ops {
  *	before buffers the FW may still access are freed.
  * @boot_id: core->boot_id the session was started on. After a reset the FW
  *	does not know the session, nor its fences.
+ * @drain_work: fails the core when a drain does not complete, restarted by
+ *	every frame the FW returns meanwhile.
  */
 struct av1e_session {
 	struct av1e_core *core;
@@ -158,6 +161,7 @@ struct av1e_session {
 	struct av1e_seq_hdr seq_hdr;
 	u32 last_fence_id;
 	u32 boot_id;
+	struct delayed_work drain_work;
 };
 
 void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
-- 
2.43.0

