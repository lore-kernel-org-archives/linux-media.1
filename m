Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340333;
	b=bkJckwd2fpiZ3rjD8biTZaxMCpl/WB+JckX8Xd82w23qm7OKbrGfFYCJdF0oEdYzEX5d
	 +30ddnqX7rvKDi0bprUhDP/Np0dnv71EqMLZpqD7HQE+Ow7RvTxmbLe1EfhHYBKbynkmq
	 FlNMQtFvOIVCFPzYjVVQEjRcb7fjyrWuG2L/G8t6pJ/WT3biiCALhJMRzUHF2AtsXec9J
	 rmANae3vUdg+bhSfATEKvTeGmmyDdZCyCJNt/cLQ3qvRlyapEl2I+WUtdIShT50SrAH5Y
	 b2sWp/YSVUoiJOdbKJoBnXx0h5KfZoBj1OA9rlmymrVZcBaeXqRu7rC7RzyUqTLdmTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340333;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bvxdM7qrY0dvYCZKk5e4zj10qOHT0XG7pVAWWcj89RI=;
	b=giUbTaryzgY8fbtZkFrp0oEJ/Ym4gIHg/Xos80B/5gKvSYVRVP4V/1Wy6Vy/uv1sRimK
	 2qWWRu5wfJGMScN5YkC2PLFWqqSURTCyG7yayd9rU29ZN6mX5lWByH2vyTcJETvd9A+fd
	 DIZ8ltwZa8LyWqIGGQcYkXSALAJuW9N2DIh0Z0x2SOE/ePD5uiwdT4148uae+htkkhOrz
	 pqGnWDOZ8NmVj9hchZf8qmMTvf9iDqCJjrFp47gwEUt7QyK4OJs8ycufg4aMUuvhsPLNb
	 yQTQrVQqVkfw3wDfyrgxnl5HYBTyljiP/Zwaqpv7kYEshfwAqyAIsKwKARcvMRJqN9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SZL/11vv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB18606A31D;
	Tue, 15 Dec 2026 13:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZL/11vv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797340332;
	b=lKM3z9InPiQPmzAgJ3x+tWVm1+mSxD3PLjsjrBpgnLphWiQ5NEg5NUSv3PUVrtU/3RCw
	 hX0LoAr3EmLNgmZ0+DMvLlKvtYlKRUYTBeKlJYjUAF8AsI3Ene63WI+p5Typ1Idn8Xbqz
	 GnVre3Z9P/BAUmNiXkDoahuvR12amGiOOEtCJaSQGjM0OlhzDyvVwrmMdHkRQ0hEyJMQj
	 Kh4trUR1Qet0J4Uj3+nP5IKZ4NQccOyw9fsXMgcpVVX8NmDOknC4Fne9XPU/5oATKHrfN
	 uwbCnNUFAz7/v2G5op2m+PcBab5FMmhOFiH+SkRXw5yLOM3kAxbdlY512cwF5a4Sz2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340332;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bvxdM7qrY0dvYCZKk5e4zj10qOHT0XG7pVAWWcj89RI=;
	b=M5UyNrCYGEfukLCtBVCEzVhcSrCfFRY5aDoKam9AX0AhuLGU90ggNS6BUZtRYQMBSL/T
	 MeDhTaQwdKKmvcxa+tycZjMMT3Wxo2AGBOTvReIuxGtrH7VHWGSjDJORUZB92+IhwrDF+
	 usiVIYI6ItICg6DEsnxP7iETVWvLMcl2WD19nZHXWyBTIBMJVvvHMQC9OqwYa2u34cw9l
	 lc02g4sKPXxSD1EzHzZUBxFq54vX1v5XTS+bWe7VVNGHwtPjzkCcKQ6PxMp114hidRIaH
	 TPN/kJRXXAj2njag+w6NTscQ/j+cyhPSSVlIm6lDX7R26gFhxpIwfKE79RLv+23VfNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74DF21F00936;
	Tue, 15 Dec 2026 13:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340332;
	bh=bvxdM7qrY0dvYCZKk5e4zj10qOHT0XG7pVAWWcj89RI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SZL/11vv6pqHt4JF6whNL77livQikSMG+No0/9iJ2JYWdqgiglMb6upj/gZpQMVZc
	 mf5T7Yfyct644j+3eNtGErmaVhnYYdsRj5oF5z4tIAgKe5sQsWx8Qo8aWr96icnnrl
	 J3n9cSatTCGTPqwGhMPiiZqL9gw5Yq0GJ9fs6vmAACCh98l6Qj30+7jJVErchHXmze
	 3CImmhF/kQDeu5CzKzAmxiAWEQSl/2rAqEX5/oVr+MqZ8n9vAVeGXP5thJSpsaovUd
	 SxIR2b01B3rEJmUVbTefrendGhYCgcbagOcMcnB58zJcl79fZXW4QouSwKK5AxxsBc
	 THpUNbwf5GCWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E92755414E;
	Tue, 15 Dec 2026 13:12:11 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: qcom: camss: Fix runtime resume error handling
Date: Tue, 15 Dec 2026 14:12:11 +0100
Message-Id: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAKs8IWsC/yXMQQrCMBBG4auUWTuQpDagVxEXMf7qiI1lphGh9
 O5GXT2+zVvIoAKjfbeQ4iUmz9LgNx3lWypXsJybKbgQffAD5zSasdYyywhWWG3JD6RSJ0YMvXO
 77ZBiT20xKS7y/u0Px7+tnu7I8/dJ6/oBC0TqM4AAAAA=
X-Change-ID: 20261215-camss-runtime-resume-cleanup-e62300945a63
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340331; l=1790;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=sMweH8j6/oRSlP7Wj99M4ayAovThcBrxz2JzZl3nzWw=;
 b=Y/H1nFPAfchUBJjuEylVuTnqPpUX0KoCjSnqAYrWk12ZyqWH4ejPQxVsFXjDIOcxhw8leRsO6
 1Yk1QcZt8GgDpfCG5fHtQoifH5c2uAjeO9m/uglVRAasr5CVElv/vsA
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

Fix two resource leaks when icc_set_bw() fails in camss_runtime_resume():
clear earlier interconnect bandwidth votes (patch 1) and suspend the PM
clocks enabled before the interconnect loop (patch 2).

These patches split out the error-handling fixes from the withdrawn
CAMSS clk_bulk conversion [1]. Both target media-next; backports to
kernels without the CPU latency QoS request need a minor context
adjustment in the error path.

Build-tested camss.o with LLVM=1 W=1 on arm64 (CONFIG_PM=y,
CONFIG_PM_CLK=y) and x86_64 COMPILE_TEST (CONFIG_PM=y with
CONFIG_PM_CLK=n, and CONFIG_PM=n), and verified the error path on a
OnePlus Pad 3 (SM8750, v7.4-rc7 with Loic's pm_clk series [2]) by
injecting -EIO in icc_set_bw() at i=1, i=0, and probe-time resume.
With the patches applied, all interconnect votes returned to 0/0 and
all three shared PM clocks returned to enable_cnt=0 and prepare_cnt=0
with no warnings.

[1] https://lore.kernel.org/r/20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com
[2] https://lore.kernel.org/r/20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com

AI assistance was used during the initial audit and patch prep; all
changes and hardware tests were reviewed and verified manually.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Lorenzo Golluscio (2):
      media: qcom: camss: Roll back interconnect votes on resume failure
      media: qcom: camss: Suspend PM clocks on runtime resume failure

 drivers/media/platform/qcom/camss/camss.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-camss-runtime-resume-cleanup-e62300945a63

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


