Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533404;
	b=d11uxAF6ASPS/KnBeAXdq2u3ICSkmA9uRVtF0WaffK/bN18A5rlz7fUkZX/yL7tMFzBh
	 1R+48QdMuAuq6bGbgp+WHBZM9RBBcVJF8sSQm8BmqnR4kyZ+PIsB9hadJ5aWl+0Ap3ohW
	 VFW/lSP1Xcj2JUkblW4n20IyfsGORJ1UXs4cmd4QWhSsMa2RfMwlPWYFS2gXFzwIihS/1
	 vZGbS7TIOfv0g2DBSQpTiAPx2RVua1x2344PdOcH5+ouE8BflVOmszBTeYXkI9HxIm6a3
	 xSaOQAI7tPqzv0xizx9OTFFEAPh7+Ze2LHXsvlfsd3tCBruiLav6cEvTXIPl3OiYwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/kjxOBzCj+mCAgSQ8cSmK6KNl5dUwVJOEAQi5hys++I=;
	b=JFuTyQXrpGKF3LmlLfD2IHzYr65NLEH0kpLJdRLftlAPprJdhoyQnCedRX4e1R5/cR7+
	 uxrIaSHARDBjX7vQEBQIbPDajtYCM1rgZ6geq9B4qp02zeSDLytrNCu0d4fBDKCsJVHGm
	 0WBMwC7EQYJ405u1GnzTiYNYWB3IKviDYBxQl8bFYXNUhGYxcEuezSOucyWdZNcXBeHDl
	 q+LJnPeU0N6gHTuBF8qgJTkleaz+27GEoHKTc8ZmPT/MlkFIMIihD98GB2zYVoST/LlB6
	 zioy1JghrwR6IksHQlasVbXKDHTy0mnWAyaEIC3jNJDXBePObtZZMtZviSzteSbe97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhYKZiHt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOfY+WIi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C01606A6BF
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C01606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhYKZiHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOfY+WIi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8l5I674036
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/kjxOBzCj+m
	CAgSQ8cSmK6KNl5dUwVJOEAQi5hys++I=; b=WhYKZiHtBP6XFvMpf9kleL9Gzd1
	02CXvrEz4xywQ7mNQNDxJVNJr7EIh0fYe6cxcjQdQ8bEIgFl919+O3t+UIghtGi1
	yUNXrBWcDTXLSznPkntFO/Vlw+bYPZMCVxwPCeGmUXb3/n0mu0wenjhoOfWsnB70
	t8aHc3wo1gvmGdaFixkdbjUIQZxGVY7h7AmjZFZZbX+l7+Zd6i38nXOj2ws3DyMm
	eaObyWAQbfe3XprRk35xdLgTKibFtN361ypt1JR7RJwtFK/MHP2J0oFSXgr/d35Y
	8n+jZIzs4nZX4ZM+AfvOhv6qktlUHtL5b78Cl+VS8DCj4O4DyxkbjWY3SCg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdcea6wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so7501325ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533401; x=1798138201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kjxOBzCj+mCAgSQ8cSmK6KNl5dUwVJOEAQi5hys++I=;
        b=SOfY+WIimJ720qpRMcn/HHs82+sBiafp6xY3mSflUw161Ni32KVT4EgIPv9LZuh61V
         b7D7egTjNhEbCKLr8LdwY5+Sc34bNOA0mGNYmBWkEpt7prILJJx4pcXyrunuRlFtLAwr
         1V2VSWTNzhfKubaaRSAZhbc9UoV0pZifQuo5tfjL1bBsBXhSMZM3aOXpDxnwQn1oQ96w
         Kr8eslfYC0t9nPAcoeug+bFwurOO2avLSGC4MovsdxkTHShXiStJ3ipf09qhhAJ1b7an
         woOClkr7/XEZXnG2xziGuLvYo5UTRgJTFiBTvIJkbUA7gc3AarTvE6cwslIpny+zqnD3
         eeMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533401; x=1798138201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/kjxOBzCj+mCAgSQ8cSmK6KNl5dUwVJOEAQi5hys++I=;
        b=mV1pbrUj05AyXsjE1KrxyCOXvlty51EPM+4SUCOQtv8t3LWp0RgsJ16v+ngbUeNUvk
         X+He3NkwcY/PoGLCCyIFDJWk9qAplMhxku0/6+5fc69GnQRGnN/FMMa8xi+/79GDk9Ov
         9rAezqdg4ibHRpCxCfg3EOVOLP03ZOAVbX0mzYpQFB3OCCBjleLbgcSS/vsM1t4hWrC5
         q0N6SeReAU9kv70fuCWebsyg9+7gtrNLEVQ46zk/Qc19DfWJIVUY5xP/FG/e3vtbW8o/
         JB6F/mq3GExeVZIjCqZ1OWSTdhtIjxL4xV3U5vw00ZDnNrM4yvyABMCHJugQiQyQJmM9
         96fQ==
