Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430786;
	b=fnorkfp9BTK/lMNpzIGr7Hyb5W8N+er99df0Qt3tu5AExuYQ981gqMknCzBY5XCPMbFE
	 9uxx66QtKxDP/1RxDRkuJmpeqN0c5n7WX1xWeEVJ/6lKAqNnNLKvj4b0S4q1Y8By7CVQT
	 9oaLipr8wSO5RS2YVE+jEfJIDiibK1sb02w5MA87syP8ajhl8KN3unASPY/Tbx3xog7y3
	 pvgIQq/HGogNPDNlaWQ+6smMW/WIgaALfBeT7t4mAtP1rHUYbNIMfXR90cLRxY+BFfUJH
	 76xNuLTe3Ysr6y1RO50AvW2DWZM3iYfJ5i2yjequ90NO0SLB4jsc+TFPPUbPYybdXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QtDui9cMv0qtO/k6QuUwKUJDRg3mr6ON3uRyUn+aNUE=;
	b=3WcL1CCqrAkJrn40yjxnmYtxze7E1l5iABjp/VbmiY87WhsYVhFUc4aV2cnkzoXoff8W
	 9uiFgeOvvdZyjXGZ79wlWsOFpimmvLqcx7euM27fpleF3pYoN7P54vZYBY+Ja4dThUgPA
	 m00pjiRieOOpbJZzQckfd6hyv3aUuTwe1DAdmpHbrvKvMlvlzsmOgKccRQRXLlf/OBQGc
	 ekaLphZw2jbKHFDvELmt3lHYT4JCSgu3qi0bE3QLt0lk9R6Y5O3bRR85IYvDmoEuW5yyw
	 3e158MZ0/SLNHg5G47z1Mf9CI1Xrc2moUWA43tWrQuyClgJgWqSf/E3NNqOM39vk3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoooLDk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD1606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoooLDk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221581F00936;
	Wed, 16 Dec 2026 14:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430786;
	bh=QtDui9cMv0qtO/k6QuUwKUJDRg3mr6ON3uRyUn+aNUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoooLDk89dqrpQ2rm8WQJNFRMnZrJpTCInDhovshxdMjJ72vGlw3BRtrDQw+OaQsh
	 /dpGyW1yzoOmCr4ZWjOmYu7pbdprvWAC17dsYS3kplAhZ1BuhPn224xp3YSin2r3mP
	 Bj9c/nWXNVsaY6weXx7BFrNdM2Jwc/CbpEQrdfqSDg5qiwyA/J6bWCQ4D5Ih4PjvYs
	 Z7u9FrRTjhXg/RI8JJnegOc+hWd9+JDW8/iSic3hb0O80ukNEzvXXjrzxj8wGEGufp
	 zlrhEn4bSszE6cmZoXITZFsNrUDc+TgyDINSOydrPzkNz5jf1dk1s099ZZ22iyyT9U
	 dQMbwlDTuMzfQ==
Message-ID: <sashiko-outbox-273198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: Intel: sof_rt5682: Disable legacy MCLK on probe
 failure and removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <IFJBvVwthSD2duJ4uESlYUmf7s3AEO2KDPy4zorlQUsQi53N93G0N9Z_6LP2i5FOfe3vHXXBqedeSvjH8AVv4sYEfO6U7gxKoWZ39RNlchc=@proton.me>
References: <IFJBvVwthSD2duJ4uESlYUmf7s3AEO2KDPy4zorlQUsQi53N93G0N9Z_6LP2i5FOfe3vHXXBqedeSvjH8AVv4sYEfO6U7gxKoWZ39RNlchc=@proton.me>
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
Date: Wed, 16 Dec 2026 14:19:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: Intel: sof_rt5682: open-coded devm_clk_get_enabled() in
  probe
--

commit 683a8448d1b43fc02a80753b91acde62e5c36da9
Author: Minwoo Choi <binast.c@proton.me>

ASoC: Intel: sof_rt5682: Disable legacy MCLK on probe failure and removal

This commit registers a managed cleanup action in sof_audio_probe() to
disable and unprepare the legacy Bay Trail/Cherry Trail MCLK on probe
failure or device removal.

> diff --git a/sound/soc/intel/boards/sof_rt5682.c b/sound/soc/intel/boards=
/sof_rt5682.c
> index 88cf5c0ab2e3e..ab71e02cc7237 100644
> --- a/sound/soc/intel/boards/sof_rt5682.c
> +++ b/sound/soc/intel/boards/sof_rt5682.c
> @@ -640,6 +640,11 @@ sof_card_dai_links_create(struct device *dev, struct=
 snd_soc_card *card,
>  					SOF_LINK_NONE,       \
>  					SOF_LINK_NONE)
> =20
> +static void sof_rt5682_disable_mclk(void *data)
> +{
> +	clk_disable_unprepare(data);
> +}
> +
>  static int sof_audio_probe(struct platform_device *pdev)
>  {
>  	struct snd_soc_acpi_mach *mach =3D pdev->dev.platform_data;
> @@ -742,6 +747,12 @@ static int sof_audio_probe(struct platform_device *p=
dev)
>  					"could not configure MCLK state");
>  				return ret;
>  			}
> +
> +			ret =3D devm_add_action_or_reset(&pdev->dev,
> +						sof_rt5682_disable_mclk,
> +						ctx->rt5682.mclk);
> +			if (ret)
> +				return ret;
>  		}
>  	}

[Severity: Low]
Could sof_audio_probe() replace devm_clk_get(), clk_prepare_enable(), and
this devm_add_action_or_reset() callback with devm_clk_get_enabled()?

devm_clk_get_enabled() already acquires and enables the clock and registers
a single devres cleanup that calls clk_disable_unprepare() and clk_put(),
preserving the same teardown order after devm_snd_soc_register_card()
without the extra wrapper and devres allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/IFJBvVwthSD2duJ4uES=
lYUmf7s3AEO2KDPy4zorlQUsQi53N93G0N9Z_6LP2i5FOfe3vHXXBqedeSvjH8AVv4sYEfO6U7g=
xKoWZ39RNlchc=3D@proton.me?part=3D1
