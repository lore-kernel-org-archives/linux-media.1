Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774859;
	b=jfiAtiIwJyDjvIfnd/qTors5104YyEYQGJD+LhWQ/WkvLR0KtjvgZVX1o7IKEormkShi
	 sgxpS5WVEkMOQd6gusBBdmrBfn5DHsLFEKeUrANZs0+XAfCWh7YAcy4ZB7LRTg8kOkpPx
	 AszbaqZyJZouyAedK2MrirAw9qw48pK/jWDoYhnI3Y85ANOolcl18CxAJ8Z8LTCh1khI5
	 lIhOaDQbFH9c59++echodHkt0SrAyzzRGAifg/cJE677Ns/oxyiTrFdm/kvWbT6o5Tfkc
	 tPXabdLQNAmGf9n7Z14Hqsj8404aJ8UQuNcLkiHLoV/i25M7SwqIqZA7G0+jS9cV2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774859;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=89bYMv2pjTullqH4Cg8XBPL5TwgNAjAvDCEPNndyCxk=;
	b=S4vPdPidtFFj3c5u7qm5FPgiZBbcEVTRnThBLIJ4v72s3oucd20GJC1um4NH4RgNhshA
	 XV44lMA3dmpqoFujrYuZSO+dS/LgqB7oiV+56eykmFQt/iY7HVri6MTGDlJtMaGaV+TVr
	 aK1JAQ7jYzYzVMTHo61Pl+smO+NIIyq9qv6oZ0KeKZQuRXF64B9g1TkMwLaN8/4hDdaev
	 Amg1qqcGaqw/U9VhPPMG9j218Lp3+ZJGStAeADg7tcZS8tOBySr1Mq16DcRGNUDhjWsW6
	 xLqpAYm0Vd16k4AziXS/EQWLw5sOgdL3AN1l1INdDn8GN6HG+pO0BDMdHm4qnqWbZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2LmvDjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B37606A31D;
	Wed,  9 Dec 2026 00:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2LmvDjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB3A1F00936;
	Wed,  9 Dec 2026 00:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774859;
	bh=89bYMv2pjTullqH4Cg8XBPL5TwgNAjAvDCEPNndyCxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a2LmvDjfNT38DoMq3osPQ+mI7TwrGqzRP+IjyNoxIBEKZYRGBdoQhziVmhoPNIRjh
	 2kh3a2fGjlBK+TUYzMhI2nbPf0SGRMFmZVFlCkgBNbwgxVoFozH9o5lfgP9DrI0K1D
	 AkCXQyBXAfLNOIxU7mAGml0tg9SMx2h44z2InrfHYP10c1lMDPyDJQdwV+Fuuo21+2
	 kWgNMvvFihVdJOEws7q4B4gd8187ggOsDw1ZvGW6h63ne/ZsXJFybVmeCOsrWe63fB
	 sPlKpVAs69vp+jGYcR0iXKLMbhvwmZfQlpEn9BLx0hYPz2sVXSUmbFcVJXXghIS5FO
	 3LTCPbe9JYENg==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 09 Dec 2026 01:07:29 +0100
Subject: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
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
Message-Id: <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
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

The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
interface. Describe it with a SoC-specific compatible followed by the
RZ/G3E fallback.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
index 47e18690fa57..e2768609eb9b 100644
--- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
@@ -25,6 +25,9 @@ properties:
               - renesas,r9a07g054-cru       # RZ/V2L
           - const: renesas,rzg2l-cru
       - const: renesas,r9a09g047-cru        # RZ/G3E
+      - items:
+          - const: renesas,r9a09g057-cru    # RZ/V2H(P)
+          - const: renesas,r9a09g047-cru
 
   reg:
     maxItems: 1

-- 
2.56.1

