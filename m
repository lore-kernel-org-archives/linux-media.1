Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796766740;
	b=xmeNEx6bL5bkclZK7G4ykRfB44NLdUyo57eyZUojnBjOI1a+ulEZxH9Bc0QO7Re6g+py
	 YHai74G8RvSCJ+90ke9UXHfj84gpVwwR4z4fj6vIfCB8T33vCTKiVye5v43kbQK6Ceago
	 +KfCY0qgZ1eunvdnDemlCx55as7Vft25JfwZphMvLXDgeSykllfrMZhbyygvIMzA3vjFO
	 s5QuAxSecP4LQs0orrToX6/V9rxS6J6tJD/R9m+yAktY76GuW3nebdLe1yjZN2H4Fh0UK
	 1BT/igxIDDE3nj3DxKOGfi4IngpOJHnik8M7mQZPH4Lwf8NSVl6EX859jVD8dUU8HXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DiFHBNqepx8BIHAecegr4A9CQOpReEG0LgFlMj+RXi4=;
	b=YXqrcK1J9wc2GQXNs+ncOKfl1/MUbHN8WGKuKdGWV9xsusInwEHk32LtnmTwPKJtXh63
	 KOH/czZatWcQbgWMraM3e9LgHYBwwjKDSKiPn+2K5TTHJRKMlA51D1JB/BEfXjMFcw9uK
	 1i/Isukuu8TPciKqJP4SOCuL3eUDbAnYrAp5k6GkzUL49dUKLcSLM2ZZLfq4EGZwsW3ck
	 HGx4URB+bLY/jeLKooRPD+ZyqKcuSFCwXVTd7BMeB813gt2G4PrnFaEC4yTAY/2lzPuYR
	 Ymh6eYOAGr4iOfoHl+rRDBs2QVFCCUAgrYCNwbFKo6zqRic/vS65D7iUaIWbjlqMkVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS9Xtb9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07FC606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 21:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS9Xtb9+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559930c761so11234266b.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 13:52:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796766738; cv=none;
        d=google.com; s=arc-20260327;
        b=nkm8/JPbs11q1eOrtqIwfk6cQm3SefiM/z0qj4fCDXR48Z+6mSZ8rNhCTOpJYcLObu
         k+qwnoZ5e5ndEG93JF0j640tGpSDDgpJTNMvmHuK1DwAQA29iBCFNKRGZaBjOn/zPkPk
         kBeM/vmjtA9k7649KKj6k02qwnIH3OuoYNJJ9FAbbiJ/xyGu9kl1aqnCY8XRxQFI8Go9
         fhel34BPx2eSZKePT7DEiWuXDegN/E8fOzPkLfei9LayvknulTfT3ti4Lw22esxh371/
         JKQEpBVVneUve5hahMLX4MOgDUuNmlpg55HSVypyzN5YmuGKt2ye6Ac1SFG/BFtQ51Yo
         WH2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=DiFHBNqepx8BIHAecegr4A9CQOpReEG0LgFlMj+RXi4=;
        fh=lHtYWGztzbLi/9EgGFToJALsbCtw3ovLHKITmMrv1o4=;
        b=l+5t83Um7k8KgKE/jy4g70TE8SQeVCQSI6yziR6ByffkVZDWaMUWbYotIOmpQxu72F
         OimeKs3GL+HpQWu68OXzNDODuXIMsUx35Th54eKAUqE53R1RwM/bszjviCIEAD7mN1do
         20wyuzeHYoBfwcU2FfUwj7AqO/epoidoU5wPM+aqPr8XRLSAi3xEyYhrNwak01mbCGRM
         un+lbBrgRHvViPkjqPtqGNDHYV7HKeMVtRH8WTc7ze0axicyuIvcolR3FqrOlW8FMJb+
         6rGR4SBOvyILPEbFJ3wRR/2O4wqPC19e1xjFzZMvvmEJVIS1iYe7UiepHPCixQpPf4RP
         gnyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796766738; x=1797371538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DiFHBNqepx8BIHAecegr4A9CQOpReEG0LgFlMj+RXi4=;
        b=HS9Xtb9+Om5w4m+HWhKMJfPKwyTF0ijMsT0nrCne1Z7Enyv6/HADlfWZOwuvxdUhEl
         /uAjtLmVHshpsS+4/fF8vfA/0bmFKxs80RcqwwKCvgeh9cTib/9GTS+LpcZ6NjEBKUTy
         6aus0Zu/Kp+BpzrPQJYBLIoJbzJvlzo71gYEUdOATHBOVBNBisUq8X71QMm+XmLViOM0
         voXgupPZKO1PDIFSD/rJutNMsnlvzN7W4yeFOC+lPqj9c48yHUAZTnbEmrJrLiEiuo1w
         /y2g44Hw/a2pbpUuEKLApgAHx1oLJhBgMwOCzHXfnClg+eTtA0UanxGB5MybQNHtzUQw
         JDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766738; x=1797371538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DiFHBNqepx8BIHAecegr4A9CQOpReEG0LgFlMj+RXi4=;
        b=qYJbLyYnopywcXTN3gE/iVPHTR9hwcI1UEoTcRtOi2b1hmjotQjuXXDrK9ovUWRSOL
         hJx0bgv+lj6+vsbbSI09kep+h0aaWy2bbbeIjj2zH3oTWYM6AuOaogsRZIiTSHEwMi8U
         Znn4l+0qWQRy8iInU1E2aqZD+nYixsZgpzovSDwP26cQ6qjcSPMkUqg08eJpEELgMpfy
         So4VGcElw+1UXkFADGiFJ3MXW9AvfQt2+NYGBawJhXyCRvVOlIse3C+2aidBtI6hOvPT
         avCf0Qyn1nymyDfwwES7esvdfRwYSZWqfY4gAj48YGVlg2Zdn8ompIqgtEBwfyDeFOXx
         Eqxw==
