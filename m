Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808627;
	b=3lroeMUDYB4tez1LyFVNw4XO1rOIIoxDumcdtYIjMcTK8oJJQXVKr3XbTlP1VpA7KqET
	 TLjMBbxBes7hYiVxHCOVFeFrYomUINCWHlDxB3vaIJgrxW4N62dqqV5fbxl8XcSHB+I1R
	 3LrHmVSF4MUJ+dgPT9hFN+cdV4iQ0sgS/lO74dJN2OzmoPuNY9gqwemfAbXMSqUwTcR6Y
	 6EDMsxOUDd3++H2mOyoooRb8fYRRwRD30Ay5s+h4CQ1UNUxt1iwlFD91qxKS3NY4iqDcy
	 Ye1RMSdQstB3M6lbaUT38rSyibhibTWcgt74imlpeqZMy+ys/J1denmYUz3mQEx03mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
	b=av7+6EuBN2dqOpn3aXHZE8Gz78AtKlPVFFYRG8GwE84UL3+9z4cd7MF9KwDClgoOqjXp
	 IVIZIOlfDSv+G9+fWy6gVL4uHtmObpm4tuEB3YecoVScohlg5BIJW1pEOjZ1+V/8F26f3
	 4QG/dQaARCf0IByAt3XpWQtiTUG/KJ5tMwrNNECY2siNIyMTcoNHbGKSZnvYJTEuNCDAI
	 ItjMrPATHxrkLJwZeayDsALD0QSusrjHIntOStWY9RHzCR5dBJwlRZEGoStTp+/raZoSc
	 ixzosm7jrp8oXjOKGEYZ3AmwyXgDHJ4DxS3631/1GAnyxY8PdEujAG9hARCAH62WrQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNcHFXYJ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B980A606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 13:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B980A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNcHFXYJ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so8799015e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 05:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808625; x=1799413425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=kNcHFXYJW68oUWNfTHSNaSo4xS6tGUnv0yoxbQGlilqbbhNsGZ010hGVDF2X2W+Gep
         hIfgfjRF3dnWQ63rxQpsNw8+JYu54dRhDJcnj53ed0EF8drxxH+61zF119HMazRhkMl1
         r5zseE529DJ3HHmqjR+bD1qfT9Fhen5vjgAcpV8dTzliXBBHgXBK31DC1dKhfYKbFw3T
         03NQoJ/MGE0L+vp5ptQv8h2hUzSocJNd0iDO4bOaS/ttfsn/mYtq4InVGzj87CjPm8GI
         Dh59Ve43kfzEEfo6BXdDYOEuryUAStUtHhxCEqbaZCUH97CZU9OEa5jWd4tIvoc79L96
         LN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808625; x=1799413425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=k3VowWkTsBlSQ6G1RGIHAwQFzqJLcHhkJHkCUSEpJPIKlS70BQVyhXLW7TZd8ONfQ6
         8WM/LImyNcjwgmWXRRGTj6fPlHzRgQlxHlpAoneA1ppDoNORl15RwqEXj5+2U7ACG1fd
         ddUhX7xe/jZ61Zk+4b59q3c9XYpCqY68L6BMQ1EvlySClgxPCBsSOWibupnJJRU2Il74
         B0y42sSqtwRUwPC9vi+09FZn5uBgR9KfqEG2aS0R+/uf8MPS+AcarEZAH5ZTVfbn0vf3
         9FRupnCxfEiX4/fkhnY1LncDek48X5kIC3qt1dmZZDY/gpCke4Rr3Uu7DXfNSEmu02eP
         HvLQ==
X-Forwarded-Encrypted: i=1; AL+hErEP3/YkoyubM4iArCXaoVwF9fErUP8SFtUwYSpC5wt0d5Qz+K5zZIMu9AL5vLdY589QM/unKbLYbz73Dg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+SxAjAl3dzYjF2SL4wGKCw/JrpZIBZ3FiAloKG2rL4cEGN8BE
	qmyeHNMRMQmTl+B9iDZxj2Pt+l5fWQgBZqaNXsZcHQmZ0E81kq9PBO86
