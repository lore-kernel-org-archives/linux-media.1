Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069447;
	b=ghljvQtOo8dkCgoCsJ2lmIjsgO10YC5zuDFgpw6jgZqigj7SaxZ5hxTge50nj3Zuz0V4
	 rYOxPXgNgjWm0LHPgpE9s4LVIBsCXmuxXflxEWPykNZ+wWR43++ka2WK/zKjg4tmwze26
	 b9a0ZBu7WsbpKzqDHG8HyE7jQ33VZpu7Jtr1RhdtgiMJrsIFv0I9U94jG1rbtbi4GkjTv
	 qc8gcLUFRUvo92BgvWrtsgo2UmvHOx5ixGKHiGTcIOXdD1Zx2JnzOqfBx5XCNsK+D5swP
	 OYYybVbka5ThYreI0p+ICIC68vMB42+c0sNkI9+lriA8VOY83YYzvH8Le7/tqJobl2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069447;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=saHkxtXdtB5F92mJCVQeg4InRQ3TfHUf4tQAeQ4hBdg=;
	b=2icvN2VnaeDEXqqtPMkh2u+BL7fzXLLtb8BWd8zCVQlLf6GxnJHuUHZuCLyTxQUf5LED
	 /HWGDPTg9mAS5zFHPjC5tIneoR4MAMkLUmFd5ZDXaV37yuiM9OkPnKs2a4yjK3GMLYLkj
	 20VJXCj/fuBLzeof5lYlAPbgGZqyoh1hY2DhvqTloKCB7UGqgErSp4pPPHmzZwgDNveIC
	 q3ORMbyLHE+TI/JU9A15T2t02pCPunTbaEo/rgH3PNPQMeaG1/3lbtMCG0SuxAkJ80jtg
	 541NdJL31rk27XdLHvwfz9djJBktVxJ5ylT1cKZvHaYZKTXbxdlJn/6sTzoVqqZlZwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3AB9j1t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9017606A332;
	Mon, 30 Nov 2026 20:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3AB9j1t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069446;
	b=2YTHP0JeUw6igX8NXfnYhnoGzmGJ7C83S0i63IwLxWUw67I0Uz7m3KGygdiBvW2sMa4Q
	 KS57VZb/ThZnK0OXhr3plhhFgBHXUncvf7oZ3ZeUaWI5WNT/6AZjiSNzyghBzQyWsTxT/
	 fb2Af7aVVfHDmToL3MTTHgnOgNUHTfvWGPBEO8pP+qcFHoS/DrIz2DQ+BrD4i2pBXJfbR
	 izy5dV3tnymHRh+AcOVg1mzgG/CWarWCUS9NXjGtjXKHyMVTTtaXaRTWs3PzmA3fKM7tx
	 Vu1xtQvSIG05idkWL5V0Qy4oC1I80umEioicamJBqZmsr5b6Edxuq6WWjkLqvfsd2cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069446;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=saHkxtXdtB5F92mJCVQeg4InRQ3TfHUf4tQAeQ4hBdg=;
	b=JyO0jTP6hXSeh/iKhFzbGanb3KaqcuBMWYcK/2zVjTY9JIS2jB08B/HtIX0RBU63atU8
	 yZ5HRFcZo7cn2eGAu5BZeTT974nyEBgp3JlAdtdjHxZIMcb6PHS6TR2l4doDpGidSGtlK
	 5jzhz0HFfZu6b5E8abFw7paSfAxPMIerzUXiM8pMIsW2PAufuCl8QW/G8HoREy1ttod3O
	 BYgxFGFApm155vudOwI/FmzodvJsl81/Mo2K2XzQcMRhHLU2ebk++XMhP0sgDSnAUG4Ui
	 DY/IIE1GAGsAhX+IOlFGlwCqXMENcvvRXJ8givRSiynZCntty9VU3/OgMVmZevLcuiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E9A71F0092A;
	Mon, 30 Nov 2026 20:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069446;
	bh=saHkxtXdtB5F92mJCVQeg4InRQ3TfHUf4tQAeQ4hBdg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S3AB9j1tKveIRFy/9rwL2sP1RUioCgKK5Qc68qAo3dW2CtGnPb/tc1kvbDr80NjOy
	 qi7XINFnzGT1ge3knPDuORcmNKMfc/HWT2lmr1po1Tai8Riok8xrNpOgHmSyWF8Cjb
	 ipTgeW5CpO4Z1RLdlKse38Fk4x+7T6bXbDs8uvKgujS1+JMwe8YQIBMk0SA/XlzZd+
	 tPZ3QgBdY+retyReBgesFjsu3KLJGcSaeDVg+tk/QMhdILn17xFJbQobMpar9K4Ltk
	 j+BfVJAWFweDCvmIwTMTg0hxFAHQfyPTfWC/IfhsU2/4mMTN6UH7g6SJcdxCBsg61y
	 moaURs2n0Wxzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B44C24E9B3;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:10:35 +0100
Subject: [PATCH v3 3/4] media: dt-bindings: ovti,ov7251: allow
 clock-noncontinuous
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
Message-Id: <20261130-ov7251-strobe-ncont-v3-3-cc706dd0e716@gmail.com>
References: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
In-Reply-To: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069435; l=924;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=l4t+C6e2NPTpHs2Tz8CTX61drRN6Gogv5q16haOXzcA=;
 b=CGihJI2F0cj3SpFEHx+59/SA12bzsC3xIW/XqeW1Pb/ZSvTYelJdX69PBsDO/0gZZj1r0joTC
 UtrA5286DL0DCwyJeh0+0bFVTXJVAhEJlPOAYo6l3CLvuup52HdBROW
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

The OV7251 supports gating its MIPI CSI-2 clock lane in LP-11 during
blanking intervals, which is required by CSI-2 receivers such as
Qualcomm CAMSS on SC8180X.

Allow the standard clock-noncontinuous property on the sensor's CSI-2
endpoint.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
index 922996da59b2..8aee4c9799ae 100644
--- a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
@@ -60,6 +60,8 @@ properties:
           clock-lanes:
             maximum: 1
 
+          clock-noncontinuous: true
+
           data-lanes:
             maxItems: 1
 

-- 
2.56.0


