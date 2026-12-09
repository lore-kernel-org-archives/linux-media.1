Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805318;
	b=LxNN8SP8ptgL85X9koENuQgLSqJGQ1BWLyktP/wkhQbyTK+n2YcBb0u4wKu0+6eQ6QiJ
	 YjCAs2NtsqL+87ZRqGXq0iHdAhRMsXBJmTnOPSGP3PLZC4btP4IpoV8c1CqhlejNvYqnl
	 01v5fEMBvC6mWSnj9+cEM0jIudIldE6jYBAnPQjdinxXYMaviNIHXncebD+hYOseGQRei
	 S3Nstc5sWA/Les+t85d1TR4JTYPbJ+dxHZSjURTurpglweaS5EcrNyEfoVhtLM+PJknMN
	 UN/VwcqxFdwoCjsU5u/vFW2/610o78c/dRKrvevzWtagP8ZnL4mnPh/yjfuIzlv1xaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qTlp4Mf0pECTl7+aLGFqGlo6YeZFdM0/U6DJsnYKZ0k=;
	b=mHrBSqZp3mWQEa3rMfabIaZvRsu3cdiI2SK5iENpoh98u6KceUWpY5ODEP2asZf8qUps
	 Jx6xVMQ7cm2hKrkTQKJdj6Mjqg2NPotU+2BiY3mGqN+9xHaY8I/qYc91gG9yql+Rd9EuF
	 HKSDR+jhE2s/WngllOCeqFCEKrK0O2c+JTj6W8CmRbPc3j9GL/fSIe+xuTbsl91y95BGs
	 1NqhQ2J/CdNGgo5ULqPpAyvxinis7NxZuwZ3GFHx9HhXwlq8qeKwb/ETdZVZ8uscsCr7i
	 ErXvF6TAHSDFU/OPbbCMqQSutmRZhV4nNywn849de0U3OhYwFmvRRs2sTHHsNokMYFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSyquHeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8B8606A32D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSyquHeO
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55725f83eeso76252866b.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 00:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805317; cv=none;
        d=google.com; s=arc-20260327;
        b=m8gWGks3SIBdx8BJFXcBMqwYoGyxSoovv8OZxICbyZj9tE0ESN9MowYEKglx2TkYlG
         JSm4DdebRIvEnZVjEy+MApPy+fjQq5aEE6NCOlG+tccGdL6id21ymdvF8TnIrIvEvAWV
         He2flnmjmEAaD4mVDjpH/oe5bkltXb1i6FqbEvd79N6KgUVYu3MtsWazvD3A3r280M/x
         1t3W3ZcCQpK6J1LFJRk5HArZNdn18qX4eHNnrHh7sQW4UVUR3r4wYBeZeJqEwlpqbiXi
         C69AI6BsrZ67sMaovzIk8RY77kcGrh5gDHdT1FlX8YIiyAZwFQHiM1E5uGC+biX7ODF2
         0+xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=qTlp4Mf0pECTl7+aLGFqGlo6YeZFdM0/U6DJsnYKZ0k=;
        fh=9YiOAQQmjfzh6EX/A0dBEOKrN1PTAiaiw2WVh4H0g1c=;
        b=pNRn05WrKqCOWApeAZslc6jtdX9hQ9iZR2iEWpt6HI5RNd8Mho54jbG0aOM37pjvRp
         kl/01V/d2qMarjOfyTID3tnaq6J9dfD60w0Olofe6TpdoiuOBaCcpIOG2Yp8yiEPryqu
         qPkEJjJmXlZ/G0KieRpCMTamg/n0WBP9MgXFSlr6zHpmmNkHCpdVOCP0esMW0PXI/eAv
         7JI3ZL7iipToEFHqYomNqSlOUV06lgMU+YV2ZzLbE8/VMkR5Fwbhq23wAxnEV3n011Zc
         MuEhDcctIaAzlFGAzh6FQkT4eX0ct2aPY/NS+kdDDEidfggrEgUUZdglNYEcFqQvGr5p
         gorA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805317; x=1797410117; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTlp4Mf0pECTl7+aLGFqGlo6YeZFdM0/U6DJsnYKZ0k=;
        b=MSyquHeO5baROFy7vC5+GesrO5x6bfa7tlJjrTeHh3a5GQUY22LO+L/eO7mCiuiNlk
         8dEP6hpqfMtZbEbf8xIEccs0t9d4CCaErZTMgm46eYlWLasn7DlV5BXHzI+NUFBKODla
         3eR45OsEnI+bEVDWi8SHmwtrL2ne0xs9gLvEpnIAedq6vVfbUzQYFDf3i9UG0YTxvpFE
         /zAaES32Fg0d+imMwhLjZN/LzORR7jszu8//c4LntJLBHEcnrkuVszWyUD2TsMoec88Q
         eSUeeKTjqGC1o9mu8JCr5+TfrdL478IHQMMPoczu9Ib5174g2Wl+FNKts5I6v5HSgoM+
         5HPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805317; x=1797410117;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTlp4Mf0pECTl7+aLGFqGlo6YeZFdM0/U6DJsnYKZ0k=;
        b=f/zncDkAHjAkIOVCm217yUHt7qkCCyJvfj9YSV6wKhHNUnC2GQzWizxfqDLz+Kc+UQ
         lqUSs4Wq1JfOlLrRvfSQEBcOupJuVAOtTq/8Z5srZ6co+Pe3BDq7v0AKIFzDwshNJWAs
         CbeSf2sv7/9oFar3Mr23ogTtgPWu7zi1ZksfLdE4nXEhNslD4ihevQDVNGKpTBVCOosJ
         lLO/8ptbbETyLw+g5VpvjLxiVuQoNg+3qKRuj9Gl1mKdpNGQD7h9zvYv8UTFJbCgXhKT
         DPVD6D5sKNI/HSh64VHFja0YoPqTE/ko9wbsX2gJwark0HePswzBvOs9laE1cP8U8ps6
         8aBQ==
