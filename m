Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340333;
	b=KUG+daQueSg2F8zOHPnW93pyLXZRDr0TX/OvifARDyItIS1pSI1C7Adq/gEGGROgKke2
	 W2Fe4VnsqAi7ogMkld+dm6xxADfK7LHkS+nwSRvXiVFqH7BbxCtthGapuihg5DWDozBq+
	 lO24/jj5dT/1NePFgqTYEAAue/AxJuFM/611tHHYZOlstQw+ia8EuzA1iTKPq6jaYrqTL
	 oP77MCGZsX5A650UC5D0ll6Q7ZT63Q+PPzbl5LCKvjPjf6jMDnBhZEOzGievr6O7rcsBq
	 HhUB7yXGL8VGcLlFpS2SoEUzW3e+L1Hy/kSbRYaxEjYtfHF8rlraXqn6BsBEDbauCfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V/zdD9m6hrWm06VmGop9mFwzSGJhqOQGDWzTxJFl618=;
	b=uc4FZa/zGGbrDcqMaDJdA478xVW4TmpPBaZOFwDTiP8X68XpusVu+rL9hBKg7axQAvJQ
	 SlvunmZ9gmFBFtRwCwyzMdjiB/+olb0nIohF1fz11DBANvi9jAX7TL0MOez6bz8rPevfV
	 Ue/UWsVQrlIBQw9J9XR2QPni84C+4nYT1WZILTb3Z0+CJy99LK1PQ8DxnsT0P6mkkl3v9
	 lAunourZ3QdThgmYt3Js2JdNuPlIXxFDzPnipd8eK7MtmBtl/YL2Tk04tfvJS3hszDA6X
	 N/q4s01qIjbPy5OnDln+ZCn+AVjZQOOnokIkCwW07t9mUmtEFf3TCFyI8thIhK1tzLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptngw9hr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD92606A338;
	Tue, 15 Dec 2026 13:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ptngw9hr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797340333;
	b=NTapxlZCMiMPQAIkbDnM++Xlet9UdyY5+4dDlWjRekcZhvR3nd5z3N/KfF59S/hG/tf2
	 tM5lmvnUyZhsgts3DH7wpnS9zaZ7eKX+iEfRUiRQziwMrd6QwpZKBKXVYfVsu1fUU/zAe
	 B8310gZAgLxibXXI9A7BPgvSct853MWsSJGH8aB85RJ6HaZkNvkfdNHIRAmlN6eAV11M0
	 GPC1GNzYX5JRG54eM2T/xLdQDsrZERKNm89no4vzyLOa5rUkMmkP0mcA+T8xbbPsTgaT9
	 B1iD9prKMgrASjwUtE6e1AN+8+y8wpqLqMlWnz5Zc1bkaZ7zPib0Bz85+cG6DSeKZ6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V/zdD9m6hrWm06VmGop9mFwzSGJhqOQGDWzTxJFl618=;
	b=dIxkB4UTMoGx/xnfzMSk6chai7xhpjMxyRXVA3nS6xdp9PXZiH+xLv6uDf8D1/bcOHFY
	 D+dJZGvBVo57ox6EfqSOD9ZFJMaSCjpAmG2ro1oV6qc906e//qTiMa9CQp8z2Kpf+1+a9
	 HyGPDxBpJJ5NYCsPS8d6H219CLhMeTPTheBmqOJ2neYEEqwboSHl8CHRm5x/xqqE6gau3
	 mrtpqOZmVYmrHzbobmOfDr77zm86rB/GWZ396A0IHIf+xfdSNFDmaDn6YVxWVVMUNsh7n
	 T148z/V+1o0SkzMlHPXh7axkJnVHzBKmGeZUdDWSwadjGdy9YLHFgOvsj+tA9oBdYtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E58CF1F01565;
	Tue, 15 Dec 2026 13:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340333;
	bh=V/zdD9m6hrWm06VmGop9mFwzSGJhqOQGDWzTxJFl618=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ptngw9hrlJQlrVJS1fQjMm/kiavu5Kj2YpPNVSBANn11rBjohPRd62oEVT9eCw3IG
	 HpbxElAX2SNd+JmBPeel019qX9ZPhnfb+sAUZmcdFOljxwOls2StxC+eD6Lyw1SnZD
	 T25qzPSTWYEaSkLXpfHcT1+WV57jUWC4RDnPPpVMUmDP8E9BlNyCSmr2ITNX6IIAbO
	 d4kAJOdt8LnVvsH3/wD92A5Wkr6rhTLXZG1/jpRcjFFzNkbGLMpbvN8aa8m3QKmflt
	 a9p+LZHG5pRQxN/V5NWHTM6lrgH0RlldI5Y9WQYaDSjuTlYDN3gnkJLJAeXpkSaVcY
	 2kg4Z5tUak4Cg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DAAA54160;
	Tue, 15 Dec 2026 13:12:12 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:12:13 +0100
Subject: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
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
Message-Id: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340331; l=1086;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=bh+VsQ3qm0VgSCYL4fCjWtSMA4F+5UWlIExtEUdzxNw=;
 b=BFjPW2KzCz/MiJ1vkyM/7VlQow7Rs/6zJbdAcD3/eGeCm2brMjGacQUBtDH7hfSncBv1kGh+m
 9/O3iSAbuFLD1C8wC8pApI62Tu7J971kPxKTbdyC36o4xx+38MUE3B5
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
before voting on interconnect bandwidth. When icc_set_bw() fails, it
returns without calling pm_clk_suspend(), leaving those clocks enabled
on a runtime-suspended device.

Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.

Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index f0125792e..09949434a 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6540,6 +6540,10 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
 
 	cpu_latency_qos_remove_request(&camss->cpu_latency);
 
+#if IS_ENABLED(CONFIG_PM_CLK)
+	pm_clk_suspend(dev);
+#endif
+
 	return ret;
 }
 

-- 
2.56.1