X-Forwarded-Encrypted: i=1; AL+hErHiyEIXMpUQP3acjCuKeLZkkl9ZjtcH3inz/+PXvj+p9p6/LGZzCGm2oD7BIwRXkNMLwxbHDYDF9NCO8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLrg7wqc2A2ltHt39mf7rMxxPpw3EUKHO4AltUWodmphqnUsp
	RSlL0sDSa8OuCPRne1ueR0gk7W81Bjry4B7ug7Ia1CgYWZ2VDfKNNMrgFyOs/67mVNacIDRj4oJ
	5+KMnieUDrckB0q+OP+qUwunuiGYvQluzQDWUtXjOFsxGcKty4jnFZnMIgNll91A7OQ==
X-Gm-Gg: AZFdTZdUeWXCwP1MM5GhU1N7do/YeSiWktYT6sK5Wry6YI8sjuEU/yaPr9oRUFCiNN0
	8+kjpiI8M7aCY3ydsPu0U1MpaifZScpipAxKabyAquTsfLiqCrnipM/Vl/W93b+yDXqiSo4uYbM
	Jr6qVWuhEhV0lFnF1cpfNX6wbMcvxLHfqZkmdSRZGIcJCFJ0raISPgKhDICMUZrv32FysRyOWec
	HEwM5WASHVzIACgZCFF7KUAwuaFXb98+eCzntZjg6RB02g0il81pLYnCvlPSTXD+jCVuTsDcZ0M
	JkofhE/cpH5oFcP7emERxzuH/4G7HBxkpprhKASoNzksvNZlS2+/pOzwXTO1ojilys0qAwxx0QM
	wKRIs++LrQ+sYt4ch6H59Nrc21o4mxefaAo4xS6X8rb8PwyByol1qnocaYrixBse7b28rpqcqKk
	65J5qupgmAY2wB
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f548b5167amr24680325ad.40.1797533400967;
        Thu, 17 Dec 2026 10:50:00 -0800 (PST)
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f548b5167amr24680045ad.40.1797533400326;
        Thu, 17 Dec 2026 10:50:00 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:00 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 29/36] media: qcom: av1e: Recover from firmware exceptions
Date: Fri, 18 Dec 2026 00:16:17 +0530
Message-ID: <20261217184700.2460913-30-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242eda cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Mowo7lDcqVcxnZvkYBUA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: VuA1wYyXY__MOx3KAp497KCZdAFGQZp3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyRf45B1yRIQB
 WIBtkUitN3vSnoe2ZY5a8JSM5eS2JUgQ+ly5dk1c3bmffgOLvlazQSEUXEb5PQf9wWQfX3G83cM
 XxV4E2iEZ2IUG5FJhvNJ/XfaWpIBj08=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX7nF4bizLvRvU
 /8hEt8LoI2Td1yXFrTBUAyY+hognwimPMWKaKEx8e5e3VXbIkU1BtCu7v56Swze/r7HWzITf7yy
 RZ3Pk7qJaLbnyAZsG/R6P4h2ixImKPqE2Fa0UzegkgxXj83Ok/Jyw9CHFGNm+KHDZqxzUos4tlv
 jNocdUlT0gY5h0m07YbPxXNeEXjBX4TM1NoWEKoON+6DbkFjb/ZGZri6MTxCyBJNnqEBg7GIIwH
 CNWDf4iRKUhglvw0dJs+v7PHotJTfMLtYruNIl/VfnzqRhCvu0KZ/GY+3kTC1Z8/SMoZ1noTrFL
 6I5nPtDH9gJnr9qtea+EuFPpV0VVnptob4ekfHhs9B8bEo7bJ5sSwyl7XOgTVo0IEoDB8Zorby7
 j1oKqkPff9jOm6bREGn0ZAImzmzJ3xVkaLwG/Cru1XJvBbBEdV+HqNPJzikqS31PFW3YG49hlwI
 vub0uZ7Lqny4UU7L6LA==
