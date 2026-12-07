Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646719;
	b=4exbIIqw1kLnMbZN5t3b+6or+h1uX05/OkkvQNWDMqajn69Y2bIXG8uxnov1ncrT63Np
	 796i6pJvLYtH8xJDM8ws0sLbgmIOC0ROgbWiNkVnkNYBNDxgNht79uTzB719DUVxuXkaG
	 nEByXe6FWoro9hWtjzIZUscZpTXKuaC/VHDcMocitQLXaBZDyBXm+/cdrKhheNlw9NjxH
	 h4PYEuBBaZcndeO5ZIWHbMibQwSXn7Vu4gj9mZNjcyZv4VDbnEtCbj+SX86cshA1luzHr
	 sBN+L2HjQu7aQeUXXuPJy2SrLUi7rdyUYSrQwWd2Jio6gsiDWZclEwwSevlAjI6PdfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
	b=5o70jORxLTyb4uwt97uJGV3W+z08ywlYICdrrJVEFD9Rnh2Ie1jgCuMKfgEsSS3fyL+X
	 vu/GWPED/kjcbnv1JSHG2fK/MtUdA64iWtU4nlxm3FRHa+odWcdvfbyXC3E64gS2HIQ7p
	 fMBDHJ2JdSiZ1p7F5CZCTqHX47B3P8UO5wl0qsZeD45UDnhNsJo3yZmXpXDpLVvZpbcum
	 WkDjN67YjZAwUZWD/KTUc5EwqPGbkOSYEEu/1n4EPGqyt2Kk+7ixyHr7as+5Uay1PD6Ck
	 YskBFSMnGsOI7aMwVD/h6Ig+NfPBM9SWowNOnjBoumQRsBjxtGfFcukDQ59cJRFaYBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZaoPLZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74420606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74420606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZaoPLZZ
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so26575491fa.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 04:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796646718; cv=none;
        d=google.com; s=arc-20260327;
        b=dEgMH2OwIV9Cw5Vzl2J/1vkbcwlFnv337FVAbqhDEK8UTCnGb+QQnBB3Lg+81F01bf
         MBKvOpITXVECwx8jR1EcQKS+/1eziLm2mKTcS7Pg8ytGKMIzqjRjqQRyLjbm2ZPdHSnL
         3WgJjFqFKCTTF5q4y92DakQ7vXgnQTEL9XZpMFOUtLC9roiNkgtDiHK5vrNE1fhKeYoq
         6VWMA8/uBiLTewV2HbD3Vue4scOabaB6Unl8Vsg53KOfVofse0Ojx3W81CghOcyNNO2V
         7rB4flzsoQppWG5H8F/oT1F9K1R1PqNNE8CyuIvpM3tjAJFitt2pMBslRneLJl1agMoU
         6y0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        fh=VlkohaSU0pLEeaHFpTuKBvKlWtlAEDfCLxdI9kFgits=;
        b=PUEF5i0jEWNGQjBcc1YtagB3LGaIKfEvVWb7e3w+II/fKdZFfvqbArErmF2M6gSkOX
         gO9oP7e2tyhu3zVyyg3LbKoRvOU7lNlfdYGrHKVwL7FZJ9QgDsDpXLakijERLF7KOh9+
         xu+j531h10aMcyb/Vrc/H70Crt6GLCqdMbYG/W1JZZZoU0W0Iw6qmmTid5kgLaHP8oOf
         XkuruFbcmSocxaaY19Vq4H/DfvRUzJvJHdIxFyeZIwrjv3peHBsph6Pu1se8U+9yprIL
         T9wcrcSfX3lZjVCVDP8+1DVeIYvnDXZrDABwni+kKUKFJwjEL4vDxN3VxafwClr67ggn
         fXRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646718; x=1797251518; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        b=uZaoPLZZr14R7tjQfDzN9mWWBDkA5GTLZGy6q9RM6uL7tevcLhmt1FMTfbA6g0Brhl
         YoI0+3ANv7rJDDUNorYhTT/aHce9gzNW6eWn5pJH5Gdt8OcCoSbcFuL6pJZMLItkV0KB
         +dPZRcKydaPrDIFnUi1Uybabu9EuIlksfRih49D+We8upk2abrQ2nZ6lBSsvqTKD2aDL
         Pgr03YV5huxLx1q7aSOPYvwuf0+4zwTCahwiC1h75uPINwHDTfJkwwk8vN7YtNec3VM7
         sh800chRZ9B+JAKqtTN8sobNisLGDWo7OrGoL9obcSSOhxNpx/5mB5b9bstm9ttvacnf
         PV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646718; x=1797251518;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+a7TrmgVQmn1/6KmXVoGNQTwockn3n4ZeZCjTFYvWNw=;
        b=2NB+OELrTXFHOEUh4cHbvKnW926wFSCtfFmbV+3Kl1pO7f/98LKrHr6QpmxZtkYtVh
         9S0Jr92iMv4OFyzBtrykXDKlwWhzYLf2rT4/PhiUgh5q+4zEr3wHYoZA1UHJFBcGa9iE
         BupF28lv+CczeJxoUsKQcXvvOgFHgTcDgSvYrWAWA0IX+InHao7zKG1EAnjkFvQzk/ks
         zYfJdXcV9AbgvqB3oao36aZhuBzB5KWZLJhafS1TH1ZY4EnNbdZHpqFAEHxFn2XBN6pw
         ZDHszXJDcByW28HIGReXcCw1ZKY4XIYTZ5UC1zcyzzbwSNbb0/mqkVENseBTzKv6YaAX
         6Z+g==
