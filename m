Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099222;
	b=l2Wknn9fu/Dihixr2PhDt4oVz9jOPlz3+Nny62KwdG6DDN2IWIgthYHqd7JDVbcd7sfT
	 /slYEg/XvP4L7i6gFH+BKJk52+ssyvc6LkTlL6fCE9KngeaSsSliZVHqR/KZDW4870dEe
	 pOAQSyI//kIrHLz5Xx+L3P7tn+XVstnoDwCpcmi5z/LpBpYKYNPLnQXt1HeJlds4qD87u
	 kPf+eoWlIwNpCOmF+Rf2JSnjo+OQcKSocHUxC2rlOzXgI6FmhuvueWbu8XKayKbED0wdT
	 CXF2wAjCnka/jrqnL3PYCFDZ7qbSKmwCpnrtCdRoszqAGXQAZGBhVKVnUsVMzXrLIvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
	b=JV2SRkSMHsBA1Gmmws6JOHLLmPiRVLw4rRvAftsuu/YGHUheHLOg+x1U17yVlaQ9MqRg
	 MsadzRgilSA/HVb1+duKdIiYQxSOeeuIEA/fyJZBU2LgjqG7MvaOHOjOf9Jc8D43q94XQ
	 wOuVJsHQ4jhlLwqJpgrEYCoqLbPKuJyTlS7uf4C4K3tqklYcqGRZlqfT2/2z6QXjN8KUf
	 8/BDBCc6Ou6KABtf+aXxakQSdvXLsIGKa4KBy+Y3cQRfo6l5mepWdOaGtkRykUtd6T3wZ
	 REJTvnwSzyyXkghnnEDi6OpNjyKTYNDMWujWBEzzi6GLXRky4OKN8J9jnauGp9sPT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBD5606A329
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 04:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBD5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=F5UN3Yjt
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8253198b3a.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 20:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099221; x=1796704021; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=F5UN3YjtKbLrqzC6VdnEAyUA+h/Etjr2IWh+s8pHlIZSrlp3V/lsX1jR9fhyZjM9T2
         s0T63bINujwISzoFU5rUgT0NJEDNYfA703WSr5+cYEG2Ew4qekd3ijKaumKEtzoMnTK8
         mDBkYMXm4E3roHv2oNa5fOvqsUOwtKpfMjM9aA2H29ib/iTzgFqmSS2D7ouE0jbnAR0P
         o5qZf3tYOrHgxZnApL2axuYBwK6+A6CVkzt/hHs4nlWwvKXnxfwL4CDeLIoweyswf/7T
         nswSMUW4OnldMGCwl6jECiRy9s2iOt3sBwhum39eZ95qHev+anc519ImPiTGvIa2OGE4
         BEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099221; x=1796704021;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NhMp2XoSkWX9hkLqt2XNe0cbc78i+7xuXPuYqAkrDc=;
        b=ab6mSA+UZJB4pt5EH6RBeCWY/tqNtDyI/+OaqEt0PI7vCTrIIk6+n4Lnq72TLUQf4r
         utNbY6sf31BJFc1YoUJFQSXaw4nBvu1pxEUdOs17vE047Jo7da/yGb9SG3A0xzoOLeDR
         vVJf0eaJpBq4Y2QM6UxWEubg2Iz9Cjn5cHs3oeR1Ie1wvoXIXWTG9g8ClW9vMquNlgam
         O9o58pFLOF6X/OBZZcGZCE78MdznS4QrtzmgfeXdbVywthMtkv1qm3smckZpnn1tIcHK
         qaeh3MD1P7gcICo1L3+Cke2NJiQFGZ+D9cE37ig8nmJVrWzIBJD/XIKrK9+6XKYPQ3HF
         kQuA==
X-Forwarded-Encrypted: i=1; AL+hErEhq8/bh0yJybx6A45/gCbB6q63N8Fi/Z33itNTgULxJk99OtZhkjSjJClLLeKgvnNI+eEtWFJvDbzOsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+TtjRAYTzQ6zLNuMLVP3v2HuQUPNUwsjBBa/JXLnwUXO7t+sGp
	vEaaMmzFP4Y2ifWMJTFX1dOYRyjk7gKqBi0wCltOVbIZYT7CcWqMduHemSuOs3loxwI=
