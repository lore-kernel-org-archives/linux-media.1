Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786162;
	b=TE8NmR28Y/9yEjrgip/VpA1woaNandX7PA0ORiJLPiXeJAxpjUiiLd7VVA0A7S5dts+s
	 1RfIYFzCVZ8NTv4hV8xkLD5Nb/PpebA7b7E3VzSXFEg1cHHui/4QBlMG3Fvhr5Hpu4Cbg
	 4KbIJ7qxFAeyjOtFvCMqtQaRNk3nWc3//PpXZEgDYzbjykc7YiU22ZBAjS7mQccWgdLyf
	 rwTo0Au1rBKxNirKyw59x5eojGMA1HTTQYhIVeK31xwYgPXgHHHSqOtCioLSr+y4ur33j
	 g8IfYPfOtfPG08/PEDEfLQxeMB94LPv5FLKegMc48bVtVTFNUvKkpMg2ldcsneu4Z4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
	b=QVSUzu4ZQ3anM7M0wHOj6ERhOMykSvHQBFd15dqqYG5HQpZWY1WxPXT7RGP+h+wolUAk
	 ILUs2i5PtEkSlgRXQAnl+bEJ5Zn5uX/jGl5S3M9pYv10zlgdZBLqOGZc9dXd6yKv+85AJ
	 mb9QpzR5C5uCg31LpD1TPHHm2Ri53vb5YHOnxKbABchg79T+2sfHxnuN4Qofq3QL0+OmA
	 +XVWkWwJnbyZ4697ssCtIWVbLHehAI8OPtoyoGllZ7YOS6n2LzuCW/skXyKoPSOtO3svj
	 UWvyRCJNaYeHI7oeD0lULPao3qIG/XkWA5/jmIWy6tAmMXQViQS2KDKeU4CIWRN+S4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lNo4zz;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C06606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 03:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0lNo4zz
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so1043233eec.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786161; x=1797390961; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
        b=J0lNo4zzDkM07L/bioTLflBhRlXlrd1mw8fzJtIXHvuEnAFk71fkbvv3IkRZWrhmPE
         b8oOHHsD4uuXgFJyzLX5a96/+S9PXmKpOtveRjGxAPqKpiafsQpFHA8T4BHzNwB6qUxK
         gdhZZEPpAT86OeAYnzGyG0JWhwJsi7jrDcqUTxpVSx4o0XnZ0bcnIBtspkwJbGyBXXvt
         0DD9PGt4n+3r6lRuq7wIJCnABXvUT26Xw3maynqTXUdc95wqGEq0H60rcit7DiKoNYuI
         z5ME5TkTEEhlnfBBkDeM+qS7XfPr0y0KBLP0RsKLcAYlcdwcv+y/s42uIPd3H4Cro9s0
         OK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786161; x=1797390961;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOMEM9Rn7XnurLwMFjf0rOO7uMEo6o2ZZBwAlAyKRII=;
        b=NiIG7vnmnCjxHvIEahZ7ULp9VNIE3UwQug7h4KxL1DsxV4Gx5WDI0l+79ak2tXTs7y
         lbCwZ2Tq3jja6PK6IgIyiecdJMtu/EYLygX4yEoALC4WJbpmUDOZYoP2LgMummslIeDz
         Bm8BK/a7MpzCEj0Og7UQE+CfbKpieVDEl/QGYB4xYroXmaYOdSgVS4QYEM8usGXGdga4
         hRon/sitsWSGpyho3gBrp01imsYldrRaKdqMKigxqSkS/aYsbmwuiEvYFYntkuYLDwb+
         8y0dqDYviRy32hrE+u5cSejqWuWOm+dVZzHsAL/rW4t9Hf+1Sej1ogLOOObi/uWN/wAD
         W3cA==
X-Forwarded-Encrypted: i=1; AL+hErER08tEeXvzmmhJLVNtuP9/mGNwqooKpo162nKP8smV3MmKwwNrIKJv4Yv/TAmQuCC+k1GUz3nYN2UJPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkwVUsaZdaNeiwtT4Y0s4P12T4+WK4IZFqXDWpE7cEFYSfy4VJ
	K4g1eSxeOzyd2OpNDzx5rm9/dyL2jfYsUGP5W3weXAi57riMZb4tj1zi
X-Gm-Gg: AZFdTZfHMiKG3fNxXkIWiRZlsRUtaLr87fUrCyNMbJ+aw21MDf6NGSnSISMznDpE3o/
	WnhYy9YeIhjJf2HMNfw6UiNpLZpzIvIiq139IJZQI30iTSahFPrHCPUx4QJ3NRdUJMIe6C/t0VC
	Cp8nRFFYnj8gXL86su3uZs4UheBguP8sI9zZ8Q9d51xEdOb1jgT9qV7J/7O9ZOBARJV66frKnB4
	g7h73lIH0XalWLjHu6LYgGIGQWujB4jktrrkBshz1W92atmnGxe3XMyTN8gwLrD6TUtFy8aHYll
	yVCxJNhuGcG6quuZ7vpghmiwzIS/sSxB2qBCxRsph+x24lpL23PhLYZ2DM5Ob4mTnZ0POKIm9c/
	2EVmP3md/vc+3RKisnCGFgIMPvEn9UM7VbrrDcjqLewhGPaueRjLRAIOlev3mPKz/ZGF1kyLo/3
	MAdOHcszWCEnYXvh54VUDk+8uQoveZiHl1Tk/kvllZGqs++Gf6LNxKG1QqrUchMHFOxUrHeUvEC
	nBOsHiCSdvzvUxZT4LjWOV88l7QXe46W3nKsavopxMnnf9cjV7s2NmQ8KfHDZHYUC16zcQ+oP46
	wOWjgbRVq00ukwtm37AofznZYXjJWV8ihzyI5rujfCJXrbuJqLYefJDBWSdR9Fy1QA/kHBKcjQG
	6ZrdJ+ghBeAQzDRA3Y+Rtoqe+z6kQ1h/fHIpET6NwiBOauQ==
X-Received: by 2002:a05:693c:8814:10b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389bc2083b0mr1431906eec.1.1796786160677;
        Tue, 08 Dec 2026 19:16:00 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2533591eec.19.2026.12.08.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:16:00 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
Date: Wed, 09 Dec 2026 11:15:56 +0800
Message-ID: <179678615615.1325423.7156680579513941660@gmail.com>
In-Reply-To: <94cf3d01cc17fa0f1c2012ea50bd0d4248a5b972.camel@collabora.com>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com> =?utf-8?q?=3C?=
 =?utf-8?q?SL2P216MB2441D120AE8613E385B88266FB562=40SL2P216MB2441=2EKORP216?=
 =?utf-8?q?=2EPROD=2EOUTLOOK=2ECOM=3E?=
 <94cf3d01cc17fa0f1c2012ea50bd0d4248a5b972.camel@collabora.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nas, Nicolas,

Thank you Nas for reproducing the hang and testing this fix on TI J721S2
(Wave521C) hardware, and thank you Nicolas for the clarification on the
Assisted-by tag.

I've just sent v2 with the flags declarations moved to the end of both
open functions, Nas's Tested-by tag included, and the AI-assistance note
kept below the '---' separator:

  https://lore.kernel.org/all/20261209031428.1322797-1-shunsheng1218@gmail.co=
m/

Best regards,
Yaohan

