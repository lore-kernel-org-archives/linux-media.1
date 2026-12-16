Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444903;
	b=hzNqN9LlIhBKjVuep3A1q3c/GE/BAcvwdsB6ltJEedIXBFrNRXPxkwAyIVd5heYQ9pUD
	 SPRMfChwnqrp9Uu6+5Fxe6ckh9SOFP83HiJjeKpIr0JQ8IcUbRfxkxe1GKCxr+yI6vAdk
	 GioYdx8oYmT7PygQ4Y9L9uXmjaO5YDbKgxhNrYAC24Vn97JfL3WPRm3GVIJ3Mytd1REEY
	 qNVDVgTVlvmjxd4ta1FhEJpXURx46xBN80oIXabHnpo7d0UtRcnq86hfKiT69suG2jpcS
	 utbYe5TRPLHfKLl60YPiKXCgT+LCqgfPPW4nWVIMO/QeycB/lQvnIey8fF8o/XIncFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444903;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jiU2bna2wPFz+IFKEi6ZPcQPqV9rBRFXUpcLpivtlVI=;
	b=Su8nbXpWg1PKWNhyAezGDwMe3sfxpW2KUw7l+5xw+/FRaJXZ3HUYZCgN/1TZTsf/yt72
	 Q7b6GmbZ/CuCL74efbqwhhJd1MU9bfDgae+ypFJwGz2iGkreM5jsfDR11hFXw+G5RtCRh
	 IuqRWbN5sc3MFlIFNpzr/uiEzZ71+2LesSVua5k1n4sQuMHZfuvV7kDmUyK/jyN7J5Z8u
	 ls9S+GAb/qaDH7czBe5t37oo5cwxu5EyRayZA2GyK/gkMTtrG5WrTySJR0hFkyhjiydsQ
	 F69TYntuVuFlLbF74MEzQV0B8tCpq0Eozslo0yXajr0mfDNllPrYx8CnAKwVoPZrjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRucOTwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385EB606A321;
	Wed, 16 Dec 2026 18:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRucOTwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529371F01562;
	Wed, 16 Dec 2026 18:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444903;
	bh=jiU2bna2wPFz+IFKEi6ZPcQPqV9rBRFXUpcLpivtlVI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NRucOTwyQUUIB85JujeBgN5KPOUjK585NkqABMWhQ8QEiSMfL0aqu8fKaY82IAvxW
	 rlp6a+YB+5DneSBX2Q4O8nk/IwNpbWr3Iz3zMbSed+lY8W3qycrSqyFsweEsyye3/y
	 8jxb2bjNITIqlvMOHLogNwgixrixKiANY2aUYNQ0AD4qNDvGm5xw5DqaDaTn8OlVGP
	 3nI4FXj+Qtn9NMS+Z+ne3YMtfoRQvExhYpGpXviVZSHgxrO3iIjsqoOVqtXfn/63+9
	 VIIbNk2Bv3f6dX06ZjV0EJlRFh0wE4vgkhzhXIXoGvzVu/Wp4SRdnfQoINgYH8QcAZ
	 M7mnNzGus+SIg==
Message-ID: <8f1fdb6c-d557-41a8-8421-8c58f630ee0d@kernel.org>
Date: Wed, 16 Dec 2026 19:14:59 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] media: i2c: ov08x40: Do not expose the broken
 1928x1088 binned mode
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: =?UTF-8?Q?Edvinas_=C5=A0ulcas?= <edvinas.sulcas@gmail.com>,
 Pierre PINON <pierre@pinon1.fr>, Jason Chen <jason.z.chen@intel.com>,
 Jimmy Su <jimmy.su@intel.com>, linux-media@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-kernel@vger.kernel.org
References: <c09eb409-a7df-4d9e-8a18-944382a6cf0f@pinon1.fr>
 <20261017132953.45183-1-edvinas.sulcas@gmail.com>
 <24f42252-43ee-429b-a70f-e13ecade1545@kernel.org>
 <25a83b1f-e615-4dcf-bcf0-4e49e3d00e6b@kernel.org>
 <ayJnuFwzu5ndJk0Y@kekkonen.localdomain>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <ayJnuFwzu5ndJk0Y@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sakari,

