Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829000;
	b=vqFj5yAbJ8kITKU6rpAIjdlYONt0wFP8Rhv0ILXQPqqqifVSbVTq6IShQsr42WD2A5qP
	 DltV7HmyHyVPL4DR9jgPtPNLF4si10+UtFlmjhrIEbfFUhwJI4Q20oH859Gu80zTec+uC
	 EUcX69uec7/lQSl9fgjT1gibhr51WmflRnP/VRiFzUv2y8qgs1kUoy5tKtKM9Wozvv7IM
	 DGBwR6i+UhbEkXF1lUYouU2Y6eUOVOLhmP2viL9XtS4INgkZXdb8W3rZXncfm8P2f97JB
	 BxhQYkC9UbuWOJADCBOH8GAquOb29MoM45ioTOpl0WVvkYcFHSGj1Q+yQ0jZ2HRC4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
	b=mZVIbMNwpPfLYt4h75hBx6O6XxKuYmk9CBUCluemkFNvbWA0oDDYAOhtJSIz2MqrIThg
	 MkYKuPmFu9Jo5Rk+sHif2PN9WvH+6Nw2P961Kce4j+aWrCtHD5f75zy3WKVVomTU1Hxj+
	 OEF9aEmx55yKuIaIfZiClXiEwyIVwDA+dW4YGu9Dwz0uqKoh2yRQZ06mxxyTv5hfIYzMF
	 yETCqonmvisR4r27zV8KhV3v53S2v5aaOsYGTrY6jeKqKJQvvNdwN4QZrRtE7il0p4b4C
	 7MkkawEGZG/wWY6TFOaqBNnP3Qq2kyKzLLCkjPKUkBAqZgfrozDgVBScl804MmSFk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9zbqqa6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEBA606A690
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEBA606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9zbqqa6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso62860205e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 10:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828998; x=1799433798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
        b=k9zbqqa65k6AIzqZmotnpqFFsqfa9CVdONbF/tagvnKwaIajJkyOJb9WEAK6uPpZoO
         2AaOJSVC2AVxuSVhbxCPW00G54ms2/huP394N325foyoQUeT8hWSODVVwm8jDb+ayM1x
         T3lcSuXCWkmQIXlk2RmMRFvjIJXV+l3nIrje1YmTPLuJtMGf+zmn+FxT+9bUlWxBifTT
         uModHVoxTcsK6Ivr1d0fhFv1Ds9MbWylIN2/XwJOE263XMg0F5nFj/BhV+Roj5DcjTJe
         /S+vN8v3O66wUWvv/ajaoTYmYMGVnbkBT/q4cyvZmCS3Wt1xdtjkzPC9EFzBpiuJWbom
         Kdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828998; x=1799433798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
        b=M3tca3oKSHvURWFPUltpQYKxoYQ1QopG2SXtp4M3IejXmjPXsfjbFEiBLqRZi0tpzo
         uEbX/mA0f7Dbgx9t2PJ5X7el3Gwx97o3ILHJhQGWjWd9UsAUZzt0g4HAJs6PYYOcB3hF
         jJu1x3pzHFWEWnWuTrKFPPyt0DEO8XA+nuquklBLoPK5C/OQRQPQPMOoUF0V6SFQcN3w
         686Qcemq9uhrDJhnVzI6KppusE8Usl2CcZLeyKlzE2DbmgQaLwwxLSjf0iiBGIZNzqCD
         82+ZxlEBFMjW4UZYXM95thKcNjpc5rmEcvOxCcWJoxyzvPEEHwHWns5WB6oSxE1AWIAZ
         zSDQ==
X-Forwarded-Encrypted: i=1; AL+hErFEPW7wS9rIrxBUhBnjkPPIyoRizaLjrov0M/LOTWovv1zUJmgrx1zejO3kZDlU5aXeCKs8PUC3LH/xGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMmmjG3Zpsjk2Y1fCqwv8skiz6b2avs+8TQq0JyWAKSosd6by8
	CykrLTv/k/gxg8el6Ylf/HA0ELcM9k0K8uJR1j3JjmUzjaHGv349SVXHJJmKC4M=
