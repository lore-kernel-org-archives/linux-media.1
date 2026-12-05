Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436280;
	b=HjAEdjkUyauBVS7Kz4Ltwk7vGEOf1u8i8uwZEo9tVyuxG92/+k0x23mj5xaPQWY4aHRF
	 P65TelDRzXjhNtDv/GcC0J+6hlJvj/KuFAGqe31AvFHy3YjeapvXHaWvpqQMlKwAqne5s
	 Lndd1xfHLGHHBdZVjem+XLhVOxZOY9DewqlR4ezF/Dv1i80VXrwd2h6r95IHFUQExcHwf
	 trO2lBfslgusYTpft64vcmT+CKW9d/uoouCQF9dN27UoGVn41l6fVxo4Kr0AJq1JPchdA
	 7w4WGcRFhkKqxYhwszktq3yERPEcYEUEWDMII0UWKZiZC/iN8yUtquoFaYfCaBsN2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:In-Reply-To:References:To:Cc:X-Mailer;
	bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
	b=ILeYntf7v8K7v/3qdS3YvOAqwE5sKPWVXQqNBC3TwyVW4qDE4gqRSNgQlH7Ynji7mFe0
	 fLVg5aRsFYK3Cn0LxIegVlNzvkVddex0mxB5xRgmYGLXmFMD80QJyPVCGgGXqXvIyGly4
	 X4k9l3syTQMPddeoAT32DFcD5fNyTy4xriRor9ldB+VB77gk/H2E56jOS2H1ea+bYJulu
	 9/eDNx1v81ZauWjuPC2XHes/ILFMw11vJW2qgyVEeds1w9Pz9GXX273jUTM8DRsBLj7j8
	 BDSd9Kc/DZSv06EJMNSEAWih5j8LShwaBHhm9I/JYBbBlL5zPKE74D3duokHI8lHfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byde+TFO;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F72606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 02:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byde+TFO
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so3552697c88.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436279; x=1797041079; darn=vger.kernel.org;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
        b=Byde+TFOHY4PN4t/ZsgwzWD10zu/xNNuSzgMkoNAFy4jpAMki63OegtUK1guT37D43
         JkY6cDD5+76Fb+mmcnq9/FDD6wnkbglo4ChP0Mt9dyVpz55+YBVkj1q/DmT5YYGp9gdY
         siHMyAY34sXHPiCM7CvgaISJpYOlLIU+EHw+nPSGXR94LpoDyAOkchR0TFUKoWBG6KnD
         rLVHHgPFjk7e4af+Zm+YeKq+j7J1qGrmvpEJsXbNI/WBcV/50OBRgHSKkwWk0nSHWh5R
         m8LY72oPjHPgW+zYspZguXa6PWo4yoZtMnERJW3u+ek8q0vGCjKnkNCIc51F/gVA06aC
         H9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436279; x=1797041079;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
        b=d7tA/uTTzvzQebnYjMu7QvEp0/HbzIvThnNMvaiKuwSDGa3LwElLEOkUg6fzLWDO18
         H4HYagUCK6KOzvM5pys8ylQZZLCL9sbdgthcGjoLZq8UBwdpxLZPShLkKVxStQKSX2QH
         3ntfWcc0trQi14zWggUmRd7UK2IuZLD0BRBqJXUTVxyKcb416H3Q2hgzKLmS/yax5MoZ
         RuBl1aW55QjKcgHubmnaxESPmX16k6kuatgqngzbdt/NtRyEmSnhZqyCuCWJWz46/blV
         Sn+9/FZKYb9dTz0r10N1p9hmm2qhVc8Dy2HmXjhSKurNMBijwVUN1ThSD/FALKuxNCAx
         P7ew==
X-Gm-Message-State: APuU4Z9XxsJSXZckMJBY8AyWy0OKmc0hvgVl2G98qpn6T0oAi0JNMqWK
	NOd995E6dkQvQWgMdvIhQLNZUQ67hYERu28VKah1Xu0sTse4WIohfq2JA4XH82Bv
