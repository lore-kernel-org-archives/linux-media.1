Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037866;
	b=YRUyOiAALgiN8qpyIoUgaciuJWLCOb/8A070DNc5Jjkfk5Jqi9rHtQfqFjf7KGXBUpE8
	 GIxeogshEswSc3T5UH1/eaFPwYzXxtZKZEwbjIdcIgSutAUJZrcQKF6RMr6jpgLS12pnm
	 GRN4gtghn+uL7G0NBCPldSQHzgH51pmEBpnC+AHSqIbqAPAJKIM4aCtVuFHTTQNS2JXNs
	 6bRLZWl8meUcrgiWUHvMySBkEJKL4oByQNty8ZPbvhDFWahQL5Xju5bnQvTDMpVr66x/u
	 /vYDzBE2HeY1cOPEj9U414/l7AZNywv2zNNx0ab2iKoXsklOBNLCNHHRylI/fwklIhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
	b=TMdYAa/4gTDZBnYcv6wD19d+EXw2771WbqfK9Hntog+EWQ+pNsa6kEXxJpXiOzbSmJRa
	 MZVs/XRSR90bPo6mKseDMspHY00PxCLjI+4SMn/s32hRLUxen2ZQjFTiYxWLrZDS7BwPl
	 Q1IJPCHxkIFb97E0WpNdTAdCENJNPXpeDeVIt80Suz7Ot0+HZWCQ69u+A6CJzOE+9+rsY
	 Fw8rekVymhf2F+46AC973wPminBSnanMwFAVZsss415hlPvQFF8cpbOcaz3YZPtaBIjC8
	 w2qFTei043T7iyxCQcl9n4Rv+v7wjWk+U6QhSxYGUFI06ZVTzQ0ecUPxvjSKrA6nBXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66267606A31F
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66267606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT1eWLmt
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55abbe80d3so298186466b.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 06:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037865; cv=none;
        d=google.com; s=arc-20260327;
        b=P9jqp+X02SkQMk7cqvUB1SKyzQBAOj6XCvzv9YaCLFHmjrSAR2O367yoeC32n2vbro
         rjlr6dtHQKtB4LkSnyDBFzSu/HK3h+W8UkunPEmgwrxUA07Y1rfuRYxZkRM3+NZ3T6bp
         HCcEU0R6RdyWkexYm4H5/JyogsCeuzyjfWD9dw/HLJEwhmHBBJdErFk10wM5h0Yiq9xD
         Pfoh1yao75/iC9WSwT7stKme8A9n2JUCMsk7yQj3QETrGGfs5QayvE7/uQ41xTqV74Hs
         2CRhxKZcMbR5EqakjZheU9g43Pl2+kExUPQirrr3BcE8oK7t8BAr9mIKWgGCE3qxBHlj
         ugSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        fh=SBDSeS/ZuO80lxRWMl9PSI7cKXHsRLQc7+ejUxm38hE=;
        b=pyWUFdjw51SBhzMzpzg5kzP+M6vKJ7mpnaw3QpmyYT+F/xifKaggLEd55Rm2aVH3dH
         rpflyw7TgaeMRltg3jubUD8lFaEzUsiC3iZT7J9Rn3uKzGZiN1RfCjBnlq3VAazwOCAD
         PEGcuuo/lSZdwIgNoX5csT9W0trTDQ/4OYGEtelQSfBMiPVc4/yRF05+6G5FqlreDG/y
         mCDbYfuTSKucIYy+mzITmiMqC3/uVrP16kn823LvJPhXOv6kbY6soPQr6xlpFhq3DeTF
         mGHC4A2H27gXsKal3R44DWUU3wl4gISU05rUXxikBJe38eWROmQvKazFaTtyJsmcky1r
         dkRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037865; x=1798642665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=eT1eWLmteox4pdRXwkWXxYJAXci4CnTYntuqQzmn6pdVSzbQF6sykf3JvM7fxsKOlh
         /okcy1xIo1fK3GZsFA6/ssh4EnKWafK1NlNxFT3m5KITHVellqXk3x/kBgXn+dYpVGgq
         Aa7zK9TI7CJgBVzWhNKQYLJp0Jz1LjssRjC19mJdSSGVZBqSELZFgvLZmfHoGFYkp8P6
         zBq5Xvf/1vjkSA1NijnzjhaE99+1mM4BlTf9t+UrNfHWNSq8wNVmCltoF3SMmqO6x/HR
         o7u1KIALVHOIUgMO7jkhKWN/X3HRAgupk6uYNOmyKVxtDBARahxqbISVn6IHQ0RYDlNh
         L0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037865; x=1798642665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEHt7oLlkrEoGWubwNJSoWrsZZF3JO9gR8we+SaN28M=;
        b=pAV9jPfCAyvPaUlR7oPQYEi/W7hh491iwsXnxorcprHouEqT9YNdDArZMbhqMTYYmr
         8TO0Gtgo6+4huDx7Fk/xdCCfMc/xMAAtIK/MNr6HO6fVuoY4IwCZhWnaDHgO3eSbSYQT
         MqnBUWGAbx0uGykEWxC/VeAzDEX6ZbYNhaPa7xb/j66xw2cKaFoTLDcSoz9cJCrDV4sh
         4B4iTJATLL/2mN359u8K+AwFzUUpfnIw8OnjtsXlJy/pO/+RcLoxyR1S6tsmSvGQ+d38
         70+7KA4a+KjHp2R7Fh6oyMTRvjJQ0vBbSxpR7GQdsSUIXirhbhPp32oZv+uw34dPK+FN
         KAEA==
