Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500831;
	b=OemXBCi04/7gIE3IECpJRKmouTS628u4dZ6Lk0UZYcQdfjBhwWI+fWwXnu+BpTAOdl18
	 WPRcpfVlMgN0zsjb/WUHlg6zGwKaZXhZuXsqLp3sXQQWqBbk41+grdczkYk5vU5w7yVU0
	 yLcmkl2qx0ukti57yez3fCEUG9oDTgRtQw2ifHxXffSX/ONBVMGHNKs8UMLUWbViOw1F1
	 zSpmmiKXlqZshRLC1i/jD/++1hMCIQlxeGi3pQGghgx+pQkeaUlbDL7DvcyhRrfO5mC+j
	 W9JtxuqNgOcC9xnx/bYNABZAEW4yioJOevZMwknmtEC/2gFhg/8wOHE4wM1tzF4Yh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WUpDZBwa64XPlybVwvMViovSQjfN6qLK1xrDwyGLCeY=;
	b=Cgg0tevniVItDVCLL8kQVQvQF/SqJPyfGAkwnZeq2PiEU6wx5GSBRugjbVm0Hb5b5riS
	 /ba9nuHsgVgY7Q5vbDoO8pEuo7ZVhipaheX/Vc4kjZgAIBdAYmKAqFC/pKVhLXLSekRQk
	 1Zs6aTXeZgC8RL7RpkmyHGUiiHZJwGQwae75mHx64M+yiIOCKqYV7sb9pIKutdYJT+dlu
	 yIftimQjiCcCjQMikPvUN2Ghoa5KgiUpt7INYeCkqnJtgyM7LvdLjgurh+sYZTpLAp6x0
	 pEz1cR+Gy0AX0ETrrBiCgiAb3maK7DCUJTmsO1Ya8bNklC1wcrrdcL5wsum3kiAdjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbedJmXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1E6606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbedJmXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0821F00936;
	Thu, 17 Dec 2026 09:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500831;
	bh=WUpDZBwa64XPlybVwvMViovSQjfN6qLK1xrDwyGLCeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kbedJmXU6AU0WjZHNXDAfd1dgBGLrU8U/pJh9TUd7sy362ieQIKxxYCuUYcAQnSkh
	 YK3BvDWCzKY9Ut1rjLsrFWnf94GPSPUuP04ESrAf/C4atr2YyOSCEt3f4GbnamtAJe
	 ZAUVQynYDJlp/w0KuEhbrZvd6cSIt33vGQWK0BHmsYqpoOgjuESFaEItV2ep0rqtMe
	 RldIhs0s0fIc2b01xSrVtVIyuNEHudyeo6J2PWmbjU/jRtQN6y+IiWuJNMzh2dwyXO
	 xq4OjFRK6NdSkQD8ekKTUAHVFuZuxbjZAWfIdlgpsA3EbfAYX3VsHTBmqJtEN8kg+5
	 syKRf1TWt4VTg==
Message-ID: <sashiko-outbox-274920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: tegra: Avoid resetting an active ADX
Reply-To: sashiko-reviews@lists.linux.dev
To: Sheetal <sheetal@nvidia.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217093251.3984335-1-sheetal@nvidia.com>
References: <20261217093251.3984335-1-sheetal@nvidia.com>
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
Date: Thu, 17 Dec 2026 09:47:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tegra: tegra210_adx_in_hw_params() overwrites live RX
  CIF control
--

commit 47c5c80ff89d8e503d634f1e905d65fa788dd862
Author: Sheetal <sheetal@nvidia.com>

ASoC: tegra: Avoid resetting an active ADX

This commit skips the status poll and soft reset in
tegra210_adx_startup() when snd_soc_dai_active() reports that the ADX
DAI is already active.

> diff --git a/sound/soc/tegra/tegra210_adx.c b/sound/soc/tegra/tegra210_ad=
x.c
> index 238527382a114..7a9ccc7c7d23e 100644
> --- a/sound/soc/tegra/tegra210_adx.c
> +++ b/sound/soc/tegra/tegra210_adx.c
> @@ -91,6 +91,13 @@ static int tegra210_adx_startup(struct snd_pcm_substre=
am *substream,
>  	unsigned int val;
>  	int err;
> =20
> +	/*
> +	 * The ADX may already be active if another stream is running and in
> +	 * this case there is no need to reset it again.
> +	 */
> +	if (snd_soc_dai_active(dai))
> +		return 0;

[Severity: Medium]
Can this allow tegra210_adx_in_hw_params() to overwrite
TEGRA210_ADX_RX_CIF_CTRL while the ADX RX stream is running?

Previously, opening the opposite DPCM direction while ADX was active
failed in tegra210_adx_startup() before hw_params ran.  With this guard,
dpcm_be_dai_hw_params() only checks state for the new direction and
proceeds into tegra210_adx_in_hw_params().

tegra210_adx_in_hw_params() unconditionally updates
TEGRA210_ADX_RX_CIF_CTRL, and IN_DAI sets no symmetric_channels or
symmetric_sample_bits constraints.  Opening the opposite direction with a
different channel count or sample width corrupts the active RX stream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217093251.3984=
335-1-sheetal@nvidia.com?part=3D1