X-Gm-Gg: AZFdTZew7M0GTsjtLxzghmGSc4EkOhe2LzwLgg44HG7rCauWGrb8z9o119Q1oGQxT9O
	2a1IIax7camO2Z9nz298jj2PLUXN4WpPUnPRX/GnDjbbrPqHdu6auMieOohCuWD6HhBjEwslXev
	u3l2S926SfJasAbCRw4R4gStj4pk3zFqvUf+NJwr2cnQjBjI6qGsQNOm/wOoJd5zlKJt9VFD737
	EGr9n+/0UOlHau9eUoQXmM3hjAPv1IKYLWB2oMPpP8DkiypwXEd1ZNb9uA/ZZONZGyQCcyLecN5
	6kGS2A9TeAi9XrSBZ4MrM2DSVVByCfKn5phVxooWte58E1gN+rUSO//Tsh9f2oGxXRJ2O0IQWQ+
	YBeV86sUkhJFg8MLhu/Otkh23s9ICjUwT+4Lf32uhBxuRPmpogcjx7dV8Iu+w6eoEm1LzdJYFhG
	sB2VIHaBzOA1g0NLrL+EyMa4Jj4mabDOmODWbczwkCIP8AzcNEyK39jnuc1O5pS6/oEuFtGoefI
	whS/ih6eiw9JIm9xMo5DYfybY4h2QWfkGgatQ21io5IOj7+2XFi95a+T++sOPdWk/AlWT+sI83Y
	xquXjY6H3NrKGFLpz9pH9/m45DO8E2MPHSsvYTNp1w==
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr3293018c88.19.1796436279097;
        Fri, 04 Dec 2026 18:04:39 -0800 (PST)
Received: from [127.0.1.1] ([2603:8002:ad40:56f0:1752:467f:bbe0:66f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm10493155c88.3.2026.12.04.18.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:04:38 -0800 (PST)
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Fri, 04 Dec 2026 18:03:33 -0800
Subject: [PATCH v2] media: radio: Replace strlcat() with scnprintf() in TEA
 drivers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPRwE2sC/yWNyw6CMBBFf4V07ZA+oKgr/8OwmECBiZSaaYMaw
 r9bcXlOcs/dRHRMLoprsQl2K0UKSwZ9KkQ34TI6oD6z0FJbpaWBmHjuMAE7H1acITkExp4CnLE
 2ykk5NNKKvH+yG+h9tO9t5oliCvw5rlb1s/+qklY2lTWXsqq1NRIULPSghHEqPTIRvm6jR5rLL
 njR7vv+BUp968q2AAAA
In-Reply-To: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
References: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Kees Cook <kees@kernel.org>, 
 Justin Stitt <justinstitt@google.com>, Bill Wendling <morbo@google.com>, 
 Alejandro Colomar <alx+linux-hardening@kernel.org>, 
 David Laight <david.laight.linux@gmail.com>, 
 Mariia Nikitash <nikitash.mariiaw@gmail.com>
X-Mailer: b4 0.13.0

In preparation for removing the deprecated strlcat() API[1],
replace the strscpy() and strlcat() calls used to construct
V4L2 card names in the TEA5777 and TEA575x radio drivers.

Construct each card name with a single scnprintf() call, preserving
the original output and truncation behavior.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v2:
- Use scnprintf() instead of seq_buf based on reviewer feedback.
---
 drivers/media/radio/radio-tea5777.c | 3 +--
 drivers/media/radio/tea575x.c       | 4 ++--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/radio/radio-tea5777.c b/drivers/media/radio/radio-tea5777.c
index fb9de7bbcd19..63e7369bedad 100644
--- a/drivers/media/radio/radio-tea5777.c
+++ b/drivers/media/radio/radio-tea5777.c
@@ -257,8 +257,7 @@ static int vidioc_querycap(struct file *file, void  *priv,
 	struct radio_tea5777 *tea = video_drvdata(file);
 
 	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
-	strscpy(v->card, tea->card, sizeof(v->card));
-	strlcat(v->card, " TEA5777", sizeof(v->card));
+	scnprintf(v->card, sizeof(v->card), "%s TEA5777", tea->card);
 	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
 	return 0;
 }
diff --git a/drivers/media/radio/tea575x.c b/drivers/media/radio/tea575x.c
index c37315226c42..9a91ccedcf30 100644
--- a/drivers/media/radio/tea575x.c
+++ b/drivers/media/radio/tea575x.c
@@ -223,8 +223,8 @@ static int vidioc_querycap(struct file *file, void  *priv,
 	struct snd_tea575x *tea = video_drvdata(file);
 
 	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
-	strscpy(v->card, tea->card, sizeof(v->card));
-	strlcat(v->card, tea->tea5759 ? " TEA5759" : " TEA5757", sizeof(v->card));
+	scnprintf(v->card, sizeof(v->card), "%s%s", tea->card,
+		  tea->tea5759 ? " TEA5759" : " TEA5757");
 	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
 	return 0;
 }

---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261203-strlcat-removal-tea-radio-8a531e00f706

