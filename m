Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868304;
	b=i34uFTLEnOt6VDpcbj9bc5yP+lrwLq4KO/t+oSEGy9/VP4y43sA9g/ZpfF4jPSFd96he
	 2iaIZMYMhw9c2XAuE0Qzj7ywXTJsbRkvASQdBgSDonWRJzyvHe4osRzuRh/mDXic688Ni
	 3JiKrVT6M9i0diJMiBqV7njv/8/YeNLvG44Rx0OcgPYv44w6KfD13u4PAtRpQlskzZOPX
	 xJf3zPvjh4pajaZlXC37Fn7SFjNN+kKwexAr/A5k21HLu3LdPnbyrPwuJrG2urbtUm5w6
	 4e1HfmIh0jwSlKBxxt0uD6E1GX9tDm/eFrZB2Bv835K5M0r2ulanx6JOD7KyW+D9SuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N13Z+Fw1ZAPIVz0gc2XCPMVz/FVoT2nu358r4iJApiM=;
	b=hFL+8CJJKT3MlQUpziW8mGlKnk+FuoHiIUA+E9Wj1PvwoxinBD2ZjkcddeYxw6jQ43GB
	 qoOhTzy13+AHq82nr0EFLC4jztkqGJA4eHY4qjF66CzaUDFw9XuKMWdJxOH8UAKm9y3N2
	 pPDh89QC55tgOeaTi8d7tckDRIvfF3GrGd6AygNG5E0wY9TDtVWf6tLbi2b1H6cFU2Fem
	 n9CgZd9A0IYcaoSWSoK+/TphMPPvANT2B7Ezo1XaKAaIFzS/iQiyWBYUO2725I5WZUhaq
	 CT4zSuI0e/cVAFTXiJgkqoeeUt8IFOEen6/9WYWd+D9gFOG0jXf66+VQgpsPFbbj9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuNumhO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E0606A31A;
	Mon, 21 Dec 2026 15:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuNumhO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166E51F000D9;
	Mon, 21 Dec 2026 15:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868304;
	bh=N13Z+Fw1ZAPIVz0gc2XCPMVz/FVoT2nu358r4iJApiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LuNumhO+TAFfH4JGI5JF22+93Ur1x7mtAtGPKsYxZc+j2gfib0hsFp2dAyJp7TGGI
	 Sen7C6ZfHdMIXD2044BoHesAOnh9xqYkldHgkIySilKw/DsaDeThddvR9DYZeWHfdq
	 lVnejimtL19Fp2j0izZ+ksPVSwFDjXX5gMUAdLpYEvyKftgIfYEMdu0HVlBdpBXfVZ
	 27UOcRlUE1UQ0CAL4tSYNBmu81SboEQqFQWtkolbKVVhfbmNs+GP63yFxGyrQ6+9b2
	 tTt+R480PRV4YGER894txVb19rJfm3JmZimApwECkaQQXFjubfSrDyn+dDcUNc5mUm
	 wAWRiTkRMORXA==
Message-ID: <sashiko-outbox-281896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/8] ALSA: usb: babyfacepro: add the hardware DSP EQ
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <ismail@ismailbahloul.com>, linux-sound@vger.kernel.org
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221153136.355620-8-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
 <20261221153136.355620-8-ismail@ismailbahloul.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 15:51:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] sound/usb: premature division truncates low-cut freq in
  bf_eq_lc_freq_raw()
- [Medium] ALSA: usb: babyfacepro: resume EQ upload error skips
  panel_work and eq_stale
- [Medium] ALSA: usb: babyfacepro: unclaimed interface 1 and unvalidated
  ep 0x0a
- [Low] sound/usb: unratelimited error logging in bf_eq_upload() and
  hw_params
- [Low] sound/usb: ignored short transfer length from usb_bulk_msg() in
  bf_eq_upload()
- [Low] ALSA: usb: babyfacepro: undisclosed panel_restore change in EQ
  commit
- [Low] ALSA: usb: babyfacepro: missing eq_stale set on probe EQ reset
  failure
--

commit 85f23f1d288cc66295a0a3f1575c30591156096b
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

ALSA: usb: babyfacepro: add the hardware DSP EQ

This commit adds 4-strip 3-band plus low-cut hardware DSP EQ support for
the RME Babyface Pro, uploading 64-byte coefficient blocks over bulk
endpoint 0x0A on interface 1 and exposing 15 ALSA controls per strip.

> diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyface=
pro/babyfacepro-ctl.c
> index faea2916ac842..5e63837894d99 100644
> --- a/sound/usb/babyfacepro/babyfacepro-ctl.c
> +++ b/sound/usb/babyfacepro/babyfacepro-ctl.c

[ ... ]

> +static u32 bf_eq_lc_freq_raw(s32 freq_hz, s32 slope_db)
> +{
> +	s64 f, word;
> +
> +	if (freq_hz <=3D 0)
> +		return BF_EQ_LC_OFF;
> +	f =3D freq_hz;
> +	switch (slope_db) {
> +	case 6:
> +		f =3D div_s64(f * 15267, 10000);
> +		break;
> +
> +	case 18:
> +		f =3D div_s64(f * 8061, 10000);
> +		break;
> +
> +	case 24:
> +		f =3D div_s64(f * 6977, 10000);
> +		break;
> +	}
> +	word =3D div64_s64(11508 * f * 11656 + (11656 + f) / 2, 11656 + f);
> +	return (u32)word;
> +}

[Severity: Medium]
Does dividing by 10000 before the rational formula truncate low-cut
frequencies?

For freq_hz =3D=3D 1 with an 18 or 24 dB/oct slope, div_s64() truncates f t=
o 0
and produces word =3D=3D 0 while bf_eq_write_strip() still writes an active
slope byte because e->lc_hz > 0.  At 20 Hz and 24 dB/oct, truncating
13.954 Hz to 13 Hz also introduces about 6.8% error.

Keeping the 10000 factor inside the rational formula
(11508 * f_scaled * 11656 / (116560000 + f_scaled)) avoids both the
collapse to zero at 1 Hz and the low-frequency truncation error.

[ ... ]

