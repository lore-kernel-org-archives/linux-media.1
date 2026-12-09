Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806642;
	b=nwy2uOwv9IWHm/RNBHZBuThKO0g/NLM4omRTNmHlNTnoUkql3kWwuIlwJW3zq4R0ZVti
	 faHpfloOrYfOxSjQfZwrmMtp0hCzPwWfG4sO7nh+cLVV3yufpne8AeKofPNxRZzceHhWF
	 Ua7ieNAXFFOpmwj9ZYxRXgKafU++v3zFH7/SjcisTFz9a+TwafMmmLF+c62jXhEXZl2wY
	 8uZB2MXH57WAUYWbiFoUJ1mzzNm6N0wSiZNBtz10nOY8IWaeZkfaGJWS9MDRyX2QzMA1Q
	 U7hblpJx1Nj0q7AvYQy0/iG5ILXA3r/HOKcp+RgfC3OEyIQ+v2FgHmKn88zyszS3c5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
	b=hKnwDPBkWFXBJa8Q5KcjfY6oOnYwSJI4krmb4F7gCMWIkUQaF6LKQF+/dQJaOTCEnHxG
	 F+kvP1BGnsgQrHLz5cLARWCb2NqoQgkbxrcRM0+wo6RtXwzn8s1ARPom1jGFaiyW0c7gH
	 wytPz9AyxBJS/lVl7wPSlTcbXiR+QrNa6eCCgDEnzBdWM55LKTY6WNkQtYddvdDsUhRyb
	 3K5KwEb+Stbdby/TWYOz8Z/tBebMb2QOwxwxcC1HGkECijVGtopYZZDONLxm1+kXlh/qH
	 +uxbEA63pg6A6RVF82P+9KlM7MBUqbEJ8WgSUAPnlMZ0hPfxJAxPk74yPrmEZREqAyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PDJ0/QQF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF48F606A32D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 08:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF48F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDJ0/QQF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so438211f8f.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 00:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806640; cv=none;
        d=google.com; s=arc-20260327;
        b=VZBT1Jze/+EWsD51czHawBEOELDSO6/wa1o0fOJm40wUfhEdvt/622Vf1dUZWB2NdK
         o4LQdKa5PkYPHBghJMsVnMFf6BacAGvwD00pmQJQzMxLFCR7KQpgDq0G7Jr4BN8LIIRC
         mD/Sqk4mg/EMYgg1Gonze8s2WWNT2AftCq3rY8roAGojCUe1H9tHW65CbmO5LuheRjTL
         0zbnw58iiD0vNB9Y2MkGno+kOTw8Kn9QiAGhFN/bi5bnh3HFHmznQAXhMHI75h7doJya
         GCmyjA80LqRFMcc+ugD53AMOcYbmzGeDtz5XC4hqer5KIWeG4j/ZvZocyhy4qBdsXYH8
         1u2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        fh=s6iYggBGHm+NFsvg9bMYKKLDaegvO+zEt8TvtadOfuc=;
        b=gE6baVTVgVbLIqypprFYBP0QgUIQasuDaZ51lYzxYZ1k6QGmqqlIyWmbjJv7zBro09
         9qLKQouJix2cYEfUaWYqycfyn3aY3vuQGOQqGTt9Qt6ZUixw8L0Iqy9CNfHJhbGB8XEu
         dH5GZ7m1WjFbnor4FnB6Luyl+IAUwK5t+qoxRgrBxYtpu6uckzIUk9MK2lVRZ+qYLRgU
         swGeD1xBFDsegA8tf4hOkoey8vi9PeCFsiDP8i7Bl4ArL8RKi6pQgmP1YuZSa12oqSwK
         1R4h4NJsN1VD19sFwXMhfkFQmh+5pSbxeQ2kVEBdyP2dCFr89forso1HBFPsdeenuMXz
         PdZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806640; x=1797411440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=PDJ0/QQFiOSB3S6EE4pgIsHSs/5kXQyHbOZUDKYflVZGY2iem1Dsg8eLJ18WBPARwL
         SWtkRFa38PwgoeEEarT7ofWoKMlDm/V7VaVV6JpkiIGwF5FBheim/BTTYzffGdGIg7TG
         a90CJKMXQduYczLxLtlGG/76ssEyrjrWez1pOgH4z36zWiCSd/1xIbBEWqw20lavZzPJ
         4fi0A6ZjOp0pH9A4vPB6KWhYR9Si1lmy6nN7gjC/Mek32SIl9KvPSFPxoeJEdAxvI9Aa
         KWZj4lLzGpOXmRKdi/Q7htQKv4LMGUllNVffSG2WQiG2cDnNhacPf/SxNSp4xlsTloBt
         c6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806640; x=1797411440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTH6sDbjOXMYJTcb4Rtfhz4xNFwFtoEun7jEz3M1Umg=;
        b=BitKVtwob7VVMjYo5KeOwiEwqsjL6L+HAIZ88kl5ftiVLMHpiGQhfGSQyYh+WSuggL
         dKFR4I5gVFOLPaSM/LLeDTz1aNNGuwbpQ9+3mDuIoUq/CcWlnmQg6jsIow9xnVA1rfiR
         0hmkQeklolcNQmrkUi288VcL7p9VSAD2f+RohmbtMyCFEWLkagePThCuT+Ou4nqTQdJo
         E4Tf/Apfyn9uSI0U5iTcmWLoCD50veALsYdZT12P76ZNiaccdqRz9PUrRb5XrYCzEItL
         wxd+GlbxwOIA5YgSCqJuxnBOV3Jfw0AlAcd7idLUi+0HK3fxvoToDF3se+/eRu6g8ovE
         wzGw==
