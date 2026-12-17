Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526596;
	b=gtBxIuHjhIQeNlC3J5iiXlOUv1yBVDgPJvBndnlhG03USNTJB+K2Lo6wscJm/n8UygDc
	 NSDysMSwRxbRi3B7soXuzrz4gnyP+T8S2vn6Lod3YRDhEisBfD5R6bTFLE5r6TPMTe3G+
	 PPk2F/9r91BsiWvUu2cB9rhi3DbTcUPoTiZGC0SWYv4gFLq8vWfCzOHaKEuasChFsuYdf
	 sDuDS0p/n0xbRFv+5h/Bia7EPe7uKwMf9bBd3Mwq1bk4o1G4aCpqyUqchVrYnxFeKmoI3
	 jMu8n+Z5DJDiohp+1UecKx6LMSIvWCBtJvBnEpGvrqTgKDH3QhnTHeeTYucQgliqELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
	b=ho6hNUWkR5AgudkKzbuRp2r4nZrOndkcAjpBUGnMTF6HSjpHpJIkR4w6CwvgOiKZsob0
	 yMzaiquIJy2ndh11PG52xh3Uw1vAJTj8R8L5n7dFXxOOg3kn7K4aXvV+xwRheJphm83vB
	 VMpXPe7Hgbk+OeARv68Hujny+nltKCuwumJu/lOqP0f0RNStfp5cqbTHR21sJvM9sd4tI
	 Ga++q+4vIK6ghkEk86IT2HYeiIzTUVuTPZbC95XbklcTrUs2Fz9fMjQsgEONBjOAP2k5s
	 c+kcI3S5kRN7UOetd7o87XGC5G6YoeTXpc7CbExIe0aTd4wq0VgTZ6vz10Iy2egaWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23232606A33C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23232606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so23114eec.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526595; x=1798131395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=eu2XEuz5E7YTA8sf5Tg3TZu6IlbebtScCqpY9FXLO45yVogwUTHYeAnbnF/HXasmo8
         O0/IJ7X1x1MlWwVHMVWvlPpwH5pEZFo4aUJU4jgqyu25jI+4gRkTsvD/PytLdye6Z9uX
         Wv/i30N5zXtoB4CuRaiW6jvx3I06k7yCOYLzXssFtT9upw/fZHiJLcJ3FAM9M0kqpDQQ
         lihRXu28L39hhuHrxGQcS4G3v1foxJqYzFwN3Nylmkb3hpOBIMVLNw1uSkgHIjIimL/f
         f3iY8YjSRsHBE8j655gWQAvr3AFuV6UJ4Jn80TIo5/3iByiYIRHtzG1K1+OWJGPfeob0
         pqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526595; x=1798131395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=G978iku3Vc4CJI7YfDyXxgdxXaNmtlSl0bqmg+MO1waF3dZZFn6GS3WMsFbWWTChU8
         zKUPFXIgLDKr+Dg8ITQSqiBy3pKPvGGQMPJAqaXMEbEFOmcGzvunK9HgWOVvwKsM7Js/
         31hNjEKeGpdl6WSck89EGcovIU91KxWgilLO5ZjFgm9Cg/eQB83tBsvpwvXOwmkGcavx
         SCDbE8kWQT+lti6/Ec4CJk6AJho42eri1yfhDiqxVL3Q8s71wn+lAZJTBU9n+Hhd6SUI
         wnpQQyq7q1BdSM24qO57h17N712soEGyKF1ZJnbVsR62BXpC2EbvVy8x1OnYyqwDxfVR
         t+Vw==
X-Forwarded-Encrypted: i=1; AL+hErE9/EikQ3LTG4q9+LpLus8zcj9zUNg0lVv3UfV8/PPOI7pwKje+h+XkbYPJO0T6wJJ1GMkFYJ+wX5JIqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGghL4Jxhtj16J8N2YtQ8VMvKVMHnMior6gPjzpDssCi9MEeQUE
	gjX31w1f5BIeY/KH2ZN1il0Y9oH92tMIyXS3HrpH05gUNBy4abElwYHl
X-Gm-Gg: AZFdTZcIRAlKYzvocLZ1QsQy2hY5A9UJ3gmBrhPkjAE/GfiMGOm8/0ogno5LAEVQl70
	lNoAML/bVfhaeDfsuGidEXQkJQU+2zjuPqD/pqMLyrPHmPKvfRwpzT141psXRqLBlm14VLx927C
	emP41sYbhkqatLOqmrfVhk0CuZ8jg+q6e0AUTK7P3WaQCkp52XcXqszAo6kY6l/x9cEc2qgjyB/
	aaHNcR1J/D9M5ffyxDQLGsADIsUHIRFKP64tkhMko9E3lmWl7Dy8dwl4kgHvB3TBXw8pfywTuYD
	fae+ZISanLfZAuMav7mRsGA6FscbCnNotNG9WofiGF8RJnK1arc8+16G8uKYl3tItaSFW7ltXrJ
	N7X4+x6LgeAylav/jXIwcSxiX5I0eScS7bGkDlyeZDKFoFZUh4FMFrAlBCEA3Zqq4u23mH+eLte
	dyxMOAAKGEXGz7Lz4h7SGRHqp/lfSrMIOevnV32hQZG2GNMmjpcajYfAHf3UQqcVrqWOoWqIKFv
	jVJFU3dCDumwtWspnI92Trm+TajtJMlxkRzqLRu1QY0SxrJmDBO05nadVsObQxUG5NEGLvR9L7S
	C3vdsGaDB2J6yynjSn0ejEapVqL32GhVyUmq+OnmCgD/iTl7y6qWF2omXoQ=
X-Received: by 2002:a05:7300:6d06:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38a7259e581mr3535468eec.8.1797526594878;
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm23551497eec.13.2026.12.17.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:56:27 +0800
Message-Id: <20261217165627.3974530-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217164831.GF3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com> <20261217163748.3968953-1-xyangxi5@gmail.com> <20261217164831.GF3225@killaraus.ideasonboard.com>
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

On Thu, Dec 17, 2026 at 06:48:31PM +0200, Laurent Pinchart wrote:
> I don't take LLM-generated patches that have been tested in QEMU only.
> If I decide that this problem needs fixing, I may submit a patch (that
> may or may not be similar or identical to yours) without crediting you.

Fair enough. For what it's worth, the bug was found by static lock-order
analysis, not an LLM, and I used QEMU only because I don't have a UVC
camera that generates async control status events.

Handle the fix however you prefer.

Yangxi