X-Gm-Message-State: APuU4Z9qt+LhuxHhZq/ZunPp/giJWKzoeB73JXtfc5CoauVFPnzXf29H
	DY15QmCrcazgyXAQK1V0tHhQYov8UeBGPfDyswih+9p/jv1tufsSKsOmD79/dfM74+FopdKMqFQ
	6w/x0Zgwa5Fbt1k+PZlcwCDBjyNEVq/M=
X-Gm-Gg: AZFdTZcBNxhz8RQzvptAKak8B7O06QNIvYBw8RgQmte+PBKxP4lA/6lV2yHRsPPaoOf
	aMpoeZ0GuRA8PGuJMIUkgDjG4enZyRJpxtUl1U1jVM89R0OnR99h18UIUM4ixjGTMjTVkKmGtsc
	Tzz9yFkDDga1ezw92VQedLdjusYy6rNrMNk2F8g+1BgnwKoXt1udH2cnCodRpKNdSwzO3gnTCcA
	3ejzi6un8ozCR4RK5+aSbxmO0e50f5AEFp3MPl+IfPZbG49qWcF1ZQOcgfDuV8EBQIkbuBEWA/r
	vf7bQJgsZT5h9qKPVJNTclOTenZ9R40qRNTf+d7T3AzyUkSlaq9dSk3AxaLkAFq42ZRaIdCTCEC
	nYfIO/Iz6kxLDXpZs0y24hETw+3q7CNfVX+DH
X-Received: by 2002:a17:907:bb99:b0:c29:3c97:c994 with SMTP id
 a640c23a62f3a-c55961dfdbemr54593566b.35.1796766737870; Tue, 08 Dec 2026
 13:52:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:52:17 -0800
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
In-Reply-To: <20261120152501.82411-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me> <20261114095815.74012-3-lsa.uz@pm.me>
 <awAyiCEXYnf2TJpC@kekkonen.localdomain> <20261120152501.82411-1-lsa.uz@pm.me>
