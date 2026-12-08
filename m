Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769891;
	b=rn0xT7BamFjW0U48xlk3tOea7l0+4cXLuOi1hd3nwuPjU+HYZ5pcPj7ZaGtLlFe8Nm7C
	 XmGzjkdLYoa4HDd+BDGJkOJcEI8OaFicRGx8UeaJExFDsrBx3OfleZwuzf8n93E00BGEB
	 Pcj0naPBin0vpLm7DKdfc1zc+Ey3IQ5Iz7ODRTRN8LS4H4FakX9Z4FhgBZoPVf5EI3Gvq
	 JxihMeLMmVwPoVCcBlEfqxG8AKthIvtePdBsRkewvDe1erAjL3JNAg41eDSkBE+S9adOS
	 PES3BBkxfoee6L/QJlwbDf/ehOGz4PreoTt3/Umvq9Cas8aQQwmOtDG4/a/yQqgyIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nmepq/cNk1F7td+SNpKet4UVE7rGkF3qFDMZXy44Zug=;
	b=wBP8xonfYOaflLicQ8chqn6mdavtqJIHwD5Po1incAYhIlvJIE1TOvzgw9/0NVJHkDl+
	 AELPKk7FXbqxDfuF06RWBdFowlpauHCjoXySvDd+RZqjclvxzebVQNwuJD8CdSLMILJZg
	 qgGOgHs6tRDGKp+o2iVRL8t8VxtbV1CNbSYYBAdmeaF7PSqaIULAnjJ4iSChpsYxoxEfu
	 iCleLkqOLCUHqDLt5rzwvuGYUzkfChPbP6f5zVPt5Qa7q0xt8ooWyxNE5YGni0jaBJ9UQ
	 Ohz3LaeSdtwD5gMk4gm+qhhgo6BUEllXnRPQrp1erKYR7d3z4USjdkUWnd/yIhi15Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDl6sBt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062A9606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDl6sBt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419031F0092B;
	Tue,  8 Dec 2026 22:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769890;
	bh=Nmepq/cNk1F7td+SNpKet4UVE7rGkF3qFDMZXy44Zug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GDl6sBt7MeH9VgP5felVqK+XfnhXfkimrckVD15dK6949KniZan8JphTW+RyXuGoZ
	 Ca75Lozjwu+hIpbk28SuUNFpl0es9cHEOT+h0jMW49qSc9ejyop5CNd2pVybMs1WUB
	 C262Mm+1E0moVnVz7hBSZ6GWjAKD4KQRyq6au4kAzilIoHpAF4BFskyBohl1lbYGa4
	 +I/XKLpaOP+rnqhiEBQ+GJOq+QdBcQ9H4/7NUV2qA+syPzVJh3Sjoc35QJy4nO04ZS
	 t+0T93Pdes0NDA1eJOaGYOlnprbiJwUDxfnK1AqgeKN0aX2onZHbN8SrtYWLDROQ0U
	 CiIbgHFQ/nX6A==
Message-ID: <sashiko-outbox-257630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix incorrect fixup definitions in
 alc269
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sungwoo Kim" <iam@sung-woo.kim>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208222448.2933219-1-iam@sung-woo.kim>
References: <20261208222448.2933219-1-iam@sung-woo.kim>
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
Date: Tue, 08 Dec 2026 22:44:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: hda/realtek: dual-codec fixup suppresses HP jack headset
  callback
--

commit 3c540183a54469bbc84b1391d8298ae2604eba03
Author: Sungwoo Kim <iam@sung-woo.kim>

ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

This commit adds a missing zero terminator to the pin table in
ALC255_FIXUP_PREDATOR_SUBWOOFER and changes ALC236_FIXUP_DELL_DUAL_CODECS
from HDA_FIXUP_PINS to HDA_FIXUP_FUNC so alc1220_fixup_gb_dual_codecs() is
called instead of being treated as a pin table.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index 768dc5b4bff56..a43029725e7f6 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c

[ ... ]

> @@ -7272,7 +7273,7 @@ static const struct hda_fixup alc269_fixups[] =3D {
>  		.chain_id =3D ALC269_FIXUP_DELL4_MIC_NO_PRESENCE,
>  	},
>  	[ALC236_FIXUP_DELL_DUAL_CODECS] =3D {
> -		.type =3D HDA_FIXUP_PINS,
> +		.type =3D HDA_FIXUP_FUNC,
>  		.v.func =3D alc1220_fixup_gb_dual_codecs,
>  		.chained =3D true,
>  		.chain_id =3D ALC255_FIXUP_DELL1_MIC_NO_PRESENCE,

[Severity: High]
Does enabling alc1220_fixup_gb_dual_codecs() here prevent
alc_update_headset_jack_cb() from running on headphone plug-in?

At HDA_FIXUP_ACT_PRE_PROBE, alc1220_fixup_gb_dual_codecs() calls
alc_fixup_dual_codecs(), which sets spec->gen.suppress_auto_mute =3D 1.  Th=
at
makes check_auto_mute_availability() return early without registering the
call_hp_automute jack callback on cfg->hp_pins[].

The chained ALC255_FIXUP_DELL1_MIC_NO_PRESENCE -> alc_probe_headset_mode()
sets spec->gen.hp_automute_hook =3D alc_update_headset_jack_cb without
registering a jack callback itself, and snd_hda_jack_add_kctls() only
registers a NULL callback.

On boot or S3/S4 resume with headphones unplugged, alc_update_headset_mode()
runs alc_headset_mode_unplugged(), which on ALC236/ALC3204 (0x10ec0236)
hardware-mutes NID 0x21 via alc_hp_mute_disable() and writes unplugged COEF=
s.

When headphones are plugged in later, the jack unsol event has no callback
to unmute NID 0x21 or leave unplugged mode, leaving headphone playback
silent on the affected Dell laptops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208222448.2933=
219-1-iam@sung-woo.kim?part=3D1
