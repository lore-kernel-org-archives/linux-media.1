Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998416;
	b=YkAMVEY2r0PjhUjNjVEKo3ilvUMI4+F5HrcNyB/Q1Vg9ruPic1/dvt12tvgKGbh9AUW6
	 QyVyH9MtVWYn8yat1K7xRoXvjHro663DtKrBAuli3Fp70HExamhRKAAcWmyBEscbMtA3j
	 YaYbZenfV3Gu6aEsrWtGlExeek0S97v/feOTIfQdhjrjjUv1rJWdbfN9ecey9H8/yxHqj
	 BpTdU8H3G171oOLWpdMqqdy8uftgRWdpLXk4zVUL//G/qbZ1Ae7BgRZBzp5d/rZwfJTUx
	 97SlImZe1WJ4Bp0JhEWYnSs6GX6U/3EiQMZxJ1YlwgVUG72mhY4Vfb2HjmsL+FIoRlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998416;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0nuWLgXAAy7GJaeqlrvNBDMk7dGZU50v3LSCYZFpybU=;
	b=SY1L9wAhh3CtL2mzy0/xRSlzP3xdbQlBM8SyFuIVmFT/GvL/Ny/LW6imz3BUF+LSP9q5
	 Kbu6bocKwVi/NuT5akidpXlbC3g0URJ2WXDJiiJuenfgm0we9/SpCAR1C2gI74cU8OgGY
	 dhOiE3lPAWc6UZAdUP3WTBNA8wiDj+VuO+Ulsxm0FDuhxQrMdS+0Ufm28KKtmw6j0Or/S
	 bsGkvrq/BSC1imCrThW4DmJHYDj458IN/97Vgbii+1hEMWbKkjNOR02DQeJz7i7I6vCFG
	 xAuFAEG4/0jfgHnIrohR2BNgQvDJ6jMKuARVEsTVLU8K8L7PV75xKbvptiZHuuEOQEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRZWUvLr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC03606A31A;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRZWUvLr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998416;
	b=I/UfNlgajQ2gv2frUD9/z51U2JvTbs/xsKnmGh7STvoefAnwsNuq+ZCHOAx6hBRzp9mu
	 A8L9RRFUjI5GPjOT9tbk4DXoQ8Yg60SpQppQmMeugFPjNlUkZl0EmZnpX8dvkReL2rTRt
	 lEIVEPyjnTCS4Jpc1ft8GuBom54LVB/ce7dXKpXacAU4/KJfyFYlGwkVsGGtJwWTsmO9H
	 0qJSI2QiI8IbgfmDwKZ0J8N9KTRO1t3i93VFpPF19Fvh7/U/Yw0/grA+2izbdOyxFPURx
	 oAw4yEK9hDf1Rlzabzcm629gYvNeH/zcE309LcsESWwSxFAylTl3G7k+B5yG5rehR5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998416;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0nuWLgXAAy7GJaeqlrvNBDMk7dGZU50v3LSCYZFpybU=;
	b=Qlp0oNDPd6hy9cRRV2LT5cOy8xm/seG+mTsDQ0qvhFmyFUaVkwzMFBMeSH9u+JHSsZHW
	 b0Jukh1MHXVq4dusnmUNSgMxJaEXvpucwE3UgLPYkXbtKuUt+m6RsFoFFjq985+Pw7nA7
	 Unxo20bdthuozVxwu3hz9dnyegNJFzJQiHX8V+pcNfdQ0vVoY0bXe19ULx8vdxxGh9I2n
	 uVa3a9YP40qTpp38xAxWNnhEixoPNNYB5YokZhhuL3+qPL+xHVADsjJeLpu0dJnobnNao
	 lPLZGZma6eHyO1atBmexqoQ18lBRJzkSu4o97681rZsbpalMhrqI/9cJPiYg6Bs4peQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3ACE51F0092B;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998416;
	bh=0nuWLgXAAy7GJaeqlrvNBDMk7dGZU50v3LSCYZFpybU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BRZWUvLrK+vIO5vpva4ttYFU/hgHfHVaJaN/YuVP5EtUBHkPmkFD+hS/Gyd/8naW8
	 HqO2gkqZLOTKndwewWxhFkiVNgiJXS7w1Pe8AoqLFXImq6qJJtI8pc6/hB3ycSif2e
	 SdStrsvCqsFG2IUlHkJlMokSczF0x1RlZcpAE/b/7TuZOp+k09qtEVBd+woiN6iWgP
	 VShrofpTF1AM9mglUINX1XgWyDTM75Ks4u+gu4tSvTX/K+WaeOUn4VZ4Ejmz5yw7P7
	 QMujeL/lmtYijRsE3sjLuRHL+n8xgA2OtZ8xq2AJuQ6dDT2JTq064pzpZDLWCt+aVJ
	 V7VWUuqS+I6/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 917C152868;
	Fri, 11 Dec 2026 14:13:35 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH 0/5] media: Unregister the I2C client when the driver
 doesn't bind
Date: Fri, 11 Dec 2026 14:13:33 +0000
Message-Id: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAA0FHGsC/yXMTQqAIBBA4avErBNUpKCrRAt/ppwWFmoRSHfPa
 vkt3iuQMBImGJoCEU9KtIUK0TZgvQ4LMnLVILnshBSCudMwnbO2ninFleXKuN71UIM94kzXNxu
 n3+kwK9r8HuC+Hxw/2rFuAAAA
X-Change-ID: 20261211-dvb-attach-4404c04bd7d7
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1483;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=8wEu3U/n41jXElUVziwDg2Pf8OogbCN7bvVhIMvmwDE=;
 b=kJ4R/Y18cG5DTlM7dYmV8y/+BYudG3AWvaElP7SBoynwN//RC3Vdk+VnisYFJOvqZ624gjbeK
 k1FfRSkUGt3DiXJMrM9aFw3b7F4GIq0EiZhH7t06Y+e1yC08OKpZPti
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

dvb_module_probe() and the legacy attach functions of m88ds3103,
lgdt330x, ts2020 and cxd2820r create an I2C client with
i2c_new_client_device() and return NULL if no driver binds to it, for
example because the chip doesn't answer during probe. They leave the
client registered without returning a handle through which the caller
can unregister it, so the client can remain registered until the I2C
adapter is removed.

Each patch unregisters the client before returning NULL. These are all
the places in dvb-core and dvb-frontends where this check returns NULL
right away. The board drivers that do their own I2C binding are not
changed here.

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1, no new warnings); I don't have the hardware.

---
Suyuan Wang (5):
      media: dvb-core: Unregister the I2C client if dvb_module_probe() fails
      media: m88ds3103: Unregister the I2C client if attach fails
      media: lgdt330x: Unregister the I2C client if attach fails
      media: ts2020: Unregister the I2C client if attach fails
      media: cxd2820r: Unregister the I2C client if attach fails

 drivers/media/dvb-core/dvbdev.c             | 1 +
 drivers/media/dvb-frontends/cxd2820r_core.c | 4 +++-
 drivers/media/dvb-frontends/lgdt330x.c      | 4 +++-
 drivers/media/dvb-frontends/m88ds3103.c     | 4 +++-
 drivers/media/dvb-frontends/ts2020.c        | 4 +++-
 5 files changed, 13 insertions(+), 4 deletions(-)