X-Gm-Message-State: APuU4Z8X2M9DLmtH6T9uYY0K3H81ihkEIC/bPBa9QLZkTCljc24WS3Km
	cCFc5BJHwYCO/nTGQH2M9tEKlycR7frN8OEXW3rRP5NhKAUwXNBBerVm2XjXJSwOxC1VbQQ4d7O
	n4qbvUr8jWE4S9W3y5+9+cQb6gg4Nt6fCkeyl
X-Gm-Gg: AZFdTZcFddsibqPI/w7IvMCaomhxkijrARiXP0nwqQGdhYJ0+/Si0GVeZemfkxBg+cV
	/0hxYABpI0nPUgSalUGphjyS9a2x57qyGy1+svD6xMBjaERD1OX0f/rOmBqOCOZgwlmUpGLmser
	S6gePkqWwZ0hO7I2LwflFb3lCl6s0BGArO3oqt62GSZoTGcB9dH/LCLsasj8KWVIA74PFoD0da7
	8WQhfDYDWGNwsERKvKUQQDrbkG6nGbE9DSVnxHBRPQUKdvZnq+ThPEuiEPk5LAV7ASbWUImVdHJ
	qT3tp+xzBKeX4enCDbzoChfoR+RFX6NilUrAzpVVcjgg3UcLIxsJHOxv2zsCHgddn4UrOShPL3J
	1Tst2D1EUoS4V8CXbQtyagAaCPqZTTXBidq5a
X-Received: by 2002:a17:907:96a6:b0:c55:53d9:bd53 with SMTP id
 a640c23a62f3a-c55961a9125mr141897366b.31.1796805316544; Wed, 09 Dec 2026
 00:35:16 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:35:16 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <20261209082524.64968-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me> <20261114095815.74012-3-lsa.uz@pm.me>
 <awAyiCEXYnf2TJpC@kekkonen.localdomain> <20261120152501.82411-1-lsa.uz@pm.me>
 <CA+7HbhLkUC4t6TEWRoXc8c5=Ljy_RGb4bvuFO1U+Rt3_m4oEHQ@mail.gmail.com> <20261209082524.64968-1-lsa.uz@pm.me>