X-Proofpoint-GUID: VuA1wYyXY__MOx3KAp497KCZdAFGQZp3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

A firmware exception leaves the core unusable until it is reset. Move
the core to the new AV1E_CORE_ERROR state, fail every running session
and queue a reset. The reset dumps the VCPU and VCORE state, logs the
DbgQ, aborts the VPU (stopping its AXI traffic), shuts the PAS down and
powers the block off through ARES, and the next open cold boots it. More
than AV1E_MAX_RESETS resets within AV1E_RESET_WINDOW_MS leave the core
off until the next probe. The dump is taken under the core lock, where
nothing powers the block off.

A session stopped on the failed boot resets the core first, its FW may
still be writing into buffers that go back to user space.

Remove disables the interrupt and then claims the core from
AV1E_CORE_INIT, a core failed by then is reset there as the reset work
would. Sessions still open then are failed as well.

The codec caps of the first boot are kept across a reset. Open instances
read them without a lock, and the same firmware image reports the same
caps.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 149 ++++++++++++++++--
 drivers/media/platform/qcom/av1e/av1e_core.h  |  22 +++
 .../platform/qcom/av1e/av1e_hfi_response.c    |  13 +-
 drivers/media/platform/qcom/av1e/av1e_probe.c |   4 +
 .../media/platform/qcom/av1e/av1e_session.c   |  25 +++
 .../media/platform/qcom/av1e/av1e_session.h   |   1 +
 .../platform/qcom/av1e/av1e_vpu_common.c      |  56 +++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      |   1 +
 .../qcom/av1e/av1e_vpu_register_defines.h     |   6 +
 9 files changed, 265 insertions(+), 12 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index a04885ad345e..809d914dc18e 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -151,9 +151,102 @@ static void av1e_core_set_irq(struct av1e_core *core, bool on)
 	core->irq_on = on;
 }
 
+/*
+ * Undo av1e_core_init(). DEINIT_VPU is skipped when the FW is hung, the PAS
+ * shutdown and the ARES pulse at power off reset the core either way.
+ */
+static void av1e_core_teardown(struct av1e_core *core, bool fw_alive)
+{
+	int ret;
+
+	av1e_core_set_irq(core, false);
+
+	if (fw_alive) {
+		av1e_core_vpu_deinit(core);
+	} else {
+		ret = av1e_fw_unload(core);
+		if (ret)
+			dev_err(core->dev, "PIL unload failed %d\n", ret);
+	}
+
+	av1e_core_power_off(core);
+
+	/* The core is in reset, nothing writes to these anymore */
+	av1e_session_free_dead_bufs(core);
+
+	av1e_hfi_queues_deallocate(core);
+
+	core->hwl_state = AV1E_HWL_STATE_UNINIT;
+	WRITE_ONCE(core->state, AV1E_CORE_DEINIT);
+}
+
+/*
+ * Reset a failed core: log what the FW left in the DbgQ, abort the VPU, shut
+ * the PAS down and pulse ARES. Sessions are already failed; their buffers are
+ * freed now or at their stop, and the next av1e_core_init() cold boots the
+ * core.
+ * The registers are dumped first, under @lock nothing powers the core off
+ * meanwhile.
+ */
+static void av1e_core_reset(struct av1e_core *core)
+{
+	lockdep_assert_held(&core->lock);
+
+	if (!core->reset_count ||
+	    time_after(jiffies, core->reset_window + msecs_to_jiffies(AV1E_RESET_WINDOW_MS))) {
+		core->reset_window = jiffies;
+		core->reset_count = 0;
+	}
+	if (++core->reset_count > AV1E_MAX_RESETS && !core->gave_up) {
+		dev_err(core->dev, "%u resets within %u ms, leaving the core off\n",
+			core->reset_count, AV1E_RESET_WINDOW_MS);
+		core->gave_up = true;
+	}
+
+	dev_info(core->dev, "resetting the core\n");
+
+	av1e_core_set_irq(core, false);
+	if (core->powered) {
+		av1e_vpu_dump_status(core);
+		av1e_hfi_process_dbg_queue(core);
+		if (av1e_vpu_abort_vpu(core))
+			dev_err(core->dev, "VPU abort failed\n");
+	}
+
+	av1e_core_teardown(core, false);
+}
+
+/*
+ * Reset a failed core now. Until then its FW may still write to the buffers
+ * of the failed sessions, so a session stop calls this before they are handed
+ * back. Not under @lock.
+ */
+void av1e_core_reset_failed(struct av1e_core *core)
+{
+	mutex_lock(&core->lock);
+	if (!core->removed && core->state == AV1E_CORE_ERROR)
+		av1e_core_reset(core);
+	mutex_unlock(&core->lock);
+}
+
+/* Reset a failed core right away, so that the next open finds it off */
+static void av1e_core_reset_work(struct work_struct *work)
+{
+	av1e_core_reset_failed(container_of(work, struct av1e_core, reset_work));
+}
+
+void av1e_core_init_recovery(struct av1e_core *core)
+{
+	INIT_WORK(&core->reset_work, av1e_core_reset_work);
+}
+
 /*
  * Boot the core on first open. Resources and the TZ PAS context are set up
  * at probe.
+ *
+ * A core in AV1E_CORE_ERROR that av1e_core_reset_work() did not get to yet is
+ * reset here, then cold booted. Sessions of the failed boot may still be
+ * open, they only get to stop.
  */
 int av1e_core_init(struct av1e_core *core)
 {
@@ -176,6 +269,13 @@ int av1e_core_init(struct av1e_core *core)
 		goto exit;
 	} else if (core->state == AV1E_CORE_INIT) {
 		goto exit;
+	} else if (core->state == AV1E_CORE_ERROR) {
+		av1e_core_reset(core);
+	}
+
+	if (core->gave_up) {
+		ret = -EIO;
+		goto exit;
 	}
 
 	ret = av1e_hfi_queues_allocate(core);
