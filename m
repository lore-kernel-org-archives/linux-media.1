Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796583334;
	b=cKt8mECB5j/LNvcbYNuvfsrDjlL39hdIcAmlC9EZ1k1g0uTuOnnwg701YX+FJeqKdQ5E
	 FREGICdEymUt/cgbxJm37QL4TwBF01pp/xF7oK8cqL66E1KhE0TfBXXU8ww95VMBHW0q+
	 Qu97N4Tw/Kt6p8JX6WcQQfpGp5pLDZ8DmN9SSKLZiZO7pLnnWdzQJg9Q8eXI034WWoh4/
	 all0xcM+JfsbH9k2A4VQpGz1+XaamBqIZjyZyLMCtCHr1j+ig10SWC15CdIvU4eF92TH6
	 4zR7sDXyR3LTZig1ci0vi/x1NRDHYsFB46UIKDwNc2haNSWIZeRPZBLzzUdPuX07bXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583334;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZmCVoR6SvLh3v1Be+RtlMPYcFKipHr3UPaUJLM/8cfc=;
	b=U4MreCZOqctY23Fugd3TCQFZgMtNAS7ahWpTRS5DdwSZCh665P8tCR8na5/QU8lwzi2S
	 I34AMgottZfUOJqbEI8cWZu0ngf7A0NZszOOjdOvESzd4bt0c53HiMqj7bHgXq3/esxdp
	 FolYBn7MtM8NBvvPdtuG71m/sw5w9Sz5Ad529wXcYCs7Bc/tYf8wCfVFsZbk2auLcNIIt
	 DHRX79gJ75Gq/pV17DHQWZ5DofaEJ8c71q77AvxIOdNGMYfCVaXLPo1ShWUDvrCVB0UHD
	 5QZ/zmhduodIpWC1QeuNNkTCwJ5huvhNSjHeKm0I0WdSDraGsxEQqsYdh2CEzx+Hx0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RROIp9nX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560C7606A326;
	Sun,  6 Dec 2026 18:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RROIp9nX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796583333;
	b=stqER+k7v1A5BYgJtR7sQ9EkUTuRqTQv8aMwWfpzawc4EHgIx4n6n/ABRvVVA3wyF5Rv
	 Elwq1Yd8l8fnkTEZU8V5KEyjGZ585PfEq+B0zmLVqr7WqpfZ4eN298NBov+sdZK9vsEts
	 doh6pX7Opdi8ZGgLhMjBC9kMqOvl8s7yK51EtI58vd6RNysslP33aIvZ19WXwJWrhppnm
	 gl4F42dKiqFcXJ9xIKfuUkc6RHQoKcM0EeqWTUA9z29MNizGsopUk0y1GXewGYRcisOES
	 eY/vXiSkVS/Zqzc4co73rlBUuWzuW6qmAvj73PuMHgijQMKW5FX8BQ2mFlUxj0CdlSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZmCVoR6SvLh3v1Be+RtlMPYcFKipHr3UPaUJLM/8cfc=;
	b=bgaZAXQCZExW8YqRYG3HYPraaz9Mqvw335N64AxL2YyCmApRtMQB9SbF8gKX+hIxIt2q
	 9U7ssnIJxStGMpt7HJB52Qwbe6x2KNy+WzLNRtyBeoSyhbYbKy29io5hsmtJin5hymiXt
	 SZjz+3ZcO40upTkeQ9TdruZBFkp2B8eFkRiN3DFx2CBfsGryaOyuJt7HfgeOHfH0pBiJ4
	 ODt1M4RG9kgxb2fWIGkYD1sgj59eZ1dG7lnDAq/LFhK7GfzH5UKYvjCgQSln40fLzyF4n
	 nL41wL2+7rrnU9JJWBY8zIk0v0k1x3y8fA8e0PNUgiMiFOEg6E4QL7xY/xolcB0Vdmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E33E1F0093B;
	Sun,  6 Dec 2026 18:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583333;
	bh=ZmCVoR6SvLh3v1Be+RtlMPYcFKipHr3UPaUJLM/8cfc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RROIp9nXnFqDmsvZuM6bijEO1D2xZinonGizsyxwxzkfi8uHe3MXtjaPu5kyaWtpt
	 Lp0NMS3wJ6EnnWA0DOEOi2OTsmEltQ7P7iWlp5h6Z9zIVv005qVjm6c104Vwg5eiWw
	 zozmArXM9qUU0rPaUjRv5ZsafoHps01U9aubUv/R3ykKSEMp9V4elmMWRPcSjV5RJk
	 E6jANxJab9vnJqvR8qcPZftlVL1HZeN1Hz94BROlp1ZTpxfRm2emetPJeKj13rX+2g
	 nx+CyROTjcdNk4c6kpk/aUlxKkP5NI3KHwGl0TxQP92LeXA8T5lGxjT2k0A958NHw5
	 4JNXL74ty6H8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEA9B50868;
	Sun,  6 Dec 2026 18:55:32 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 19:55:27 +0100
Subject: [PATCH 1/2] media: qcom: iris: Check V4L2_BUF_FLAG_LAST on empty
 capture buffers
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
Message-Id: <20261206-iris-drc-fixes-v1-1-3d273c4549a6@gmail.com>
References: <20261206-iris-drc-fixes-v1-0-3d273c4549a6@gmail.com>
In-Reply-To: <20261206-iris-drc-fixes-v1-0-3d273c4549a6@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796583332; l=1355;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=edKZTjVHqmE9kRxnJx7HCMxiq2t0TjH2NaU7KbTv2+Q=;
 b=dXNmx4reBsmMCE4N/OrqZO29/PZFfRNDi2Yl1BqRjYj2ovTraLncrx9BQLLnJrvlbfBwaES5d
 hlNeVnrHnP4Dg9c7KVcCP2wXRqz//fs0Emk5XyMUDUOVDEE55kk5tj0
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

iris_hfi_gen2_get_driver_buffer_flags() maps both HFI_BUF_FW_FLAG_LAST and
HFI_BUF_FW_FLAG_PSC_LAST to V4L2_BUF_FLAG_LAST. In
iris_hfi_gen2_handle_output_buffer(), testing only the raw
HFI_BUF_FW_FLAG_LAST bit flags zero-byte DRC drain buffers carrying
HFI_BUF_FW_FLAG_PSC_LAST with V4L2_BUF_FLAG_ERROR.

Check the translated V4L2_BUF_FLAG_LAST flag in buf->flags instead.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1..2cc310c6f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -391,7 +391,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
-	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
+	    !(buf->flags & V4L2_BUF_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
 	}
 

-- 
2.56.1


