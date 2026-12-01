Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159416;
	b=Ds63Ziy+Iko5LiYuJIraeVc/FUMp3poAzRSVXDzlOnLwYkCIo285aMNNxPBY6YThBQ+7
	 Ob9uuQ2yCSI90xjz1Z4YN0ovIxw+g1Pg4zcGGYMLMwG5B7MYrECvO2yAtLrjyOueQrTqf
	 6iq+YqdQbCUdj86gOGTA5eyALd/5RRMcghb87D3ZbV/UtT+hRKHJm6l24WEjqM6JoUJ8x
	 53PPDk1QKS3OzouDCucesbieH34J+3CZf468GG6pv57gFSYL/RglR9HYVrstwb6S8MfT2
	 wBllCHvHr/sFDPETn7/uQIlexbsgyertmfjdHdWvuyZO0HkUEN9hXSql4ZgajOZi9Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rWpZ/1AOW7KYGABQP0+CaiNXf7Z0tN5u2xFLWgUcUmo=;
	b=FTig9Nvfv1QmAmavQtmXEqNJYb7S5IEMmvPE/saEDSx/kDSU5yJnBuWl7xQmYWtlwrZl
	 WAyLAEV2By9foJPob2MXkBVuCT5ryBlUC6bVyLN5O31zD2ouqFZEYP6ZOrDAPo+aFV1Mq
	 DzIRvSNbFeA0qzErzFRwL6NC+AY3XqdX/2cZtTgbmhePpD3iFeFVdlo811bzVeudO7NDB
	 U44rx9Pav8/spgL9bR7JHwQWQF099ZXqJFhtb7NXyYPw+9MTJxH1wVTYdNairEsyoM5ma
	 Z9Memivy1EUJNcVR5BQas9/gVefrNAIeWzAz4DNmWB36E6h0ycmOt384hEVpvPGWJFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UcdU+1rO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F4C606A334
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 21:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F4C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UcdU+1rO
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so3075ad.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 13:10:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159415; cv=none;
        d=google.com; s=arc-20260327;
        b=DsFkHdKNTY65lgdbjqwJeZlxPtCUf6fzAIFqspi3r3O8L373DToOStoUMeP0Vn+A44
         FxU4Kd4EEZIAJsqDSNXQb8BTfxGSukzjbgMwaFxQ1xhA3kRy2vZFqUaP1dnDdaJ+75Xa
         aGej26lKpdJc9piJDuwxwa6D3qksoaaS1p1kUlHOCFUh5fZAqQfNzitMR0sjza3vu7L3
         SyWlhKKoJ4kMxmKhwvaBSocSlRMCXxPBNBhi4KmP0DgGXTqZ8PlhaZ6D9u6UVNkQTb/Y
         VC/qzAeFgzsVitwbz5Ff6uL/knqzMqLpf2AMPuC16/on/VMaDzM+TxjcVRwjGOYCT+gL
         xKZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rWpZ/1AOW7KYGABQP0+CaiNXf7Z0tN5u2xFLWgUcUmo=;
        fh=b9xnAV/TL4uS1p6CA3GIab0RmD+0UZpk5QwUJXAJ0GA=;
        b=bsdvcJD4L8eCuLVvlfwe8h/eSqww+i6p1AaAnR5DTJB9ywdqtWV3Y834C3w8Cn6wHH
         i8eOX4ttsG/1tEiF+wiNoKptT7ITFbTorhp2o43o5lUIQ+mJ8bfHYst06qp90FwznV7I
         xUC7gPbX7iufjL5vN0Hdl2Jrngze9rPBndJ+f2HXFpmOLnyNbhfFFOoKgS7xAYFZ+ES8
         uRQaADOa7wLcXbEkBC+wmqoDDdoOntd2VhmOIX30OHQzHtdCsX6CFYiXbpN5EpZRSRwW
         dq8PRkPnyNaG/RZyeDedXwcfuZIwW46helPtHGzFHV9IRV0OjTIoQxOFAM0jb93QeKHz
         Lp3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796159415; x=1796764215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWpZ/1AOW7KYGABQP0+CaiNXf7Z0tN5u2xFLWgUcUmo=;
        b=UcdU+1rOBICrqg3BtA+l+dMk0CJsZ00RyjRzDioi8HGFlpsi9Z5SdXX2N5F9scM6Rx
         YP0kDzAm0/taGFncP5IYnNVlG/5LbKjB6PEuyiCpJG0vKPMU/xNZwypkK7sQ7vrEf9ir
         4FogFgukpeDfVP3L052PBnK/GY8j0VGnBdv8RfOtm+VqxWRhswAQ7HLqU0AR37uIlRFV
         3cowzOEpxxUz4xvBtr3eWfgvy4ZreSdQZjTDmQltFI58uIKcjZ0SSnGBlCaCezRlWIcy
         MD3nABTzZ5VEjmWfPxbSOL1YsmADECHzsWDPKrvYt1FKjAAmoylKDBKe+AoU5KsMHRzx
         Dj7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159415; x=1796764215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWpZ/1AOW7KYGABQP0+CaiNXf7Z0tN5u2xFLWgUcUmo=;
        b=VXnNy4UZBzdqmXSNOUKvoi6OsoOIKYiyfacm6Y6qOPiDxd+s463HMqzr5vJ4jkrtJ/
         eXkFA+9elC4rbCqOwh9btnud3c2n3J1zSwOkNFh4n9/FcZWiGABP/DiOYiQ+BxuOgnbo
         jNPXkL5e05CGW4Au12folBUUnbmpdPqDJJUoJQvZ+R+fpir6nD8/3rN7TQMQC/CwkyPT
         9fEKbV1aIwebznFtCMEpDBbWZfQdm0qjFaPt4zd4gVNE32FDhxNUvSMlW8CSe+09an31
         JF9hSXrpvazbWBRwhUAcLluN4c5OakJu3rIw3G+Q3o7m56Z89yWz/a0WlPsM1Ays16zY
         zowQ==