X-Gm-Gg: AZFdTZeWKNMqwH3P0XiCjnkdcXYbt8O8eD6adNrQBUjDsO+9AAsJXX51dakVBE9IxJ0
	gNal14Mt/EicarodYLvBNnrDTjiERamyt7KcYc9AoHzy8e9uX7RZFmi6PRd+1+Wd5pYQt25Tsdh
	BRBUkBwOq9fdQWk4tMauRz4adjoFDBp4Y2dirZOjOIOZ8WaXbPqwh4U1UqD3rGdo/iwUnHK5Lhx
	P2jaK3gwnRR/IXGlZFKGIgNWT1hJsOzW3aBGiCkBRGC9pyly+ZzWHb3r8b6YJhHxFIoBnUCJwlL
	0cLRjMP/6jGzMMNNxqyV6eYkA5XDpqoxhFWZL/BogDMdnlvVbpRjxYuZbjVT0xo7zJxDzLn4JWZ
	80dW45F29iX5K5tu0a0jkaKv+lzMPwCo/wPGAEU/i4ks+drzcoSGZB8DHHlvhob9TZV6oD6pkro
	hFp+CTmjmPqU6NFC25xSs0yMts73KZKpQioGAbDhAsOBOX2JicCSlkGMRZyIy49WKkQUBttyPeq
	OpYNPvK/1tMA+J2UErHyUTiFvgCozO0xmSxKB5fm2VYCzjw4UwBcVUbkU75AA+mYQKbkwPCHamT
	EfZ8r3MJmr8vZHgSadVBQu5iO/nj6Phm2IVlWZWRPqaSEW9ku7Jcv/P8Dec9fM7sm34hyAM=
X-Received: by 2002:a05:6a20:430a:b0:3f9:bcb9:30f1 with SMTP id adf61e73a8af0-4014c3508ccmr41699107637.44.1796099221307;
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm19222523a12.8.2026.11.30.20.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:27:01 -0800 (PST)
Message-ID: <bad938cae603f60b550f7efc1c5f37082cb5bab0.camel@null-ptr.net>
Subject: Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder
 for the RV1126
From: Dustin Lundquist <dustin@null-ptr.net>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner	 <heiko@sntech.de>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney	 <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sakari
 Ailus <sakari.ailus@linux.intel.com>, Michael Riesch	
 <michael.riesch@collabora.com>, Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Gerald Loacker
 <gerald.loacker@wolfvision.net>, Nicolas Dufresne	
 <nicolas.dufresne@collabora.com>, detlev.casanova@collabora.com, 
	paulk@sys-base.io, ezequiel@vanguardiasur.com.ar,
 linux-media@vger.kernel.org, 	linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, 	linux-clk@vger.kernel.org
Date: Mon, 30 Nov 2026 20:27:00 -0800
In-Reply-To: <cover.1794666330.git.daniel@makrotopia.org>
References: <cover.1794666330.git.daniel@makrotopia.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Daniel,

I tested this series on an RV1126 (GL.iNet Comet "RM1", RTL8211F) on top
of mainline master (v7.4-rc5), with a small out-of-tree carry to bring the
board up.

The H.264 encode path works. Via V4L2 M2M I encoded both v4l2-ctl's
internal pattern and real content (an MP4 decoded to NV12 1280x720,
120 frames), and the resulting bitstreams decode cleanly elsewhere:
H.264 High@4.0, correct GOP (IDR + P-frames), every frame valid. The
PD_VEPU clock tree (2/6), the encoder driver (3/6) and the RV1126 DT
nodes (5/6, 6/6) all behaved; no oopses or warnings during encode.

I did not exercise HEVC.

Tested-by: Dustin Lundquist <dustin@null-ptr.net>

Thanks for doing this work.

Dustin
