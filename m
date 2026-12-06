Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796583333;
	b=gxlRH3vP7UkqWatceyKQ3E0aFSxHLYwvB1iTTSA8bt0FHlVusI8/haMdWsqDQ170FuYH
	 19iSgih56v/ycPUHLu51o02mwJkXYpzsmZNeZnEMLAR6zWcv30wm6fQgRqcojbu83bx+m
	 CmXJSB2KqmixXAeQ4EHIEmJlfO+nSI4sOt+ZL4E6pmVJSPMi5uQtySwg89BRGFUKnqZmo
	 pSVemt82ekfuUEMKjyCSgLOAAs0n02B8PYX/5KEpOn8Eu21i1RvSd6VUyIZx3fWOAU/pL
	 2hx5cOhbtoHxVClwJgZ+9OnfXbctRYEvB8/D1+qYUErgXLXppGfnY7mtGuboPFojJBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583333;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8hrvKbsBSVy6ysnENHKMgSnQD+PYNIbzMS0GZGwXDjA=;
	b=ivUmk8mRVICNp1b4HnXDU2oU31KR6TsieeupaJKakm5O2v469vSrbjMCZI8MeYJnxToR
	 RhEdjDXt9oPcs8yUykCjFnt1Jb4c9wR2mshSn3v/mJm1HGIoguZiomq0DDdfrzhwPZHjz
	 64fjUejT9MwwYwabvA85sqT1jS2HCiCQsnptrZ90K7cs/E8R9dgvC9NKqpNdQOO9J7bfF
	 YYO5IKuWTRGvquwuxbnjQVkwOHEx8UVZQ11MP/RBVN2Ltbq5UdmqA43w90LXIAXh427k8
	 f1Y2bk8rb8cu78VZnwa3nLCDTclSSKj++3EgmzjHg+Hsc4vWddYMc2G/Z+e4An0+rAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNsfBP51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC05606A31F;
	Sun,  6 Dec 2026 18:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNsfBP51
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796583333;
	b=ESwP6X7iIFroc59NZ8UEsTijltnCVU09DhbEa54wKfQJ1Xv+yBA23uhmi2pWglpAvCXA
	 Qg9Pb86l2nj1E/hcwN1KuYI8G37LA0NEgE1RfEaORhcE4ifptI53KtMvlXFa3+c61q6PJ
	 28zxrSvkKdunAkYEV9g9KSsevVYgiP4TOi/GIfb7IB5g4c1/LgO2jG/n911HWLMTVCNhE
	 l4Z2fSw6bYyCBm/lAmyHcHu14ibek8bGsin5k6bPsnaGbVH9o4nbYtBN9v/PmDIyza3zz
	 r0J6gzmj2zpIJfTGhOSHWJnn8oKXt/pzxSc/F5wVB0cpWxj24vfAltY8EZRjsmbZMww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583333;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8hrvKbsBSVy6ysnENHKMgSnQD+PYNIbzMS0GZGwXDjA=;
	b=tkujFs1q3DNZgl6+GR5JH/VzBM8hBdi5c0FGFEuEMa6eBov0DcNPsn91Y+VzKwsyYeKd
	 VspkKaD1A1WJ2XosRXDms2j8YnTOaJcVOZCmnsy5NSZ4Pj8FU6b3537ZWJmJpsc2uVzZD
	 RNmXDNoAL/io1hCQqEXyzWiwgT2PAIAzy1urAQr2WylL04nYJLNyL0g4otk8n+3SQsFdu
	 jgCaAnL3qP4dreaOUX/dJVo3dJeVmvpJlCedAbZ6lmP0D1K9vj9kqkuwo6LraesuTq7Ph
	 k3QQD5fZm2Ep3o5uzSI+L1o/mxbxBZuR54EcL/JsJbueYRNgQtjigx4/bPltS4OdzEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B9B31F0092B;
	Sun,  6 Dec 2026 18:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583333;
	bh=8hrvKbsBSVy6ysnENHKMgSnQD+PYNIbzMS0GZGwXDjA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nNsfBP51+VHkKAhXrknsTPzy+7EgHXW1UyddcO5ZAvakugqCjteSz9cbH/ovJCsye
	 Tlq2Hp2qXHKHY5Xy/YpcmVB/uZHPje3nliNPCPfKkJuiblBPhnVYUPj/KV4PihptvE
	 HJgPTGx9QgZtDpTUkT4H/Q1FxdlQ0hgjVqc7uI9v0LlZ9MYgSkD5sj7J7sUJXOfHpp
	 1uMfvKSUZy0fmC4fZjW+0zEG6geDqtBFss4zxb5T4SgbBbc5zPyZt6BawY6ibYsn66
	 fw2sdTvIF/c4EXErJl/QMFn3UGs4rdZU7d7Nla9jFu1Jh9qrUROEGMNlg6AXKLS0d5
	 lHP9FsmuRsZUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF4215085E;
	Sun,  6 Dec 2026 18:55:32 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: qcom: iris: Fix DRC last-buffer error flag and
 spurious EOS
Date: Sun, 06 Dec 2026 19:55:26 +0100
Message-Id: <20261206-iris-drc-fixes-v1-0-3d273c4549a6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJ6vFWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3cyizGLdlKJk3bTMitRiXQtLk+RkE4O0JPMkAyWgpoKiVLAEUE9
 0LIRfXJqUlZpcAjJFqbYWAEESrvlyAAAA
X-Change-ID: 20261206-iris-drc-fixes-894cc40fb7b0
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796583332; l=1282;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=EZYV/uqwOXqj2kZHwZrwKEqoj5/q7vWniYzcvbu6U1Q=;
 b=e8+Y+2YSEK8uDeLhzD6VzaGTUwT1YL75l4GQBpUamoZ+P4oDSOAiVAY+i/yZB7ksRVnnIW9yh
 B5mwW5EqXwBD4dsiuZ5akM81FOof+ohHHt46dT4c9A54jZwc/QPBCLW
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

Two small fixes for Dynamic Resolution Change (DRC) handling in the
Qualcomm Iris VPU stateful decoder, tested on Qualcomm SM8750 (Iris VPU35):

1. Check the translated V4L2_BUF_FLAG_LAST flag rather than the raw
   HFI_BUF_FW_FLAG_LAST bit so zero-byte DRC drain buffers carrying
   HFI_BUF_FW_FLAG_PSC_LAST are not flagged with V4L2_BUF_FLAG_ERROR.
2. Skip queuing V4L2_EVENT_EOS while IRIS_INST_SUB_DRC_LAST is set, so
   userspace distinguishes DRC from End of Stream per the V4L2 stateful
   decoder specification.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).

---
Lorenzo Golluscio (2):
      media: qcom: iris: Check V4L2_BUF_FLAG_LAST on empty capture buffers
      media: qcom: iris: Do not queue V4L2_EVENT_EOS during DRC drain

 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 2 +-
 drivers/media/platform/qcom/iris/iris_vb2.c               | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-iris-drc-fixes-894cc40fb7b0

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