X-Gm-Message-State: APuU4Z+7g+V9LNkb1n/88Lr2wRh2wCtNuZjZgFljPykq+GAWaYFgxgeE
	G8Jhw6cKH5Zll4yf11/CTGdfyLLwiP+GDydKBn9YW+IZ5oQz2zd0ppMnArA9d6LDOjoQO4aAPxQ
	ZaVwAHrWwfuNCpOP05BXjANXqujvadpNtwnuj9LHClYYEcD8d3EUPLCg=
X-Gm-Gg: AZFdTZeQrha13ZWXLpXNEob1gOYu0/JYdYxnC8oOLYTEo9FWHYXM9FYaPiDd1EjC9LI
	G+xK7iGcW9tRtCvAWwnJhBzbfmJ+a2L762iGJL4G2hHMU8hrxByLgYTUo/56wHRGMWQNWtVc2Zm
	jMXc1yfCgOPSF49KVwGeDPiMaW3OyYcEi1SI/mkNmI1PrnAqZFIe2qac3/j9N4rToO6Xw+OjJwH
	3mC70nTGH7ai4BC3uOx2mszVo2c/i62jBhmOFvVZwyrdzAnmYTy50TprrkR8INQyPtT8KcRWKTg
	ocFNCzTOWlJI0DXXG39/3q6BQbZDLkCiShGjN2g7RztQolpA5OL1AlOxPeqeTOUSGve6sul/pT5
	JBm6kfp5wv9Cm6kPKQXKFldD12FpoS/NDty5+tEdJwH4Fy+ZuS/PBb37LIc7HeTFE7w==
X-Received: by 2002:a17:902:8641:b0:2e6:d25:d874 with SMTP id
 d9443c01a7336-2f1782eefaemr141375ad.10.1796159414576; Tue, 01 Dec 2026
 13:10:14 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201192957.790894-1-briandaniels@google.com> <6b0f2dd7.af12d3bd.2ac852.b195@mx.google.com>