Date: Tue, 8 Dec 2026 13:52:17 -0800
X-Gm-Features: Aa3M54pAGc4CjmBoPNRlHe2Z9pDczfeu_lI4wpMCUzxxkYfVEIYJojWakH03PsA
Message-ID: <CA+7HbhLkUC4t6TEWRoXc8c5=Ljy_RGb4bvuFO1U+Rt3_m4oEHQ@mail.gmail.com>
Subject: Re: [PATCH] fixup! media: i2c: Add ST VD55G0 global shutter sensor driver
To: Sergey Lebedev <lsa.uz@pm.me>
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sergey,

I retested the standalone VD55G0 driver on my Snapdragon Surface Pro
11 (X1E80100). v5 2/6 plus your Nov 20 fixup compiled cleanly on ARM64
against the posted base 42b94ef7358f04a0ad2e3541a0db307ed39402f1. For
hardware testing I built that sensor code against my 7.3 kernel with
only the older V4L2 callback signatures adapted, and used a local
Qualcomm CAMSS Lite backport.

The board has one D-PHY lane, a 19.2 MHz input clock and a 403.2 MHz
link frequency (806.4 Mbps). The route was CSIPHY0 =E2=86=92 CSID3 =E2=86=
=92 VFE2
RDI0. I requested 60 frames at 644=C3=97604 Y10P using the diagonal test
pattern, with the illuminator off.

- First boot: probe succeeded, but STREAMON timed out with a Qualcomm
CCI master 0 queue 0 timeout and =E2=80=9Csensor reset failed -110=E2=80=9D=
.
- Follow-up boot: STREAMON succeeded both with the sensor kept powered
from probe and after a verified runtime suspend. Each run dequeued one
full frame (492864 bytes) and then timed out waiting for the next.
There was no CCI timeout or sensor-reset error on that boot.

The downstream driver previously sustained about 59 fps on the Lite
route, but it reports 402 MHz, so that is a reference, not a matched
A/B. The stall also resembles the early v1 result I reported in
October; my retest then showed that clearing ISL_ENABLE was not the
cause.

Next I plan to check whether the sensor=E2=80=99s frame counter is still
moving when the receiver stops delivering buffers. Have you seen this
one-frame behaviour with v5, or is there a newer sensor revision you=E2=80=
=99d
prefer me to test?

Thanks,
George