On 16-Dec-26 11:28, Sakari Ailus wrote:
> Hi Hans,
> 
> On Sun, Dec 06, 2026 at 11:24:20AM +0100, Hans de Goede wrote:
>> Hi All,
>> On 30-Nov-26 15:15, Hans de Goede wrote:
>>> Hi,
>>>
>>> On 17-Oct-26 15:29, Edvinas Šulcas wrote:
>>>> Hi,
>>>>
>>>> I can confirm this on a second CVS machine, and I think the data
>>>> supports what Jimmy wrote about CVS and Sakari's suggestion to deal
>>>> with it on the CVS side.
>>>>
>>>> Machine: Dell XPS 14 DA14260 (Panther Lake), OV08X40 (OVTI08F4) behind
>>>> the CVS chip (ACPI INTC10E1, USB 06cb:0701), 2 data lanes. Ubuntu
>>>> 7.0.0-38-generic with the in-tree intel_ipu7 and ov08x40 (the latter
>>>> built out of tree from v7.0 for the tests), intel_cvs from
>>>> intel/vision-drivers at 845d6f8.
>>>>
>>>> - 1928x1088 (2 lanes, 749 MHz link frequency): the kernel logs "error
>>>>   group 3 code 18 details [0 0]" about twice per frame, which is
>>>>   INSYS_MSG_ERR_CAPTURE_HW_ERR_BAD_FRAME_DIM as Pierre found. A raw
>>>>   dump with libcamera's raw stream (stride 3904 bytes) has data only in
>>>>   line 0 (samples 42-90); the other 1087 lines are entirely 0xffff.
>>>>   Pierre saw the first and the last line; my buffer has 1088 lines, so
>>>>   a 1089th line would not fit. In the 3856x2176 mode all 2176 lines
>>>>   carry data and there are no errors.
>>>>
>>>> - It does not depend on the extra registers of the binned list. That
>>>>   list writes about 110 registers the 3856x2176 list never touches
>>>>   (0x3a1a-0x3b06, 0x4911-0x497f, 0x49e0-0x49f1) and differs in 0x4501,
>>>>   0x4542, 0x3894 and 0x5000/0x5001. With a debug parameter that drops
>>>>   each group alone, all of them, and with 0x4501/0x4542 forced to the
>>>>   full-mode values, 20 captured frames at 1280x720 gave the same number
>>>>   of errors (43 or 44) in every case. That fits Jimmy's description
>>>>   that CVS only handles 1928x1088 as sHDR while the driver programs it
>>>>   as linear: changing details of the linear programming does not help.
>>>>
>>>> - It is not CPU frequency either (all CPUs at 4.3 GHz instead of
>>>>   400 MHz while capturing, the idea from libcamera issue #328): same
>>>>   errors.
>>>>
>>>> - Pierre's patches 1/2 and 2/2 applied to ov08x40.c from v7.0 (2/2 with
>>>>   fuzz 1) work here: 640x480, 1280x720, 1920x1080 and 3840x2160 all run
>>>>   at 28.6 fps with zero ISYS errors, and libcamera no longer complains
>>>>   about the missing crop rectangles. I have been using it in video
>>>>   calls. For patch 2/2 as posted:
>>>>
>>>>   Tested-by: Edvinas Šulcas <edvinas.sulcas@gmail.com>
>>>>
>>>> Oleg's report that the mode streams fine on a Yoga Slim 7x without a
>>>> vision chip in between points the same way: the mode itself works, it
>>>> is the combination with CVS that does not. Hiding it unconditionally
>>>> would take a working mode away from boards without CVS. So I think the
>>>> better place is on the CVS side, as Sakari suggested: either only make
>>>> the mode unavailable when the sensor is behind CVS (for example the
>>>> CVS driver restricting the sizes a sensor may use), or program the
>>>> sHDR variant of 1928x1088 for that case, which I cannot do without
>>>> documentation of the sensor's sHDR setup. Until one of these exists,
>>>> 2/2 is a fine workaround for the affected machines.
>>>>
>>>> I can test patches or run experiments on this machine, for example
>>>> logging the ISYS CSI-2 frame/line counts with dyndbg, or trying a
>>>> larger minimum size from the CVS driver. I can also send the lsusb
>>>> output if useful.
>>>
>>> So it looks like this is not going anywhere (wrt finding a solution
>>> for this) and in the mean time more and more x86 laptop users are
>>> being bitten by this, see .e.g:
>>>
>>> https://bugzilla.redhat.com/show_bug.cgi?id=2415297
>>>
>>> At this point I think it would be best to disable the non max-resolution
>>> modes but on x86_64 only.
>>>
>>> So basically wrap the lower-res/binned modes in a:
>>>
>>> #ifndef CONFIG_X86
>>> #endif
>>>
>>> pair with a short comment explaining te problem + a link to this kernel
>>> thread.
>>>
>>> This then would need to be done with both the hi556 and ov08x40 drivers,
>>> since there are bug reports for both not working when a binned mode is
>>> selected on some x86_64 devices.
>>>
>>> Doing this might cause problems for the out of tree proprietary IPU6 psys
>>> support, but with that being out of tree I consider that not a problem,
>>> while the current status quo is hurting mainline kernel users.
>>>
>>> Sakari would wrapping #ifndef CONFIG_X86 .. #endif around the trouble-
>>> some modes be an acceptable solution to you ?
>>
>> Sakari, it has now also been (re)confirmed that the binned modes on
>> hi556 also are broken on some IPU6 laptops from HP, see:
>>
>> https://github.com/intel/ipu6-drivers/issues/202#issuecomment-7440464235
>>
>> These are the same HP models which need the long handshake GPIO
>> delays. I suspect these have an ivsc / cvs Intel chip with only
>> the handshake GPIO connected (or at least only that GPIO described
>> in ACPI). So that this is the same issue. But here a fix at the ivcs
>> driver level cannot work since the ivcs is not described in the ACPI
>> tables.
>>
>> Which brings me back to my suggestion to just disable binned modes with
>> #ifndef CONFIG_X86 ... #endif on some sensor drivers. For the HP case
>> this is the only way how I see we can fix this.
> 
> I'm more than a bit reluctant to just disable these modes on x86 -- I don't
> know if they're being used by someone on platforms without CVS, ChromeOS
> systems in particular. Also AMD will presumably use these drivers rather
> soon. Still, at the same time, it is likely quite a few people are
> adversely affected by having them at the same time.

