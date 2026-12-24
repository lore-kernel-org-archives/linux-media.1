Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098622;
	b=sW5z8xnUe09F1AHfOsbLCvgfPOXyzK3YWbe5FoOlsgv31EFj1UdppUmiUTemLy+S5k/s
	 dsZdBJGaTZeKB37d9qZa+5l6swvgp0Kl62EjvynrfYVCzCKopabyHrbtiNht20nzmkmTs
	 hLucAOhk/81i2BGzeIA+B/Yjx5JE0OCoNtr8nVpS6hHJ1RMh+W6MlBbF5oWjFos/GFQww
	 SvUqB0UYXB1QopA30q/87TyqBqiZEHObSRbT+4QWHYTIBTuMuJ+ElkQ1Ij/bkCPNZapm4
	 wWNTeZXcpOqnFlWt5j15lYRoPawMrE9Pb1uJLR5sE9YByOI6CEPcCBidr4OaaRshUQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098622;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c4iwsR/Kd7Fgi6lj5xMzfP4bXM8dBjuxcSkXMYzKkJI=;
	b=Gh9p4H3IEf0ueN6iOYPNln5ClddiONdEIcPkzJG+S7TYhKVXsALrc3d8H99duQ1v0bvK
	 wiZeTTakBRpU3WxU4YDbPhJp8vVZ+4SkSZM9GX7p6egv1PytzEY+7PHqQrWEcQZTaFrNz
	 1sP9rq/E0vG8R/HvSi+Qe5ejtwZCnRLBgzsQbZ95GJOls9Y4xaLSTQsxpn0W08RUqIWE5
	 CeENAGr+mOARqiDLe+96y+gQX8M+1F5w0XEfvZNkrLs7JLFLx6JKF4YvHB4mZBLEAcqwo
	 cASAg3ybsBqZE3lek5VNl/RCwGLnpbBe1g5uwrkJubmXofwQXIETeb7JL4JxU+XrcqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ik/43w7i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A84E606A6A5;
	Thu, 24 Dec 2026 07:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik/43w7i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098622;
	b=p8/JY5U1evcXnZMr3zYVeQj9wso8mASwP7NcCkEwWyvgP6vvpROTXRJGGw33gU/E6PU0
	 pbPo48WEgf8LW6Orx0D2zhJ6gYYs+d7lineKJnxO6KA88CMrtO8zkVpftHzhCyHWba5OM
	 jKShFoxFYQcV3gz47q0VZXo5TRpFQaMlrQ7+ikWFsaNAlq6ivxLVfBL4vCAkaE5MFQhiH
	 C5CN2qXrqN+uJZz1wlW9EtaqoVs1M6dAttRhewhS7O12WR8e8Bi1IrMsltfXrTCW858VO
	 Y0pzDUeSMBoCdjQ24BZsYNgzjW1y6ifrbBmMmVatHzrsed2MEoiE1/WGxHQzJOE7rrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098622;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c4iwsR/Kd7Fgi6lj5xMzfP4bXM8dBjuxcSkXMYzKkJI=;
	b=vnh10ftkFu6euPkU4NS8acTJi+ImEUz3OJclDv9Fg4ecjCUycKo1w+F/odyO6zPEXhPp
	 xXGBJ8ObEikpyEXXCsYdlbv4RRqXkieUAI4XIzSF1R7374iJzvaB8GVxtD+9pxnPWdtu8
	 FQFrmM0bNH7Vl48CUK58IATBuTyFztKsEGnh/okWrKIr1jkwNM/QLnZPi6gfQuEj/f7r9
	 VP5DBrLfQvGopN2HsE7Bmweri4yt5J4AvC7zhom0hnNhY/hwFEu5LWqi0wqdxSKnCvnDU
	 Pj0kxAN2jCyK++YM0uYNMGRjOGWPdG4CfvS37+pyMrRp/VEi/8LFieeFJP46Ko5hAGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A5941F000D9;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098622;
	bh=c4iwsR/Kd7Fgi6lj5xMzfP4bXM8dBjuxcSkXMYzKkJI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ik/43w7ip5vLHByGxYSUKd/xqRBQgjj8WteEqHGBOYy3cL6eNgwpVmJYv6SZAhF24
	 g17i/s0APo6FUX3Hbzkjhwg5x3wrQiJWZcCsBRjtaIHsNR+38D5MUr9eDcuZA5VAQv
	 sc8N7I28wMKB9qBnAjvGarcP1i54E/x6e9htEpmUZDXkN2UOwdyn9+KdBjgTiBNDP3
	 bLBUzzyOCD5WsQzwnjdQNSPnfOftauWcJyVFZ3HQKKsxtTUGFVrFi6loYXwqx0tBmR
	 b8TpOhaUvjcR7DQL6ttmGwi2FAKTByOP5v2/wnHrxNoKkkeIxOLeRpEFZRw5OzHF/0
	 XG/fFTU50Hjqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22985573FF;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:22 +0100
Subject: [PATCH v3 5/6] arm64: dts: qcom: msm8937: switch Venus IOMMU
 context bank to secure mode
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
Message-Id: <20261224-b4-msm8937-venus-v3-5-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
In-Reply-To: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=1109;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=AksTFEGbfMOIVwwR5fH7HBzVaIti21IIH8tIsM1Il0Q=;
 b=RY5fhiUYuFzkuyhQjMpiIo7N/fcancHEeduYYcse6/8eLSqRb86tTXZjWKCVGUx0bRWKpq1/r
 g73aeriaUfYCCtv5hXnUYl+nLaK/Rla4qBAh4U+sI9j16mqv9giT4ac
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

On MSM8937, the Venus firmware runs in secure mode and is authenticated
via SCM PAS. Switch iommu-ctx@16000 (VENUS_NS) from
qcom,msm-iommu-v1-ns to qcom,msm-iommu-v1-sec so the IOMMU driver
initializes the secure page table via qcom_iommu_sec_ptbl_init();
without this, qcom_scm_pas_auth_and_reset() fails with -EINVAL.

With qcom,msm-iommu-v1-sec, the secure page table initializes cleanly
(pgtable size 135168) before the Venus node is enabled.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..9931f4ebb 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -1394,7 +1394,7 @@ iommu-ctx@15000 {
 
 			/* VENUS_NS */
 			iommu-ctx@16000 {
-				compatible = "qcom,msm-iommu-v1-ns";
+				compatible = "qcom,msm-iommu-v1-sec";
 				reg = <0x16000 0x1000>;
 				interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
 			};

-- 
2.56.1


