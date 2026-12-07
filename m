Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670428;
	b=TJ0N9AXK5sciBtXNPJ67SinUu77BL9df/z2JDV0JNnzn3ouJQkMtm3FC8LG+bNPSZ3gC
	 cJW6e9tZ7UbCg963GLbZxGisOsuaJWDZWbF1A9tVBry2nsZ3tLLggGsZlb07DQuGWy51q
	 O4NexTEFs5E9RBJgAL/1dH7UjUWpL42OJ1WmXDOKnCai+DGnYbJ0wJmGlnn0Z1b8FYT6A
	 X/fqjaXOLOvHYQRuaUha1iuP1Vd2xXQugdAqZT9C6F/RC/xE+mLdYNnbe2F4ucavg6pZD
	 +GB2jdBUyEbUWo9/FGEj7fGMy6ee1dRgizOyKHlSD+eVp2aO3rVt5r+BiMK/qjE5y8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
	b=R6L9413vQyG6OdrYtoqAXzW9q14LOH9vDN8XSOd4/qIjxrQMPQspHFZ2f+XdNwTm7c1Q
	 5AMa8IGq/YdoPmlDYAf8oVLyJuxzUZVTmm6UhCoZV61vmrCtxGW3VmpbnH7hoqqVrOTl+
	 /RNWsBBEkoj2kpO7Kwa5+3eGb6I5lpBVp2oQy0t21VZ5PoWOc3PXMRzfYx5Ne2F4tfenT
	 ZpoGQnQvdivd6iDZHnHdff48n5px8gjV5jnKnVIlymE/pJATjMhSHwq2RMPfrJF9KSt9M
	 swL5BZ28DXCRqswrqPMYEux+2ki7QIx036QILQRMQ6/7C3VuxY/2SxpVoXws3EXxolg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8547606A334
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8547606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8149836eec.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
        d=google.com; s=arc-20260327;
        b=nuladewLYj2iLPLEm6/KllTjGCjJGhsJL//0pfoYkd3wwUa9LZB4SDiwwjeWrOfntE
         Eoj7+HAAawucYEjMwYBbSkUPpsU80/Gs/uf5PExiaj0ttU/Iwkxo3jBY6squVdERBGEl
         4zd49ELwN8bLHXDZegT6M5QiDYNJmCf/Xo8rT3kBlLcLhI86KLAtoVZGpsVXt/YL/6dz
         pPnQMZa7+9TtEF+srZ3e+9E/yCmHhyjGQ3NLtj3RA7nC2nenIdudFoEoYfjCFjil7GnD
         /IqNFYCoigJBHiABh7FSpkRo04x3xIlWckCV/jcyyCZGqlh7vrZ/xcexdJIEG9eGdNDx
         JOjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        fh=RsxsjGLLA8v6Ih7IK/QZ6SxyPoBR4qA6CVFv5okwNmQ=;
        b=iAZz10yhV3aZd2i+3qwjdi2+LzzTwqqWjf3LZV2bHNHq5nOUlMeMKRV6zg6as/N+jI
         6mPQqfprFeJmECbl7f8ECy3oGtUJphb2acXpQo9RhNmuL2yR8qB+p72wBzGlKuWBvs0G
         nlmy58pP2x6cuXS3f/p9PtcB1ou+HPefKcggFBaMvVoKHqGELQisKxcIckwhuK5b1KoI
         NcWWIxGgYy/mM/ywPg8UvqO/NUSPuFSQ2bPBDbyU4Oi2+gnz8WVTz/MPG/F/AxNg4WZU
         k8c/vW+4sBrZvec8JTZI10aza2n1dIuO9V20bwIUNggihcmspx5aI4ydzinvQiRmESNK
         6fVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=ZfOp4T0Hgi3/t8eJhShlWzwh9asvK5UzbvzIXMzdwgmI0SaH+1aiW/zbs700BLG0d7
         0YBm6YbDKO/5a3jjMeHJ11BBJbHk/rsxYgULPMTyfSgqnbbzTuVtWUyCyLB3o4m5hJd2
         gbPQhVXtjj7mGEZc1Gz5thXqBs4T9aiZZnWi8xjUDdix686NSYGUtVMkmEJBcJQxDFHh
         G+6LaMGUaqbbpnLZk74g+9Cv95PkX5CtJ9xw/UvEMC1It8i2YySQ5+wAeWpgZgfqr6wh
         xcc9uWE4vE92WSrESclHcFOlXGhgUCDaz17+HmMUQz2bcay0eHXNbnE4hLhM1LWLBZLz
         xbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670427; x=1797275227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=XF+ySF48Sm3u65ep3wLkUBZ57CLz4cfTqIy222WOzaJAD1FBHmCALKHHFzDG3t7zD3
         ckgLbaXgOGFqN3u58mlrebnOeGRfu77uvFmPKx7lBgP+Q6iDOCOLy9OrUbNI26/zqwvZ
         A2b60UR3RzP/KsLfNQ0XxkLUMJQMIbZHKq0iWOLjWarUsaNf67862JMNejnfI/7fwS7K
         zl39pzeAwphPDjHKcketNBv0wCXk1YwTlyQTqZiev9Y8Mkd6+rnkn7RKunzp4oWeE/mK
         xSfvDv2vM7ieUkBdYzjnq7/Wm8+Sq/ipgwOaS/6rjfDdoNgs5/UcWLvtBz2F16Q1QDAB
         6R1g==
X-Forwarded-Encrypted: i=1; AL+hErEh+pfab4LIfHGm6VAzfgvNkz4Ou+5FIYaWEAgE7XqyUgBArLlxk58UZml6HB82972xY6cuduyFOS0lIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dl7koDdQmS8cjXEQdzkFTnkp8HcSFRcbfs0CpwhdWeYETFcW5
	lMujmGmtcTKdnJNhLqtIraK6Q5GGt7ygpqgSCNopCpvxwVYbXGAAhIs6f2CbzMnppC/fAvXQCcU
	gQcavHLWY1m8MuJe1B/otaQtS5fPyq0w=
X-Gm-Gg: AZFdTZdo/iEgllP7RFFzgY0OvOZqAwAK1nju/ELziuijaWUuxOlm46xzvDIbi4Kp6WK
	CVWpS3pbj/KuEwx5XEc/MmrB9Cs165ZeefXoopU/RLG59bTL38oh0/IUV7QHOSpP5tGVNaAKmYT
	a63cz3h2Dkaf59UrQN0Sp3S3MqEdRgybKsorueqM1mgdZbiR3P1q2LSqEciDnrxzlkVy7cwsc5S
	7p0XzsvG4uAB4x6X7ptuOPkCGWDAm5TqZ44QyfSkyCUzQWJ6ag34oyesVGeusyVsyYrQNcZngej
	KZN2TyBoYs3daeJi+MrbF/VBwC3mJ15JFdAHh44plMlvP8O6XSrAnbRJFrcGE7C9udkys2P0XVi
	VRzUAlWGu3W3CNIKEeNwzImsL2kjz3T49uoNAQiETu6rkZ1FOUwx0edG5EU4S7W3XI2Ry+1cdA4
	iFxMwp4eVeOg6XvsW25eiGK3sqJre0TA==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com> <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