On Fri, 20 Nov 2026 15:25:09 +0000, Sergey Lebedev <lsa.uz@pm.me> wrote:
> Sakari's review of v5 2/6:
> - name the test patterns as the manual describes them, in the words
>   other sensor drivers use;
> - keep the auto exposure cold start in the exposure controls' current
>   values, as vd55g1 does, rather than in a copy in the driver;
> - no runtime PM reference across probe: autosuspend is set up after
>   registration, and pm_runtime_idle() ends probe;
> - in remove, set the device suspended only when it was not.
>
> Signed-off-by: Sergey Lebedev <lsa.uz@pm.me>
> ---
> Hi Sakari,
>
> The fixup for v5 2/6, as you suggested. 3/6 to 6/6 do not touch the file.
>
> - The test patterns are named after the manual's table, UM2829, in the
>   words vd55g1 and the CCS drivers use.
> - The cold start is the exposure controls' cur.val now. The first stream
>   after probe therefore starts from their defaults, 200 lines, where v5's
>   copy started from 50.
> - On the error path only pm_runtime_put_noidle() went:
>   pm_runtime_disable() and pm_runtime_set_suspended() stay, as in imx219,
>   since probe sets the device active. The autosuspend delay and
>   use_autosuspend() moved after registration too. With no reference
>   held, either call before it would suspend the sensor at once.
>
> Tested on the Surface Pro 11, on 7.4.0-rc1 with KASAN and lockdep:
> - probe powers the sensor off after registration, not before;
> - v4l2-compliance 46/46, capture at 59.14 fps;
> - in every stream the cold start registers equal the controls read
>   before it: the defaults after probe, then what the last stream left,
>   manual or auto;
> - each test pattern writes v5's PATGEN_CTRL value;
> - a failed registration, and unbind, leave the clock and supplies off
>   without a WARN.
>
> Sergey
>
> Tool use, per Documentation/process/generated-content.rst (Assisted-by
> tags in commits were dropped in 7.4-rc1):
>
> * My contributions to this series were prepared with Claude Code
>   (claude-opus-5-5); work by others in it is their own.
> * This replaces any Assisted-by tags in earlier versions.
>
>  drivers/media/i2c/vd55g0.c | 65 ++++++++++++++++----------------------
>  1 file changed, 27 insertions(+), 38 deletions(-)
>
> diff --git a/drivers/media/i2c/vd55g0.c b/drivers/media/i2c/vd55g0.c
> index 99bfb05225d..dc1cf48bee6 100644
> --- a/drivers/media/i2c/vd55g0.c
> +++ b/drivers/media/i2c/vd55g0.c
> @@ -726,13 +726,13 @@ static const struct vd55g0_patch vd55g0_patch_cut2 =
=3D {
>
>  static const char * const vd55g0_test_pattern_menu[] =3D {
>  	"Disabled",
> -	"Solid",
> -	"Colorbar",
> -	"Gradbar",
> -	"Hgrey",
> -	"Vgrey",
> -	"Dgrey",
> -	"PN28",
> +	"Solid Colour",
> +	"Vertical Colour Bars",
> +	"Colour Bars With Fade to Grey",
> +	"Horizontal Grey Scale",
> +	"Vertical Grey Scale",
> +	"Diagonal Grey Scale",
> +	"Pseudo-random Noise (PN28)",
>  };
>
>  static const s64 vd55g0_ev_bias_menu[] =3D {
> @@ -863,12 +863,6 @@ struct vd55g0_dev {
>  		struct v4l2_ctrl *dgain_ctrl;
>  	};
>  	struct v4l2_ctrl *ae_lock_ctrl;
> -	/* What the last stream applied, for the next one to start from */
> -	struct {
> -		u16 expo;
> -		u16 digital_gain;
> -		u8 analog_gain;
> -	} cold_start;
>  };
>
>  static inline struct vd55g0_dev *to_vd55g0_dev(struct v4l2_subdev *sd)
> @@ -1161,16 +1155,20 @@ vd55g0_try_fmt(struct v4l2_mbus_framefmt *fmt)
>  	return mode;
>  }
>
> +/* The auto exposure starts from the exposure controls' current values *=
/
>  static int vd55g0_apply_cold_start(struct vd55g0_dev *sensor)
>  {
> +	/* A range change under auto exposure did not clamp it */
> +	u32 expo =3D min_t(s64, sensor->expo_ctrl->cur.val,
> +			 sensor->expo_ctrl->maximum);
>  	int ret =3D 0;
>
> -	vd55g0_write(sensor, VD55G0_REG_AE_COLDSTART_COARSE_EXPOSURE,
> -		     sensor->cold_start.expo, &ret);
> +	vd55g0_write(sensor, VD55G0_REG_AE_COLDSTART_COARSE_EXPOSURE, expo,
> +		     &ret);
>  	vd55g0_write(sensor, VD55G0_REG_AE_COLDSTART_ANALOG_GAIN,
> -		     sensor->cold_start.analog_gain, &ret);
> +		     sensor->again_ctrl->cur.val, &ret);
>  	vd55g0_write(sensor, VD55G0_REG_AE_COLDSTART_DIGITAL_GAIN,
> -		     sensor->cold_start.digital_gain, &ret);
> +		     sensor->dgain_ctrl->cur.val, &ret);
>
>  	return ret;
>  }
> @@ -1288,11 +1286,12 @@ static void vd55g0_save_exposure(struct vd55g0_de=
v *sensor)
>  	/* On a read error, keep what the previous stream left */
>  	if (!vd55g0_read(sensor, VD55G0_REG_APPLIED_COARSE_EXPOSURE, &val,
>  			 NULL))
> -		sensor->cold_start.expo =3D val;
> +		sensor->expo_ctrl->cur.val =3D min_t(u64, val,
> +						   sensor->expo_ctrl->maximum);
>  	if (!vd55g0_read(sensor, VD55G0_REG_APPLIED_DIGITAL_GAIN, &val, NULL))
> -		sensor->cold_start.digital_gain =3D val;
> +		sensor->dgain_ctrl->cur.val =3D val;
>  	if (!vd55g0_read(sensor, VD55G0_REG_APPLIED_ANALOG_GAIN, &val, NULL))
> -		sensor->cold_start.analog_gain =3D val;
> +		sensor->again_ctrl->cur.val =3D val;
>  }
>
>  static void vd55g0_stream_disable(struct vd55g0_dev *sensor)
> @@ -1693,14 +1692,9 @@ static int vd55g0_g_volatile_ctrl(struct v4l2_ctrl=
 *ctrl)
