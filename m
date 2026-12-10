Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916280;
	b=wqPol07QZZRbl/JRgkVBRp4OkfR7TnHLeYyWfV3O6K7LzRD68kEo7+zgeS6Kl7zq6b6s
	 x5NN5Tr1ts0xWdrfjdzQRAirl3T1UtrDoKubxtg6wvxnHMP0GosoKVkdvvT26wsgRygCZ
	 CFlUMiJ2I1qQ+XUzwb0sUhOnWiQHsfZCCmOEJgN3SjVNEopUG2TQQW77t2mdG5UpB6MMi
	 Cxm81ZNl3GeT5exTTSAFS4mG3MFfVDhJ1BB5ipNyhhI0D7U7ssyQYRjnWOhjbDyCdudmC
	 bky2lWkTQmb2ksBGxPJgQ+yxdhttV7AFXyVIHfE68onqd5PDNufhO87N7CK/cOrIgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=OFj7BbhbOLErhG6lVyUJmTU9EHLghuJZoRNgRp+kSpw=;
	b=gI0jJe7RUU8N/ds5p6WmWL9qyZWq6URVXxC7s+J7UkIBiDk89PoXsHuki24PMD6n44g6
	 FUVYZVhKIF5BuiwYfDx6zU5UqLTKKRI+Ueh1BUWB6P7inwEN6Oc9H9fW1I/6g3mfNyNFj
	 MCVUVoxM3GA3SqaeWJoVdGPcuQ37Mr1g7Kolmp9w2qqu7iUgO1U13uOK/NciP5pOwdhfJ
	 c58sMQS16rJlOBdnU7NH+ATUGx0oVMEdeOljyNXaJXVRob7vHl1CibyAIXVnQYoMQWvmP
	 h0Ph6XmPxiOH87ovlZhfiup7T5tHWrIMes+KuZMTWNolnyDxJ1G8VRq39ble6NrG7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=paKKAm+G;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D757606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 15:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D757606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=paKKAm+G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796916264; x=1797175464;
	bh=OFj7BbhbOLErhG6lVyUJmTU9EHLghuJZoRNgRp+kSpw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=paKKAm+GmV0ARrgW+SL0ihIsLaeEgQPEdzfmUgPZRqh/T0A3pRPge0nekCRCdKRfK
	 3xqyhLKgODH2I704NAez7HVn7qFzsfR7iABcMl4I9cDkLJmy57iPpNRt8hc8YbF77p
	 ThqaIA61lXhlSEdmRvTWXz4bv+eAJbQBV7X6oQDiZW86andEJexz5+t/AZ9eHJdyF5
	 f7ov2oDLh0kOk8yEcXamgC23A3AyXuR32xxqwH4itA5c8/hxnvRu3qXs/DyckgxhgI
	 0yG4NJMORrXfBDsAAJ93bm63VI4Ef5h0KUyEX6uwEjtjN0vTqW/86nrlBpA56nvd4T
	 1CBL1PIfHvcgQ==
Date: Thu, 10 Dec 2026 15:24:17 +0000
To: Lee Mann <leepaulmann@gmail.com>
From: l1a Linux Kernel List <l1a-kernel@proton.me>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Matthew Schwartz <matthew.schwartz@linux.dev>, Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Andrey Golovko <andrey.golovko@gmail.com>, linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: tas2783-sdw: restore speaker volume and amp gain on resume
Message-ID: <52dRVTaN8MRWmIHW2X46TtRhNzBZcG6Z9g-Lbj7vbctRh19aeTUkYAwp0oSjBHnkn58sQKmEipqBTBgcFUoQFI58B3K9H-8ImjJmIbeGtMg=@proton.me>
In-Reply-To: <20261210071950.259669-1-leepaulmann@gmail.com>
References: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me> <20261210071950.259669-1-leepaulmann@gmail.com>
Feedback-ID: 240573676:user:proton
X-Pm-Message-ID: 8fcfe33b58a722cfec30551347e3a8e0a5c56544
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------44d2a5768588a680f53f6d1eeb86f70e71d169bb8f985f80dd8500f102cc25f7"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------44d2a5768588a680f53f6d1eeb86f70e71d169bb8f985f80dd8500f102cc25f7
Content-Type: multipart/mixed;boundary=---------------------ebb6e70fcef46e7e0aaf8ccc77d832e6

