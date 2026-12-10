Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914713;
	b=Y7hMEVd1+czGxVe9adwFgKI2S9uuHRq0xIAVK2H9k9K1QSkj6G3IicUkXXCqxSTGIPvA
	 EmW5+DOxiDWNAtKCZ3tkiCNJ3jZena1gLze1e8Q+fMiWM5rGG9UYk5lvO6OFEYDLeAUgV
	 9CcDaqjQwJLK+PBx8cxDVoivlNEFHGIsK7kYLV0jjz3gG3Dc/a/AaP8oIAa1fN1GDS7mt
	 tNskb0/ysFN/mZuz4iFl8GFog/cOAbA60tu6pXJyeokqE7+mqucKVXX1jB5H3QQcJKxvg
	 iKPtKEjmKjeX9JI39znE0tdZMcSpo8B2EoEf0XaGBYKZFFEu0rLuY+s2pAdL6/X6mOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914713;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mF1r7mL8RWRVluoX6/olDhunD2/ya5nN1SsJHCBB6Zc=;
	b=wQpmuLP8fFwO6jywx1HdB7lVKeT+fGbPNhid3mDXx2XznHY1zU7zuDOC/qBpAlZNh68A
	 xodf1d/0J2oLQJEqo07u+EgwVtrvswbGDi2kzaqhet9EKJXieFlaFAcOMkQYKWHpmkEHS
	 seTHQQoGKd1bfT/1u2gDVHHwV+DEaekXkdThhTWId9QUiONUOba7ROdjW3pQh6HKXqsav
	 ZY3ehQIt1q79xd4oIpl+ZEtPrnBvXoeoEMO8ZycTeOUA6zbaEOaNYmMS96uWg8rwmFEdM
	 XkxAh0hbERMj0dt6uTSakImwfujkP1HCh7imqN0mXRUZH8gXM3oh8Zjz7BxlO4iM+NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWdpeEfe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0105C606A6B3;
	Thu, 10 Dec 2026 14:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWdpeEfe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914712;
	b=eTIwm0awSd54PjPYrBBLKYzGY28a6cx8DIGg6fFNSSRwCcfo3gWgvmaKQeTb++RyFg1T
	 7998vuL99pLDpzOsGIDh6R7IeMMyVyTMW1zrWkWFx/h5wBfsRpV3AG0Ymtf9p3KkXCvDt
	 94Al0CEs61agKkNHx2rKA1ZsMXlYC9wuylCq8aAip5prZAUvWOcGS1sTY4WOcFOCu3ZRO
	 x5PZQYBmM6+SzsyIjDjbsDTy+8sEWEQYptxrfIINbsuPpV36v00hWS9LEj/XPel3wZLSF
	 ju9hXdt4/2dmmWdhpSJjFV9DFpPHJNblCxG10xd24gyVAj/SCSUzDR6LRqZyznOc8Kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914712;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mF1r7mL8RWRVluoX6/olDhunD2/ya5nN1SsJHCBB6Zc=;
	b=Oj1cicNB5hIiADV7Fpx0IC9cnAvyRuu2cXlhQlUzK5e2dLjDnfgV7jk8fSg+9LjMP8mQ
	 243WIqGBgk6siHBFP5PiYGm8SlyUcgEN7DrCclIJAN1D6115CbQcnWiP+1L6M4LSv535n
	 1YJONQuXKFkcgoBnwTvzPlMJr4de1CTZza3NzbggAXS3HER57nie5OS+ttlovJVONYlvy
	 4cuHmZHu7qI2Su4vLRPfRNPEcnnAXp5GpzWgNx1HnSscqdHZ4lq1oxYo1HjzL29ib/S56
	 3p5HdmXbAtgPTu0wxgjaYiKGvVkO1Tg6/C2EFuUZ8sLfEmsiWt2w/f5VmobcbnWWqkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D16D1F0092B;
	Thu, 10 Dec 2026 14:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914712;
	bh=mF1r7mL8RWRVluoX6/olDhunD2/ya5nN1SsJHCBB6Zc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZWdpeEfeZbUai8PQXqVRxbuwp/OMvG9HFFifiZGFaPrHX3SoNlSvnFq1dyxRe28LA
	 J0oHlI8397XWqlTFgPP7zwKAXzIjB907b4m/2P+wQCaW/NxgE1EOSZAsA6eIawc2ML
	 /iSWVf1NJiQFOEM7MM1LJCGtdhcnH84i33ykhdXp2ONcotYmqo1FnG3QFSp2DHv3P9
	 ybLr94QjFTX4cARJ4Qy0hDWTIQvUg0W9SgvIcLqZ0t6TGFzYM13HmKuQEQATuUaLnN
	 5PLBrwxq2wbb24U5FOMGPHRAJp8MwT1hKl9NH+roz/UoIyuHHXbmvwAT+KdpkJVp8X
	 8+TJgodogzbyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 603495210A;
	Thu, 10 Dec 2026 14:58:28 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: i2c: alvium: Fix endpoint leaks in probe
Date: Thu, 10 Dec 2026 14:58:26 +0000
Message-Id: <20261210-alvium-ep-v1-0-62c4dfbc2289@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIABK+GmsC/yXMSQqAMAxA0atI1hZMcUCvIi5qGzXiRKtFEO9u1
 eWDz7/AkWVyUEUXWPLseF0CMI5AD2rpSbAJBpnIHCUmQk2ej1nQJrTBojUZqrxMIfSbpY7P71U
 3v93RjqT3dwD3/QAAtAmObQAAAA==
X-Change-ID: 20261210-alvium-ep-cd17bd51a694
To: tomm.merciai@gmail.com, mchehab@kernel.org, mhecht73@gmail.com
Cc: hverkuil@kernel.org, linux-kernel@vger.kernel.org, 
 sakari.ailus@linux.intel.com, linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914707; l=787;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=/fM6UfxrKmaGkTN8IM0Oq8yLYKGcpJPiwX2TZvftL+Y=;
 b=fjXnDFz4bNKaB6Cf3U3Isl6ho3FzNYgKQTRfL8chdVgCfAjVVPrcZJY9Wt/usl3PsaRcUrVSa
 OZGxUjpwWK6ClhVRLY98p61xg96VlKAV9NapfkrkZebw+e9rUa3m1IT
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

Two leaks of the parsed endpoint in alvium probe:

1/2 drops the fwnode reference from fwnode_graph_get_endpoint_by_id()
    on the success path of alvium_get_dt_data().
2/2 frees alvium->ep (the link frequencies allocated by
    v4l2_fwnode_endpoint_alloc_parse()) on the probe error paths before
    err_subdev, which leak on every -EPROBE_DEFER retry from the
    vcc-ext-in regulator.

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1, no new warnings); I don't have the hardware.

---
Suyuan Wang (2):
      media: i2c: alvium: Put the endpoint fwnode after parsing
      media: i2c: alvium: Free the endpoint on probe errors

 drivers/media/i2c/alvium-csi2.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)


