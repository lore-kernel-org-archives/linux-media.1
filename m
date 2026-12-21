Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870256;
	b=FAh2oDEqTVsxURN0nWugppe+IdAPqUxgRnxjcJNNYE0erFyf054AAL6scGJ2zZI7Uhtd
	 FLzPlIDbruysOjcGsPrTgLL0Kbltfmo79vmywtptO1jzDj4mRJqnha9gQ/H5dKIM7RdiI
	 K2yFMD8FqD4CnKkcDspN5FygZeqWhYk/Ou6YHlTK27BQzgisPZbCiOfTfXubuGTZNVPLP
	 qBjWj8JBpI+Ks0lZF7Wxt+toS77tlav4+NYZamYYBhjYgy0eomk3gc6A/J8V4N6okdlUI
	 4yDk/6KiQWPjnsGF2G9nYhaPE8mK4Y+pSdqqtZzMDMQKZmOuRL8abXYP9m/ADDS/o1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
	b=1sntvDVy/CMAb9H+yG+icw44LPV2yYyIXZtjp5Xtt3IszmHF/sxX7hklpVHIqWnafZNp
	 nmiPU3YK5et1rtR7F0TmbYCFFuhTkc6GzhmPDWVktXJPj4B4OEqA0YUU2XSpImUhQUEQB
	 QymkyHBi7+3+8q3DegWawuENUvcUy7NjPijODpashsTDENf7IcFzd7c3sTzuUyGYGF554
	 Uf/anzqNiSrU+W2eCn/nvABsDVXuPS+Hjm/A+6wgVS2UH4YEzCpShlguuws3zklCLIUAL
	 qUWL234KIgKDIEZNekwWk4uvXWPl1SSBuVzJdJXfBt+VciAadnFMeuPwZGxXqzFZqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COwptOAL;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715BB606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 16:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COwptOAL
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92478ee798fso18267546d6.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 08:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870255; x=1798475055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=COwptOAL7ypNM3r6qala/CRHFAcSFZYgF7HHjEEhYQIPejNiz9O9tYO0L403T5Gloi
         Pn8vjw3VBnrIHtQNf3EXR1c8yHUs+RDRR2HE7j4AFbhjqFBllINN6FGPJ/tbYEfTKFdi
         F8kWMbX/SYWHZCrJPcRpwXn81n8rg/y5I1h+LazoHUASglCN8k4q7+FsYsrus+4qnB0J
         eaEkjnLFV9wDszQiXDgQ4o1YIYAM5Y297iSYPbAcvaJD5NHyuvZ4DS9Z5fCZSbMT5fvS
         x9RC2mmoJ0lrJhS9nnRv4lc3BHTc/IwE84U1+om0+/cTt6LOdwXoBM7sbjgZ902Y+OLp
         R2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870255; x=1798475055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=fcGlM9gCenv+ZhYmr5Y8dKT/+KArWrhcqOYuETei8VxqamVLQcSGMWL0/5Pr2CBkeu
         lxrVhupfrSHNzT0DCo3jb+s5hC0slCq6e2EVRWeq0u3egtyZAOc6GPlcXYNbo8XUzR38
         fFGUZqtNEsARNfJSvSmjb8psh3rVcs7x9ubQwhqO+qaTLvS+X5+Nyc5VN6RGwvJHPjeq
         AqnUO5hqh7IENhGxp1WbaYznL1fBzPaxMjF5+hcmmyK58AWEFuDE+1kFOdD6uv8WSTZG
         cyZIOKouLO7i4tbgxqm+Uq+PKCFUwiJarQRr5NQZKCCSu875ub9NtHM39yHG6Xt7r6/p
         S00w==
X-Gm-Message-State: AB4q+uHZ1QvYYNuTF8pWgrW1lJGKSn016I0ETNDvBB75qjysmmd7reRJ
	YSgVq0Bqtf24BqAq086OATEhxwsoBmB4Z6zD9xvYYlnm2znW4a+jcjSY
X-Gm-Gg: AZFdTZddhcvArc90vFKaRoeKGMoBy7J9l9BUqysNp3cag0gdNWavRuBCfHA/VhjGOaX
	r/+nSV1Ux9Zyx7gHil5lxdm5ykKAZZsyPTXVHmPeEmQ4MNeWpJFlI51JaALHc/p+e6Xmh7zlDka
	CUoEvk0e5E4JJ0c5Tw3RBTtGJb0Oz4B9tK02vWxP1C5ixDkYZr7S0dvaMS3Sdm4QJf85nUxULnf
	rtkz4n2ti21NxDp1dNz9xM1c0mKPFtMYZ5Zv09UHDrgi6748qR0oqR9jG2bWGZlNKEb/W4Y8Ae8
	CkRLB5rv8VLUvrIBAtEdMWLrcRo2wfvlnzzGoGzDfELni1TggrTwcPinxYsAYUwX0KLaaChbaEj
	x/Q5C3Tls/PtVBEwottHq6VNLyoAZYVLbDsrZR3qx50kSdkE4I0syszxTQinozAeCQts2Hfqe4A
	nCxy3TEbqqHHiijGqNrCUT1fJtfYJh6JZQ1N41vO816RarC6BOid50Iu/qyWao0r5Z8gxi3NRHc
	OLfKKL9eExlKIY62ORFLJ6Wg0jLAPNvMjUjBjp7aRIremlWv1WJ+/Kf+z3I4opiwQGen4TRwOEK
	Jgy4ouGgJnVhYAGy6MuhneI7xB6jAUPLQ+y2LnpAiuZTSRfd/Z4vHpfV1nzKfjrGNmLPVriISSK
	amNFu2BNU38zrMiI6yIT2Sj6MogDpvg==
X-Received: by 2002:ad4:5c6a:0:b0:924:8526:9349 with SMTP id 6a1803df08f44-924852694bbmr94144106d6.50.1797870255145;
        Mon, 21 Dec 2026 08:24:15 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2ff30sm56538586d6.31.2026.12.21.08.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:24:14 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH 0/2] media: microchip-isc: Fix white balance races
Date: Mon, 21 Dec 2026 16:24:08 +0000
Message-ID: <20261221162409.11470-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012126.22010-1-gyf161023@gmail.com>
References: <20261221012126.22010-1-gyf161023@gmail.com>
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