X-Gm-Gg: AZFdTZfhu9JgbgkjhiJY4Bfhs5oJWsvgEv/omOSu106Ifk2GzsnMojXdODGMl0r+Sun
	WbKAebTLroIJBDzQjqaRc34SbdepB1bexd1fwAbRiHhXgcW/cXL+aeOHzbeuEHdLIRkgBFaXjHB
	vwFYrfMk2RgwTxckbDCF0300rYzbisJmUODvBKhsNZOjfnXQcp/HncGUh6ZDJLJHxxKDD1846d0
	qF4nVSSGJrcv+xsSZkNihWFlDqvROPOqT4quJj1CeznOBslp1IKddqbuqe3bGt9w/I7UnvPu5vl
	SXNxAT76rYPJPUtBL61tgi5NHyjdsSjdg0UB2poXIwuDMWSbzXBSFqR91pEpYqJlVeqqmtP5PRS
	j52qqKGVOvf50m1EWVvu+IjF6ClhWQ8iSFVXkZxmRh1P5GTELMQxd+FVMJuYzP6mTIx2xUPR2Zn
	VRwIZGR9syptw+SoO8JiNYWXq9sXoMT0xC15nBt7aBqBktnWrYaPDfttStlrSiC9JYQPI9omNzv
	nnQj9KDhUyAiWqexc5Jmb8RqkJXbLhJS1wxlyCm4+O7SZFigJeBwLovP9K39Pg6cQYWs8vo1xuQ
	sF12BrNWLz2DcZJwkrgJHoN5289rjSLdiucJ+vftfGT3mWb2E/mIymC2b3pzGhofd7EmZdFnaWq
	6n6pv3glLeju23Tl/GA==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr527204435e9.34.1798828998507;
        Fri, 01 Jan 2027 10:43:18 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:18 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 2/2] media: iris: fix disable_irq deadlock and preserve IRIS_CORE_ERROR in core_init
Date: Fri,  1 Jan 2027 19:43:06 +0100
Message-ID: <20270101184306.42173-3-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184306.42173-1-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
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

iris_vpu_power_off() calls blocking disable_irq(core->irq) while callers
hold core->lock, while iris_hfi_isr_handler() acquires core->lock.  If
an interrupt thread runs concurrently with power-off (during
iris_core_deinit(), iris_core_init() error unwind, or runtime
suspend/resume), disable_irq() waits for the IRQ thread while the IRQ
thread waits on core->lock, causing an AB-BA deadlock.

Track power/IRQ state with core->hw_powered, disable the IRQ with
disable_irq_nosync() before powering down the VPU, ignore interrupts in
iris_hfi_isr_handler() when !core->hw_powered (re-enabling the IRQ to
keep enable/disable depth balanced unless watchdog is set), and call
synchronize_irq() outside core->lock in iris_core_deinit(),
iris_core_init()'s error_power_off path, iris_pm_suspend(), and
iris_pm_resume().

Also preserve IRIS_CORE_ERROR on entry to iris_core_init() instead of
overwriting it with IRIS_CORE_DEINIT, serialize core->state updates to
IRIS_CORE_ERROR under core->lock, and schedule sys_error_handler when
iris_wait_for_system_response() times out.

Fixes: abf5bac63f68 ("media: iris: implement the boot sequence of the firmware")
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/media/platform/qcom/iris/iris_core.c  | 24 ++++++++++++++++---
 drivers/media/platform/qcom/iris/iris_core.h  |  2 ++
 .../platform/qcom/iris/iris_hfi_common.c      |  8 +++++++
 .../qcom/iris/iris_hfi_gen2_response.c        |  3 +--
 drivers/media/platform/qcom/iris/iris_probe.c | 16 ++++++++++++-
 .../platform/qcom/iris/iris_vpu_common.c      | 11 ++++++---
 6 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index 39299a5..9907e26 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/interrupt.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_core.h"
@@ -13,6 +14,7 @@
 
 void iris_core_deinit(struct iris_core *core)
 {
+	bool need_sync = false;
 	int ret;
 
 	ret = pm_runtime_resume_and_get(core->dev);
@@ -24,11 +26,19 @@ void iris_core_deinit(struct iris_core *core)
 		if (!ret)
 			iris_vpu_power_off(core);
 
-		iris_hfi_queues_deinit(core);
-		core->state = IRIS_CORE_DEINIT;
+		core->state = IRIS_CORE_ERROR;
+		need_sync = true;
 	}
 	mutex_unlock(&core->lock);
 