X-Forwarded-Encrypted: i=1; AL+hErEas+Klqn+SKdQ53FDhsHH+gI0+JdhQrie0uiKVls0DN+4WzGtGqlXnvSaOj1P+RlFe6PapL0x0pv9/PQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF02tzrxywr0GGSQVr60qyo2M6iHX5ZP4HBAy0NoPfbjqeAMGo3
	r+es+NMgOs+GsZvQUFdjglM3ouDLxeL5oQ1ZTGmSl6/+uWHHXqUx1EBMk341IGvgjrvM5ZlVhUd
	rUS9MtHJwveoMlBj+ZLrB3uYS9s9hHIM=
X-Gm-Gg: AZFdTZffoCkygGl5gp6BnIcPOR7KimWNIp76A4rusIA1b8ZSxTYV+WjNZjmdoCsqYFe
	agrSmhvtGB01h8IvU1pIDF4MB2RrCahIPHzrzSoaUx6V5yjcd7tY86jtSv51N4c3QzHBWbWD+qK
	3B7cdmvJG97NwofpTPljoagH0+aQv9OlUMET2RKej9Q32mD2p9zFWxaB7K8cvA4dOvsuViDly5z
	/ucuZseGvTj/IT3xkLKybeT4IQoiKV0HZd/PHIQeiEsCqoYQ3shFHDr4bAm6Wwd/o5MnsENZft0
	a6qyzz3GOZ30wh4JrrZfXqF9rDajsV5Q5IjSHnETlHFMZ8Wq1LDSvegE3VqBTZUhnlkWtOexdOc
	kjSIUM3AoatefLnARNzBrO3ebJ4GHUsUS4NkRJ/eyk4ZkRNrTHu8m16Bbq5P6KAU58jqBYfexU1
	mxHMLfm8VmNVsUW6s9
X-Received: by 2002:a2e:b88a:0:b0:3b0:277b:562f with SMTP id
 38308e7fff4ca-3b0277b5f96mr7071351fa.24.1796646717467; Mon, 07 Dec 2026
 04:31:57 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 07:31:56 -0500
In-Reply-To: <20261207081338.25332-1-lsa.uz@pm.me>
References: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com> <20261207081338.25332-1-lsa.uz@pm.me>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 07:31:56 -0500
X-Gm-Features: Aa3M54qcYb0T1ZE0INlh5Qjs3l4u0I7kjPynqARqCmuhH1uD8H9K4Tr8KnRsPZE
Message-ID: <CAPcTEm9On1c29v_XtnJdDx_m84g9GFz-NO30tXTZm7etnHXj6w@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: ov13858: clamp minimum analogue and digital
 gain to 1x
To: Sergey Lebedev <lsa.uz@pm.me>, Robert Ijtsma <robertijtsma@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 08:13:45AM +0000, Sergey Lebedev wrote:
> The 15.5x cap is no longer in flight: it is in media.git next as
> 0b19af378cd ("media: i2c: ov13858: cap analogue gain at 15.5x"), so
> OV13858_ANA_GAIN_MAX there is 0x07c0 and the first hunk does not apply.
> A rebase on media.git next should be all it needs.

Thanks for the heads-up! I've rebased onto media-committers/next and sent
v2.

Best regards,
Robert
