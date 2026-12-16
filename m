Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433075;
	b=ErqVdg1rVGkZPlzoCEtvdkboCN/z2yDne2L3HMHLrWQU4uYQaLc4Qgk6l+NwfXDw7wlf
	 8enG7Ac5wWySG97BE/b/C1S3LWiyHdWkPF7IbFobSqoyDS0k/SILyhEdyERUeJPKRvG65
	 61S/SUwQSXqZNAb7+eeffAkJ1q8HjAI8/hcKBnd0rexmJmHOjTqGYOGSCliGV9FIb64I2
	 3RclZSX+HXhCHJZRYfSTCy98o6lY8e9A9xkxQQm+yNPRAn1jWm7uVfjBbtx8NVq/dSHgM
	 jUi19HAhg8yFaQ/vCdT8kUVTR4ooYPsoPwSzP6jV8Y7fRJEQ2yH123ZNxFqmrqA5oYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433075;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4Kct9aD0wTMfZjOKLx7QfC0OvVEfyL6eTQ3qT3Vjz/s=;
	b=sByHmrI/KuYiD/053PchLqBq+xQYy/uLoqs7SvwSeh7AA2MbbsVxrnqK0Jpcd7v3eL8H
	 OKKgGnYwyTbNQEmUA5gBQCvRAHwvt/X3MAPUs5UtYJHUl4kCi6QmQrEZ1ki838Xl4nLtg
	 Hu9rWi31yN4/HlbQy2C/KMAJc2PtcMJVxhSYJ1ZBIJ3EB6HPbKAmylX7RUdwbXfQnE4bC
	 OMbqV3pQxOJ4amMgvCHGIEMj/QXqhbuv6wTBQ6UpXBUd/dq2J39zx9YiwLWOm9fi+r3Yu
	 IGVUoXDhppys6aeA9tsNqIS+iG6+W+OR2Im8OflwzFfXynNVJGQq9BiIVe0ZH10kNNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LYQ02NVr;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21FA606A327
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LYQ02NVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797433061; x=1797692261;
	bh=4Kct9aD0wTMfZjOKLx7QfC0OvVEfyL6eTQ3qT3Vjz/s=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LYQ02NVrf18i2uKqzwCoZ784eTsC+teRxU4h6JNr2F8UMsc/EhbBYVWNVvOUSsUbe
	 TLk6LFbj4s9mD6aQy5zpyqzY6Hd0GZbrtv5C4ZWm/HgR5AoSW39rSCLn0GMTE036xr
	 qGhrYF+arH1/8lllsERXX6odlRD+j3anRf/jFr35P9RVMROmsDW9y/gLslw5RP9QZP
	 PVAU4xe/OlZNhQQtB69xSieedFXfF10g5wb0K+6lm4CQ8iepBCkqZvOFgYEgYJ74el
	 QGgkCaRG4XG9XFsoaakPpbBl8b6ffWMhGbQ3BPVQghWRYZWizg9H5uAWpwNUJ9eOct
	 ccN7pXMazgCvQ==
Date: Wed, 16 Dec 2026 14:57:37 +0000
To: linux-media@vger.kernel.org
From: Feng Ning <feng@innora.ai>
Cc: linux-staging@lists.linux.dev, Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2] staging: media: atomisp: validate DVS 6-axis config dimensions
Message-ID: <khaEQMJceKfyBwIxNHypW6oXJNBkbB88AUYHlylVPqjHnDIoJc0bmhN9cBYJs9Ixk3k6aN54kRgv8QiOttoKOgDMZQbFdiPHHwNg4T_2ZjI=@innora.ai>
In-Reply-To: <20261126011505.85041-1-feng@innora.ai>
References: <20261126011505.85041-1-feng@innora.ai>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 8107a3a39da30e0dd136858b0622dd43479299e5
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

Hi,

Gentle ping on this patch, and on the related fix I sent the same day:

  [PATCH] staging: media: atomisp: don't free the current DVS 6-axis
  table on error
  https://lore.kernel.org/r/20261126013631.53654-1-feng@innora.ai

Please let me know if either of them needs changes.

Thanks,
Feng Ning

