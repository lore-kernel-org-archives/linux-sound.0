Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552225;
	b=0/4ejK7M6uzTFEEORextrZVbrePdcq8VxTNdjKC4N2cEVQLMkprNRiONLOajNW0AaYe2
	 y3OW4pBxrLPYvHNz9jTNcUaIX9hlMVK8s4KO3o8M5hf65kRG5V53Tqqva5WHc20USPLn8
	 3zKEckOkscx+bSFHAK6BeWChfOR/ltl1r0C62nIwU8dpjncb75vMXXO7Iecf1tAOmqFJc
	 VNo52X3NVzcSA+s0QN9Mw2LXmvAqrT7gWVxl5dai7QnTP13w+03+GvEEz20YxQgucy2gQ
	 TDSiaL8K95YsALaZRnIDHG0EHyz5smwtjHosZkakuFm0R47BQolwHEyhCg8Z2X8WGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lMshrXf30x0t5kac+CiSX7NDyi/B5btLoEnV64+8MLQ=;
	b=kvgGmmcSaSHGERlGWB2aAcORrcNcbfuaDgBclyws7z8nluIWXSKwkaRnZdc/Sc4rgP61
	 vqw2CSWLo3AuESfp560f02XFNC8GQRaZ/Id0mD2/gAcADT1E+p6dNd28XkAOv+Tjt42wf
	 9a7Ju7C8AscCxWNdgP+jeiuB4JeQDYcZtAH6h2fLUY+F9d8tiBeZwz9IIHabFrQTiGtV0
	 RONoeVernEg3FYXgpavATjhYfiKJdFxX2QMXCxPUrxqaep6eLSVyN9uqHXg36NDUZ1GmV
	 OXAFoGlzhkyFXirA5plUf0C/1TV1Xu8Lq2CUSYRtF2aYKSCx9bVATFVvURZdGjLTY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sd4clIy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527BA606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sd4clIy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6841F000DB;
	Tue, 29 Dec 2026 13:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798552225;
	bh=lMshrXf30x0t5kac+CiSX7NDyi/B5btLoEnV64+8MLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sd4clIy4r6X2Pkv5Gxi9PgCiVevHGXdy/OcshqJ7I685zvcUO5TVxWnv5Tey43qzX
	 h8A/zeSybvYw+k7UQhN0q2CBWe/qLHtDbczk/R4JOia/X7sohY8JdqxHEHRTF2oxyK
	 QN8fkpiYjRs9GEkhkc/FP2/VNiUzX96Mx1B+O0s/dHiNxkqu78OcR6euHpZf2KOlob
	 d/qfrv8iD8eD7qIR5DlbxGdOxrSr6G1v+Ic7hKKrgYGFqy2bkcSlW9pVwc1ZpNe9Mv
	 t5CWFabXw+3FjrbWejqmHqozmfZ0YFP+OI15yQMI65W+hgv+sRH5ppJ9AzK50ZzN31
	 wT5qXG+vSdlqQ==
Message-ID: <sashiko-outbox-291592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/hdmi: Allow IEC 61937 carrier rates for
 E-AC-3, DTS-HD and MLP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Betschart" <adrian.betschart@cinemaone.ch>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229134213.83368-1-adrian.betschart@cinemaone.ch>
References: <20261229134213.83368-1-adrian.betschart@cinemaone.ch>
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
Date: Tue, 29 Dec 2026 13:50:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: hda/hdmi: eld_add_iec61937_caps() overwrites channels_max
  instead of max
- [Low] ALSA: hda/hdmi: eld_add_iec61937_caps() sets channels_max
  without carrier rate
--

commit 910f8facf5ee64ebec33df3a311132bcb965f876
Author: Adrian Betschart <adrian.betschart@cinemaone.ch>

ALSA: hda/hdmi: Allow IEC 61937 carrier rates for E-AC-3, DTS-HD and MLP

This commit adds eld_add_iec61937_caps() to snd_hdmi_eld_update_pcm_info()
so sinks advertising E-AC-3, DTS-HD, or MLP in their ELD also expose the
176.4/192 kHz IEC 61937 carrier rates and 8 channels for DTS-HD and MLP.

> diff --git a/sound/hda/codecs/hdmi/eld.c b/sound/hda/codecs/hdmi/eld.c
> index fc6fe1b0873c3..0bfa23898148d 100644
> --- a/sound/hda/codecs/hdmi/eld.c
> +++ b/sound/hda/codecs/hdmi/eld.c
> @@ -187,6 +187,29 @@ void snd_hdmi_write_eld_info(struct hdmi_eld *eld,
>  }
>  #endif /* CONFIG_SND_PROC_FS */
> =20
> +/*
> + * IEC 61937 carries these formats at 4x the base rate the SAD lists, li=
ke
> + * sad_rate_mask() and sad_max_channels() in sound/core/pcm_drm_eld.c.
> + */
> +static void eld_add_iec61937_caps(const struct snd_cea_sad *a, u32 *rate=
s,
> +				  unsigned int *channels_max)
> +{
> +	switch (a->format) {
> +	case AUDIO_CODING_TYPE_DTS_HD:
> +	case AUDIO_CODING_TYPE_MLP:
> +		*channels_max =3D 8;

[Severity: Low]
Can this overwrite a higher channel count accumulated from an earlier SAD?

hdmi_add_cvt() supports up to 16 channels, and snd_hdmi_write_eld_info()
allows setting SAD channels above 8 via procfs.  If such a SAD precedes a
DTS-HD or MLP SAD, this shrinks channels_max back to 8 depending on SAD
order instead of keeping the maximum.

Using *channels_max =3D max(*channels_max, 8U) would preserve higher values
and match eld_limit_channels() in sound/core/pcm_drm_eld.c.

> +		fallthrough;
> +	case AUDIO_CODING_TYPE_EAC3:
> +		if (a->rates & (SNDRV_PCM_RATE_44100 | SNDRV_PCM_RATE_88200 |
> +				SNDRV_PCM_RATE_176400))
> +			*rates |=3D SNDRV_PCM_RATE_176400;
> +		if (a->rates & (SNDRV_PCM_RATE_48000 | SNDRV_PCM_RATE_96000 |
> +				SNDRV_PCM_RATE_192000))
> +			*rates |=3D SNDRV_PCM_RATE_192000;
> +		break;
> +	}
> +}

[Severity: Low]
Should channels_max only be raised to 8 when a carrier rate is also added?

hdmi_update_short_audio_desc() permits a DTS-HD or MLP SAD whose rates
field is 0 or only SNDRV_PCM_RATE_32000.  Because *channels_max is updated
before checking a->rates, the PCM device advertises 8 channels even though
neither the 176.4 kHz nor the 192 kHz carrier rate was added for that SAD.

In sound/core/pcm_drm_eld.c, eld_limit_channels() skips promoting channels
to 8 when sad_rate_mask() returns no matching carrier rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229134213.8336=
8-1-adrian.betschart@cinemaone.ch?part=3D1