+	if (need_sync) {
+		synchronize_irq(core->irq);
+		mutex_lock(&core->lock);
+		iris_hfi_queues_deinit(core);
+		core->state = IRIS_CORE_DEINIT;
+		mutex_unlock(&core->lock);
+	}
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
@@ -43,7 +53,11 @@ static int iris_wait_for_system_response(struct iris_core *core)
 	ret = wait_for_completion_timeout(&core->core_init_done,
 					  msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	if (!ret) {
+		mutex_lock(&core->lock);
 		core->state = IRIS_CORE_ERROR;
+		mutex_unlock(&core->lock);
+		schedule_delayed_work(&core->sys_error_handler,
+				      msecs_to_jiffies(10));
 		return -ETIMEDOUT;
 	}
 
@@ -61,7 +75,7 @@ int iris_core_init(struct iris_core *core)
 		goto exit;
 	} else if (core->state == IRIS_CORE_ERROR) {
 		ret = -EINVAL;
-		goto error;
+		goto exit;
 	}
 
 	core->state = IRIS_CORE_INIT;
@@ -105,6 +119,10 @@ error_unload_fw:
 	iris_fw_unload(core);
 error_power_off:
 	iris_vpu_power_off(core);
+	core->state = IRIS_CORE_ERROR;
+	mutex_unlock(&core->lock);
+	synchronize_irq(core->irq);
+	mutex_lock(&core->lock);
 error_queue_deinit:
 	iris_hfi_queues_deinit(core);
 error:
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf65..a668541 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -82,6 +82,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @hw_powered: tracks whether VPU power/clocks and IRQ are currently enabled
  */
 
 struct iris_core {
@@ -129,6 +130,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	bool					hw_powered;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d..2a1685e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -105,6 +105,14 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 		return IRQ_NONE;
 
 	mutex_lock(&core->lock);
+	if (!core->hw_powered) {
+		bool wd = !!iris_vpu_watchdog(core, core->intr_status);
+
+		mutex_unlock(&core->lock);
+		if (!wd)
+			enable_irq(irq);
+		return IRQ_HANDLED;
+	}
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee63..49c1dd1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -280,9 +280,8 @@ static int iris_hfi_gen2_handle_system_error(struct iris_core *core,
 	if (pkt)
 		dev_err(core->dev, "received system error of type %#x\n", pkt->type);
 
-	core->state = IRIS_CORE_ERROR;
-
 	mutex_lock(&core->lock);
+	core->state = IRIS_CORE_ERROR;
 	list_for_each_entry(instance, &core->instances, list)
 		iris_inst_change_state(instance, IRIS_INST_ERROR);
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 3c9bee9..0e651eb 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk.h>
 #include <linux/interconnect.h>
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
@@ -381,6 +382,7 @@ err_unresv_iova_region:
 static int __maybe_unused iris_pm_suspend(struct device *dev)
 {
 	struct iris_core *core;
+	bool need_sync = false;
 	int ret = 0;
 
 	core = dev_get_drvdata(dev);
@@ -390,16 +392,22 @@ static int __maybe_unused iris_pm_suspend(struct device *dev)
 		goto exit;
 
 	ret = iris_hfi_pm_suspend(core);
+	if (!ret)
+		need_sync = true;
 
 exit:
 	mutex_unlock(&core->lock);
 
+	if (need_sync)
+		synchronize_irq(core->irq);
+
 	return ret;
 }
 
 static int __maybe_unused iris_pm_resume(struct device *dev)
 {
 	struct iris_core *core;
+	bool need_sync = false;
 	int ret = 0;
 
 	core = dev_get_drvdata(dev);
@@ -409,11 +417,17 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 		goto exit;
 
 	ret = iris_hfi_pm_resume(core);
-	pm_runtime_mark_last_busy(core->dev);
+	if (ret)
+		need_sync = true;
+	else
+		pm_runtime_mark_last_busy(core->dev);
 
 exit:
 	mutex_unlock(&core->lock);
 
+	if (need_sync)
+		synchronize_irq(core->irq);
+
 	return ret;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120..6ad0806 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -234,13 +234,17 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	if (!core->hw_powered)
+		return;
+
+	core->hw_powered = false;
+	if (!iris_vpu_watchdog(core, core->intr_status))
+		disable_irq_nosync(core->irq);
+
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
-
-	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -525,6 +529,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->hw_powered = true;
 	enable_irq(core->irq);
 
 	return 0;
-- 
2.56.1