-----------------------ebb6e70fcef46e7e0aaf8ccc77d832e6
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Wednesday, December 9th, 2026 at 11:20 PM, Lee Mann <leepaulmann@gmail.=
com> wrote:

> On Thu, 10 Dec 2026 at 03:17, Ken Tobias wrote:
> > Replaying the entire regcache via regcache_sync() after reset is not
> > suitable here because tas_update_status() and tas2783_fw_ready()
> > intentionally drop the cache across TAS2783_SW_RESET and firmware/init
> > writes. Instead, mirror the pattern already needed for cluster state:
> =


> Hi Ken,
> =


> Thanks for picking this up. There is earlier discussion you may not
> have seen, so I've added Pierre-Louis and Matthew to Cc.
> =


> Matthew posted a fix in October that also keeps the two volume
> settings in the driver and writes them back after init [1].
> Pierre-Louis objected to that design [2]: the firmware download writes
> AMP_LEVEL and DVC with sdw_nwrite_no_pm(), behind regmap, so the
> cache, the firmware's per-platform tuning and the user's setting can
> disagree, and keeping a copy of the two registers in the driver works
> around that rather than fixing it. He suggested making the registers
> the firmware writes volatile, routing those writes through regmap, or
> limiting the raw writes to DSP memory, and asked TI for their view.
> That question is still open, and it applies to this patch too.
> =


> I'm on a PX13 as well and can test whichever approach is agreed.
> =


> [1] https://lore.kernel.org/r/20261018200009.1493438-2-matthew.schwartz@=
linux.dev
> [2] https://lore.kernel.org/r/c04f287c-f4d9-4633-925c-1010e0b91b17@linux=
.dev
> =


> Thanks,
> Lee
> =



Hi Lee, Pierre-Louis, Matthew,

Thanks for linking the earlier thread and adding Pierre-Louis and
Matthew to Cc =E2=80=94 I had missed that discussion before sending v1/v2.

I agree with Pierre-Louis's point about avoiding a parallel shadow
copy of registers in the driver if we can keep regmap as the single
source of truth instead.

Looking at the current for-linus code and the PX13 firmware binaries
(1714-1-0x{8,B}.bin):

- fid 0 (PRAM) and fid 1 (YRAM) are bulk DSP memory blocks, while all
  remaining blocks (fid 2..51, 1-8 bytes each, including AMP_LEVEL at
  0x800003 and DVC_LVL at 0x80001a) target Book 0 Pages 0, 1, and
  0xfd =E2=80=94 all of which are already 1-byte registers in
  tas2783_sdca_mbq_size(), and tas_regmap now has .writeable_reg and
  .volatile_reg (unlike when b627da430357 was written).
- Because the firmware writes some Book 0 / Page 0xfd registers in a
  specific sequence (and re-writes several registers later in the
  table), a full regcache_sync() across all Book 0 registers after
  tas_io_init() still looks risky unless non-control firmware
  registers are volatile or excluded.

One regmap-native option that would handle both per-platform firmware
tuning and Matthew's runtime-suspended -EBUSY case without manual
shadow fields:

1. Keep sdw_nwrite_no_pm() for PRAM/YRAM memory blocks and route
   regmap-writable configuration blocks through regmap_write() during
   firmware download. On first init (!first_hw_init), regmap learns
   the firmware's platform-tuned AMP_LEVEL and DVC_LVL values
   directly.
2. On subsequent uninitialized re-attach (first_hw_init =3D=3D true),
   run TAS2783_SW_RESET, firmware download, and init writes with
   regcache_cache_bypass(true) while only dropping non-volume stale
   cache entries (or marking non-control registers volatile), then
   restore TAS2783_AMP_LEVEL and TAS2783_DVC_LVL back to hardware via
   regcache_sync_region().

Pierre-Louis, TI folks: would that direction match what you have in
mind (and can TI confirm whether AMP_LEVEL/DVC_LVL in the firmware
files are meant as initial per-platform defaults that ALSA controls
may override, and whether non-PRAM/YRAM blocks are safe to write
byte-by-byte via regmap)?

