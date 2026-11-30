Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057689;
	b=CeGtL179NSZPvChmI+e+0uyaY40RC4LekZzyEIUjouhaQU4b62+u7MVX9LW19CWGtgyN
	 eBkG1xZup48beCahCU3cyqkqV0fpHqKST5hqFy4N+zQT2YvDDyx9xrMMn9a/CEGG1BNKR
	 otRRKtp38DYTAwwPlboq1Y9zzs6LU4c4xdKOmxgCWFxLzSQTrhqiVmIh1PI2rmtuu9bxu
	 OR0RuCgQ/LCK8Q4xrfqUy/jmycFsBRrXYUMc6Hz5A4B6VqVrFe2/fBDsCiGWE6ExJV6Gt
	 Zoj68W3vfx+NPiaTsAAV508NNjcacdms7SzX9By6UbwXOayxSGiPfojkQxY8iVVemOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057689;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pdRzGuN445lFvnoZPrS5K3+GJgyYQy96BclmGJw4arU=;
	b=ZzyYMgr5S9gAUWCLz1Hbi7s++NMY0uA0wRcMawx/UZ5HoZfXBIHJRgDvG2ZWm+neMJML
	 eCRiFOBjPYtR6Cdb+5BFTEhbqTFwZSA0ZlLYvnIfmFD7Cw7wi98l7uiKwHGCEuPUtgzaR
	 tr446NK1QPbXCErYtrolKdrJw2M+tKimplAeOAAia1dfLP0dhdBlutPqqAnlt744NC0D4
	 uE8T7CA8iY/xP1+HTI4mgwFxP9qThlhmrFlfYN7ZHqHYBXmW6l8ngrszXUfGVnGcuAxmG
	 W6vc2ZzLE63Dr8mFwxxdhv1Ct5MuqTFJZmjBAUP+Ny+n9waxDKA4GobxPFJeBiZKFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8EurRql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C2D606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8EurRql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C3A1F00896;
	Mon, 30 Nov 2026 16:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057688;
	bh=pdRzGuN445lFvnoZPrS5K3+GJgyYQy96BclmGJw4arU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=C8EurRql30FKK1movuWfavnSgmTFkvUABtfCJ5u3cmcfPOBwN2JXCVUGEESb5s6ta
	 Q5R6UlG3M5EYODJFbebY5FlgJDB7yqwy5SYq6i0+sibDmxOeD4wKXPSddZzixNyChd
	 E1EqInUrLTcD7D/LIGh3bhV1//Sh3PaBg6mbjyoIz0YeDUx2JMcubNrqvWXC9Lj2mU
	 VcfCJ+zpTjME9XYha+j2sD2BJ5jb+zKGTtyh1ryo+1pjaygIEFQh3zHa06yRZqg/SD
	 f4jYuW+L/FqsZKLH9gVJwxZ10ZNSRnr76LXH9rGbKR6LshxBYDtWJO/7EdIdQf1Xf2
	 myACWgVbRZDFw==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
From: Mark Brown <broonie@kernel.org>
To: Rafael Diniz <rafael@riseup.net>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
In-Reply-To: <20261128092306.1566199-2-rafael@riseup.net>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
Date: Mon, 30 Nov 2026 16:54:42 +0000
Message-Id: <179605768224.253439.5326941105161680687.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1401; i=broonie@kernel.org;
 h=from:subject:message-id; bh=VfBscCeQWd4B4ewWtJmkCyffykCUyUr5BCTUsAkhKXg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5V4W23j/QKSHMu4DxKJ+R3HN1sfpeI67Lp57fnxg9L
 f+6xZapHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhItwDD/+rtTeE7554/NFm8
 8dDqI5F7zhV8Eco1ajhw8dnsIw32id8YGZY0CrE+8D7VFqbF+9/x7q3Hlp1G2RGGx+zmXhfmmuY
 nyA8A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The datasheet's power-up sequence powers everything but the outputs,
> sets the other registers, activates the digital audio interface and
> clears OUTPD last.  The driver has ACTIVE as a supply widget of its own,
> which DAPM powers ahead of the ADC and DAC, so every stream start powers
> a converter up under an active interface.

> Power the ADC and DAC from one supply, with the interface inactive, and
> set ACTIVE from the same supply's POST_PMU event once they are up; clear


> +#define WM8731_PWR_CONVERTERS	(WM8731_PWR_ADCPD | WM8731_PWR_DACPD)

> +static int wm8731_converters_event(struct snd_soc_dapm_widget *w,
> +				   struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	switch (event) {
> +	case SND_SOC_DAPM_PRE_PMU:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS, 0);
> +		break;

...

> +	case SND_SOC_DAPM_POST_PMD:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS,
> +					      WM8731_PWR_CONVERTERS);
> +		break;
> +	}
> +	return 0;
> +}

This means we'll always power both the ADC and DAC, even if only one is
in use.  I'm not sure any of the users of this device are likely to be
super power sensitive, but it's possible.

-- 
Mark Brown <broonie@kernel.org>
