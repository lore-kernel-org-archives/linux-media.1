Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354673;
	b=jYQxfq+sZE4F9KQJZABkhpgacKoRCwJ7x1t5Rf5buGkjFOv64K/EYDPToPLdqkf5LtBi
	 iDms20AFeW1ZdM7zne03XzhjE3XYcTINSnXtUOXJb2/4Lw0CjPkrIyF60jrZE+X2pM5SD
	 S0uhLU3iJ4DzC+tw3kZru8L2JFH+iPn6ZMlGiLdldcpeDU/gtfIntqhVW+XSezjPOYopB
	 omEm3MIRiBYPiEOLdNbF1HlswWwDu+ggwSdClQFOf435505r65Z1eX/piiCkTd6K6K2Pi
	 3E0fU7wC8h6KVB+E181jP806YJoSp3t9uRw9wRPiNw5avMmHYvYGTe66QHKnWAhc+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
	b=SKautrDIygtZybekTJpUCqUgMGVl4wMqsheg20QD6ZjZM/h5m4sVnJEx1ks14Et4i7s/
	 FWEWVPp3ssBTCYcKbxW1IvUWv7BQkb+ou6a/2Pq0w2MW6FtpUCeY7iXyZqSqSRlTJx1K9
	 6RwrMadaL3GzSDLOvfhKxkZTrSGeQ9bMexoYNpTokwvT60tDFL8AMndFJFyLqd4MQOQ2z
	 /ZsHSphSgmfk89C+0yoKfYevFNIQ8AYTr7/dnf2Nt3KQd8NBDWJf82wt8lgagJ70R1JbE
	 6VhacRxrDlLNKMU35Tx+Y3Dn9zRb++KqdDEShw6Zzsji0SoDC5oCQyWh8pbqZSJmifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHBqrRR;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E93C606A32D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E93C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHBqrRR
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389abda70cbso1610720eec.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354672; x=1797959472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=jiHBqrRRtVnrmxti13juMV9B1ZYGguYv5p7Rf7th/bGBB10we+gX/jljSLwxtXTNF5
         toHxMbNOhSbbAmQgxXzvEUSdhSEyzsfyANsUMiytLeqU/TDMSmbvc8Fh1mHculx5wttA
         7xgtIMaqL88KwB/4UZEnlXBaxVjXmc7obQv2ejVCihW8iJEkYUYBKJuM7492XNPg6pZK
         J+61iRXjVm66hyY8NfIRGruiTh2ReNrpDdF6FH9TQg04GGt38ePg+U7/kIKV5SvMvIEB
         c+80uuoMIDwKoJ4gL9qIzSIOVZEGtoqiSJxaaKTBxtO29vqKRazc6e/ZG22nXiC0xjYv
         XWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354672; x=1797959472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU5MIfOdWe3VdLtpF1tKM5FVg7Wxb7AL0hNrcJ4gIb4=;
        b=afryhwWzXtF6g1hGPlUejqJ7cfL5ousHPX47QbsrTLhOx2iSmQKWglrFqtbTM3+BUV
         m7FrYOU6sGOrYC+svk04IvIvHk4S6N7nQtGVDYJdMgR7TMY5KIDalti9rypod5v8mz0T
         riLIecfIYZCUT9aqvVyD3o5aXLl6XXCExSIqAIzQxUZcnGgNGXY72zJ9ocak3OcyAr2q
         YcfKkw0AwB4oNrNWrn87a/cc1bRpmcxw4yVSWzG0GZUxDv8U2tezFrM1ZvndU8CytfT3
         w+/g2caIEE7e0cQit1nYIqb8I0RbXSPeqT49LcszgCZqT71Axf26ZcoycIsxjZI679p4
         vx7w==
X-Forwarded-Encrypted: i=1; AL+hErEmHsutrxsgvSrkT9VV74dT2fdjTBwHZ2++0ktukmtlpCXEbvX/Ltn4aAfC3zvb/eZLTtB7/6Cr/SCJRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtjJxlPQ06Xs05OzZlpQGqtYwEzSNIuSWSA+ZFjA5kLtBoOAKV
	T/f9LHPYzeoyhj3ZNLzpu/wyVVq9h5E3wrZ5Abv1nkcghifQjQcwi0PC
X-Gm-Gg: AZFdTZfcVeVHhTfGojvmjHYnVtXYVbcMiUtHJTgWeAFyGTvrfXSr4enaZhEvxG2Bz8W
	M7rmqev5PsmkORIndRgNcXG7+jM1etC8xel3dhQVhjn6ylSxJMzxW29HmGAqZy3c9aHRd484Abf
	eKIT+SsijzToa2asbG9aNWIFiJHmb1hkof4VgggVOHKr+W9gr/V0Sqm3jNuEdL0KgCwXtQ0cnax
	YeswTC2HVftTBb4poEw9mwCitiG8huYLWFkgRxnLlPIpkJcYL2yLkhbdGEzcOVEmjv49h8pGBy7
	+X3jB6C6vRrRBVIT+H70IOPQ6qSvfw4fZimlma/03b/mNa5OKj9SFgCQtStNoLhkMbjArQxN3+p
	Nmht3s0/85Yw2JxHpIewaa+r0BiXdu5Yt9HfbMXhTve0FBnWm6trQ8IgJx7z9ikovZVVaTIQzP/
	mRDDxsn8XlcbRRk2l7wsnFN0cdncP84/xYhC8wRb2Jm53yOCvEgDLd0IyeAkIEZsLVhR4eVLwx4
	BYZ5FtIeNNC1As5922A2K0Wg6wM7hrSlc97lJ9UAAAwFIL8fiQ4aQEE45kTXoaA+GXJpVQun3Hs
	lyeZZIywozJg7GRsm0FALAN+3QLCPRrFoW9QX37W+m3Otab2yAsIr+qdSllteSWLzxs3j8tKXfo
	=
X-Received: by 2002:a05:7300:72c3:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38a40782aefmr3860065eec.3.1797354672088;
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:10 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/5] media: verisilicon: rockchip: Limit the JPEG encoder to 8176x8176
Date: Tue, 15 Dec 2026 17:10:47 +0000
Message-ID: <20261215171051.2074901-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-5-07357d84a64b@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 05:00:57PM +0000, Arun Iyengar wrote:
> Limit both dimensions to 511 macroblocks.

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): 8192x8192 on either
queue comes back as 8176x8176, and ENUM_FRAMESIZES gives 96x32 -
8176x8176, step 16. No frame that large was encoded.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