>  	u64 expo, again, dgain;
>  	int ret =3D 0;
>
> -	/* Unpowered: the last stream's values, the next one's start */
> -	if (!pm_runtime_get_if_in_use(dev)) {
> -		sensor->expo_ctrl->val =3D min_t(u32, sensor->cold_start.expo,
> -					       sensor->expo_ctrl->maximum);
> -		sensor->again_ctrl->val =3D sensor->cold_start.analog_gain;
> -		sensor->dgain_ctrl->val =3D sensor->cold_start.digital_gain;
> +	/* Unpowered: the current values, which the last stream left */
> +	if (!pm_runtime_get_if_in_use(dev))
>  		return 0;
> -	}
>
>  	vd55g0_read(sensor, VD55G0_REG_APPLIED_COARSE_EXPOSURE, &expo, &ret);
>  	vd55g0_read(sensor, VD55G0_REG_APPLIED_ANALOG_GAIN, &again, &ret);
> @@ -2066,9 +2060,6 @@ static int vd55g0_probe(struct i2c_client *client)
>  	if (IS_ERR(sensor->regmap))
>  		return dev_err_probe(&client->dev, PTR_ERR(sensor->regmap),
>  				     "failed to init CCI\n");
> -	sensor->cold_start.expo =3D 0x32;
> -	sensor->cold_start.digital_gain =3D 256;
> -	sensor->cold_start.analog_gain =3D 0;
>
>  	handle =3D fwnode_graph_get_endpoint_by_id(dev_fwnode(dev), 0, 0, 0);
>
> @@ -2140,12 +2131,8 @@ static int vd55g0_probe(struct i2c_client *client)
>  		goto error_media_entity;
>  	}
>
> -	/* Held until registered, so that runtime PM cannot power it down */
>  	pm_runtime_set_active(dev);
> -	pm_runtime_get_noresume(dev);
>  	pm_runtime_enable(dev);
> -	pm_runtime_set_autosuspend_delay(dev, 1000);
> -	pm_runtime_use_autosuspend(dev);
>
>  	ret =3D v4l2_async_register_subdev_sensor(&sensor->sd);
>  	if (ret) {
> @@ -2153,7 +2140,9 @@ static int vd55g0_probe(struct i2c_client *client)
>  		goto error_pm_runtime;
>  	}
>
> -	pm_runtime_put_autosuspend(dev);
> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_idle(dev);
>
>  	dev_dbg(&client->dev, "vd55g0 probe successfully\n");
>
> @@ -2167,7 +2156,6 @@ static int vd55g0_probe(struct i2c_client *client)
>  error_pm_runtime:
>  	pm_runtime_disable(dev);
>  	pm_runtime_set_suspended(dev);
> -	pm_runtime_put_noidle(dev);
>  	v4l2_subdev_cleanup(&sensor->sd);
>  error_media_entity:
>  	media_entity_cleanup(&sensor->sd.entity);
> @@ -2190,9 +2178,10 @@ static void vd55g0_remove(struct i2c_client *clien=
t)
>  	v4l2_ctrl_handler_free(sensor->sd.ctrl_handler);
>
>  	pm_runtime_disable(&client->dev);
> -	if (!pm_runtime_status_suspended(&client->dev))
> +	if (!pm_runtime_status_suspended(&client->dev)) {
>  		vd55g0_power_off(&client->dev);
> -	pm_runtime_set_suspended(&client->dev);
> +		pm_runtime_set_suspended(&client->dev);
> +	}
>  }
>
>  static const struct of_device_id vd55g0_dt_ids[] =3D {
> --
> 2.54.0
