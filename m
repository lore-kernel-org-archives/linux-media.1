Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637030;
	b=o0i1ggxZdgUVUdFBlIQGEy9b7CpB8ZpJBddw9mLuRaF5VNeI76lyXTR+X7fi+CsoAGYU
	 BX98SEthv1g2x/jnctXf44nqsMpfrN5xU0wLtdfCkpMxgNoO7qEj+RAy8X8iaHAq8Ttlq
	 itoq5OFtzaepyQRwOVJTaGIvDjXTirTP5d6LvlxuxAc7+AmLMTsYaaci9QaEViYcdFWQ5
	 wveSo1xSzpyUh1+AbwY8qM5pqWeg6hoKbJYkVkNEfiMTsGj55nClPcCC/3nW8IqUs2d8r
	 G5HT2DXLMAtiaXA651vZOJTC70nqMhTZ+ou3DjyqSm1nZapwTDqA2z8l55tM+5ZFcrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637030;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=;
	b=wkpVUlfiaMMetOv2mXuvIFsq2KShde54fFKS1iHGAGKxdLYoIwmeDuITMlbePqqGhP2+
	 mWAO/+R6GhC6iQfbslrRLOnbiATe9ssjliPO1YAEU+KB8sejkapOpGCmU47B1WRvgHDaq
	 9s+kg5Iiu3wC8D2//JiN3uCaYnwB+PCVKX0N+zt/LMsNrJjbyM1YeVQl4t/r+OJ49vh8Q
	 vJhpiIwhyAGprHQzo9vFckAB651pLmR0HDLWE+QUjco2pvNjA3FKarJ9+Ef178vL/KthA
	 pQ/UdfpKq/5aHPi+Trc3AOwQER/qVq2FR8/JhNuRR02cZRze69FxFX+4YUPXvmWnQAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se3di+K3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A37606A31F;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se3di+K3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637030;
	b=0umV5HOCfUBQKVCSOXEe0JkQgB4mS9cQG3ZesQt88P7xdDI+K+tXmJyCzTUDPOgdT7WH
	 CYhBjTvcOVFtwh15VRnFhtCDPBrTDZAiCKGjxMZqZX+sVgKCled6Aer4DvKeI67jhKY4J
	 pHhWnAhFtSAe5vN1gU670JkIEv70GwTYym03LAweUO73obKWqPEE10NXDCPlee3/0SYcK
	 tAg6LVZEFGfiNmrVG4XnA9qSYwbWn3mKwlhucJVQ5gJDqobp/O+cYty/UREjah1i0w4VY
	 U4hnnlyOrrumRB4v5aX/J7+LUvERUCd6w5mAc3KSDLp9TYCgcYgf/cduhGEj5Oo9IZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637030;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=;
	b=V7XCuUKXsM1+1ayNur3VcF7XuhWAR1NurHvyPCz6jMlUPmZ4anaqJ8h5cqLfv2/UVJut
	 HiA3STzSkLDRLj8ZEXwnNsuTGK4IVqTRc+MuguQCiqmQ3vFpdle0aAN//ItqeFxkId1xi
	 UH58a8oDSXvMOZ6G1AZYDarKnhkCsTfZHhcfkHWDsW/hAwHeWlyJJr4Dy0r3ve79g8+Wt
	 f438vugKnkWHWl8DoZARAIcQLYYaQzY8KaGsloal26nvkHjr6Kw/MKAuGdnfmYlP/xo8Y
	 +Q0cm0GtUm+9cjzNuPrUKZ0p6sqUOPBVHV1NTPewX0xI75J+DSJJyZBucOMF0BZpkKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7D8F1F00936;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637030;
	bh=VUJ/fAr6VNMby11/vpzUa83loyeR1QjtR4arNWqG7FM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Se3di+K3QeV+rT48ncknmFClY+buRXycrn2+qMwVc/opuYyUBKItOZDAaJDsiGO9E
	 YsNZYYTE4P64BAbd0S2U1jAf3bFqa/ko2+pM/sJU4noVXU8vLF/JrM2/i91A/tzbnJ
	 9x64B7Jx18S3GeWKZnikslkp4n7nWPCSDFAi4PmCkMSOCP1uSFUM+4jIrOIx4S7Yxb
	 KLe934QzpOs1E3nlqjvjHJqYqAxk6fh3FQ42gAyXWgR0ZgsazMaZLwfqpFCdw7gdCV
	 +iGPmvo+xRhy16o8l8c5Mo8fF9vR6y5aMqeQS6XaeIUJLtVD9mfEf1HYGSzcLdq7hE
	 HH8Nsd2/hoPDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4317850C11;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH RESEND v4 0/2] ir: support IR for Amlogic A9 SoC
Date: Mon, 07 Dec 2026 09:50:21 +0000
Message-Id: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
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
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637027; l=1248;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=lP8dWaYvlkNxblzfl6GBLSnU86I9FtR51w4nRbCwyHs=;
 b=JO1wcHwj0NlQbzalaEoyjQZd13fHjJNEiXDZcb9pATWbhBl9Rx5pqrUCmohqKyBaCfCnNJLSt
 ogi7FXiKPiWB6pjt37XfAHwirujCOvIFyiIQgmynqwqJ7DWB1psEayn
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Document the Amlogic A9 IR controller compatible string and
add the IR controller node for the Amlogic A9 SoC.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v4:
- Add Neil Armstrong's Reviewed-by tag.
- Link to v3: https://lore.kernel.org/r/20260903-a9-ir-v3-0-cd471c667c15@amlogic.com

Changes in v3:
- Align the node of group-remote-input-ao-pins.
- Link to v2: https://lore.kernel.org/r/20260709-a9-ir-v2-0-42c21d7a6ffc@amlogic.com

Changes in v2:
- Rename the IR input pinctrl group and its phandle from remote_pins to remote_input_ao_pins.
- Link to v1: https://lore.kernel.org/r/20260706-a9-ir-v1-0-4f082ca8aaf1@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: media: meson6-ir: Add Amlogic A9 IR compatible
      arm64: dts: amlogic: a9: Add IR controller support

 .../devicetree/bindings/media/amlogic,meson6-ir.yaml       |  4 ++++
 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts    |  6 ++++++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi                | 14 ++++++++++++++
 3 files changed, 24 insertions(+)
---
base-commit: 807a34cf91c1d91f2beb3cacef9eaa98bd56d172
change-id: 20260706-a9-ir-354fb297e716

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


