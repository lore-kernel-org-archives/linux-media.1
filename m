Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.32.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634186;
	b=CP1/IhFVbf0IPRbLr1CXJ+RgTKAAKdmsARcjlE5Iefvu7vBdjFxnqqWJcsdxwqiDx5uq
	 MpTu0syY5MJbaRBAtxVBKFcA87YPYxdSJZfda3SA8OzNgUA1vECQPaB1mQd7E1tVCN6In
	 QnDtP6fnYKKFCMLSzUKZKDDzAUzbQpOiDnqy9mfTc9vYghOsC9bkeWRvLK4WMw5Zbii76
	 0YhXT2Fkgeno8LOr1gCA293iG7KWvz+lWxRT8Jc5MmGBVX56YBHPptt5OH+zC96Oty99c
	 7jAKtiq+9VM6sXL80fg2oluOmM5/tdOqsI8Sby5I0RJ/qCKq0O4LLaqHb1HR7kZ1hWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634186;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=VX3lluyqfvZ0fsTt2COiay0EbinXfamuaPDu+Td94OU=;
	b=OJAwMFPeNr130U8P5iVFQd4iCCcymDYmjRR6YAYy2N4cuuAcwm/NlW/sw1H6sXAhCEoU
	 fTd2eByasI4l3EOB0WhB5+ezGrIPyAxXmV0rdemf1n1c305RLwwxLaRDvRPUpozL5kpav
	 vv1Y+bFgePyHESrCLEKf2uvrk2jbyMzLzyC/tRA7FEEft0JU16jI2ecNmjegv8qkSe99/
	 FHw0V6t/uDWV54vGK/YFZSVfkdfxYl4gAEU4nCy8ujv1uAlj4DA+P7KR2kElFZoCTM5pg
	 CAg8tZt0azk4V0+/oTY5CpNKUbSeXExew3KpRs5F8rxEm09XNyboovmljORk4yRlawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapaille.org;
	spf=pass smtp.mailfrom=rapaille.org;
	dkim=pass header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=N+3UQ5zu;
	arc=none smtp.remote-ip=46.105.32.238
Received: from smtpout4.mo533.mail-out.ovh.net (smtpout4.mo533.mail-out.ovh.net [46.105.32.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C84F606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 12:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C84F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapaille.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapaille.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=N+3UQ5zu
Received: from director3.derp.mail-out.ovh.net (director3.derp.mail-out.ovh.net [79.137.60.223])
	by mo533.mail-out.ovh.net (Postfix) with ESMTPS id 4jzqLn1fKPz5w0g;
	Wed, 30 Dec 2026 12:36:17 +0000 (UTC)
Received: from director3.derp.mail-out.ovh.net (director3.derp.mail-out.ovh.net. [127.0.0.1])
        by director3.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <bod@kernel.org>; Wed, 30 Dec 2026 12:36:17 +0000 (UTC)
Received: from mta10.priv.ovhmail-u5.ea.mail.ovh.net (unknown [10.110.168.224])
	by director3.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jzqLn0fXnz1xrj;
	Wed, 30 Dec 2026 12:36:17 +0000 (UTC)
Received: from rapaille.org (unknown [10.1.6.4])
	(Authenticated sender: alexandre@rapaille.org)
	by mta10.priv.ovhmail-u5.ea.mail.ovh.net (Postfix) with ESMTPSA id 2692919C3BB0;
	Wed, 30 Dec 2026 12:36:16 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-111S00583bbd53a-79a6-4ecf-966b-7637e66a7e06,
                    A0A9C016383DB96367705D091351FF61A3684383) smtp.auth=alexandre@rapaille.org
X-OVh-ClientIp:178.51.216.95
From: Alexandre Rapaille <alexandre@rapaille.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Alexandre Rapaille <alexandre@rapaille.org>
Subject: Re: [PATCH v3 0/5] media: iris: fix Gen1 decoder drains and unneeded restarts
Date: Wed, 30 Dec 2026 13:35:58 +0100
Message-ID: <20261230123558.3189195-1-alexandre@rapaille.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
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
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 18068723182160511273
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGb5bfn0JPZz2QafcTrEduZMFQhxb2NlZx6kXFg7odCX6W4IzhCksTNd+zai++YjWN5tuz4Q55sMHGeJ7YMXaATLclxUjbHZUxgAh1adKLQqnt8DFKg0u8RnVrNQAepcLwVWI9RW9FLnwvGtu80fH4FcG/CoZzp91t4HgNgfmh6Mu3WWBjJ3DtY764T+Zx0YeAZ6Mdi/DtXCgAFJTixTblw5f0+9Hxx4guMX2Ue+GX5rOg6OvlYJIYLQKx5KXrxVyiy77y0VyBx8DD7pFdnDXIheBmpUSQaaGoV9wOmyHOsryhw6oOSCUxqjxPLsdhdkWZq31x5nSrmz0BRHP/2dm6NRIUf0aG4XWOlhCRawJexBygsT2aK87AS01aMLEsfO7oHrC3GcibCjBNdfpXkDbgIWIZTIb/exAjxKkH+lq6/4jyA5KJd6aLnOzi0UanvzQta3A6uwWKd6BebGuqbMTQ+DhZX8kKTUM/sdknO+DKXczfmdpCXXNB1Um3m7eQ4XbnINCwi0+fBz/2Mu3CIxqK5i6wYSJwzDMxrTb1Q/2NKKuayUxvWkNgqnUokl6x6E6EqilT4NNHtqikuK1Auf9Q4zPwNJWNcarOr+c4OViqHYXxOJBDY/+oUHUkt7C3y/hf5Y6T+yqohu6gDTf5QoQpSYvBPQsmruOt7b9oTZEFkRQ
DKIM-Signature: a=rsa-sha256; bh=VX3lluyqfvZ0fsTt2COiay0EbinXfamuaPDu+Td94OU=;
 c=relaxed/relaxed; d=rapaille.org; h=From; s=ovhmo349621-selector1;
 t=1798634177; v=1;
 b=N+3UQ5zuhdNJZIRV6pe1unOFTSdFT3HKp20GQ/oS5BdZSmea9PQK2xapOxu9vdqlkTCNMNyc
 S6L1xwPfFOMIQe5Loas3LljarOphSSbqH1Y4wSZjMsgk87BWBdly2QDdQsHuefzQSuusYICiTr1
 mWvjEXR+x/JsRhZGHr2XzC51dPqhJkFhUTcbEaeMMU9TaRBGN4qMhsD61MmnMzh7//WCtsTsXyu
 xXNehZVDWNyE+FwuA+FAz2OThlAP9O1ULOqYMbR2AOcx17pEfiBu7QPSJa/xpRrKxrZgL4ool0W
 DeJ0TIvG6g6NNidVz3/yuL+OXg/Tef30mBINZlUWya6kw==

I tested the Sashiko remarks on the UNO Q by forcing each case.

Confirmed, I will fix these in v4:
- patch 2: match the buffer address for the encoder and the DPBs too
- patch 3: set hold_input before sending the drain
- patch 4: return -EIO after a session error, not -EBUSY

The use-after-free on close in patch 3 is real too, but only if the
firmware crashes and the power-up fails during close. Dmitry's 04/26 [1]
fixes it, tested on top of this series with KASAN.

I found no problem with the two cases in patch 5.

[1] https://lore.kernel.org/r/20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com

Alexandre
