Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354679;
	b=OeblZSB5HIc8X5rYC/zRLDWqAIZ0RymK+M+Rbfq5qJN7s45u0ViDWfVqqZxpxolAzEFc
	 akpGIweQzLZPqqFLe9e2A/RMKOibSPRuI7zMZP9OSZ+XZyutGxkfyKxjdLu5vjyzmUngT
	 uy723J+wwCqNfbheEdIbaTDqfvFSEjZnXn/XqkKrcjZnLdWhyJzRZRcR9xx4svAMQdoPi
	 3ZgflM84+OJSJHQQpaPAeDkcg7UY6hzTXFSfuYvwH4og8EN3OLSFMSuDmywguU0kk9FBb
	 huJkpRyUZpk7y14p7ah8Y7NiPO6Beq053cbHMWhsssOSAGbTnAuAP8YElGfiD7jxX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
	b=GlTXCRTPOGqAozSwLUzqW5PVMBHv6GSnQgV/+SblFLxH4KW57BdtQr2riCm249k6KmyD
	 tBjWF5CCSJNUXiVS5uZCB/QKXwpatqV3sEUls4bJc7d71U7tJUWnylFiERZ7fUzgjuXgv
	 /BgCe8AMUNP7/QqOnpG8/PdqNiimhSFI43X6glrDUuv/SstQzS4TgnmCmEBgeGfWvqQLO
	 ebOBJ95aNjAav361HJT3Vd/eH2CkLPeL1IVpa5v373AQeayYVg1eU/WreSmB8r4h4SORj
	 zRYnVL3Vz3osIh+ZCtjARil4FBGujoBBv5bhoNMzQ7edNI/kY4RhZAAMIsUnyHy8NxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66B6606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1311073c88.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354678; x=1797959478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=fabRWekwkPyOqYTshdeNZxZFdB+Dusdzwhxj0jOzpgOidEdgzuzTI6V7hxynGYuEoE
         JXqlt6vEXeP22bmB55JSY9D2MxuGNv4YntnY6pzwPGtoK9JDhlQ88ODXtccD77vx0E5j
         Z2bX4F0v1OhHKCDgBgYre2KJoNc0zy6rlCIZRKf/WeczqFmV0Qc2ukFcP6HoFQvKLzZg
         RYLCJesEhZqn/bs7PEK3mgdc1IMCXQKV8Lp+6mL9+X3w3U/G2u92RAKDAXLsDStTKL7b
         PKEq88FjsCVrhI/2Gv2RFfMo0NxRX46m+LFjCxvlY9xW14ZQcVNQyPEGCxCEpe0jSbSJ
         dbrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354678; x=1797959478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=tF8e58TVc0KcGrFNfp0TOpq5Lo0G61Wye//bHZx8AZfvQKoEelbETUQKkeIST/kN8n
         wnIN6OB+mrb5MDRki7xmtmqbUiXNrU10K7q7T/3egN6XLpL+5snJFd4e5D1bzWOweKPh
         ckQjA8DfiZhmS0VzMhTzz+r9eom1fVphtNA7/Z3iQJugaprlypGmL8K6ukeO4fMs+ljs
         ImPELCBuqZGfYMMjQU2W2/aGyt03NRZj+eLWuzmrRCA/aV+5KgWn7Z2k8p+sHQblwHL4
         8ysqckrzqMeXlmt4Zv6T/u9qkgCC9bz85p5Nqs8E7H5kCMGHTEK7hnqNy+PuXxn4doQD
         hhkQ==
X-Forwarded-Encrypted: i=1; AL+hErHrFohYFs8LA/Wfnnylpwg9KEZSzu6yB/gl4VAS3pxoJH88VAzCSZWywYXKIS1C4joJyOsKYBLl6IoU1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0bhrtvCtaNBJYdg85gFdZmegvtQpA6jQjiuDDOVDSEMG2RdH5
	COleG0Wo1GGfxgZan0OWO+BmQ/GEl9MI4H3H1g1zd7dOAV/hbRZet42N
X-Gm-Gg: AZFdTZdWT12/a/KOSROW3otWpqtvyLy0UZC3DXTwa61hs6Wg5r7h+0/uRpuA+H6o5zk
	7904li198G+U7Rl0yL0mfrOlEdHRlcQGOxRr7UTibXsXhAOX0SXxydS0TXO+kwZzn0MBWIZkN0G
	w8vFi6BAInpZD+J+yqXXJp94J57mgtMFUpUHNUykT3gVOdnORJPua7K0aVkEt0/7DpDOGv0yGDE
	2ePNKKhDCpOZvSNFv7aK16UQm1ieqNkOoi0neVKidKLafd1GAlxNwSTfZuxylUA8K8U6/U1Y/DG
	W0GNMk3bu1Jtj33AmhKYpkuzyQYNHuQoJ/Pq2YsrFJyiRAFiZjpiUdjfwyoIEYsWvHB/s+L/xTp
	rr7Hdg4fLWYFb7dmcgbON5YguJtdhDjsvSbRCXpqzAIimjZHZ+vWl+Tu4EMCSi65gJAsUcltw/d
	EmVcIj1+ZHFUxU9mIRu26NkYY7+1vD5WgOELTLs0vGOzETTwKnKCzIyiOHv8iTmatFZfE0OYZ3T
	mcQ42YVpWrPV1FBjM/CbajaKPrPW7PgiTpApIQS9Bt/j3yTB8XWwxTO6DUGl92L+WqODFEfwbLy
	SO1/CJe7Uw6YXZYdWLY5lQuG5q6jB7JNX+AfFbiouwdk18vMQo0sgzkFiwdLFNQcE5O3DAYLX58
	=
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr12701346eec.17.1797354678004;
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] media: verisilicon: program the JPEG encoder stream limit in 64-bit words
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <20261215171051.2074901-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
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

On Tue, Nov 24, 2026 at 04:40:18PM +0300, Sergei Khomenkov wrote:
> it write up to 56 bytes past it. rockchip_vpu2_jpeg_enc_set_buffers()
> has the same bug with VEPU_REG_STR_BUF_LIMIT, which
> rockchip_vpu2_jpeg_enc_done() reads back as a bit count; give the VEPU2
> the same limit.

Hi Sergei,

The VEPU2 side, which your cover says you couldn't test: an RK3588
laptop (VEPU121, the VEPU2 JPEG code), v7.4-rc6 plus the laptop's own
patches, then your v3 and Arun Iyengar's "Fix the JPEG encoder format
handling" v3.

Without the series, a second YM12 job once faulted in the IOMMU with a
write past its CAPTURE buffer.

With it, a quality 100 noise frame (1.85 MB when it fits) into 1 MB,
100 kB and 8 kB planes ends with an empty buffer, no IOMMU fault and no
timeout. 35 jobs into the default 6768-byte plane ended the same way,
and the encodes that followed in the same boot were good (1, 10 and
50-frame runs). So on the VEPU121 the unchanged VEPU2 interrupt handler
seems to need no stop like 1/3's: the next job doesn't time out.

1/3 is VEPU1 only and the RK3588 has none, so no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
