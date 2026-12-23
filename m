Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.251.196.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010308;
	b=sSjgdzbrhnkVwEytNeZAOv96dYiEBlp45dtkgYMMzXCdOpZlLc21KRejU/uIlKv5fP1+
	 kVsf8oR5lYbp1Vr2UqPZO5z7434w1p/UczWwRbkCnhqVhKqvKabOXgVpVpeAOgF5WS6Ap
	 hjqG9lBXWVAWWWTUoTmCbMzJ/kerHvbyM/o1jKmgocrSDv1U2Q28QfKUBHjTWrwRlAqam
	 /K2godZiBAPNvzayrHayQwyq+jYveoNJb8Ya320i0IdEuGTUCcu9mvH43VANkR0ob5Bdf
	 v69kPHWshNHBbEogE/JxKuHP90JJl3+WUdy3LCXH8j5h61cRZMZJTKuvY2Jf5SvSeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010308;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-snts-smtp:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-MAIL;
	bh=zJxhks83C0jiUw8+hmKaJNAWKkLGATu8MSs/aXmK+xE=;
	b=Uw4SD1jR1/7kWr1dRYS3n+hVoIC3IN/25g0LyNr7s2ixOqgVs1iolgxousS6cIVXvz6a
	 gh3qxtZAveFTN6aE9YYnkXxV8NNmTqk9U/+gQ7T2owaQN2vD8UjfpkBNpIJlgy9JB7huF
	 4H7oOPQWX/vV6PlsBZn3wpGTsjgP1dvvTsM/sHVa0ZzYftCjqUThhpWfHRD41jYkDQiAU
	 cjJErT6p8dwZFgEwMcomAshVeaRG2OO/akuoVaCjNEhaRnGFFEpRg4T0ulkDbkXE2cLQA
	 M5Y+yutpABWDTw1e2SCMFkz7mZAxExYlzD9WMtfWrRZduOPBDYT9IY3p1GQY8o8AOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b="JkowJ5/Z";
	arc=none smtp.remote-ip=60.251.196.230
Received: from ironport.ite.com.tw (itemail.ite.com.tw [60.251.196.230])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14077606A333;
	Wed, 23 Dec 2026 07:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14077606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=JkowJ5/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zJxhks83C0jiUw8+hmKaJNAWKkLGATu8MSs/aXmK+xE=;
  b=JkowJ5/ZQ2UXCXW47Z8nT4sCfdSRhc+oOML/78hlDS88H9vLMS9tWWMv
   5XwHjGChW2+B6cgfq6rTVIyrpN/j+aAar5+yLhHdRkhIp9rundoWoPn0o
   6jHjIv4DLM7XQMYKaUW8iVWKOtfyAaCVL4sMl1ySj8yW4xdwurJCWWTDT
   1sJ+KkTV7Q5pqenehuSnwRUcD5AktspGWUPprCWZ8cVWownTn6ZMid9zo
   KwH3jvcrdFNMhqJvY9I73kpMddy5o+HOdvM9Rw/nFHqQTNCI6IKJzfGEC
   m8kCQa2iKDJv7tlGZ5C6qsTmexOO01cMOXX6P1RYW2SQDXsrT6rr+6rkr
   A==;
X-CSE-ConnectionGUID: LwDQLnQ+To6s3qaOK7FM7g==
X-CSE-MsgGUID: iFr2WWkfRpKD6LbVuBtakg==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 23 Dec 2026 15:18:23 +0800
Received: from hscmail1.internal.ite.com.tw (HSCMAIL2.internal.ite.com.tw [192.168.35.41])
	by mse.ite.com.tw with ESMTP id 6BN7IIwu064993;
	Wed, 23 Dec 2026 15:18:18 +0800 (+08)
	(envelope-from Hermes.Wu@ite.com.tw)
Received: from HSCMAIL1.internal.ite.com.tw (192.168.35.58) by
 HSCMAIL2.internal.ite.com.tw (192.168.35.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 15:18:17 +0800
Received: from HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee]) by
 HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee%6]) with mapi id
 15.02.2562.058; Wed, 23 Dec 2026 15:18:17 +0800
