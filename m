Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762714;
	b=5XhkO+IpSh8NnMQ1kgYmJQiAfm7S9JhSt6cnoHSbWuyuixUKFjLE1d/fTpo89+HP4wvV
	 90mh15Ox3jA3qicot1CtGTje0vZ7+4A/k1rjvMcO5+p4xzs++Nu+yYgIjMGxHrgjEiEuH
	 b9u4aKg8arUlpd6rsxW2XCgjG6gilk/XApO5bCxgEM3sD7V8hYmCOwz2pXxIAvcU/M1WN
	 egpGiVLV99cuV7xQUX/T6ZJg8O97/+PHrXt3AYi8PqfAJgMACKO2mURz9CoKSUVRu6mS3
	 +UKEty6iOlnRzsPgDtehwbDhuZ1t/vTRAqt8cpOXsCBxWcBUXdHmg/qVxLR+5jevpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6ZG5gEHppg3HSL4LBK+PzqnX4PAw/tqeHHDH30X0fWw=;
	b=ntt7tmrrTpM0Mi0D7m4JNx6QFOTAiNoOUgBXTh2/Bud+LGFPT/COeRJsHRGChghxknKh
	 oia+bSFtU1ZmVU464uMehd4SXELMSOc8GEvMNeg+rHAqLGllg7YAZsVl3ZMCX+yIchG/+
	 g8P3Ll2uBTv7YqbNwGDJT/8pDVLaMgMPsjSXZ3CSzf6iGtz7Hbdbw2Rgdc4g6lMiDjJA5
	 Ajwan+qS0yFocvls3aBWkBI2Mk2lBr7bLAqLeb2zmiJc7kOu/u60P0mjy4YGWjMbVQgrV
	 Unxhsiq9yne165pJ19+T9z5z0Riatsu3kV7WsEDMt3vmsAKMp+8i6qQrX1qVuua4kjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lzt22jZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E19606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 00:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lzt22jZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFD21F000CA;
	Fri,  1 Jan 2027 00:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762714;
	bh=6ZG5gEHppg3HSL4LBK+PzqnX4PAw/tqeHHDH30X0fWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lzt22jZ6yqE2siL+Fcja+DLtOAObgTjtxbf8LBUJHy48Si0J0/1mwsX6SmnY2pTy5
	 6Q3S4NM2vgK9vN7JJTEAv++pg3Ex9FNvW021YKjrRz2IcE92tApG5reBs+3NwtmCO+
	 Amts/zA5rzzC/tG9ZKNXG8xDZ/GQbsvW5QcbmCf/gDTCS7DOE4kKv6IX+vub254cfb
	 h+QAlV/SLw6AWMR7SslYn7WbRt5L7YLggjVS5aVBw2FD0aa4j+IL4NSEvdkpRC6k3o
	 FabLAFm3WmI+TTBrFR2gxbGnTR7Iac3WITxuIjdfKXiMLr3nDFjOOpAObgYpODXMlg
	 EJhGsbESeSCdA==
Message-ID: <sashiko-outbox-294355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] ASoC: codecs: aw88166: reduce log spam
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261231-aw88166-cleanup-v2-3-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
 <20261231-aw88166-cleanup-v2-3-b968f5d8a411@gmail.com>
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
Date: Fri, 01 Jan 2027 00:18:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: aw88166: overwritten ret suppresses start failure
  dev_err()
- [Medium] ASoC: aw88166: unlocked DAI ops race with
  aw88166_dev_configure_syspll()
--

commit d5c030560c5b41eb1114732b573ed26b1a00ba58
Author: Aaron Kling <webgeek1234@gmail.com>

ASoC: codecs: aw88166: reduce log spam

This commit downgrades intermediate startup dev_err() calls in the aw88166
driver to dev_dbg() and adds a single dev_err() when aw88166_start_pa()
exhausts its retries.

> diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
> index 2747f69cdcd79..de80083990911 100644
> --- a/sound/soc/codecs/aw88166.c
> +++ b/sound/soc/codecs/aw88166.c

