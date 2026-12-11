Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975350;
	b=zlT3GUmFFk9W3oAngzm2mtc+HDNbgK6vtmcEnrMlQUE1dPmGP1/jv3CSznXvDuXxY285
	 yeVuHClDx6pblApis1Hjakm7HWU8wIIRFiKdzd7snImJVq0+yK1eXuTMdK0viGnKHra13
	 G9sPI6jZdsDUGt7IEYXLFqDtVmWEM6CTW7fyX5GQka3Sdw1APeBKCvVjTBsbLghSP4J4j
	 XyuRRI9DmKgBc6ISf4pCEiyp6T27PaKPLu3mlZYC8ALb+fPqcGYNnNHKQ4CIjz97KNbYp
	 Sx9voOCKyLy7SmV0UC4KUv1nb+Ns0XljoKwr36AAoDzq/Wt4yXfOxESHqwMRRUZxiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975350;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=EQbIhHrRaRFRtF3g42OYjpGKvmrZ1bifGkGKXIaoz5o=;
	b=yeCqqaJb10sKnESyrL9n/LnR10yf/N5rxKZR7nT7ygC/2ZXqpE7pDg5YLT0v6DvLKU0h
	 rRdyGgWP2r/YAIbe5eE9Lwmrf1JIrckEan8M96VRqpsL/O1wXXWOew1V1mOoRqlusGQ1f
	 rx+G/3RfWBH4lBOth/WyPPJkhX5+EXJljMTkeErnmTg/wkkZxeyyPr5eRj1z2JFSZ9tOp
	 6j1lhnAcHidYKjK7e9RHHp1Uje9u/2JcXUieX8QS06I61Bd67bLXvgp5oQGFh1MfaNHK5
	 AOKGRuUZdMo1L2mVP7R4YNdhxUS2dXKuAGO0X380ZUkcXwKa6HukLLMZLjefREDmRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F65606A68A;
	Fri, 11 Dec 2026 07:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F65606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796975332tf0aec18d
X-QQ-Originating-IP: 6bci0Hf/iP/zWmOZD3E00oSkqYAAw1SCsmTHM1Feam4=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:48:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9534156733238449143
EX-QQ-RecipientCnt: 18
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 15:48:27 +0800
Subject: [PATCH v3 5/5] media: iris: Recycle decoder buffers for
 non-display pictures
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
Message-Id: <20261211-iris-va-fixes-v3-5-41b1b1b554d4@radxa.com>
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
In-Reply-To: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 dragon@radxa.com, Chris Obbard <chris.obbard@oss.qualcomm.com>, 
 Deepak Sikri <sikrid@qti.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Loic Minier <loic.minier@oss.qualcomm.com>, 
 Jason Pettit <jason.pettit@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>, 
 sakimidare <ssmzhn@163.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5771; i=sophon@radxa.com;
 h=from:subject:message-id; bh=eaKt7cCvUU0gKmOaNmKN6tRfyLzFL0ENTw0W2ohX1JU=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnSqy4tbZ+Y0BP77+bCWoV/5ndWSW5YERG6hFtj04Qrm
 3ZtezY7t6OUhUGMi0FWTJFFIZ5hLntl7rWnYqV6MHNYmUCGMHBxCsBEoooZGSa8ckw/UX7K9EuR
 2+UDSxa0Lw/8bnTVP8LXSrftosK/L3YM/6wS8q6+MaiceMpblLvIIk0gQc3gV+TBHRFqx+u3Xdl
 0nx8A
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nyrj1TYcW3I0aeuQ29jMiv/qkREsMFioFDHt8uhfs0hnD27OThwjMLae
	6eQgoEflK2SOdIvHIdPGeRHF0pICivxc6HfToa2jqg+tUdsF/cJoxYk2DNchMc41aHCnduX
	nM/DNQu8FsJagwFsGjaNuqr9+86r9TpZCOeLI5FSrnqROXrd/C/oRrKfxvxvyYxgnPvottN
	NDvVwL/fI1B7X6nXFciNRz4MA6VizOvhoDufIaXIz1fQKOSUSANkzn8TEyrCI/wFKnPi2VG
	i8h6VYzhvVn+aJk/IRpRq6STM5otjwPouQY1nSsB3r8Il8Oc5O4Nam//Jm2xjtMGpjlBsU5
	BylBkTtxApXNlhlsD7zkuHBu5iwbUIELT21irOHL+6lJkirr6twSMqSCHyXhF99YCRjHPlE
	O3n9aWre2GS7R32iu1wABY7pbkTduG7vleB8jg28ltu7qiPu3At8Ei6jLjnEPFY8JIh0xqG
	WCVognZEfGHqFXHS64d9+44eKPqNgdkxQPnxPQzC95Vv5kwwNc+3ZsSuormcB8+/DDNn5e8
	OqAZtCd2ZIU687WOfIqTp7dvC6LxtNoOVuaPbSRdDwvoinm8CIcE8qBeFS33KF50/GPo4Ng
	lnmHUNbjsXn3oN0h8/aRWL9EfyN5pqcynC2HGqFj9MKEtwU/equMGGWlSKx7oN9UJqYl9mO
	9MDkok7e3cX3lOKKSUlID91aBDnNTwCjOUiSrR3l+uMKF75/6d6vM+Z4UhzIAL7Se4paWM/
	fpsB9Y6jUIGi0LNt8oBE/tEY4xxRmVsqNZYs3vyz1zWxskzgZhOY6LjFLhMl8mysSPUN/OD
	qix49QhudrKzvXehxZeMMhOeNaN6n3CHX3/b/jgz+KFUbb70P5HAYp14NrwzMmk4HPwZuu3
	7JEhDXN1rIM1pE3/acLZiH0jhsQHvwW1qojvIXZ1zsb13/LZ5qx+TUPGVoWzFwFYovBZYgg
	J1oLdXBPuclEiXbrZUgytzoPzfnyd2E40ojlUC0LNt9gDL88acI2kmsf6oY+YgKMENuokph
	Bm70XERXa4X4ZFOnSPDqE3SHOWSdSc3aCb2MF8lG3QxG38P4T6qpUSKMSWu+dXzHw6qF0Vk
	g==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