From: <Hermes.Wu@ite.com.tw>
To: <mchehab+huawei@kernel.org>, <torvalds@linux-foundation.org>
CC: <gregkh@linuxfoundation.org>, <akpm@linux-foundation.org>,
        <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <hverkuil+cisco@kernel.org>
Subject: RE: [GIT PULL for v7.5] media updates
Thread-Topic: [GIT PULL for v7.5] media updates
Thread-Index: AQHdkqVpRd5xbAqBRkCfg2RhO2hXfLdqNJdw
Date: Wed, 23 Dec 2026 07:18:17 +0000
Message-ID: <4d7fa59c03c5464894f3134bda970210@ite.com.tw>
References: <20261219165855.4e4afaee@foz.lan>
	<CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
 <20261223071809.3cbfaed4@foz.lan>
In-Reply-To: <20261223071809.3cbfaed4@foz.lan>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-snts-smtp: BF1F72406F6E64C878866F842FCB203648D6A7FE9CBFFB3213105638771CF26C2002:8
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MAIL:mse.ite.com.tw 6BN7IIwu064993

T24gVHVlLCAyMiBEZWMgMjAyNiwgTWF1cm8gQ2FydmFsaG8gQ2hlaGFiIHdyb3RlOg0KPiBIZXJt
ZXMsDQo+DQo+IENvdWxkIHlvdSBwbGVhc2UgZG91YmxlIGNoZWNrIGlmIHRoZXJlIHdlcmVuJ3Qg
YW55IGFwcHMgd2l0aCB0aGUgcGFzdA0KPiBjb250cm9scyBoYXJkY29kZWQ/IElmIHRoZXJlIGFy
ZSBhbnksIHRoZW4gdGhlIGRyaXZlciBzaG91bGQgbGlrZWx5IGJlDQo+IG1hcHBpbmcgdGhlIGl0
NjYyNS1zcGVjaWZpYyBjb250cm9scyBpbnRvIHRoZSBzdGFuZGFyZCBvbmVzLCBwZXJoYXBzDQo+
IGFkZGluZyBhIHdhcm5fb25jZSBub3RpY2UgZm9yIHRoZSBhcHAgZGV2ZWxvcGVycyB0byBmaXgg
aXQuDQoNCkhpIE1hdXJvDQoNClRoZSBkcml2ZXIgd2FzIGludHJvZHVjZWQgaW4gdjcuNCwgYW5k
IEknbSBub3QgYXdhcmUgb2YgYW55IGFwcGxpY2F0aW9uDQp1c2luZyB0aGVzZSBjb250cm9scy4g
U28gSSBkb24ndCB0aGluayBhIGNvbXBhdGliaWxpdHkgbWFwcGluZyBpcyBuZWVkZWQuDQoNCj4g
SGVybWVzLA0KPg0KPiBXaGF0IHBhdGNoZXMgYXJlIG5lZWRlZCB0byBiZSBiYWNrcG9ydGVkIHRv
IDcuNCB0byBhdm9pZCBmdXR1cmUgdXNhZ2Ugb2YNCj4gdGhlIGl0NjYyNS1zcGVjaWZpYyBjb250
cm9scz8NCg0KVGhlIHRocmVlIGNvbW1pdHMgTGludXMgbGlzdGVkIGFyZSBlbm91Z2g6DQoNCiAg
NGVhOGMxM2QzMGY1ICgibWVkaWE6IHY0bDItY3RybHM6IGFkZCBEViBSWCBhdWRpbyBzYW1wbGlu
ZyByYXRlIGFuZCBwcmVzZW50IGNvbnRyb2xzIikNCiAgMmQ4MDk5NWExMzI5ICgibWVkaWE6IGky
YzogaXQ2NjI1OiB1c2UgdGhlIHN0YW5kYXJkIGF1ZGlvIHJhdGUgYW5kIHByZXNlbnQgY29udHJv
bHMiKQ0KICA2MmRmZDdjMGU1OTkgKCJtZWRpYTogdWFwaTogaXQ2NjI1OiByZW1vdmUgdGhlIGRy
aXZlci1zcGVjaWZpYyBhdWRpbyBjb250cm9scyIpDQouDQoNClRoYW5rcywNCkhlcm1lcw0K