X-Forwarded-Encrypted: i=1; AL+hErFoPuUImcc7VvCYy0WFl8bkKHlMXCaP4heWgAkhrwF7IXrj9rNoP6N7xyDkqamrO6ARqntdM55oFYwMAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZRlK31R+AM/zEN72S5IZylS6DMulZYa2EIXM9pCB8Jm6xkCpn
	t6EL4ofA99KApe0c3OJK6R6PVVqmO0L/2TKRs5BY1Ld99lm8ywkQRrWMy3rAUGfLwxhuk3dYrqy
	TMsVNSHVC/kzZj4sS6hByyXVw6RVBz+U=
X-Gm-Gg: AZFdTZd+itY4ljqDPmC3U9Vklk88ZCGjvJWBgZ7TEg3y4wwFebzLmouxSHG8zEikzk2
	xRiv0fj2a1C28CZhbk/k0RJXOPZrshHANvYwi9tec46BKvQ3GBqqhW1xdnfrMoXz83fUtL6A42o
	Gnm2TqDnSAp0miwnjcLRfFmpDNTypfe9QR9M7SLSgbI6vDdbsa/jGCIjzt5FSviIzCygEcmoYTP
	ZpuVBLWnM4JMU6CMow+cq/2kLK6Mxq4TuC3HpnhqI/RjEn6hWk+1EqcGNCi1OxmvbolrGH7GrAC
	jEobpJCjoC8O/7+GXvn8icU31a5GzP0c+4XQA74zOxSsTmpMMvNsEhvE1PPYk/vkRi1/uVDLYri
	Og+IwUjJoDwwdptbOy92wodSR4tjoWM3smLxpW/pcUGFpdJXPANsDOEOswZjRNSyCTlDYbzX35l
	saj8vcIc1KHvcCYEwaMNQusB6hNnu4jGFg3R30NGASwriovVY2pHZPeEDuszBC
X-Received: by 2002:a05:6000:1449:b0:491:a219:8506 with SMTP id
 ffacd0b85a97d-4e0484b874emr3912180f8f.48.1796806640190; Wed, 09 Dec 2026
 00:57:20 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org> <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Wed, 9 Dec 2026 08:56:53 +0000
X-Gm-Features: Aa3M54ogvs2PvSivWYQAkG7oRCzO92soFGFWV8J0ZGBH5_IC0NsTgyrBDguXJOo
Message-ID: <CA+V-a8tu-YJ8qSvzQ5p0ScS6KnZcLVzNAAoY-YXd5CW_UG0XwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document RZ/V2H
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Thank you for the patch.

On Wed, Dec 9, 2026 at 12:07=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> interface. Describe it with a SoC-specific compatible followed by the
> RZ/G3E fallback.
>
On the V2H(P) SoC the CRU IP is not identical to the IP found on
RZ/G3E. There are  fourCRU channels on V2H(P) SoC where CRU0 can be an
input to CRU1 (and CRU2 can be an input to CRU3); this configuration
is not possible on the RZ/G3E SoC. The driver for this needs to be
redesigned. This work is in the queue and should be posted soon. If
you have bandwidth for this work please let me know.

Cheers,
Prabhakar

> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..e2768609eb9b 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -25,6 +25,9 @@ properties:
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
>        - const: renesas,r9a09g047-cru        # RZ/G3E
> +      - items:
> +          - const: renesas,r9a09g057-cru    # RZ/V2H(P)
> +          - const: renesas,r9a09g047-cru
>
>    reg:
>      maxItems: 1
>
> --
> 2.56.1
>
>