Date: Wed, 9 Dec 2026 00:35:16 -0800
X-Gm-Features: Aa3M54pksVEUVJ7AtA5OQH2KEgavjnPhKFtcncZpoqDsQ4ySg37d4y3b12yJrGU
Message-ID: <CA+7HbhKCM_G4MVzqDi=k7jV9JbEgTskm-EVH7zc3no5BhfcbtA@mail.gmail.com>
Subject: Re: [PATCH] fixup! media: i2c: Add ST VD55G0 global shutter sensor driver
To: lsa.uz@pm.me
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sergey,

Thanks for confirming v5 plus the fixup is current. For comparison, my
daily Snapdragon Surface Pro 11 uses a separate VD55G0 driver that
sustains about 60 fps on my setup. It's based on ST's public
standalone driver at a05627b0f6d8775aa54b6fa306e91f425f2cbf9e:
https://github.com/STMicroelectronics/vd55g0-linux-driver/tree/a05627b0f6d8775aa54b6fa306e91f425f2cbf9e

The diff below is the complete change to vd55g0.c in my daily kernel
relative to that snapshot. I verified it reconstructs the exact file
and that vd55g0_patches.h is unchanged. The diff holds power through
registration and registers the device as a sensor subdevice.

That daily setup advertises a 402 MHz link, while the v5 test used
403.2 MHz and a different CAMSS setup. I'm sharing this as a working
reference, not claiming that the diff fixes the stall. The useful
comparison is still October v1 versus v5 plus the fixup with the same
receiver and clock.

Thanks,
George

--- a/vd55g0.c
+++ b/vd55g0.c
@@ -2028,12 +2028,12 @@
 		goto error_handler_free;
 	}

-	/* Enable runtime PM and turn off the device */
+	/* Keep the device powered until registration has succeeded. */
 	pm_runtime_set_active(dev);
+	pm_runtime_get_noresume(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_idle(dev);

-	ret = v4l2_async_register_subdev(&sensor->sd);
+	ret = v4l2_async_register_subdev_sensor(&sensor->sd);
 	if (ret) {
 		dev_err(&client->dev, "async subdev register failed %d", ret);
 		goto error_pm_runtime;
@@ -2041,6 +2041,7 @@

 	pm_runtime_set_autosuspend_delay(&client->dev, 1000);
 	pm_runtime_use_autosuspend(&client->dev);
+	pm_runtime_put_autosuspend(dev);

 	dev_dbg(&client->dev, "vd55g0 probe successfully");

@@ -2048,6 +2049,7 @@

 error_pm_runtime:
 	pm_runtime_disable(&client->dev);
+	pm_runtime_put_noidle(dev);
 	pm_runtime_set_suspended(&client->dev);
 	media_entity_cleanup(&sensor->sd.entity);
 error_handler_free:


On Wed, 09 Dec 2026 08:25:28 +0000, Sergey Lebedev <lsa.uz@pm.me> wrote:
> Hi George,
>
> On 08/12/2026 13:52, George Neacsu wrote:
> > Have you seen this one-frame behaviour with v5, or is there a newer
> > sensor revision you'd prefer me to test?
>
> No, not on IPU7: v5 with this fixup captured 30/30 frames here at
> 59.14 fps. And there is no newer revision; v5 plus this fixup is
> current.
>
> Your v1 build streamed 120/120 at 403.2 MHz on 20 October. The same
> build on today's route and kernel would show whether the route or the
> driver changed. The frame counter is FRAME_COUNTER (0x0050, UM2829
> 19.1); SYSTEM_FSM (0x002c) reads 3 while streaming.
>
> "sensor reset failed" comes before any stream setup: after power-on the
> driver waits up to 500 ms for SYSTEM_FSM to read READY_TO_BOOT. With the
> CCI timeout beside it, the sensor was not answering then, which points
> at power-up on that boot (supplies, clock, reset) rather than the
> stream.
>
> Sergey
