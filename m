Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428668;
	b=J0wuJLGaAKKt/uWF3+GWilH6Rva9LTFH6AYHDAkbMVuy825YIYgrPgtya4u1l6HiyOGN
	 1ffgcK7P/3acLASSTPOb7ud3trCufB5f2lunbmt+Sv4zmIFmK/qVojUOkkx5C41nEIAdy
	 TADKOXci+lm4Bglc3R0KfHy+AXlVGAInrhOQXIbj2CAvlzcVCXVbgHzz0P5IHGwRW6+lO
	 dEFyNr9yne9fyDZ7iAG5ld39xu09bCyMzKtmyV5gYdDAsoYieCSS0+j/tnbhdiy+X/MXm
	 CosBL+FJy/ddhTu4hDcd324t64eruLZnJQKRcFg/aEyJOGGpFjIdzYAmEDCJqjzDypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428668;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=GBJ7QK8E0yjm6HJ3qB0CvWgOncxNe9dw6LZyfXke3Ek=;
	b=zHFBGOFXFgBReTEK7WY5peoiFLKMCyAoS+e6k1MeKzIU5sew+gT8hJrqvsrkPencNA4V
	 nfRQkmldCAlkEbkcuqf6qF2OG/6G0vqn+FR1bqfMLPsPdQtLqP5D2xGE5BzpiyHaEwoUN
	 fqez+yO7gCB43IRXgA1V7pf4kTY49n98ME4ZwM97/gfHx8fxc4OahjwEwitVojylbx5e5
	 FGGvgVzFGgu+Ta6mTxW3LZBFjQueYBiCsZWWcVdiyGz99g7VDKoSvl7Q8UkQeR7wrDoZ/
	 cI0Fr0jgUoG5zjMqpD1ze8eu0Woj2AqNiPpBArFR1Kq/IiqUDcKWR/II3TyEplxVpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TKdUVE27;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123D0606A31D;
	Wed, 16 Dec 2026 13:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TKdUVE27
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797428654; bh=GBJ7QK8E0yjm6HJ3qB0CvWgOncxNe9dw6LZyfXke3Ek=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TKdUVE27yhHr11Ts1uAmnRORmnh8Wg3dfAo4lkhO8HAQ/kFzhmBOaS/j1vS+5ntQy
	 l6sQWFs6aJ0sdVTbSGYFLOfR5lRSZLpzPKmFW7zm1ei9lZht3OxKFZCt0fmOBx8/sD
	 3qiACTJIZ/UftSQfK9irSUANNUeXndEi+rzPJZKo=
Received: from localhost ([120.253.195.162])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id B0B2BEBF; Wed, 16 Dec 2026 21:44:11 +0800
X-QQ-mid: xmsmtpt1797428651twn7q43un
Message-ID: <tencent_E4B2FE4A104D4E706AA85DD4954F6EAF5E06@qq.com>
X-QQ-XMAILINFO: MuMd8wcAiX0q9/WQyOd9LTL7wpc0WjGANBiLrhMnO0XQ05XeVdypiCEPGC31HB
	 tCp++Y+nX1TUqrinMy2hsqpwSudUSUibkRf7mO9XHz6SrH1+lFSBuo2lyG/gGHzQNzrsuJ905jH1
	 AT1j1eYsojsQxdX0g1D/RsGnOuWMbSLbuAEscS5OqGWONMDvFcA24z3+iTCAk9cwrb+G+p1nTpNh
	 tHtrQNFpGUlDOv1E33xYcyqfq6ULEaQghU4/zWkyNDvig1CseRcDOlSKMR7lDnrnBuazd5Xjrtl8
	 N2EJZ8rGSyan9y0BHAmSEoiUEohNI6RJoPVAHHkwbT/mWmJ6rTQWAQepeYrkRhZkUJ9/cuTpYdnY
	 PQQ4WStUy+sMB2nhN31iUbF7uBmNmhLDRVfUzoJefJ8hYTqOb2YhZHgJzr1VzD4ObehUmSv5PX8t
	 4/JRPHhIkX+tXryan3Wqx737FKN9xKBPSAz7yxFdKE55d2/Ack2xpwgmONW1TB/idZoJspS3f5uu
	 3O90p15PSD++qexO4BsqbN+t4gvtxXyYW+MrpfnhEqclMOr1id80iNENYykwas62LK3ohbKKSWS3
	 fmh3fhSe24/aB69jnzVbRh53TNDu1YMX/cYDLpjInBXaDUrFJnnY6zU/Ot86sD6TZqHnM37auEvT
	 6USy/xSKxaaG5l9+RY9ixO60aM0V8XmlAPqB/9x3BVlCf9KmsDaQSBk91gefFkzZhiXAqBIqG+n7
	 NL4cAdxEOnSq4t7+ZmLwZYlCHVBrnOSLHSAb25zgIxvfznQ/mbdGT/rRl4KpQhcrpxVyKW3nj1m7
	 Pt9rz48lq05fk7VuavjeR1sLIWqtdcADgGmNaK6N1BB6rAjTTMCMUnlDK3hnvzU5k79k3SM/Zf6r
	 kHC3H36qzkex01UGkPrxjWAse81TVtfu/ZKjph95AhIMRmPi5Tzw/GfFj1XHCuSGZEdfS7K7j+iT
	 XmkpSIRsbQMqGv7xxCTqwTD0vde9slT5drre+mkwDRnXJgSCpNzY6xvFV2ZyBKYZ6B52JV07INMn
	 dEk2T4cSWQuw8GN5M3KoasB2PKl3klLOmwQ6eaCOFG3UBOMTGdHgFjCHmbpJwKOwNvvk75vQycUT
	 +EogShpginhfwqDJV3Y4O2kOW4wifQNa3+WfpQ
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Mingxuan Guo <gmx472@qq.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
    Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
    Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
    Conor Dooley <conor+dt@kernel.org>,
    devicetree@vger.kernel.org,
    linux-media@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: media: i2c: dongwoon,dw9768: add Giantec GT9764
In-Reply-To: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
References: <tencent_D9A0A9BF766957BDB9C77A8EFA5941993908@qq.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 21:44:10 +0800
X-OQ-MSGID: <295c93cedb455d769d17243d27d34eb6@qq.com>

Hi Sakari and Mauro,

Could you please let me know if anything else is needed for this
binding change?

The Xiaomi Pad 6 Pro (liuqin) uses a GT9764 lens actuator. Following
Conor's suggestion, v2 used "giantec,gt9769" as the fallback and
dropped the driver change. In v3 I removed the redundant comments
and included Krzysztof's Acked-by.

I also noticed a later proposal for the same part [1]. I'm happy
to coordinate with Qianhui if that would help.

Thanks,
Mingxuan

[1] https://lore.kernel.org/linux-media/20261027051048.213177-2-xiaqinghuan@mail.ustc.edu.cn/

