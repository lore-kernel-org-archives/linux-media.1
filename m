Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797144335;
	b=Kg+S3JbR3WDhjR8AHvw6t3zYVHNHG1h5dgNa8hjqxSXifvNiro0RCngeFcnNJbJIRXs0
	 AVeQzjdp5o8tU4e2UPWTf8jGahVnTb/66zz30S9XHqDdH1O3khZNnPS6CYUFgMFneIcBG
	 JOIJ/RyjNmfH0JNXNdsDBPXp0RGkGzNcvQRgcWUWbOImljKQLx1TnHo07C6b1cw/cYODW
	 Dl6M8kjDe4jQoAMLNaD/j+Id64NuZrHhtjvE2xEG5G3bb2BM6YFGJZay88aAOHQbjkfic
	 ttIP2XNFIhmnCTBMivoNgoNcJaLdcSA1gPzePNs3HFlREEX8r/eUnNyVCnuYUPcj6lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144335;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5oKv53pDu0B40xrI1JmWXcflB2bWdJyC5R4q2ZZ41Zs=;
	b=d0Zdljtj1WqQju0ujAGp/PaHcL8LFdtAMek/ypeLLFkuvl9ZzgiiQaIVFfIK2LCr5UFV
	 UNSnQe0r3FIHtbp6iu/rihDlZUykHt9vRrcqH0EHw9781g7xtWG0+dkYJRhX8SZgreHoS
	 C+pS0RSlOoLXB1yjsAajT6PPGpLTv3x7h7mC6HHtvjqh7WZfadyUQ1FwA/Z/T7m3DpWON
	 9R2xI82RZRhd5g7I+VSlF8m1ZmQNl5/2lDv7GHFVFcP8AskLzqTtH+WLzq4BY7lUiIzSv
	 KFhMD8oRxqOSZVgDUTfU6WFvOJMuzx6bvV4mAYcZn7LYQbpyYp/os8zjt0X6G27Xmvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmM8JDf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45245606A31D;
	Sun, 13 Dec 2026 06:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmM8JDf3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797144334;
	b=wssv36q5B1bpK1OT30eYSThE0sFGgAeZKRydIPZFXRdTcVqz9Z8GbsH7AqyKh9nmj20M
	 FSn/i3IAcHG848iz6fn+E+NvSfhBKWo6/UF5828CrZKCGwHh7XwgCK05UECCIVnLtddmx
	 55bhspVKcnEm6H926AT0d7924Thy7+7kTZ8Y+EqfvNPfvu0p2HGFqDVtrinPsmlRSY8qY
	 hH9XSl8r/+6t6EZqoLxVbl5Ki+re03ATIzHEKsuhhE3uTs2k0zU3OPVkQiGwEtpfxR1bD
	 pfHIomnVJnfI6f2P3dAuxlJY3M74WLjKpWPP/48P+DWNPXqRzVahVa78Bv4KWLKOtwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144334;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5oKv53pDu0B40xrI1JmWXcflB2bWdJyC5R4q2ZZ41Zs=;
	b=k9h4lWNL7c7Lv5XGSKXCTko93w7LBTSu/zYpmhHGKhAuzQ/pSGazUrhnJ789phHlSSHi
	 MCM2HLfvUARcjWyK3KHbd4u3Edl2jN8MqB6t83Yu2Zeeq9izWfqafMdcQE+WuAnIoe+IZ
	 icYCgW3YWCTrKjU5KRPMZu8qpp1YDdrmNUIWndTPfhfinzzZ3mFXyjOhIzmJvszkcvkYv
	 pOEFGuI3uxm5eTu7na5kL+rT8qe4xRtTRLAX6SVxTjbY5GyS7IwTdOkxsbF5sGdXNcbu3
	 9/OF5yDpDDVFWJPc71ut2Lo8rIS51LxtL2QSaQE9I4KCXVYO8jgHx9x+dg62UuKNn+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64D471F00936;
	Sun, 13 Dec 2026 06:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144334;
	bh=5oKv53pDu0B40xrI1JmWXcflB2bWdJyC5R4q2ZZ41Zs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=EmM8JDf351H3I2p36doIRhcaWgtFrkDgBNn3PvM1uMdeWyjLUf38hfF6WCfuxWdU9
	 MTAVFXIkG1aWpdYrWBbi98+SSxU74V9zt0YO9ukXEbJuWVAIZS7vc3e3q44vN7nz3g
	 hzVqhKyIi4COCugEKywbVGN8Vu9YhmLXX+h+1wnSoXS0lIyCZWY/HYh4cQJfKpgw9V
	 2SFIitEcszdaeg/t/epvZEHKQ0McyqCFcb5xT9Ex682IbTIV8TbMITFQIbIENJzIsT
	 QildLxilMcFqQ0AJtMHf9eKw1pqrxPgBGVsdiPjoa771PKMufg+E4uMWFRXqv931su
	 j2A87AbQZXhpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD69A5323D;
	Sun, 13 Dec 2026 06:45:33 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH 0/3] media: venus: fix three out-of-bounds accesses
Date: Sun, 13 Dec 2026 14:45:32 +0800
Message-Id: <20261213-venus-bounds-v1-0-3e2c1921ffad@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAw/HmsC/1WMywrCMBBFf6XM2oFmoEX8FXGRpLc2LqaSMUUo/
 XcTXbk893F2MuQEo0u3U8aWLK1awZ06iovXOzhNlUl6GZ044Q1ajMNadDLGuccgMoyz81Qvz4w
 5vb+66+3HVsID8dUcbRG8gUP2GpcW/dlaR8fxAV/Z7JCUAAAA
X-Change-ID: 20261212-venus-bounds-e80e52256f1a
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797144332; l=1175;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=V4PhEH/ht63f0ag3rtCUIRFZIxcofaPvL4KCYwWstQU=;
 b=MP2jxlCHY34iZSR5D/rueLfQf1egdAuU/3TXFG/a3LKb2uWOcYQqzUztuHYfGtBh/KXz7o8VU
 fRLrYGBwaMMD0bRH0EyN6uXQcydKOyorwpFbOhF0qdymoasDBWmXbk+
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

These patches fix three out-of-bounds accesses that data from the
firmware can cause. Patches 1 and 2 close gaps in checks the driver
already has. Patch 3 is hardening against a count that no firmware is
known to send. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under sanitizers. Not
tested on hardware. Compile-tested with W=1 on next-20261211.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (3):
      media: venus: hfi: cap the SFR message to the data area
      media: venus: hfi_parser: check counts against the remaining bytes
      media: venus: pm_helpers: bound the payload loop by the array size

 drivers/media/platform/qcom/venus/hfi_parser.c | 36 ++++++++++++++++++++------
 drivers/media/platform/qcom/venus/hfi_venus.c  |  4 +--
 drivers/media/platform/qcom/venus/pm_helpers.c |  3 ++-
 3 files changed, 32 insertions(+), 11 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-venus-bounds-e80e52256f1a

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