@@ -199,10 +299,12 @@ int av1e_core_init(struct av1e_core *core)
 
 	release_firmware(fw);
 
+	/* Before the interrupt, so that av1e_core_fatal() takes an early exception */
+	WRITE_ONCE(core->boot_id, core->boot_id + 1);
+	WRITE_ONCE(core->state, AV1E_CORE_INIT);
+
 	/* SysInit is polled, the interrupt is only needed from here on */
 	av1e_core_set_irq(core, true);
-	WRITE_ONCE(core->boot_id, core->boot_id + 1);
-	core->state = AV1E_CORE_INIT;
 
 	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n",
 		 core->intf_ver.host_intf_ver, core->intf_ver.engine_intf_ver);
@@ -225,19 +327,44 @@ int av1e_core_init(struct av1e_core *core)
 /*
  * Only called at remove. Instances may still be open, they only get to
  * close.
+ * They see the core leave AV1E_CORE_INIT and stop without touching the
+ * hardware.
  */
 void av1e_core_deinit(struct av1e_core *core)
 {
+	enum av1e_core_state state;
+
 	mutex_lock(&core->lock);
 	core->removed = true;
-	if (core->state != AV1E_CORE_DEINIT) {
-		av1e_core_set_irq(core, false);
-		av1e_core_vpu_deinit(core);
-		av1e_core_power_off(core);
-		/* The core is in reset, nothing writes to these anymore */
-		av1e_session_free_dead_bufs(core);
-		av1e_hfi_queues_deallocate(core);
-		core->state = AV1E_CORE_DEINIT;
-	}
+	/*
+	 * Claimed from INIT with the interrupt off, a later av1e_core_fatal()
+	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
+	 */
+	av1e_core_set_irq(core, false);
+	state = cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
+	if (state == AV1E_CORE_ERROR)
+		av1e_core_reset(core);
+	else if (state == AV1E_CORE_INIT)
+		av1e_core_teardown(core, true);
 	mutex_unlock(&core->lock);
+
+	/* A reset queued meanwhile sees @removed and does nothing */
+	cancel_work_sync(&core->reset_work);
+}
+
+/*
+ * The FW crashed or stopped answering. Move the core to AV1E_CORE_ERROR once,
+ * fail every running session and queue the reset. Called from process
+ * context, a work item or the IRQ thread, with or without core->lock, so it
+ * must not take it.
+ */
+void av1e_core_fatal(struct av1e_core *core, const char *reason)
+{
+	if (cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_ERROR) != AV1E_CORE_INIT)
+		return;
+
+	dev_err(core->dev, "fatal: %s, fence %u/%u\n", reason,
+		READ_ONCE(core->completed_fence_id), READ_ONCE(core->last_fence_id));
+	av1e_session_error_all(core);
+	queue_work(system_freezable_wq, &core->reset_work);
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 5deab9be9fd7..f114bfd5935a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -13,6 +13,7 @@
 #include <linux/reset.h>
 #include <linux/spinlock.h>
 #include <linux/wait.h>
