Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433089;
	b=MTtr9kEgYuhjnok2/elw4twESMVyr5P/fixvVJwKGpNyls5bGcUVSEtnCFM6WJLhOwUI
	 ZELXHBChQM+BfeX6RfNBUZncoYGUu5HJlWCRNe+OBzmMVyIdlZDN6C4A2MrbmR/VTzl+e
	 UiFLlXgn3jZZfk0toYi5gpTiUqBDb3+fkKQi6R9G6UQRd/h0eekntRP5YlehyaaxXbXF9
	 nL3WNmoFcmtGk2mRiCI+5hlcnBmRorlUEZ/ceci7gk2NmZcAE6ggMZRqHqSQuUC5s8ks/
	 nHa7mGiJ4+xpVYzEca3PpHu8nXYnXnbqzDOKLUuwM4SREps21YfRWYcCHT2udk75ZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433089;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	b=sFcdxoKXQV5rhL3q+u+nX4+32Fn1D+TnBvIpeNO/Xbo7h//9xq90FOXraJpLNNSymvwo
	 2xdECbXDMUf3YD3vpF9asTxa7Aw5VZdB5zrza3G6tnphfp3vQ3MUcqO7VGX9Nq0Ru2M2n
	 lBv9n6gkyQAO+QqkiG30bP6HGSh7YBuIgDGGFzAwCbQcmSpScr6RzjN843NE9q5arUIF+
	 PKq51xQuHoKzjswgKYL7ISdPF5AVFu2Hs49DJ8TRYAyvk/z6RilEyUVoA2YgFhiq9B1iO
	 l8oMt7Q0jNE+J/NoWVWi4JiW6ayKOWKLjOwFnnfC53yhA5PpUCAUh8lyrhhrAwgHHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856AB606A327
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=ZJ2EJqdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797433086; x=1797692286;
	bh=kk9BeNlxCyezs00AGl2GxTeLJN1EMarsKWJaxYTCJGc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZJ2EJqdAYvaEjV1Jk4mmpH7JnzYqbKklOesnXqJGvPfoGKZvWrnG4Yg6weHz91Mnm
	 T/1sDFGaXTaDFYLtiqUE0ffq1gcjqu2cnkVgCIhu9pVhCxqlF5IIqdok2DABV47WQi
	 JvQRnVhK5NNRNcDC9YplUwW0yqKetwL7lQbkzO/e8lu/xakMjejhZeS3ybhnPiOGQl
	 NQYpN3ywFrkWc+w+pE/90/b7/0v127wUDcKvdb014Ts/yOgLR8cD3PDd3tTcKeJ91p
	 LRRffhr1gFuDEFlUjhoTZ5kDBbidZc66ORe0GO2lSJ4zh6Gxva0nXgKnb52oCf8ixp
	 O9OSKiklEAdqQ==
Date: Wed, 16 Dec 2026 14:58:02 +0000
To: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, andy@kernel.org, hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
From: Feng Ning <feng@innora.ai>
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and drop redundant OOM messages
Message-ID: <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
In-Reply-To: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com> <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com> <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai> <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: f5725888f7fc5d01c45469735f110651fd57e043
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12/7/26 20:48, Rodrigo Gobbi wrote:
> Please go ahead with the rebase onto the current media tree and the
> v5, if one is needed. I'm fine with you taking the series from here,
> as I'm short on time at the moment.

Thanks, Rodrigo. I'll take it from here. I'll check the series against
the current media tree and either resend it or send a v5 if it needs a
rebase, keeping the existing authorship and tags.

Best regards,
Feng Ning