Right, so my plan has slightly changed since writing this email and
my new plan is to give the affected sensor drivers a new "binned_modes"
module parameter which controls the available of binned-modes and
default that to 0 on x86 and 1 (no-op) elsewhere.

This way the behavior can be overridden if necessary.

> My suspicion is the CVS/CVF might require a fixed image size, depending on
> the camera sensor attached.
> 
> The ipu-bridge could create a dummy-CVS device that still sits on the
> pipeline, and after all I think it's worth having it: it very much affects
> how the pipeline works (or rather doesn't)...
> 
> I wrote a few patches to restrict the size on CVS (the exact limitations
> are a bit murky to me so I just have a size a little bigger than what the
> binned mode of ov08x40 has) and libcamera already works with that. If we
> need to, we can make it specific to the sensor / CVS implementation.

That sounds good to me but we really need to get this fixed sooner rather
than later.

I can make some time to review a patch-series for this, it would really
be good to get something -next for this soon after 7.5-rc1 is released.

So if you want this fixed this way it would be good if you can submit
a v1 series for this soon.

Note there also some laptops with a hi556 sensor with the same problem
and some of those do not advertise the CVS device in their ACPI tables.
Some of these actually use the LJCA USB io expander and others simply
use no IO expander at all. I'm afraid that for these your suggested
solution will not work:

Dell Latitude 7450 - hi556 - Lattice 2ac1:20c9 USBIO
- MTL
- no i2c vision dev and also no platform/acpi-bus vision dev
- handshake GPIO on hi556/INT3537 INT3472 ACPI dev
- https://bugzilla.redhat.com/show_bug.cgi?id=2415297

HP Spectre x360 2-in-1 Laptop 16-f1xxx/891D - hi556
- Alder Lake
- using main SoC I2C + GPIOs
- handshake GPIO on hi556/INT3537 INT3472 ACPI dev
- https://bugzilla.redhat.com/show_bug.cgi?id=2333647

HP Spectre x360 2-in-1 Laptop 16-f2xxx/
- https://github.com/intel/ipu6-drivers/issues/202#issuecomment-7440464235

And do thicken the plot for this very similar HP model
binned modes *do* work:

HP Spectre x360 2-in-1 Laptop 14-ef2xxx/8BA2 - hi556
- Alder Lake
- using main SoC I2C + GPIOs
- handshake GPIO on hi556/INT3537 INT3472 ACPI dev
- https://github.com/intel/ipu6-drivers/issues/202

The HP one is especially tricky, since it is from
a generation of laptops which predates the whole CVS chip.

I'm not sure how to best handle these. Maybe a DMI quirk
table in the hi556 driver to disable the binned modes
that way in these special cases ?

Regards,

Hans


p.s.

Here is a list of bug reports / laptop models which I'm aware of
are bitten by this and which do have a CVS chip:

Dell Pro 13 - CVS + ov08x40
https://bugzilla.redhat.com/show_bug.cgi?id=2377621

Dell Pro Premium 14 - CVS + ov08x40
https://bugzilla.redhat.com/show_bug.cgi?id=2407313
(binned modes likely do not work, not confirmed)

Dell Pro Max 16 Premium MA16250 - CVS + ov08x40
https://bugzilla.redhat.com/show_bug.cgi?id=2402746
https://bugzilla.redhat.com/show_bug.cgi?id=2402746

Dell Latitude 7350 - hi556
- https://github.com/intel/ipu6-drivers/issues/475