In-Reply-To: <6b0f2dd7.af12d3bd.2ac852.b195@mx.google.com>
From: Brian Daniels <briandaniels@google.com>
Date: Tue, 1 Dec 2026 16:10:03 -0500
X-Gm-Features: Aa3M54r_yh29xLnBKKYdy6aE0NXIs4lS8Yr1EpEtcCeuIa8lt05YoeHrtsyb8zU
Message-ID: <CAD4i_GQ=m1vkLk3sar7B2PqjJ2utEtaUX6Z_WWg=T=m6kQAOKw@mail.gmail.com>
Subject: Re: [v13,0/6] media: add virtio-media driver
To: linux-media@vger.kernel.org
Cc: Linux Media CI <media-ci@linuxtv.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Note that the above warnings are expected (I get them locally too). I
believe these are false positives.


On Tue, Dec 1, 2026 at 3:28=E2=80=AFPM Patchwork Integration
<patchwork@media-ci.org> wrote:
>
> Dear Brian Daniels:
>
> Thanks for your patches! Unfortunately the Media CI robot detected some
> issues:
>
> # Test doc:test-kernel-doc
>
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/xnr/xnr_3.0/ia_css=
_xnr3_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/ipu2_io_ls/yuv444_=
io_ls/ia_css_yuv444_io_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/ipu2_io_ls/yuv444_=
io_ls/ia_css_yuv444_io.host.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/ipu2_io_ls/yuv444_=
io_ls/ia_css_yuv444_io_param.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/ipu2_io_ls/common/=
ia_css_common_io_param.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/ipu2_io_ls/common/=
ia_css_common_io_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/tnr/tnr3/ia_css_tn=
r3_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/eed1_8/ia_css_eed1=
_8_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/conversion/convers=
ion_1.0/ia_css_conversion_types.h
> Ignoring drivers/staging/media/atomisp/pci/isp/kernels/hdr/ia_css_hdr_typ=
es.h
> Ignoring drivers/staging/media/atomisp/pci/css_2401_system/pixelgen_globa=
l.h
> Ignoring drivers/staging/media/atomisp/pci/css_2401_system/host/isys_irq_=
private.h
> Ignoring drivers/staging/media/atomisp/pci/css_2401_system/host/isys_stre=
am2mmio_private.h
> Ignoring drivers/staging/media/atomisp/pci/css_2401_system/host/pixelgen_=
private.h
> Ignoring drivers/staging/media/atomisp/pci/css_2401_system/host/csi_rx_pr=
ivate.h
> Ignoring drivers/staging/media/atomisp/pci/ia_css_prbs.h
> Ignoring drivers/staging/media/atomisp/pci/ia_css_host_data.h
> Ignoring drivers/staging/media/atomisp/pci/camera/util/interface/ia_css_u=
til.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/isys/interface/ia_css_=
isys.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/rmgr/interface/ia_css_=
rmgr_vbuf.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/rmgr/interface/ia_css_=
rmgr.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/tagger/interface/ia_cs=
s_tagger_common.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/eventq/interface/ia_cs=
s_eventq.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/debug/interface/ia_css=
_debug_pipe.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/debug/interface/ia_css=
_debug.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/isp_param/interface/ia=
_css_isp_param_types.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/binary/interface/ia_cs=
s_binary.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/pipeline/interface/ia_=
css_pipeline.h
> Ignoring drivers/staging/media/atomisp/pci/runtime/bufq/interface/ia_css_=
bufq.h
> Ignoring drivers/staging/media/atomisp/pci/base/circbuf/interface/ia_css_=
circbuf_desc.h
> Ignoring drivers/staging/media/atomisp/pci/base/circbuf/interface/ia_css_=
circbuf_comm.h
> Ignoring drivers/staging/media/atomisp/pci/base/circbuf/interface/ia_css_=
circbuf.h
> Ignoring drivers/staging/media/atomisp/pci/ia_css_frame_public.h
> Ignoring drivers/staging/media/atomisp/pci/hive_isp_css_common/timed_ctrl=
_global.h
> Ignoring drivers/staging/media/atomisp/pci/ia_css_stream.h
> Ignoring drivers/staging/media/atomisp/pci/ia_css_pipe_public.h
> Warning: drivers/media/virtio/session.h:114 struct member '__dma_from_dev=
ice_group_begin(' not described in 'virtio_media_session'
> Warning: drivers/media/virtio/session.h:114 struct member '__dma_from_dev=
ice_group_end(' not described in 'virtio_media_session'
> Warning: drivers/media/virtio/session.h:114 struct member '__dma_from_dev=
ice_group_begin(' not described in 'virtio_media_session'
> Warning: drivers/media/virtio/session.h:114 struct member '__dma_from_dev=
ice_group_end(' not described in 'virtio_media_session'
> Warning: drivers/media/virtio/virtio_media.h:72 struct member '__dma_from=
_device_group_begin(' not described in 'virtio_media'
> Warning: drivers/media/virtio/virtio_media.h:72 struct member '__dma_from=
_device_group_end(' not described in 'virtio_media'
> Warning: drivers/media/virtio/virtio_media.h:72 struct member '__dma_from=
_device_group_begin(' not described in 'virtio_media'
> Warning: drivers/media/virtio/virtio_media.h:72 struct member '__dma_from=
_device_group_end(' not described in 'virtio_media'
>
> # Test checkpatch:./0002-media-virtio-Add-V4L2-ioctl-forwarding-infrastru=
ctur.patch checkpatch
> WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
> #51:
> new file mode 100644
>
> CHECK: Macro argument 'payload_t' may be better as '(payload_t)' to avoid=
 precedence issues
> #751: FILE: drivers/media/virtio/virtio_media_ioctls.c:222:
> +#define SIMPLE_WR_IOCTL(name, ioctl, payload_t)                       \
> +static int virtio_media_##name(struct file *file, void *fh,   \
> +       payload_t *payload)            \
> +{                                                             \
> +struct v4l2_fh *vfh =3D file_to_v4l2_fh(file);          \
> +return virtio_media_send_wr_ioctl(vfh, ioctl, payload,\
> +  sizeof(*payload),   \
> +  sizeof(*payload));  \
> +}
>
> CHECK: Macro argument 'payload_t' may be better as '(payload_t)' to avoid=
 precedence issues
> #760: FILE: drivers/media/virtio/virtio_media_ioctls.c:231:
> +#define SIMPLE_R_IOCTL(name, ioctl, payload_t)                       \
> +static int virtio_media_##name(struct file *file, void *fh,  \
> +       payload_t *payload)           \
> +{                                                            \
> +struct v4l2_fh *vfh =3D file_to_v4l2_fh(file);         \
> +return virtio_media_send_r_ioctl(vfh, ioctl, payload,\
> + sizeof(*payload));  \
> +}
>
> CHECK: Macro argument 'payload_t' may be better as '(payload_t)' to avoid=
 precedence issues
> #768: FILE: drivers/media/virtio/virtio_media_ioctls.c:239:
> +#define SIMPLE_W_IOCTL(name, ioctl, payload_t)                       \
> +static int virtio_media_##name(struct file *file, void *fh,  \
> +       payload_t *payload)           \
> +{                                                            \
> +struct v4l2_fh *vfh =3D file_to_v4l2_fh(file);         \
> +return virtio_media_send_w_ioctl(vfh, ioctl, payload,\
> + sizeof(*payload));  \
> +}
>
> total: 0 errors, 1 warnings, 3 checks, 1101 lines checked
>
>
>
> Please fix your series, and upload a new version. If you have a patchwork
> account, do not forget to mark the current series as Superseded.
>
> For more details, check the full report at:
> https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/117840=
948/artifacts/report.htm .
>
>
>
> Best regards, and Happy Hacking!
> Media CI robot on behalf of the linux-media community.
>
> ---
> Check the latest rules for contributing your patches at:
> https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html
>
> If you believe that the CI is wrong, kindly open an issue at
> https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
> to this message.
>