> +static int bf_eq_upload(struct snd_usb_babyface *chip, const u8 *block)
> +{
> +	u8 *buf;
> +	int ret, len;
> +
> +	/* usb_bulk_msg DMA-maps the buffer: it must not be on the stack
> +	 * (usb_hcd_map_urb_for_dma returns -EAGAIN for stack buffers).
> +	 */
> +	buf =3D kmemdup(block, BF_EQ_BLOCK_LEN, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +	ret =3D usb_bulk_msg(chip->dev, usb_sndbulkpipe(chip->dev, 0x0a),
> +			   buf, BF_EQ_BLOCK_LEN, &len, 1000);
> +	kfree(buf);

[Severity: Low]
Should bf_eq_upload() verify len =3D=3D BF_EQ_BLOCK_LEN when usb_bulk_msg()
returns 0?

usb_bulk_msg() can return 0 on a short transfer with actual_length smaller
than 64 bytes, which would let bf_eq_put() commit the new value or
babyface_pcm_hw_params() clear chip->eq_stale even though the DSP only
received a truncated block.  Returning -EIO when len !=3D BF_EQ_BLOCK_LEN
would let callers roll back or retry.

> +	if (ret < 0)
> +		dev_err(&chip->dev->dev, "EQ bulk upload failed: %d\n", ret);
> +	return ret;
> +}

[Severity: Low]
Can repeated failed EQ uploads flood the kernel log here and in
babyface_pcm_hw_params()?

When bulk endpoint 0x0a fails, bf_eq_put() reverts the cached control
value so repeated userspace writes keep reaching this unratelimited
dev_err(), and while chip->eq_stale stays true, repeated hw_params calls
emit both this dev_err() and the unratelimited dev_warn() in
babyface_pcm_hw_params().  Using dev_err_ratelimited() and
dev_warn_ratelimited() would match the other runtime error paths in
babyfacepro.c.

> diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/=
babyfacepro.c
> index bf8d190723499..8f824a896313a 100644
> --- a/sound/usb/babyfacepro/babyfacepro.c
> +++ b/sound/usb/babyfacepro/babyfacepro.c

[ ... ]

> @@ -1865,6 +1880,29 @@ static int babyface_probe(struct usb_interface *in=
tf,
>  	 * resume does not reopen it, since alsactl does not restore then.
>  	 */
>  	chip->panel_start =3D jiffies;
> +	chip->panel_restore =3D true;

[Severity: Low]
Should setting chip->panel_restore =3D true be moved to commit "ALSA: usb:
babyfacepro: add the front-panel poll and controls" instead of this EQ
patch?

This line activates the Front Panel Selection restore-window logic (such
as returning -EAGAIN to alsactl on reprobe) without any mention in the
commit message, while leaving panel_restore permanently false in the
earlier commit.

> +
> +	/* The DSP coefficient stream (EQ, bulk ep 0x0A) lives on interface
> +	 * 1, which has a single altsetting (alt 0) already active in the
> +	 * default configuration - the endpoint is scheduled, no
> +	 * SET_INTERFACE or interface claim is needed (the earlier
> +	 * -EAGAIN was the on-stack transfer buffer, and SET_INTERFACE on
> +	 * interface 1 wedged the iface-5 audio stream - playback URBs
> +	 * never completed).
> +	 */
> +	err =3D babyface_create_eq(chip);
> +	if (err < 0) {
> +		dev_err(&intf->dev, "EQ control creation failed: %d\n", err);
> +		goto error;
> +	}

[Severity: Medium]
Should babyface_probe() claim interface 1 with
usb_driver_claim_interface() and validate bulk OUT endpoint 0x0a before
using it?

Claiming interface 1 does not send SET_INTERFACE on the bus, and
usb_unbind_interface() also skips SET_INTERFACE when bAlternateSetting is
0, so claiming it avoids wedging interface 5 while still enforcing USB
interface ownership.  Leaving interface 1 unbound allows another driver or
usbfs to claim it concurrently and issue USBDEVFS_SETINTERFACE or
competing transfers, and unbinding interface 5 does not cancel in-flight
bulk transfers on interface 1.

In addition, endpoint 0x0a is not checked with usb_endpoint_is_bulk_out()
like interface 5 is in bf_check_endpoints(), so a non-conforming device
with an interrupt endpoint at 0x0a silently gets PIPE_INTERRUPT in
usb_bulk_msg(), and one without ep 0x0a registers 60 non-working EQ
controls.

> +	/* bf_cold_init() does not clear the DSP EQ, so a reload would leave
> +	 * the previous filters running while the controls read Off.  Send
> +	 * the four strips as they now are (off), as a rate change does.
> +	 */
> +	scoped_guard(mutex, &chip->mutex)
> +		err =3D bf_eq_reupload(chip);
> +	if (err < 0)
> +		dev_warn(&intf->dev, "EQ reset failed: %d\n", err);

[Severity: Low]
Should this error path set chip->eq_stale =3D true?

If the initial EQ reset fails at probe, stale DSP filters remain active in
hardware while the ALSA controls read Off, and later streams opened at the
default 48000 Hz rate have new_rate =3D=3D false in babyface_pcm_hw_params()
and will never retry clearing them.

[ ... ]

> @@ -1972,7 +2010,14 @@ static int bf_resume_locked(struct snd_usb_babyfac=
e *chip)
>  	err =3D babyface_restore_state(chip);
>  	if (err < 0)
>  		return err;
> -	return bf_state_apply_flags(chip);
> +	err =3D bf_state_apply_flags(chip);
> +	if (err < 0)
> +		return err;
> +	/* The device lost its DSP across the suspend; the bulk EQ uploads
> +	 * are not part of the register state re-applied above, so re-send
> +	 * them.
> +	 */
> +	return bf_eq_reupload(chip);
>  }

[Severity: Medium]
Can returning a bf_eq_reupload() error here leave front-panel polling
permanently disabled and the DSP EQ unprogrammed after resume?

The USB core ignores errors returned from resume/reset_resume and leaves
the interface bound, and babyface_resume() returns the card to
SNDRV_CTL_POWER_D0 while skipping babyface_panel_start(chip) whenever
bf_resume_locked() returns an error.  Because babyface_suspend() stopped
chip->panel_work, a transient EQ bulk upload failure leaves front-panel
polling dead even though interface 5 and the mixer registers were
restored.

bf_resume_locked() also leaves chip->eq_stale unchanged, so a failed EQ
upload on resume is never retried by subsequent hw_params calls at the
same sample rate, and a successful upload does not clear a previously
stale flag.  Updating chip->eq_stale and warning on failure, as probe and
hw_params do, would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153136.3556=
20-1-ismail@ismailbahloul.com?part=3D7