+#include <linux/workqueue.h>
 #include <media/v4l2-device.h>
 
 #include "av1e_hfi_defines.h"
@@ -28,6 +29,13 @@ struct v4l2_m2m_dev;
 /* Size of the HFI scratch buffers */
 #define AV1E_HFI_SCRATCH_SIZE			4096
 
+/*
+ * More resets than AV1E_MAX_RESETS within AV1E_RESET_WINDOW_MS leave the core
+ * off until the next probe.
+ */
+#define AV1E_MAX_RESETS				5
+#define AV1E_RESET_WINDOW_MS			60000
+
 /* Bits of av1e_core.irq_events */
 #define AV1E_IRQ_EVT_CMD_DONE			0
 #define AV1E_IRQ_EVT_EXCEPTION			1
@@ -36,6 +44,7 @@ struct v4l2_m2m_dev;
 enum av1e_core_state {
 	AV1E_CORE_DEINIT,
 	AV1E_CORE_INIT,
+	AV1E_CORE_ERROR,
 };
 
 /* SysInit progress, drives av1e_hfi_process_sys_init_resp() */
@@ -183,6 +192,8 @@ struct av1e_soc_data {
  * @lock: serialises core init/deinit.
  *	CmdQ writes are made under it too.
  * @state: written under @lock.
+ *	av1e_core_fatal() is the exception, it only moves AV1E_CORE_INIT to
+ *	AV1E_CORE_ERROR.
  * @boot_id: counts the cold boots, under @lock. A session started on an
  *	earlier boot is gone from the FW.
  * @removed: the platform device is gone, under @lock. The core itself lives
@@ -208,6 +219,10 @@ struct av1e_soc_data {
  * @fence_wq: woken whenever @completed_fence_id moves.
  * @dead_bufs: buffers of sessions stopped while the FW had failed, it may
  *	still write to them. Freed once the core is reset, under @lock.
+ * @reset_work: resets a core in AV1E_CORE_ERROR, queued by av1e_core_fatal().
+ * @reset_window/@reset_count: resets in the current AV1E_RESET_WINDOW_MS,
+ *	under @lock.
+ * @gave_up: too many resets, the core is left off until the next probe.
  */
 struct av1e_core {
 	struct device *dev;
@@ -251,9 +266,16 @@ struct av1e_core {
 	wait_queue_head_t fence_wq;
 	struct list_head dead_bufs;
 	u32 boot_id;
+	struct work_struct reset_work;
+	unsigned long reset_window;
+	u32 reset_count;
+	bool gave_up;
 };
 
 int av1e_core_init(struct av1e_core *core);
 void av1e_core_deinit(struct av1e_core *core);
+void av1e_core_fatal(struct av1e_core *core, const char *reason);
+void av1e_core_reset_failed(struct av1e_core *core);
+void av1e_core_init_recovery(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
index 359e267ac1e5..7e45d7297b8d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
@@ -35,6 +35,7 @@
 static int av1e_hfi_process_sys_init_resp(struct av1e_core *core, struct av1e_hfi_pkt *pkt,
 					  u32 read_len)
 {
+	struct av1e_codec_caps caps;
 	int ret;
 
 	switch (pkt->packet.type) {
@@ -59,9 +60,16 @@ static int av1e_hfi_process_sys_init_resp(struct av1e_core *core, struct av1e_hf
 	case AV1E_HWL_STATE_INTF_VER:
 		if (pkt->packet.type != HFI_PROP_CODEC_CAPS)
 			break;
-		ret = av1e_hfi_process_prop_caps_resp(core, pkt, read_len, &core->caps);
+		ret = av1e_hfi_process_prop_caps_resp(core, pkt, read_len, &caps);
 		if (ret)
 			return ret;
+		/*
+		 * Open instances read the caps without a lock, a boot after a
+		 * reset keeps the ones of the first boot. The firmware image is
+		 * the same, so are its caps.
+		 */
+		if (!core->caps.codec)
+			core->caps = caps;
 		core->hwl_state = AV1E_HWL_STATE_CODEC_CAPS;
 		return 0;
 	case AV1E_HWL_STATE_CODEC_CAPS:
@@ -219,6 +227,9 @@ irqreturn_t av1e_hfi_isr_handler(int irq, void *data)
 	if (test_and_clear_bit(AV1E_IRQ_EVT_EXCEPTION, &core->irq_events)) {
 		av1e_vpu_handle_sfr(core);
 		av1e_hfi_process_dbg_queue(core);
+		/* Does not take core->lock, which is held around disable_irq() */
+		av1e_core_fatal(core, "FW exception");
+		return IRQ_HANDLED;
 	}
 
 	if (test_and_clear_bit(AV1E_IRQ_EVT_CMD_DONE, &core->irq_events)) {
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index b7ad007b56fe..ca738607023f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -20,6 +20,7 @@
 #include "av1e_core.h"
 #include "av1e_firmware.h"
 #include "av1e_hfi_response.h"
+#include "av1e_session.h"
 #include "av1e_vidc.h"
 
 static int av1e_init_icc(struct av1e_core *core)
@@ -217,7 +218,9 @@ static void av1e_remove(struct platform_device *pdev)
 	/* No new open or ioctl, files already open only get to close */
 	video_unregister_device(core->vdev_enc);
 
+	/* Stop the FW and fail what is left, the core waits for the last close */
 	av1e_core_deinit(core);
+	av1e_session_error_all(core);
 
 	v4l2_device_unregister(&core->v4l2_dev);
 
@@ -248,6 +251,7 @@ static int av1e_probe(struct platform_device *pdev)
 	INIT_LIST_HEAD(&core->dead_bufs);
 	ida_init(&core->sess_ida);
 	init_waitqueue_head(&core->fence_wq);
+	av1e_core_init_recovery(core);
 
 	ret = av1e_map_registers(pdev, core);
 	if (ret)
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index 2fcd626aabbc..fd52d2e126f6 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -815,6 +815,14 @@ int av1e_session_stop(struct av1e_session *sess)
 		}
 	}
 
+	/*
+	 * The FW of a failed core may still be encoding, into buffers the
+	 * caller hands back to user space next. Stop it first.
+	 */
+	if (READ_ONCE(core->state) == AV1E_CORE_ERROR &&
+	    READ_ONCE(core->boot_id) == sess->boot_id)
+		av1e_core_reset_failed(core);
+
 	/*
 	 * Unless the FW closed the session or the core was reset since it
 	 * started, it may still write to the buffers. Keep them until the core
@@ -933,6 +941,23 @@ static void av1e_session_error(struct av1e_session *sess)
 	spin_unlock(&sess->core->sess_lock);
 }
 
+/*
+ * Fail every session on a FW failure and at remove. A session that is not
+ * started has nothing in the FW, it starts again on the next boot.
+ */
+void av1e_session_error_all(struct av1e_core *core)
+{
+	struct av1e_session *sess;
+
+	spin_lock(&core->sess_lock);
+	list_for_each_entry(sess, &core->sessions, list)
+		if (sess->state != AV1E_SESS_INACTIVE && sess->state != AV1E_SESS_CREATED)
+			av1e_session_error_locked(sess);
+	spin_unlock(&core->sess_lock);
+
+	wake_up_all(&core->fence_wq);
+}
+
 /*
  * Move @sess from @from to @to if it is in @from. Returns false if the
  * session was in another state.
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index d5bcf770f737..9d99c40ed355 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -175,6 +175,7 @@ int av1e_session_drain(struct av1e_session *sess);
 
 void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt);
 void av1e_session_process_fence(struct av1e_core *core);
+void av1e_session_error_all(struct av1e_core *core);
 void av1e_session_free_dead_bufs(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
index 1eb18222006f..8764d321d93a 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -150,6 +150,53 @@ static int av1e_vpu_wait_fio_ready(struct av1e_core *core)
 				  AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
 }
 
+/*
+ * Request to stop initiation of new AXI traffic and acknowledge abort of any
+ * ongoing AXI traffic.
+ */
+static int av1e_vpu_stop_axi_traffic(struct av1e_core *core)
+{
+	u32 fio_data, count = 0;
+	int ret;
+
+	writel(AV1E_VCORE_BUS_CTRL_FORCE_TERM,
+	       av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_DATA));
+	writel(AV1E_CONTROL_REG_VPU_FIO_ADDR_RW_FLAG_BMSK |
+	       (AV1E_VCORE_BUS_CTRL & AV1E_CONTROL_REG_VPU_FIO_ADDR_FIO_ADDR_BMSK),
+	       av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_ADDR));
+
+	ret = av1e_vpu_wait_fio_ready(core);
+	if (ret) {
+		dev_err(core->dev, "failed to force termination of current AXI traffic\n");
+		return ret;
+	}
+
+	while (true) {
+		writel(AV1E_VCORE_BUS_STATUS &
+		       AV1E_CONTROL_REG_VPU_FIO_ADDR_FIO_ADDR_BMSK,
+		       av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_ADDR));
+		ret = av1e_vpu_wait_fio_ready(core);
+		if (ret) {
+			dev_err(core->dev, "read access of indirect FIO failed\n");
+			return ret;
+		}
+
+		fio_data = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_DATA));
+		if (!fio_data)
+			break;
+
+		if (count >= AV1E_REG_READ_010_TRIES) {
+			/* Not fatal, the PAS shutdown and the ARES pulse reset the core */
+			dev_warn(core->dev, "AXI transactions did not stop (0x%x)\n", fio_data);
+			break;
+		}
+		usleep_range(AV1E_REG_READ_SLEEP_US, AV1E_REG_READ_SLEEP_US * 2);
+		count++;
+	}
+
+	return 0;
+}
+
 void av1e_vpu_host_int_req(struct av1e_core *core)
 {
 	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VPU_HOST_INT_REQ));