Happy to put together a v3 and test it on PX13 once there is
agreement on the approach.

Thanks,
Ken
-----------------------ebb6e70fcef46e7e0aaf8ccc77d832e6
Content-Type: application/pgp-keys; filename="publickey - l1a-kernel@proton.me - 0x4814495D.asc"; name="publickey - l1a-kernel@proton.me - 0x4814495D.asc"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - l1a-kernel@proton.me - 0x4814495D.asc"; name="publickey - l1a-kernel@proton.me - 0x4814495D.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgp4ak1FYXhtRzJCWUpLd1lCQkFI
YVJ3OEJBUWRBL2x2ajdubnRYMzhLTWVJM1cvWEpKaXA5dTEzcUdCTVYKQWhTcHlFUWFMSVhOSzJ3
eFlTMXJaWEp1Wld4QWNISnZkRzl1TG0xbElEeHNNV0V0YTJWeWJtVnNRSEJ5CmIzUnZiaTV0WlQ3
Q3dCRUVFeFlLQUlNRmdtc1podGdEQ3drSENSRGVBdXVTTmZCcnUwVVVBQUFBQUFBYwpBQ0J6WVd4
MFFHNXZkR0YwYVc5dWN5NXZjR1Z1Y0dkd2FuTXViM0pucTdybzJZZ0dGV0FPRE9FVTZaUHkKKzZY
Q09nYkliZUJ2eXMrbTh2OHFPL1FERlFvSUJCWUFBZ0VDR1FFQ213TUNIZ0VXSVFSSUZFbGR2eVc4
CkJHZ2UrUWZlQXV1U05mQnJ1d0FBQVlrQS8wYkozeFFCTEhNWWE2TTNKbjZCTlZCWEJoNTMyZWVz
cEc1cQo5MGZKNlhyK0FRREwwbVdOaDVrRXBrSU83S2hHblFTMllqMDE4bEtPZk9wbUVkVS9pd3Zl
RHM0NEJHc1oKaHRnU0Npc0dBUVFCbDFVQkJRRUJCMENqVTBWemlocmJGaHJmaWFQdFFIQWVpVE5h
SGtHdUhadjZrY09YCnlaRnVRZ01CQ0FmQ3ZnUVlGZ29BY0FXQ2F4bUcyQWtRM2dMcmtqWHdhN3RG
RkFBQUFBQUFIQUFnYzJGcwpkRUJ1YjNSaGRHbHZibk11YjNCbGJuQm5jR3B6TG05eVp5cE1kc0pq
Mm5iZGNNUDRVQlQ4Rndka0h6dCsKUTlXRmx4dDNLQjNjcm5IV0Fwc01GaUVFU0JSSlhiOGx2QVJv
SHZrSDNnTHJralh3YTdzQUFCSVRBUUN5CkZxR1pvOXVQTUJJVVJoWDEySmprTEU0MWJnVG1zZ0pU
NjkrSHdQNW92QUQvVFBSbzk3VEJuMmsyWndHYQpaWkswSjVMOGltM1REdVlNT2R2UC9tditrQTg9
Cj1jTkxRCi0tLS0tRU5EIFBHUCBQVUJMSUMgS0VZIEJMT0NLLS0tLS0K
-----------------------ebb6e70fcef46e7e0aaf8ccc77d832e6--

--------44d2a5768588a680f53f6d1eeb86f70e71d169bb8f985f80dd8500f102cc25f7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsaxBEJEN4C65I18Gu7RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcme0iNCBMMUz+fcKz2CdRPlSDSaUKMviIheCj3+5
IMvRrRYhBEgUSV2/JbwEaB75B94C65I18Gu7AABDkwD9FPeyub5cGGenOBzI
fLpIa6kpNZ0aao5MQ9G7PGAbF2kBAMdgYwXwBgBLTUKjcnTcXEDMfH2//IAt
k0Di7fxc/qoG
=/GEs
-----END PGP SIGNATURE-----


--------44d2a5768588a680f53f6d1eeb86f70e71d169bb8f985f80dd8500f102cc25f7--