HFI gen2 reports non-display pictures with HFI_GEN2_PICTURE_NOSHOW, but
Iris returns them as errors. For AV1, hidden and displayed pictures can
share a timestamp, so GStreamer's v4l2av1dec drops the pending frame and
loses the displayed picture.

Recycle successful non-display buffers within the driver instead of
returning them to userspace as errors. This also fixes VP9 streams using
hidden alt-ref frames.

Fixes: ac72ad9deafa ("media: iris: Add handling for no show frames")
Tested-by: sakimidare <ssmzhn@163.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 11 ++++-
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 47 ++++++++++++++++++++--
 3 files changed, 55 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..79aac2d4e500 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -20,6 +20,7 @@ struct iris_core;
  * @packet: HFI packet
  * @ipsc_properties_set: boolean to set ipsc properties to fw
  * @opsc_properties_set: boolean to set opsc properties to fw
+ * @output_stopping: capture STOP command is awaiting its response
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
@@ -29,6 +30,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_header		*packet;
 	bool				ipsc_properties_set;
 	bool				opsc_properties_set;
+	bool				output_stopping;
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07..ff11243afdf2 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1154,7 +1154,16 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	/* The response wait drops inst->lock, allowing buffers to be returned. */
+	if (plane == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE)
+		inst_hfi_gen2->output_stopping = true;
+
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (plane == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE)
+		inst_hfi_gen2->output_stopping = false;
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e..a545410d1e8d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -101,9 +101,7 @@ static int iris_hfi_gen2_get_driver_buffer_flags(struct iris_inst *inst, u32 hfi
 		HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA;
 	u32 driver_flags = 0;
 
-	if (inst_hfi_gen2->hfi_frame_info.picture_type & HFI_GEN2_PICTURE_NOSHOW)
-		driver_flags |= V4L2_BUF_FLAG_ERROR;
-	else if (inst_hfi_gen2->hfi_frame_info.picture_type & keyframe)
+	if (inst_hfi_gen2->hfi_frame_info.picture_type & keyframe)
 		driver_flags |= V4L2_BUF_FLAG_KEYFRAME;
 	else if (inst_hfi_gen2->hfi_frame_info.picture_type & HFI_GEN2_PICTURE_P)
 		driver_flags |= V4L2_BUF_FLAG_PFRAME;
@@ -345,9 +343,40 @@ static int iris_hfi_gen2_handle_input_buffer(struct iris_inst *inst,
 	return 0;
 }
 
+static int iris_hfi_gen2_requeue_output_buffer(struct iris_inst *inst,
+					       struct iris_buffer *buf)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	u64 timestamp = buf->timestamp;
+	int ret;
+
+	buf->data_size = 0;
+	buf->timestamp = 0;
+	buf->flags = 0;
+	buf->attr &= ~BUF_ATTR_DEQUEUED;
+	buf->attr |= BUF_ATTR_DEFERRED;
+
+	/* Leave stopped buffers for streamoff cleanup or the next streamon. */
+	if (inst_hfi_gen2->output_stopping ||
+	    (inst->state != IRIS_INST_STREAMING &&
+	     inst->state != IRIS_INST_OUTPUT_STREAMING))
+		return 0;
+
+	ret = iris_queue_buffer(inst, buf);
+	if (ret) {
+		buf->attr &= ~BUF_ATTR_DEFERRED;
+		buf->attr |= BUF_ATTR_DEQUEUED;
+		buf->flags = V4L2_BUF_FLAG_ERROR;
+		buf->timestamp = timestamp;
+	}
+
+	return ret;
+}
+
 static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 					      struct iris_hfi_buffer *hfi_buffer)
 {
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	struct v4l2_m2m_ctx *m2m_ctx = inst->m2m_ctx;
 	struct v4l2_m2m_buffer *m2m_buffer, *n;
 	struct iris_buffer *buf;
@@ -390,8 +419,18 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (inst->domain == DECODER &&
+	    inst_hfi_gen2->hfi_frame_info.picture_type & HFI_GEN2_PICTURE_NOSHOW) {
+		/* A hidden reference picture is neither a display frame nor an error. */
+		buf->data_size = 0;
+		if (inst->state == IRIS_INST_ERROR)
+			buf->flags |= V4L2_BUF_FLAG_ERROR;
+		if (!(buf->flags & (V4L2_BUF_FLAG_ERROR | V4L2_BUF_FLAG_LAST)))
+			return iris_hfi_gen2_requeue_output_buffer(inst, buf);
+	}
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(buf->flags & V4L2_BUF_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 

-- 
2.56.1