[ ... ]

> @@ -757,7 +757,7 @@ static int aw88166_dev_start(struct aw88166 *aw88166)
> =20
>  	ret =3D aw88166_dev_configure_syspll(aw88166);
>  	if (ret) {
> -		dev_err(aw_dev->dev, "pll check failed cannot start\n");
> +		dev_dbg(aw_dev->dev, "pll check failed\n");
>  		goto pll_check_fail;
>  	}

[Severity: Medium]
Can aw88166_dev_configure_syspll() race with aw88166_hw_params() on the
DAI and PLL configuration fields in struct aw88166?

aw88166_dev_configure_syspll() reads cco_mux_value, sr_value, fs_value,
and bck_value under aw88166->lock, whereas aw88166_hw_params() updates
them without holding aw88166->lock.  When aw_pa->status is active, writing
the profile kcontrol runs under card->controls_rwsem while PCM hw_params
runs under card->pcm_mutex:

CPU0                                   CPU1
soc_pcm_hw_params()                    snd_ctl_elem_write()
  snd_soc_dpcm_mutex_lock()              down_write(&card->controls_rwsem)
  aw88166_hw_params()                    aw88166_profile_set()
    aw88166->cco_mux_value =3D ...           guard(mutex)(&aw88166->lock)
                                           aw88166_start() -> ...
                                             aw88166_dev_configure_syspll()
                                               reads cco_mux_value  <-- race
    aw88166->sr_value =3D ...
    aw88166->cco_mux_value =3D ...

Because aw88166_hw_params() resets cco_mux_value to bypass before setting
sr_value and the divided PLL mode for 8/16/32 kHz rates, a concurrent
aw88166_dev_configure_syspll() can program mismatched PLL divider and
sample-rate registers, leading to PLL lock failure or corrupted audio.
aw88166_set_fmt() and aw88166_set_tdm_slot() also update their fields
without aw88166->lock; guarding these DAI ops with aw88166->lock would
serialize them with aw88166_dev_configure_syspll().

[ ... ]

> @@ -1180,10 +1180,11 @@ static void aw88166_start_pa(struct aw88166 *aw88=
166)
>  	for (i =3D 0; i < AW88166_START_RETRIES; i++) {
>  		ret =3D aw88166_dev_start(aw88166);
>  		if (ret) {
> -			dev_err(aw88166->aw_pa->dev, "aw88166 device start failed. retry =3D =
%d", i);
> +			dev_dbg(aw88166->aw_pa->dev,
> +				"aw88166 device start failed. cnt:%d, ret:%d", i, ret);
>  			ret =3D aw88166_dev_fw_update(aw88166, AW88166_DSP_FW_UPDATE_ON, true=
);
>  			if (ret) {
> -				dev_err(aw88166->aw_pa->dev, "fw update failed");
> +				dev_dbg(aw88166->aw_pa->dev, "fw update failed");
>  				continue;
>  			}
>  		} else {
> @@ -1191,6 +1192,8 @@ static void aw88166_start_pa(struct aw88166 *aw8816=
6)
>  			break;
>  		}
>  	}
> +	if (ret !=3D 0)
> +		dev_err(aw88166->aw_pa->dev, "start failure (%d)\n", ret);
>  }

[Severity: Medium]
Does overwriting ret with the return value of aw88166_dev_fw_update()
suppress the final "start failure" error log?

When aw88166_dev_start() fails (for example due to missing I2S clocks or
PLL lock failure), aw88166_dev_fw_update() still succeeds over I2C using
the internal oscillator and returns 0.  On the last retry iteration, that
resets ret to 0 before the loop exits, so the post-loop check is skipped
and permanent startup failures produce no dev_err() output at all.

Storing the firmware update status in a separate variable would preserve
the start error for the final check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-aw88166-cl=
eanup-v2-0-b968f5d8a411@gmail.com?part=3D3
