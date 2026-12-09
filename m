Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774856;
	b=dtimQ1RzM+R3UPq6F4jR/jFwYnFPMVhrDrCggNvK5r5NgB+JbP+rzzaByEP8HUqxEISy
	 IQlQYUOOpfqLwrbyh9vj7YM1xXK0rQx1kyHfk7kgl++u5cRUcI9EiAb93p2ZZiEsnZP1u
	 urNhkqnLzkp/EfzdRgwAdeEagEF6h3e1FjxKsx3XK3R9HN5ejlXEELhEoBE4AQ5+6ZfIi
	 pKC5n8Ap9B7S+AqBoyGkJOZPbFWMsH3YIIsCM5WaZ5n5ZtF2DxH7xMLjkafPGCcMuS0Ic
	 DLl3G/ZWJuJmEtOZBEXHrHPPzALCKnlM8q5A//A9JhA0toH1TxqaT0HmHs3Mw34i7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774856;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=gzWgpswmqgtyAGclMi89BjjASD3pAAw3tC2THc3DroU=;
	b=MTHwDP/j4L/8C+h5WgS71CLFOUmvGU20F+QvER3HfOsj56+JHIgirld+aYIIWz8bWftb
	 wHlQJ8UBiFqC79pO25bqCPWoqkRUMKj3xr/W+n4I6bVYSAbf7JGDiLsQQN8QpTjNNSNgF
	 lh7MA4d3WoG22XiadLyYa/vOwDFGJoxgjUlTO5VmPNUYgnIu5tHEuzi3smNczmO8UcoNh
	 FAgrK0igq3WdTMuAODJKTCTa9AoYUwQJswYAJxg3FT9hGBT+nzPVhm+atVcOaNjjMO6mV
	 5nzEgNWgEQ39GfwnbiY7IltzjfX0XurhGWBVMis15vU8Jtw95cZHKfQVGkw33mLvx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3nPARi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58725606A31D;
	Wed,  9 Dec 2026 00:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3nPARi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798681F0092B;
	Wed,  9 Dec 2026 00:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774856;
	bh=gzWgpswmqgtyAGclMi89BjjASD3pAAw3tC2THc3DroU=;
	h=From:Subject:Date:To:Cc;
	b=k3nPARi5gvOvrdZfiLgGxfHAZRGX89CDA/jTPaDisKAChvAXBYWzl4OWabHEtDfVn
	 rg0dvs4o91Bo+6WzYZ9BNm6U9BqrXQvoMlpMtzqIEAVDXqyv0Zk13DOVzkutksP5dL
	 tfwOw+gLvPZfPYeyz9TI/h4DNwUX2tMIKoqnwWwGAcTqjDCpSemA1scOMK7/gQoOih
	 iSaYArHExCseLhD1gz/9DBfATMNHfYd3STd4fitwgYPGq16qoCErYkDn9SviJ30Rp/
	 QRccAIM/tNfi8/x36ihgCX+zm3+1yMq+W1ILEe+NpUKJwWBv+g7XpOgUSHYfYkco29
	 +uICDOcAtBYVg==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH 0/2] Add CRU and CSI-2 nodes for Renesas RZ/V2H
Date: Wed, 09 Dec 2026 01:07:28 +0100
Message-Id: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCQAwF0KuErBtogx1xriIuxvSrAR0lQRFK7
 y74DvBWToQjudLKgY+nPztXmgZiu7V+hfjClVhHLZOOBznv5NHuLjbPEujIlmLxFmtFdY+lQI0
 H4lfg4t//fDxt2w/w8LCEaQAAAA==
X-Change-ID: 20261209-b4-mali-c55-renesas-cru-ca6227ed6e2c
To: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, devicetree@vger.kernel.org, 
 Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

These nodes are needed to connect cameras to the RZ/V2H.

Tested with the Sony imx415 camera sensor on connector CN7.

Patches assisted by LLM.

---
Linus Walleij (2):
      media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
      arm64: dts: renesas: r9a09g057: Add CRU and CSI-2 channels 0 and 1

 .../bindings/media/renesas,rzg2l-cru.yaml          |   3 +
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi         | 130 +++++++++++++++++++++
 2 files changed, 133 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261209-b4-mali-c55-renesas-cru-ca6227ed6e2c

Best regards,
--  
Linus Walleij <linusw@kernel.org>

