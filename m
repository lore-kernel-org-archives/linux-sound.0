Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139238;
	b=Z877PtkpuaoiQvxEaObSReuOPBf4PbaLKj7zVkjVuUo6h58J1BDuJ+A8p7ZG9EI4jjHr
	 UV9X/4D53iHXFnaPwOkBGunVA9bYd6lOnJoT3CZWhtfzx/zKKVJ7q2HEBjsR0O1uEX9cp
	 iwt4p37QfMls6e8HxZ1fN6ZXT8qX8WAyoEkhCC021t6U573GIAzAIptQT0lax2K5XATO1
	 0cpZRDeyE6tMxtm7HbRAzPszyYgk0YQ5LY4ncMaVq0a6LEcYOKdapdbvi3G6WLx3lYENc
	 8eULtGZHiJbGwvrCOF6PwqHLOJDcu6LlYdxFsar/1oX+V457vcaE9kWPQZqsOfHUXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GaQzeGXN3hFxAaWIN4/5mQZElHiQWPTU2esr2tTDNiU=;
	b=DO421kZITWJX+phTEsKP19+0z7DVHBovyQdVeiilHQLHIp8iTqW6I1RSXMaGwLoQ+Xdu
	 xTFCtq3hI+RqD++4lhEzIEZLfuEpos4vve4Tlfd57sytSxQuH6lk4QfzgUgfLPZ/0grjU
	 xiMvJC6cwchAaY2nTz4MefjLDWSyb20vNvSYyOKwylr3/DL+Cx732yPKZ0a1DE+HHTprU
	 3yIEZcD02UptZesAtJvF81+Tjvg07hvwL06pkxqXlKQbLgIkQjB4U3RfMvu1XSnOS8QFe
	 L9H1DmBrb2zEgsbeWW3tlkVAkF3OwmIovs459athaAyFpqAs3NJCglPBv6iC8fSgFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqZU7w5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD08606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqZU7w5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282871F00936;
	Sun, 13 Dec 2026 05:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797139238;
	bh=GaQzeGXN3hFxAaWIN4/5mQZElHiQWPTU2esr2tTDNiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KqZU7w5uzMVO1oaCmozMohZ75yn/0+N2bYf4ShfcH5qAQAFZxz4hExqJ41jRH/dDb
	 YUOlk3zGuNhjk6teQU3SCtZ5wZugE+Wy+g+BClieqBjTasjVzKBlWv73PlP1u4tXpY
	 pp0e0wNEWlBm7MKEqA+QR9lhCKX5ZibLYdcH6w9T3Qr8GP/iJKmjUY72GbeuoOmdSB
	 FdC7GzLxJXmrfznFx/9xXC0iviShbLS7AJz3jcd0tpq8h7ca44b6OSXcFgFnla4Bmk
	 IH8YFMo7bD6s7vSOqLfQ+W197ViI+lfBH45+Xayf1Gx+HNafhiBnE1su4Gh7Xvx1oS
	 Kaa9HRkxKZS8g==
Message-ID: <sashiko-outbox-266308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/22] ALSA: mixer_audient: Replace the Audient iD14
 MkI FU 12 control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261213050334.4145299-22-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
 <20261213050334.4145299-22-mrwillporter@gmail.com>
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
Date: Sun, 13 Dec 2026 05:20:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: usb-audio: non-volatile FU 12 control silently discards
  Main L/R writes
--

commit 653c8c6a65901e4e267a55181dbb1ac4a3ad609e
Author: Will Porter <mrwillporter@gmail.com>

ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control

This commit replaces the generic UAC control for Audient iD14 MkI feature
unit 12 with a custom cached control in mixer_audient.c that holds the Main
L/R channels at 0 dB and avoids broken GET CUR reads.

> diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
> index ce123a2bfa004..de076f3833b17 100644
> --- a/sound/usb/mixer_audient.c
> +++ b/sound/usb/mixer_audient.c

[ ... ]

> @@ -858,6 +936,14 @@ static int snd_ctl_audient_set(struct snd_kcontrol *=
kctl,
>  		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
>  			val =3D e->values[v->enumerated.item[i]];
>  			break;
> +		case SNDRV_AUDIENT_CTL_ELEM_TYPE_ID14_FU12:
> +			if (i < ID14_FU12_MAIN_CHANNELS) {
> +				val =3D ctype->max.integer;
> +			} else {
> +				val =3D snd_audient_fu12_from_ctl(ctype,
> +							v->integer.value[i]);
> +			}
> +			break;
>  		default:
>  			return -EINVAL;
>  		}

[Severity: Medium]
Does silently overriding Main L/R writes on Monitor Mix Playback Volume
violate the ALSA control UAPI contract?

Because SND_AUDIENT_TYPE_ID14_FU12 sets SND_AUDIENT_CTYPE_FLAGS_CACHE,
snd_audient_add_ctrl() registers it as a non-volatile read-write control
without SNDRV_CTL_ELEM_ACCESS_VOLATILE or SNDRV_CTL_ELEM_ACCESS_SKIP_CHECK,
while snd_ctl_audient_info() advertises 0..127 on all four channels.

When userspace writes a value in 0..126 to channel 0 or 1,
snd_ctl_audient_set() keeps the hardware and readback at 127, leaves
ctl_val->value unmodified, and returns 0.

This fails tools/testing/selftests/alsa/mixer-test (write_valid) on writes
to channels 0 and 1, and triggers put-verification mismatches in
snd_ctl_put_verify() under CONFIG_SND_CTL_DEBUG while copying the unapplied
values back to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213050334.4145=
299-1-mrwillporter@gmail.com?part=3D21