@@ -300,6 +347,15 @@ int av1e_vpu_deinit_vpu(struct av1e_core *core)
 	return av1e_vpu_soft_reset(core);
 }
 
+/* Abort the VPU on hang/error */
+int av1e_vpu_abort_vpu(struct av1e_core *core)
+{
+	/* A failure to stop AXI traffic is only logged */
+	av1e_vpu_stop_axi_traffic(core);
+
+	return av1e_vpu_deinit_vpu(core);
+}
+
 int av1e_vpu_get_vpu_info(struct av1e_core *core)
 {
 	struct av1e_vpu_info *info = &core->vpu_info;
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
index 0b009c77295c..21158121faa9 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -52,6 +52,7 @@ void av1e_vpu_init_top_regs(struct av1e_core *core);
 void av1e_vpu_init_cmd_io_space(struct av1e_core *core);
 int av1e_vpu_init_vpu(struct av1e_core *core);
 int av1e_vpu_deinit_vpu(struct av1e_core *core);
+int av1e_vpu_abort_vpu(struct av1e_core *core);
 int av1e_vpu_get_vpu_info(struct av1e_core *core);
 u32 av1e_vpu_process_interrupt(struct av1e_core *core);
 void av1e_vpu_handle_sfr(struct av1e_core *core);
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
index 18db2f70ca2d..366af6ef8762 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -170,6 +170,11 @@
 #define AV1E_VCORE_VCE_CTL_STATUS			0x5024
 #define AV1E_VCORE_VCE_CTL_ERR_WARNING			0x5028
 
+/* VCORE AXI bus control, through FIO too: a write forces termination, status 0 is idle */
+#define AV1E_VCORE_BUS_CTRL				0x6208
+#define AV1E_VCORE_BUS_CTRL_FORCE_TERM			0x808080ff
+#define AV1E_VCORE_BUS_STATUS				0x620c
+
 /* Commands, written to AV1E_CMD_COMMON_COMMAND */
 #define AV1E_HWIO_INIT_VPU_CMD				0x0001
 #define AV1E_HWIO_WAKEUP_VPU_CMD			0x0002
@@ -178,5 +183,6 @@
 
 #define AV1E_REG_READ_SLEEP_US				10
 #define AV1E_REG_READ_MAX_TRIES				2000
+#define AV1E_REG_READ_010_TRIES				10
 
 #endif
-- 
2.43.0

