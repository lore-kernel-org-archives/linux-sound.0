Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079491;
	b=QcTe4Yok7G6obztM0szZIKe0vYnlFvfPveCfWyavcsD6eyTaz/jcxYLm0qEXKEcRcFzm
	 MaBofZBm12Q/pU1+1a22lU3rlZyVT4a6nQG4/rgt2HPVImYymBPkuB3Wfn7mdIGjeiqxJ
	 nxwSPQLVQ4XWb2RENbJA2UKR6OYV9B02l63pS/3oVqCutz5DiE/HnLBi4/Sv6w7nkTF6M
	 ozc8uTd9hFW3e73i9kAlItJ4rTL7F1iQHHX1z4sHZYViHhbAuAg4JD54+AlSQwd8Zbxdb
	 aQQSghXh10JHSa8I7IXoRdoOM1vJrYyGS+Karuf8/qzBbDyp0R19VtCy88SMSU4zrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FyqBLewvEH9NIY1iZaF/oPF6vMr6By2acxYuCuhNFfk=;
	b=2kDtI8hKQn5trhvf7CRPBM8l2t/v9FVc9UTm8CF2SFgItAm5oUCnlyRvTs4GrDeF8zrC
	 CQnwPFye0JKWwLB1XI2wPXkx2XOBswds+9RWAr874p+iBKIjFvJtEPMm3RAlbjPtB3smJ
	 grASwZuapkxXSKQJVYSFxC/j5UzcONvLjnlJIvHrvyZRc2VJxl8tWuOaQBeEaTzqghDeL
	 1S3XZ+A9qvZFVGnImi+Jf7kIqjO6cVNxjo71bEmdJNOUbuaOVgeq+7OKg3ioo6EXJ5Osr
	 OvGXtTaotmC63Ik6qCoETqVuJ1EE1XmiaZYqFugx1Bv4NE6gUqqRxZhbnuuH1JcRt6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huZJlgTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95847606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huZJlgTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316E41F000D9;
	Thu, 24 Dec 2026 02:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079491;
	bh=FyqBLewvEH9NIY1iZaF/oPF6vMr6By2acxYuCuhNFfk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=huZJlgTqSpXIc7A4f1B0XSYGvdab/mRamKSyEsFzFnpQ+ofPGzP6Mltl5oVc/I8le
	 x1uETYG9WmapQLzcJgaXsKjPuU2//tGMQYo/HXjng80/gfk6YtPpsPPb4TbDkpILnU
	 qQrHPtzq9VO+eNAfpqaDD94cOH+ge0Wvdo6dIkOZY0rWIr/vgSpTMUVY7WTMPPpdEb
	 yvgqWDMyhusByTmx2UegrWDYiF7OJpH7mpf6YyznAuK4AN5+hFf+pMpKDc34EUr/1K
	 eodhAtr7AYqRzsOJz1iJdzu5L3m+MPgkgBtsEj+soG0Bc+nlF9c3CmP/nuZ26hHBUX
	 zUUHRq2PRD5VA==
Message-ID: <sashiko-outbox-286762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] ASoC: Intel: cht_rt5677: Sequence headset keys
 with codec bias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurizio Casciano" <mauriziocasciano7@gmail.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261224022004.1746487-6-mauriziocasciano7@gmail.com>
References: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
 <20261224022004.1746487-6-mauriziocasciano7@gmail.com>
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
Date: Thu, 24 Dec 2026 02:31:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: Intel: cht_rt5677: unconditional driver.pm deadlocks
  legacy SST PM
--

commit 8ec28314c3c0264dd349bca79971379e172b8de1
Author: Maurizio Casciano <mauriziocasciano7@gmail.com>

ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias

This commit wires the TS3A227E headset detector to RT5677 microphone bias
with a settling delay and adds machine PM wrappers to quiesce jack
reporting before card suspend and poweroff.

> diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards=
/cht_rt5677.c
> index 48b5630468968..46e1248528777 100644
> --- a/sound/soc/intel/boards/cht_rt5677.c
> +++ b/sound/soc/intel/boards/cht_rt5677.c

[ ... ]

> @@ -639,10 +736,58 @@ static int snd_cht_rt5677_probe(struct platform_dev=
ice *pdev)
>  	return ret;
>  }
> =20
> +/* snd_soc_suspend() does not propagate errors from suspend_pre(). */
> +static int cht_rt5677_quiesce(struct device *dev)
> +{
> +	struct snd_soc_card *card =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (!snd_soc_card_is_instantiated(card))
> +		return 0;
> +
> +	ret =3D snd_power_wait(card->snd_card);
> +	if (ret)
> +		return ret;
> +
> +	return cht_rt5677_suspend_pre(card);
> +}
> +
> +static int cht_rt5677_suspend(struct device *dev)
> +{
> +	int ret =3D cht_rt5677_quiesce(dev);
> +
> +	if (ret)
> +		return ret;
> +
> +	ret =3D snd_soc_suspend(dev);
> +	if (ret)
> +		cht_rt5677_resume_post(dev_get_drvdata(dev));
> +	return ret;
> +}
> +
> +static int cht_rt5677_poweroff(struct device *dev)
> +{
> +	int ret =3D cht_rt5677_quiesce(dev);
> +
> +	if (ret)
> +		return ret;
> +
> +	return snd_soc_poweroff(dev);
> +}
> +
> +static const struct dev_pm_ops cht_rt5677_pm =3D {
> +	.suspend =3D cht_rt5677_suspend,
> +	.resume =3D snd_soc_resume,
> +	.freeze =3D cht_rt5677_suspend,
> +	.thaw =3D snd_soc_resume,
> +	.poweroff =3D cht_rt5677_poweroff,
> +	.restore =3D snd_soc_resume,
> +};
> +
>  static struct platform_driver snd_cht_rt5677_driver =3D {
>  	.driver =3D {
>  		.name =3D "cht-rt5677",
> -		.pm =3D &snd_soc_pm_ops,
> +		.pm =3D &cht_rt5677_pm,
>  	},
>  	.probe =3D snd_cht_rt5677_probe,
>  };

[Severity: High]
Can installing cht_rt5677_pm unconditionally deadlock suspend and
hibernation on legacy SST?

On legacy SST, sst_soc_prepare() runs in dpm_prepare() and calls
snd_soc_suspend(), putting card->snd_card in SNDRV_CTL_POWER_D3hot.  The
PM core then runs cht_rt5677_suspend() or cht_rt5677_poweroff(), which
call cht_rt5677_quiesce() -> snd_power_wait(card->snd_card).

Because sst_soc_complete() cannot run to restore SNDRV_CTL_POWER_D0 until
the suspend or poweroff phase finishes, snd_power_wait() blocks
uninterruptibly forever and hangs the system.  This newly deadlocks
poweroff as well, where snd_soc_poweroff() did not wait on card power.

Leaving driver.pm unset and assigning dev->driver->pm =3D &cht_rt5677_pm in
snd_cht_rt5677_probe() only when sof_parent is true, as in
cht_bsw_rt5672.c, would avoid running these callbacks on legacy SST.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022004.1746=
487-1-mauriziocasciano7@gmail.com?part=3D5