X-Gm-Message-State: AB4q+uHKiGIR1L4akbSC911kVD+zWVbsVW+sBmCnXwzxZ7MFuZf/B1Qd
	0KLuBSu6ekcd7GDTFhhN8MnIgN37x+F3fybOcuzcjquRr/8GMZek3kfw9CsLXA3BZSg95zbPsez
	6KdgkiDaY1iue/v1CsBjm9VX1NjugYkG5uXcp9adULtTB
X-Gm-Gg: AZFdTZdnbjpynUA56vjgf97B9wzWpg8DzBwCUwrMCqP/oqm+4Ml2mQoQjm4q6up7t6g
	JV27BP1OCDyuBEuCSo3msDM3U6NsOeOuHSgYV3k+ILzg7e0UsuzBrLRY/k/AoftRfVG6Q1M4NQ8
	Req16IPlV90rM74AYNjYHiCVMLB6R4Y7Xv3diSlTupr8JeYXJT3ieQvqsmOd3uZY3IC3mXvvCGh
	zvxcNiN9Bb/BZKINC/+N6EhWDjF/ij+3cyixJy7wLhify5uKbmwH372/YZlcZPt7SYBm46op+8m
	uEWtNpkqvDAv4Bwn37H4IyWVMS67kYBOFFDI4IpwQJMn3SNL3OqNoEwzi0Mw9OnHvilcG8ymS2g
	XloqUcDEEXtN/UhfpuQfsqkc8XGI3S+M0iSXiTVS1Bj0akIdLh+9B0quFYBtCbMoGpUcMulZLLY
	KS0vgNJSQ+T/ImIgLGC7gLcyrAImKFCp2OTSKPQf9pe1nLn1IEeBETGdCIRuzOpAuPlav/52LVJ
	GNuYnggzfGV94tq29MTxtxg
X-Received: by 2002:a17:907:728b:b0:c49:bc1f:fe2d with SMTP id
 a640c23a62f3a-c59ea82ae9bmr382338566b.28.1798037864605; Wed, 23 Dec 2026
 06:57:44 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert Fleming <fleminra@gmail.com>
Date: Wed, 23 Dec 2026 15:57:30 +0100
X-Gm-Features: Aa3M54pkME_m6VQJ_Tb-LQdyME5-Cz41D--lyv1muGRqhBTbB6QAOcwawqww4vA
Message-ID: <CABA-fbj_-gGTnARQ5rT2-M5NZ1oRqHH0B4eOJgjkdqNP7csaRA@mail.gmail.com>
Subject: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its I2C
 client is re-created (LJCA, hibernation)
To: linux-media@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Dan Scally <dan.scally@ideasonboard.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[SORRY, third try as plain text; the lists rejected my first copies,
sent as HTML.
Sorry for the duplicates.]

Hi,

On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
I2C adapter of the Intel LJCA USB bridge) is gone after every resume
from hibernation, until a reboot:

  ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint

The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
device"); usb-ljca has no .reset_resume, so it is unbound and bound
again, and its I2C clients are removed and created again. The same
happens without hibernation by unbinding and binding the LJCA interface:

  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
  echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind

ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
firmware node once, at IPU probe. I found two places that clear that
pointer when the sensor's I2C client is removed (confirmed with bpftrace
on 7.3.4; the code is the same in mainline as of 204d9a62039b):

1. i2c_unregister_device() -> device_remove_software_node():
   dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
   so it is "removed" (secondary cleared, plus a swnode_put() for a
   reference the client never took):

     set_secondary_fwnode dev=i2c-INT3474:01 fwnode=(nil)
       device_remove_software_node+100
       i2c_unregister_device+85
       __unregister_client
       i2c_deregister_clients

2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
   set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:

     set_primary_fwnode dev=i2c-INT3474:01 new=(nil)
       acpi_unbind_one+266
       device_del+384
       device_unregister+23
       __unregister_client+72

ipu_bridge_init() won't rebuild the graph either, since the IPU device
still has its part (related to Fernando Rimoli's report from July about
module reloads: https://lkml.iu.edu/2607.1/13508.html).

What fixed it for me, on a Debian 7.3.4 kernel: (a) the I2C core only
removing a software node it added itself from i2c_board_info, with
chromeos_laptop removing the node it attaches itself; and (b) ipu-bridge
re-setting the secondary pointer from an I2C bus notifier on
BUS_NOTIFY_REMOVED_DEVICE (after software_node_notify_remove() has
dropped the device's reference, so the counts stay balanced). With both,
ov2740 binds again after the LJCA rebind (twice in a row) and after a
real hibernation, and the camera works. (Streaming after hibernation also
needed a separate ipu6 resume fix, reported separately.) The diffs are
attached, rebased on mainline 204d9a62039b (on top of Johan's recent
device_remove_software_node() changes) and build-tested there, but only
runtime-tested in their 7.3 form.

I'm not sure (b) is the right place, which is why I'm reporting this
rather than proposing patches. The real question seems to be who owns
the secondary pointer of a shared ACPI node. A fix in the driver core
would also cover drivers/acpi/mipi-disco-img.c, which attaches sensor
graphs the same way, but as far as I can see the core can't tell an
owned secondary from a foreign one today (e.g. the BYT/CHT sound machine
drivers add their own node to an ACPI codec and remove it themselves).

I'm a user, not a kernel developer, so the diffs have no Signed-off-by
and are only meant to illustrate what worked here; please fix this
however you think best. I'm happy to test patches on this laptop.

In the interest of transparency: the analysis and the diffs were done
with the help of an AI coding assistant (Claude); I ran the traces and
tests on my laptop.

Thanks,
Robert Fleming
