Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330016;
	b=ZzWVx9f5ahLa1aYtZ6l5Blly1fDTzGRSsaOcBSK/mgh2XWU7RIqC6YZwMhJLNbuoqUYj
	 hS6ZngXA6xOVgxeUd3BlZzfPeFd3g8dvW5e003KmbWWeHhMUkRaqyf5iDGegWtpX0a0eW
	 FdNYfZpAHViJq/JaxqsTnDna1JSwImOYwJ0CWCuFGHlPJsd6iN39yJA9ObzAkrS3Py1aT
	 J0MXEAIamEgMTFZDstGhaVTnDEzp+su6JpJb6ymu6yW9VcGVqCMXjeNlyteqzz4VMlztf
	 STrrqYKcCcUcXMsu7zD4YRekHB464235K4h3hATTGKTsrVSLBiXmtrr5Xm+DWoz4Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=83SbbL9d/o7+8FD4y+Es4Mta83Xb8i1Y+dMaRd0ItEg=;
	b=Wj+CWy/TBb/mVfHnr2BPg9SCPWl+KrXKTPff7hDDKaWc3RIVs+Yotw7o0F3PhDOULXCU
	 gDxhDHEABNJRaRnBCkhUAbiqS+8nbs1oLyQHeRc688BQbSomdWDTAM6piQmL/kcEHW/4B
	 HwGop/pQFk1P/2jMAl+eQ/De9AUYb1ZtnkHdJ/PBcLHoXtvNu8ifzexGYBvS4WaYWZkOP
	 k65mY6RXNm8yUm2w/23I0Vyfeox2b77yyXvVmqiUeTZrep0/QRpUAe5KTqtAxsb9NpcCq
	 u4jOAos6/2E70PvdA1BXIB4W2igVbjDiqkrMsOzPMS1nHOaAudgRTrFhmE0pl10Ow1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/FsapxU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A56606A31F
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/FsapxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E48011F00936;
	Tue, 15 Dec 2026 10:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330016;
	bh=83SbbL9d/o7+8FD4y+Es4Mta83Xb8i1Y+dMaRd0ItEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/FsapxUhTjH8bZWDBZKvAkOkse8x1bwu6iWZrwbyF2MPDTAUZp8qg+sU8jRcelic
	 AwzBsOYLleySKinhELWw0sE7cxVuaEX8PqSLaUG3uWk9wTVdw9FEtddYsYCn9q1Yb6
	 z7dz4wsXJG9q4L0M/fOPrfbNESb7VZ9x93PuMPNsf+/MNQcybRfph6QCzjizmjfgMp
	 1c5HwVyitYgQMig9CXW4MQA74iZ6pRvSKpeHDIVmJCSHxgWNuUWN6VSVp6+EXF6KHL
	 k1kFMgZC970U1vOzGw9onf0j+CHv1yPUrKGiBIZo0IKgw3ux5ZEQ2+0EmDGoN/EMKI
	 eFrdquyeDWkTA==
Message-ID: <sashiko-outbox-270369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Use pin quirk match for Haier Boyue
 G42
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ai Chao" <aichao@kylinos.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215100839.1332110-1-aichao@kylinos.cn>
References: <20261215100839.1332110-1-aichao@kylinos.cn>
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
Date: Tue, 15 Dec 2026 10:20:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: hda/realtek: undisclosed fixup switch drops 0x1a
  line-out on Boyue G42
- [Medium] ALSA: hda/realtek: pin quirk on default 0x10ec SSID risks
  false matches
--

commit d91d7d6eb7e49727d1e1ca2eedeaec8fa6e53afa
Author: Ai Chao <aichao@kylinos.cn>

ALSA: hda/realtek: Use pin quirk match for Haier Boyue G42

This commit replaces the PCI subsystem quirk for the Haier Boyue G42 with a
pin quirk entry in alc269_pin_fixup_tbl, and fixes indentation on two
adjacent HP entries.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 135adac4c188b..d04f6b3f75d27 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -9032,7 +9032,6 @@ static const struct hda_quirk alc269_fixup_tbl[] =
=3D {
>  	SND_PCI_QUIRK(0x1d05, 0x3033, "TongFang X6SP45xU", ALC2XX_FIXUP_HEADSET=
_MIC),
>  	SND_PCI_QUIRK(0x1d05, 0x3034, "TongFang X6KK45xU", ALC2XX_FIXUP_HEADSET=
_MIC),
>  	SND_PCI_QUIRK(0x1d05, 0x30ba, "TongFang XxAF5xxx", ALC2XX_FIXUP_HEADSET=
_MIC),
> -	SND_PCI_QUIRK(0x1d17, 0x3288, "Haier Boyue G42", ALC269VC_FIXUP_ACER_VC=
OPPERBOX_PINS),

[ ... ]

> @@ -9492,11 +9491,16 @@ static const struct snd_hda_pin_quirk alc269_pin_=
fixup_tbl[] =3D {

[ ... ]

> +	SND_HDA_PIN_QUIRK(0x10ec0269, 0x10ec, "Haier Boyue G42", ALC269VC_FIXUP=
_ACER_MIC_NO_PRESENCE,
> +		{0x12, 0x90a60140},
> +		{0x14, 0x90170120},
> +		{0x15, 0x04211010},
> +		{0x18, 0x04a11030}),

[Severity: Medium]
Was switching the fixup from ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS to
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE intentional?

ALC269VC_FIXUP_ACER_VCOPPERBOX_PINS overrides NIDs 0x14 (internal speaker),
0x18 (front headset mic without jack detect), and 0x1a (rear line out),
whereas ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE only overrides NID 0x18 (as a
rear headset mic) and leaves 0x1a unconnected.

Commit 7ee5faad0f8c ("ALSA: hda/realtek - Enable audio jacks of Haier Boyue
G42 with ALC269VC") noted that line-out and internal speaker needed the
previous fixup.  Dropping the 0x1a override will regress line-out if it is
wired there; otherwise, the commit message should explain the change.

[Severity: Medium]
Can matching subvendor 0x10ec in alc269_pin_fixup_tbl false-match unrelated
ALC269 laptops?

snd_hda_pick_pin_fixup() only checks the upper 16 bits of subsystem_id,
vendor_id (0x10ec0269, shared across ALC269VA/VB/VC/VD), and the pin defaul=
ts
ignoring association and sequence.  Any laptop that leaves its codec SSID at
Realtek's default 0x10ec0000 with this common two-jack layout will match.

On a false-matched laptop with separate headphone and mic jacks,
ALC269VC_FIXUP_ACER_MIC_NO_PRESENCE sets AC_DEFCFG_MISC_NO_PRESENCE on NID
0x18, making is_jack_detectable() return false so
check_auto_mic_availability() disables automatic mic switching.

Because alc269_pin_fixup_tbl runs before alc269_fixup_vendor_tbl in
alc269_probe(), a false match also preempts vendor-level fixups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215100839.1332=
110-1-aichao@kylinos.cn?part=3D1
