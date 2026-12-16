Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438326;
	b=kPj8xMtmS9DS9b+WAyC5lai3wqkIx7m5JmAP1MP2mre5dVkLPSLeQo3DlbxHc386WquT
	 zxiOyD6QrQx8dzlD2BPRCOTt1pWMyXicEosxQmkfjMweFokyNsnSNX3jJ7gKvaIKZRPNX
	 e4HXosuWHeZq1vPpFxOypgDUqtLUDi1TMLthQPzl01vVrxiAeYdt3Lyz8+j9mDTwFzM8p
	 Qwu3epRiTZ4AWocD/0EtLyPZqM1zBlxjy6xb5XMS3814AF8UOBEMJ+HX6hM/9tpUtVatb
	 p9aV2HMwUYPZVn0UrFv7H+w+EXhsHoy31elnzBE5gboZBkOGkFzWYtrNkqrRTnvegBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4ulHKtEpLEcQs/N4+KP2OdtNqpLApf0FVPbKgUshMPQ=;
	b=qdQcHMv6Kk+o5UBJ/Eg6eowEmSG3S+wYc4Tk5nUW2+ypk3q4rX2gPuaSR6fbq47Q8Wma
	 cCElrdLtKrzsobDxi7fphjIq12c8HJA5N0TGJxQ74GRawJsYsWSU/bp6fACszz6WVgk1i
	 cORLZ+qKHxVDaF1cz/MM45eNKbG72YS5TAri7G2vRKo4oYkHMg4pnxx1+5lWebqGm2gqh
	 z1Tv99SlaYSHwTNHRcXhfJ3cXnCXJMyyU9fLNuCJWc1HIuJsr5KQE7WudsZraiSaTO1P0
	 +3ldHCX3kccgWFCGDCZMcO0cxEUi7CVRimooFQ3rhGrx5FG70KLj7ERjGgKu/GNDl9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiqWMdev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D88606A31D;
	Wed, 16 Dec 2026 16:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiqWMdev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D771F00936;
	Wed, 16 Dec 2026 16:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438325;
	bh=4ulHKtEpLEcQs/N4+KP2OdtNqpLApf0FVPbKgUshMPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BiqWMdevH2qgh64ltGBWmb/mS4aPxIQnYyI3Oe9nnyXEP6ggKrDuCEu55t57AqrsW
	 /miBTR6pzw1B4byj9tppATYUJEtRPAUZUsp3rwoS45xoYBce3zKW+RprQ+P53ksFW2
	 Jf8Go6sPI/Qutc7vtukwdbylI2TTrUkNhtJWvZTccKx9+veW1Yu1dXhdMNeBBOg0vy
	 Ife5sk0hMq1wkHqX1zSYJQP/MC5v0v+4Z++lRfqrUCOGpyQlooLjW8rfCjgSp9VkkH
	 mVO2F1q1AKM6wRjBQ6dDa6Oi5o1chcHGDvfet+MawTaqVvPjpThsJdu03WcaBfNFwK
	 I8H01S4FdHE0Q==
Message-ID: <sashiko-outbox-273466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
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
Date: Wed, 16 Dec 2026 16:25:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mediatek: mt6983_sound_probe() leaves Internal Mic widget
  registered
--

commit 0de43be82d49493223e664cf46ed85f3774898a6
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

ASoC: mediatek: Add MT6983 sound card

This commit adds the ASoC machine driver for MediaTek MT6983 boards with
ETDM speaker amplifiers and optional MTKAIF microphone capture.

> diff --git a/sound/soc/mediatek/mt8192/mt6983-sound.c b/sound/soc/mediate=
k/mt8192/mt6983-sound.c
> new file mode 100644
> index 0000000000000..5126693c9f145
> --- /dev/null
> +++ b/sound/soc/mediatek/mt8192/mt6983-sound.c

[ ... ]

> +static const struct snd_soc_dapm_widget mt6983_widgets[] =3D {
> +	SND_SOC_DAPM_SPK("Speakers", NULL),
> +	SND_SOC_DAPM_MIC("Internal Mic", NULL),
> +};

[ ... ]

> +static int mt6983_sound_probe(struct platform_device *pdev)
> +{
> +	bool capture =3D mt6983_has_link(pdev->dev.of_node, "ADDA_IN_BE");
> +
> +	mt6983_card.num_links =3D capture ? ARRAY_SIZE(mt6983_dai_links) : MT69=
83_CAPTURE1;
> +	mt6983_card.num_controls =3D capture ? ARRAY_SIZE(mt6983_controls) : 1;
> +	return mtk_soundcard_common_probe(pdev);
> +}

[Severity: Low]
Should mt6983_sound_probe() also update mt6983_card.num_dapm_widgets when
capture is false?

On boards without an ADDA_IN_BE link, mt6983_card.num_links and
mt6983_card.num_controls are trimmed to omit capture, but
mt6983_card.num_dapm_widgets stays at ARRAY_SIZE(mt6983_widgets), leaving
the Internal Mic widget registered without its pin switch or capture
links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-aries-audi=
o-v2-0-1bfa21fab238@yahoo.com?part=3D14
