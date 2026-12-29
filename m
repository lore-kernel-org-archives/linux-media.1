Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521251;
	b=e0Bxid3gzL9qDdckypYlMmUd9AcckXrVs2NJkmZdFt/TKgT/jRud2GI0z3udbNXvkpGn
	 7+fOiyhQ1I4Ay44M2ISJWyg+JR25KRBc1nKIZqls/FyXAIANcsCeQtm2+QWHf0tL6m89b
	 5ufMLyKIr0rr/BmJdlsHQvwN+zPtz2pukGffMPmGC1KTe6y6Uhmi7lW1r5cxbBNjKhYJu
	 RrI7s1++CH2YAnlwaiAcrzJVg3WlwRsiaQXLXm8ZPEOYJ2KTGcWLJxq6bQtssE/QVT9ZG
	 KVpN8dOLUh4wmWduD/jVTCJfD6hfzS7TN1epy8KyMI0Df+Am09DE7UTGzx6qZuReAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gN3DfWVT8adCYT/VcTjnqJ1VD4ZgxlH+ulO2kC9u/rw=;
	b=3lPnmXDvtgU68pilgq2ZSYMDBrqrpZQZwXu2MnEz7Ey4Q8rI6+S59m0osNLT1QOy26ct
	 hNfG+RKTNEsj4cZUwFYvw8RdFkvp7Xuf1VxA8z18w40wnOQ0/u9Ve3QyPXPUiBMKe07TA
	 Xg8qOTg7nE3z6xKuphEsjiUAOenlQyuq0NPeJUovP+526QB3AWXDPePjWVkZm0EotalGk
	 X+AY+uzVnRNjsgS4lPdEmFTKdfYg/ypwrL2h6GzFxm/m5K8B43HxR3spokdEyeBn/OmMM
	 lxkriv0c93lDVqG8dSDrB+gawgNGGBHZZ4NQMO8KukJQiJCUyV8wjUj/EnRIDnL4p/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeaW3m+0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77099606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 05:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77099606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeaW3m+0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3875618ad88so558778eec.3
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 21:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521250; x=1799126050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gN3DfWVT8adCYT/VcTjnqJ1VD4ZgxlH+ulO2kC9u/rw=;
        b=aeaW3m+0lIQwLjQVC6iCeJvms4WcviLAYw6e+zs1POt3/R7nCe5Znpl6kHangmCb9V
         601BttMdVGAGNaHt6PkoGT7GEdWDHlgba04G6ofrIIJExsturAdc7DWKvQBv2PuO3bpR
         uMLpmdz1+k5SEE1KQ90+o9h+x805sFTLXys/s5wtMha7z80nUE0EwuRTcGF54yTitr0V
         BoBQmbi/GcE+lv8K7MYMfdhSw+JOkyKIlZMuuslMOcgdlvWDKNnTcE1iTi/HscDJwnO3
         HWcj/TsTwgZrbpypXo5VXU1iYXbeCjS6U02rfX4kD5kVq8GIqfM8SMcdfR3PmVzXbwuX
         fY6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521250; x=1799126050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gN3DfWVT8adCYT/VcTjnqJ1VD4ZgxlH+ulO2kC9u/rw=;
        b=GuQYn5Su7nSXXYAgljMcoNGsga3vv+lMtTtfP/lqZm78098CDadZRsHOdsm3wLIAbG
         oRnArQP3DHTxqwGkJH4TYTZCUr0h2fVsUl/aNEGRObfye1X8jsDLkVpGYxLhSnqACA1a
         67yYjjIQA3ghfcFOwODRgEMzNU/DsoeDvmxRvClE4mHy7KrkZhDk9akHorm7OR50KPfP
         LWxgKkJmCEiNSyY1VUhZbTlsKwilozq8r5dotBXYw8h7kiUeLaABfVHSZoHpfGkp3FpS
         PlnuJXFZUrsqNdiLjupvrgihxDJkSNaxZsaMo5kifaJm7P7uhwLPpAs/ECNXo8Fd4bII
         i5/g==
X-Forwarded-Encrypted: i=1; AL+hErGj9j87auQA8Ix6tRA2bUs7q9iBRA4jj3jiOYc6J5Wi8SQjSYGCWApMKvhU18G0Nv62+3r8t8Hpd+ztBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIHqNujvgkHu1vjW3XA9LcUzcqF89JrZFWdcs2nbA1HGoB8v0w
	xdL0N+9sLBxqsKJWrj0ggsdal5VK88zs/7oJtlg8DTP1ZF8IIy/1v6M0
X-Gm-Gg: AZFdTZcUAAPLAfG7ZCkSCGU7HlQQL35YvXTqjn7H6TeV3hBGvWtcquVhlIIzFvTMazf
	tTFEuXDunvw5EHoMQCArvANO0P0ElaE5kcDXqybDtc5gFtzj8XRRPZ/EbbuQsLwPvsaF5L6H9nz
	lgL6QkTGuxs+83r/X+/5oL1TmhH1zWzxzI9l16SiRjHdsgx31hT9sH2u5b3F51kKza9os7xD9nZ
	g5OxTOvIEpNsmemnb/F51pV6/tD+uYO30gRg4DSnc2IgLoA/OyHlTCI8XBSz0h14huh1N4fc5bM
	OnwUnZjx7mFXfHkUEyHOoBYdGAcEzjc9HqFhiArLHIsoc8ynZkz6vZ/Ho8lRQRvqO+10ee8gmNk
	SbP7/3xZazKD2jTZuMUKKDHK2SwIG+8CUSJPn7EQl8dXy7ItNDO9/2ob13WPyWuntMigVVa/fr2
	O4cv+WmvuhqVlfgXiEXbZiZYiUDWLjMlp9MeLOfXsUSIptX7b9uarAfjydYaaJVOoVSpYAPmv1n
	BN3X2wOLbqymFcFK7yCexa5DE410xf5LvNlpcxPiUK9qEZHf4w3PgUfDqBSlOr3+FRPJ4ZpZlFd
	Y1K/uRuMbN/TXvKnKeaHM9tcnHv41ByjdOiG+g76J4KCFqGJxW7UE/ZUAH+MxWsFIxD0LMzT8Ak
	OgXDjaug6IIccvSvE/RvJdB5yoJ5vjdC2IpqoU7fPrDqWMM9e8KQTHDIZ
X-Received: by 2002:a05:693c:87c2:10b0:38d:33a3:754b with SMTP id 5a478bee46e88-38d33a383edmr16673692eec.2.1798521250445;
        Mon, 28 Dec 2026 21:14:10 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm59257793eec.28.2026.12.28.21.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:14:09 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v6] dma-buf/sync_file: don't truncate the size of the fence info array
Date: Tue, 29 Dec 2026 14:13:54 +0900
Message-ID: <20261229051355.2083-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210221918.58930-1-z2ad0nam@gmail.com>
References: <20261210221918.58930-1-z2ad0nam@gmail.com>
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

Hi Christian,

Could you take another look at v6 when you have time? The only code
change from v5 is that I dropped the comment you pointed out.

It applies to drm-misc-fixes as is. It no longer applies to
drm-misc-next after bc1673beace7 ("dma-buf: improve robustness of
dma_fence_unwrap_for_each v2"), so I can send a rebased version if you
would rather take it there.

Thanks,
Sanghyun
