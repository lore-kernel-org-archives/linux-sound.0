Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617134;
	b=ZMKGhN5C/DmK8g72EYCE8UrJ5GRVdhrdntCMjMa14YBq1HBqmtAMbHucyh0ngmHJMNXD
	 N1ViZXoBBCb8dJLTl+wqTRwjG9aoEA5425ox955N6+bfKuF6lnKz74IOHGpEEN9Z9nUWM
	 3HYvvvb81rCQIgQe7ggRI2nrHqhewQILD83C6JShiKRrrfTjkhHojWrbfnW7mL41tYf05
	 ZKsq1jUc2m3jxYiyDRaj7yQU0qSIhAoNzbM/tWftaCufNLYxpWuVlhunjt3pcdv+wO+6r
	 81JSQad1mM/fSfRGLbdmX8Wj+BSNtgmIL4DMnBBdDryZlV3vFZG+xkJTjW0FpimKCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pOSVHWUZ6BP/Uc4qQx1rabKhDmL5hFdTikuJ4HI9hNs=;
	b=sFQUflBQiqGQFxR3Aq8jrKgb1vSkI5khFZrHv6Uf8y1/Uh3GFVI+vUdipKrBfZYj62Qe
	 KTkYvl2TJJVpP7ofIVf6o3cNePCpr+U9eALELjtwyK8un8ST/PmWtDTbr9Y2V3tXKdnXN
	 +wxMu2N4W6t2kNdhqkULHLFKbjIIexsGayx4h0IZUlcpZNIuHRtFUsEKFV/OWhXMp9r7L
	 BjJZBtZGnnzCIGHl/dElsjSEpmvkm0hjUkT057yJ1/YDxmmEkYTSqbLhfsTfdkVOpoZqS
	 LWxV6cR6O480j0SixAGboQ7vpP95s/ik34FiM9lZMzhO+pdutEmZYskU9K7SHUq7juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDJzc6r7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AEC606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 04:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDJzc6r7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059F41F00936;
	Mon,  7 Dec 2026 04:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617134;
	bh=pOSVHWUZ6BP/Uc4qQx1rabKhDmL5hFdTikuJ4HI9hNs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CDJzc6r7ltJ0zTojuH8Czl9Df06ct9z/rX4NDYpN/3isqTgcMaJPPb4RP3MPqx+q2
	 VVmJZtOLOb1wtLoj3Ju94U0fjbNm15FVhYkgVlJei4FhZf4jo/zTlG4uR4vhlKYtDD
	 zWNNiwVVCILlbGNbGjPGJFhJp34MC1/dwbiuyrQLdCWSbYVWMVGk09Qjobiqm6ZVLs
	 wRc3848gOfpMmq5Lk8e7oRZ24HsAnDcG3P2pQgvcsFdO7zYxK7uqgfDklYic1ewBKr
	 NQQtZHn1fW6bzgp0G6Fjw7ehG16MtSXTQRUSCVn3IX2azX6uKh9Doc8fTqNnoDqORZ
	 L5TbUYtzFSdxw==
Message-ID: <sashiko-outbox-253259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to
 tac_sdca_mbq_size()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261207040158.1514-1-niranjan.hy@ti.com>
References: <20261207040158.1514-1-niranjan.hy@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:18:53 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: tac5xx2-sdw: tac_sdca_mbq_size() breaks ACPI init table
  writes
- [Low] ASoC: tac5xx2-sdw: commit message lists pre-existing FU41/FU36
  entries
- [Low] ASoC: tac5xx2-sdw: missing Fixes trailer for tac_sdca_mbq_size()
  fix
--

commit 80976cb978fc63048311c4c5d7344419a27429e2
Author: Niranjan H Y <niranjan.hy@ti.com>

> ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()
>
> SDCA Volume (sel=3D0x02) and Gain (sel=3D0x0B) registers are 2-byte
> Q7.8 format. tac_sdca_mbq_size() was missing entries for several
> FU and PPU blocks, causing regmap to treat them as 1-byte.
>
> Add the missing entries:
> - SA: PPU21 HorizontalBalance/VerticalBalance; FU23 per-channel gain
> - SM: FU113 and FU11 per-channel gain
> - UAJ: FU31/32/33/131/132 per-channel gain; FU133/FU35/FU41/FU36
>   channel volume

[Severity: Low]
Is the commit message accurate about which entries are added?  Both FU41
channel volume entries and FU36 TAC_JACK_MONO_CS were already in
tac_sdca_mbq_size(), and only TAC_CHANNEL_LEFT is added for FU36.

The opening sentence also mentions only Volume (sel=3D0x02) and Gain
(sel=3D0x0B), leaving out PPU21 HorizontalBalance (sel=3D0x12) and
VerticalBalance (sel=3D0x13).

> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>

[Severity: Low]
This looks like a bug fix for missing 2-byte register entries in
tac_sdca_mbq_size().  Should this include:

  Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver=
")

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 43584bebdafee..6a658449decdf 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c
> @@ -485,6 +485,11 @@ static bool tac_volatile_reg(struct device *dev, uns=
igned int reg)
>  static int tac_sdca_mbq_size(struct device *dev, unsigned int reg)
>  {
>  	switch (reg) {
> +	/* SA */
> +	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
> +			  TAC_SDCA_HORIZONTAL_BALANCE, 0):
> +	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
> +			  TAC_SDCA_VERTICAL_BALANCE, 0):

[Severity: High]
Can returning 2 for these additional controls in tac_sdca_mbq_size()
corrupt ACPI init-table writes for them?

tac_io_init() passes the cached 16-bit MBQ regmap tac_dev->regmap to
sdca_regmap_write_init(), which writes each u8 entry in the ACPI
mipi-sdca-function-initialization-table via regmap_write().  A 2-byte
MBQ register is initialized by writing its high byte to
SDW_SDCA_MBQ_CTL(reg) and then its low byte to reg.

When tac_sdca_mbq_size() returns 2 for reg, regmap_sdw_mbq_write_impl()
writes (val >> 8) & 0xff to SDW_SDCA_MBQ_CTL(reg) before the low byte.
Because init[i].val is u8, that upper byte is always 0x00, silently
clobbering any non-zero high byte (such as negative dB values).

Later regcache_sync() calls in tac_update_status() and
tac5xx2_sdca_dev_resume() also iterate REGCACHE_MAPLE in ascending
address order (reg < SDW_SDCA_MBQ_CTL(reg)), replaying reg with a 0x00
high byte before writing the cached high byte without committing it.

Passing a separate raw 8-bit non-MBQ SoundWire regmap to
sdca_regmap_write_init(), as class_function_init_device() in
sound/soc/sdca/sdca_class_function.c does with dev_regmap, would avoid
clobbering these writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207040158.1514=
-1-niranjan.hy@ti.com?part=3D1
