Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343822;
	b=ETgSAPP1gWeLS0RvjyAjoClUq5KSBrQyZaNUE/pp+bGmBGWtL4O83lzMfMPDB7/CvxeC
	 FjMgVT1XnZlCKDzmaEaNSHYPdQOwWk7bwVDq+PgH8ZX0OFCklqIMUk8UU7KGgFLnSqwzr
	 ceSh4dS+CxwsubYuobt++ST46WZV8BjSdc0VKMupQm3673ys0lj26+BR3MAw/heaB5wWL
	 m5SV4b4u3IuAV0IMBjr8PNS25oTxutP6ZIAXoYzOY0k5+3YYk1riWlyvB0r6bcW2WoziD
	 PA+7roAyeB5+1nXjoq4kHtoFHTYKCNg9SpHBysrULdUlxz9CJOZ8rjokX1NdrW/dI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343822;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2jAK0iT6w160+2s4WUZxrY9F5BTYNmJn6Z4t/s0h5Fk=;
	b=YuJbRDk8j4eCRXmFmbEr6LAqvpP0pRS5xxUuyxElbVksowv5yBJuzUJjaRZDtWeGYMxL
	 iPRnVhrwp8ofCFv7XaHoXRzzRhOO3pgMpj9hfnNoK9mS6U9Wl8s1v9Rfc30+hMHuxn/+c
	 bvPKDsd7Y1baTyUMO+DIS/30euKwmAdJ7qMspjmc2kzggR3ihVsttXYwjjDeFrRAdvvVb
	 CETy03Eg3U1O/Y+rmiKm6yA1di2Ouq0SFKEtFfCuZEDNQkii6yNwMddvk+1QBATu9cnOm
	 iesB1xtkV9+4GZbFTCosCGKSYUKQpqNxLwMZJVrt/zYTC4BVmH3O3LmYnXkdZXw2Ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dqe5TI5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EAD606A322;
	Fri,  4 Dec 2026 00:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dqe5TI5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11481F000C2;
	Fri,  4 Dec 2026 00:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343822;
	bh=2jAK0iT6w160+2s4WUZxrY9F5BTYNmJn6Z4t/s0h5Fk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dqe5TI5W65qb3fE5ck3rcfv5nRZCbFNN2+rB8wTZTCoOd7FD1IdIcg5FAojhETsmH
	 aoT8DYL0CY+caTRx86ssMIoJ0pz/BMaiXy/tGOfQZM3aFWUGFeEvd6C7nLfjYJfaP7
	 sLyjEYAxojV0uvXUfmE8QpM+HGIptqGJM9KxWAexmQQTT35irZyn7SBoblZKPxIZQ+
	 L0fnnVvMLkIEOk5IKjSG0LRApFmycvUBZTvaU1t/iBFWlClclBCbM8m1G1wCL1q5tb
	 n9Gfv0ZAdwxwHY0qCT3OZ7zU4rqJBmu0mY/0DewEfLpjcrD1Fj4eWwvSkpILwVEPYY
	 DUPwchjVK+SFA==
Date: Thu, 3 Dec 2026 18:23:40 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org, mchehab@kernel.org,
	krzk+dt@kernel.org, sakari.ailus@linux.intel.com,
	chernyav.a@gmail.com, hikmahgumelar@gmail.com,
	linux-media@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image
 sensor
Message-ID: <179634381933.1919526.15267472527612853578.robh@kernel.org>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
 <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201110235.3327189-2-huynhtuankiet33@gmail.com>


On Tue, 01 Dec 2026 18:02:34 +0700, Tuan Kiet Huynh wrote:
> From: Andrii Cherniavskyi <chernyav.a@gmail.com>
> 
> Add Device Tree bindings for the Samsung S5K5E8 5MP RAW10 CMOS image
> sensor, including required regulators, optional reset/powerdown GPIOs,
> and 2-lane MIPI CSI-2 endpoint properties.
> 
> Signed-off-by: Andrii Cherniavskyi <chernyav.a@gmail.com>
> Co-developed-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> Signed-off-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> ---
>  .../bindings/media/i2c/samsung,s5k5e8.yaml    | 109 ++++++++++++++++++
>  MAINTAINERS                                   |   8 ++
>  2 files changed, 117 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