X-Gm-Gg: AZFdTZfyNwSAip06QTE5Z85aJVAdqoRjfo1SaqIRnU+QJebaTO23CEdNBYOAzWr7/rx
	o0fqvSyHsi2l2RZQtm4apflAkSdQuqdwn8buBfqImnZCNZEtrkoBzB+bAL5ZmDwsPYn7V+sEDP3
	r89SpNSvczItK+no7KYCn4WCoNkxdY08O4mz7NU0vlu0NnOFvvIENmrIkZEU/PQ2ph2R9FDbH1V
	2X2LOGtoyojwJzYubn1KFqxnp5Dtm0VbBqk76GA/5U6DhD90bi5clL+7vl+fvrlSQrzw6etORyU
	j5o65NhVaSgJzJbVG3DiaE0S08ghtYZYhcsG2TheYzKEJYrgDRho31ksMc4O2YyfvrSW0LfC2V8
	guLIzCQmcUsC2TBgLVmA9RsyDlkEPL7SHsVU7z0iVj6lDbV4tPQmHhePSLXabBODnX7ZvcddONA
	EgY0F+P/K/aKZGZD1whgLvIzUy993ope5ELSsIJTAFGGoyeIDmZjCbSMVxtuUsds1CfdE3LLdVE
	YW5TbjTU3vx0+dO5CAtdvI+dNUijNchrz+CjLecIkKCnHYEoKHw++74dabZNJgC9Vk2bsjWwk81
	yYVAViyx7kArFdC/lykfk13PddDIePremPfToHXe/rmTfRbfLA4tvpMpbbFqAjI3MoR6x3cm7cq
	YIb1UmCQR5nA+jYJEdnvUBRAUUK0GaX2At3klD1SK
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr330914375e9.28.1798808624767;
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1306492205e9.8.2027.01.01.05.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 14:03:28 +0100
Message-ID: <20270101130328.939-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20260627063905.79363-1-doruk@0sec.ai>
References: <20260627063905.79363-1-doruk@0sec.ai>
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

Hi Doruk,

Nicolas asked for a test on hardware, so here is one, on an X96 Mini (Amlogic
S905W, GXL). The bug is real: I see the bad frees without the patch. v2 stops
them, but it can also stall the decoder, so I am not giving a Tested-by for v2
as is.

Setup: 6.12.122 with local meson-vdec patches (seek fixes, HEVC, and my fix
for the NULL prev_frame), not mainline. codec_vp9_rm_noshow_frame(),
codec_vp9_show_frame() and codec_vp9_sync_ref() were the same as in mainline.
I added a message where a hidden frame that is still in use is freed or kept.

Clip: 600 pictures at 720p, 279 hidden frames, libvpx-vp9 in two passes with
-auto-alt-ref 6. Decoded with ffmpeg and vp9_v4l2m2m:

  without the patch: 152 frames freed while in use, 812 "couldn't find VP9 ref"
  with v2:           no frame freed while in use, 0 "couldn't find VP9 ref"

The stall: in Kodi, which holds more CAPTURE buffers, v2 stops after less than
2 s on this clip with "No dst buffer available", and no vdec IRQ comes any more.
Without the patch it goes on. My reading: the function returns after
one free. When every hidden frame is still in use it now frees none, and that
buffer is never caught up later.

Freeing every hidden frame that is not in use fixed that here:

-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;

-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {

 		vp9->frames_num--;
-		return;
 	}

The clip then plays to its end in Kodi, without a missing reference.

Could you send a v3 along these lines? I can test it.

Two clips without show_existing_frame (one with 26 hidden frames) are
bit-exact with the software decoder in all three cases, 300 pictures of 300.

The clip above is still decoded wrong in all three cases, but that is a
separate bug: the driver only logs show_existing_frame = 1, and starts a
decode instead of showing the frame it already has. With a local fix for that
on top of v2 and the change above, all 600 pictures are bit-exact (9 before).

Two more problems are separate too, and I have local fixes for them: the
decoder never restarts after it ran out of CAPTURE buffers, and it decodes
from a non-key frame after quick seeks. With everything applied, a one hour
run in Kodi with seeks (166 plays, 33 of them VP9) had no crash, no "couldn't
find VP9 ref" and no "No dst buffer available". That run does not detect frozen
pictures. I plan to rebase these fixes on mainline and post
them, on top of your patch.

The tests, the analysis and this text were made with an AI assistant
(Claude Code).

Stéphane
