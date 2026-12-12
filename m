Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076428;
	b=RG/CUHoRKXAJ4TVd3n/FBqQ3Z6B83rjHl5pJsigEfIW2KNVDN+iib8cPYm9AFKxrIdGk
	 pWcsRzW2qJ5uVRwduDNd6T4cnyI2nyGO7rVz9WuI0hCU6jbCkecxL2EPGX55CdFuaru04
	 9y+u2APMC8+Yo+0M90Ns/bW302FSbMQxEk7fERdWihMHjIakxNG4IYPcw5CcU+9Wrt/5l
	 EOVaJki9FKPD73O751W/c6r0oPVwLLtUO7qK0+XCvvrmgSqm4jCXEyAZ2SFMkVGuoGGxS
	 H6VosIWrcy08gRVv8/RwqJHa+/+ZSFbjfCSGNediYAobcw3otVDGt9HbZiaKQQ38FLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KU1i8dt3l+WIywDElzIEXKj4mPAP+5f1dTPANZJ3ZHU=;
	b=KyOCdwv1YOHNsNpsyY5kssbw8Zih8Llhz5peEMEiCOVaQ1WyswiJFnLF8RY11hz9AhkG
	 lfYRmlnOOdH2ejCRTrdyKC7bjTY/ZUY3OPsv9XF7pMVxXLx7b7FTcXOUF7rEDqIHpLG1q
	 j3aLy/AQRuJJqNunIMtsPOd9gI8yTU4pF/D0sMHoTJOPyjBSuQgfxx7Fqcok4YvOxBy13
	 LjFYlW19yGkcxisRO6he3qvs9seheQwYwwACNrNC2uy5fMpM4pm6n7tKhUWzVRMoeb3Pi
	 ArxxLQNVIbk/adGYuNV5d1F+vnlj25pRJfg2xwvdOyrreboCbSKpvxjDOzdhQ4H9xJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLX2Zs8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1FD606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 11:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLX2Zs8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5E11F01562;
	Sat, 12 Dec 2026 11:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797076428;
	bh=KU1i8dt3l+WIywDElzIEXKj4mPAP+5f1dTPANZJ3ZHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lLX2Zs8eKKABwvSdxCresCl081S/x8/+NEI0yH3TZuYlS9lIB9n3Gnux8kr2/pasx
	 tpZC58uo33K9SUpzSX1USvENZ236nvTafcXCBO/mJmkKzdGjHYATbYGf/httphBnGK
	 2JUYUbGLbTdnUvbdZ+1ntX+rK17gFtq6H2pRVPDXeYq5w7koy+rNXXGmLuC4jz9DIF
	 KpyualeKiWbwfqpxerQr2tuSG7XIP+uIK2XgpL3MKILYEzE6wmWvAghSjbo80GxRi9
	 Y5Td/VC2LA1PbTQuoZsLnit8blJL1FJQMfjirb2lcKeOY23y5z9Vp/3M/CGgFHrEKg
	 lNqh4w2RmKTnw==
Message-ID: <sashiko-outbox-265498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: Intel: sof_es8336: Unregister the card before
 putting the GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212-sof-es8336-v1-1-105a0c5eb72c@gmail.com>
References: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
 <20261212-sof-es8336-v1-1-105a0c5eb72c@gmail.com>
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
Date: Sat, 12 Dec 2026 11:53:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: sof_es8336: sof_es8336_remove() cancels PRE_PMD speaker
  GPIO shutdown
--

commit f7c260bcebe6fe3d320e98bb50b86cfad00832b4
Author: Suyuan Wang <stevewong@hust.edu.cn>

ASoC: Intel: sof_es8336: Unregister the card before putting the GPIOs

This commit switches sof_es8336 from devm_snd_soc_register_card() to
snd_soc_register_card() and unregisters the card at the start of
sof_es8336_remove() before cancelling pcm_pop_work and putting
priv->gpio_speakers.

> diff --git a/sound/soc/intel/boards/sof_es8336.c b/sound/soc/intel/boards=
/sof_es8336.c
> index a20f3a4b7596a..313d528dc1497 100644
> --- a/sound/soc/intel/boards/sof_es8336.c
> +++ b/sound/soc/intel/boards/sof_es8336.c

[ ... ]

> @@ -796,6 +796,7 @@ static void sof_es8336_remove(struct platform_device =
*pdev)
>  	struct snd_soc_card *card =3D platform_get_drvdata(pdev);
>  	struct sof_es8336_private *priv =3D snd_soc_card_get_drvdata(card);
> =20
> +	snd_soc_unregister_card(card);
>  	cancel_delayed_work_sync(&priv->pcm_pop_work);
>  	gpiod_put(priv->gpio_speakers);
>  	device_remove_software_node(priv->codec_dev);

[Severity: Low]
Can cancel_delayed_work_sync() here leave priv->gpio_speakers enabled
after the driver unbinds?

If the driver is unbound while a playback stream is prepared but not
started, "Speaker Power" is active and sof_8336_trigger() does not run.
snd_soc_unregister_card() then shuts down DAPM, and
sof_es8316_speaker_power_event() queues pcm_pop_work with a 70 ms delay.

cancel_delayed_work_sync() immediately cancels that work before
pcm_pop_work_events() can drive priv->gpio_speakers off, and gpiod_put()
does not change the pin's output level.  The external speaker amplifier
is left powered on after the codec shuts down.

Explicitly calling gpiod_set_value_cansleep(priv->gpio_speakers, true)
after cancel_delayed_work_sync() would disable the speaker amplifier
without turning on priv->gpio_headphone on SOF_ES8336_HEADPHONE_GPIO
boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-sof-es8336=
-v1-0-105a0c5eb72c@gmail.com?part=3D1
