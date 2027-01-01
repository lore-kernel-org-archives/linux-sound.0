Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789213;
	b=q1O9pmRunQCLHK525aWB92eqy0C2i8FliCGTBX2l9Cfjh0qFkFTahUetqtl+hH5Fcs1U
	 nx6XgWg+GwL+7hJni/UuznM0hv2jf226Cd/H0/ASAGoe7uNBUacFOT+tX/Lae4kr85FvZ
	 1ZYh67sSshcT3/k42ftTA8+6ZWGLj/hnaIl4SAiMZydN5Vdl22pk4rvDEFb7Zk1NNrkTz
	 fTCdqdtpDPlT4e6Ex1vUQCqd0/F5BeM3ntyDkE117xTnQ4k+2YyR2U/dib++L2exG+/Nh
	 tCE8XOJ125B5zYYoO+S0ktfO37U8QP8ItSdTyfuyREXBUB4oC3r1NUr5Twva6F2BP+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OuKvD9r73qSH20cO8S/m1Wk30xEgJ335k536B3QYcWM=;
	b=FqxDXDe9wB7hRLlfy4k1KF8dPYFmu1P5Yof7KFxtTGaXT4uYQ7TCLHOeiD968mVgP1zR
	 /25xmydYPuPTDjS2KITNm7BwRgavN1H/EkvYv4Z/bN9drJb9UpnmQglW6pkXojGzfBy2M
	 YReQzG2EVFQbRVlitYDKjqFOLQpLTs350KIrj2hrrCtekO7nz8NYrOzbPSHefJDZ2oPBX
	 X5oZ2ammYDD13q5AxpBHBbre+ku0zbnQcfnP0cVwAs8WEABg6F974NMnDKhBz4+SPtHuJ
	 Yn9p6EW/Cg4vWcOP2qsU5KLxXBEMJ4pryCmawrlwsiBB1ULTK6BD5N5pYZcQzjw3u5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nYB/iCAH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2559C606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 07:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYB/iCAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB2D1F000C4;
	Fri,  1 Jan 2027 07:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798789212;
	bh=OuKvD9r73qSH20cO8S/m1Wk30xEgJ335k536B3QYcWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYB/iCAHPdsZM4LWkVA3EwSYv2bF5LtWCWKnBE/VkhWihjjHvaQzfxXLWcwUS7Avh
	 TME5Sp9OdlL51SYD8eaCNsYjj5+jUyf8d+X6+AsQ74+kmZrf5GVt47/ZWQavnQx4+H
	 GxVQKndSWfB6wG+id2vmggx6pSpN3wSH6c3LKSOJ+OeBeVH6f0yT4o6kt5tOIscwsw
	 7n6vxW02cE7mfu/XwdB3iax2OVnOuPjPFjRXgcxD9S/YZlQnZvIDvMnFIeiVMTGG5f
	 amMoho90aimxn3IvEs7+Uevmerb47tQCh8MXoKQ0jLlm1oPtD0V7GGXT1Mzp44iXJM
	 fDkYUT3qo8cQw==
Message-ID: <sashiko-outbox-294548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mt8196: Turn off the AFE in system
 sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lewis Lakerink" <lewis@retsim.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
 <20270101-upstream-mt8196-afe-v1-2-77616eb9d3d5@retsim.com>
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
Date: Fri, 01 Jan 2027 07:40:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: mediatek: mt8196: mtk_afe_suspend()/resume() race with
  runtime PM
- [Medium] ASoC: mediatek: mt8196: unbalanced APLL clock disable on
  resume failure
- [Medium] ASoC: mediatek: mt8196: genpd power domain leak on resume
  failure
--

commit ab745b60d496b21d9481938b001fa7080b2b0438
Author: Lewis Lakerink <lewis@retsim.com>

ASoC: mediatek: mt8196: Turn off the AFE in system sleep

This commit wires mtk_afe_suspend() and mtk_afe_resume() into
mt8196_afe_component so the AFE turns off during system sleep even when a
PCM stream is open.

> diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/media=
tek/mt8196/mt8196-afe-pcm.c
> index 1194f0557eb84..e29aa46f2dfd9 100644
> --- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
> +++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
> @@ -2283,6 +2283,8 @@ static void mt8196_afe_pcm_free(struct snd_soc_comp=
onent *component, struct snd_
>  static const struct snd_soc_component_driver mt8196_afe_component =3D {
>  	.name =3D AFE_PCM_NAME,
>  	.probe =3D mt8196_afe_component_probe,
> +	.suspend =3D mtk_afe_suspend,
> +	.resume =3D mtk_afe_resume,
>  	.pcm_new =3D mtk_afe_pcm_new,
>  	.pcm_free =3D mt8196_afe_pcm_free,
>  	.open =3D mt8196_afe_pcm_open,

[Severity: High]
Can mtk_afe_suspend() and mtk_afe_resume() race with runtime PM here?

Both helpers call afe->runtime_suspend() and afe->runtime_resume() directly
without runtime PM serialization, checking only pm_runtime_status_suspended=
()
and afe->suspended.  Even for a syscore device, device_prepare() takes a
runtime PM reference and device_complete() drops it.

If playback stopped within pmdown_time, snd_soc_suspend() drops DAPM's
reference, leaving afe->dev RPM_ACTIVE with usage_count =3D=3D 1 when
mtk_afe_suspend() calls mt8196_afe_runtime_suspend() directly.

On resume, snd_soc_resume() queues deferred_resume_work and returns, so
device_complete() can drop usage_count to 0 and schedule rpm_suspend() on
pm_wq concurrently with mtk_afe_resume():

pm_wq                             system_wq
device_complete(afe->dev)
  pm_runtime_put(afe->dev)
    rpm_suspend()
      status =3D RPM_SUSPENDING
      mt8196_afe_runtime_suspend()
                                  snd_soc_card_resume_deferred()
                                    mtk_afe_resume()
                                      pm_runtime_status_suspended() -> false
                                      mt8196_afe_runtime_resume()  <-- race

When both callbacks overlap, regcache_sync() MMIO writes race against
mt8196_afe_disable_reg_rw_clk().

If pm_wq finishes first, mt8196_afe_runtime_suspend() runs twice in a row,
underflowing the reg_rw clocks (including shared MT8196_CLK_TOP_ADSP_SEL).
mtk_afe_resume() then sees RPM_SUSPENDED and returns without clearing
afe->suspended, stranding it true across later suspend/resume cycles.

A similar race can happen on suspend if an async rpm_suspend() is already in
RPM_SUSPENDING when snd_soc_suspend() calls mtk_afe_suspend() before
device_suspend(afe->dev) runs pm_runtime_barrier().

[Severity: Medium]
Does a failed mtk_afe_resume() cause an unbalanced clk_disable_unprepare() =
on
the APLL clocks?

If mt8196_afe_runtime_resume() fails during resume of an active I2S or TDM
stream (in mtk_afe_resume() and in dapm_pre_sequence_async()'s unchecked
pm_runtime_get_sync()), afe->regmap stays in cache_only mode.

snd_soc_card_resume_deferred() still runs SND_SOC_DAPM_STREAM_RESUME, where
dapm_seq_run_coalesced() sets w->power =3D 1 and ignores PRE_PMU errors.
mt8196_apll{1,2}_enable() enables AUD_ENG{1,2} and AUDIO_H, fails with -EBU=
SY
writing volatile AUDIO_TOP_CON4, and rolls those clocks back.

Because w->power stays 1, the later POST_PMD calls mt8196_apll{1,2}_disable=
()
and disables those clocks a second time, underflowing CCF counts and risking
gating shared MT8196_CLK_VLP_MUX_AUDIO_H out from under other consumers.

Open PCM streams also continue running against a cache_only regmap and
disabled AFE clocks until closed.

[Severity: Medium]
Could a failed mtk_afe_resume() leak MT8196_POWER_DOMAIN_AUDIO in the
powered-on state?

mtk_afe_suspend() leaves afe->dev RPM_ACTIVE with its genpd on.  If
afe->runtime_resume() fails in mtk_afe_resume(), it calls
pm_runtime_set_suspended(), which marks the device RPM_SUSPENDED in software
without calling genpd_runtime_suspend() or genpd_drop_performance_state().

When the open stream closes, pm_runtime_put_autosuspend() sees RPM_SUSPENDED
and skips genpd_runtime_suspend().  Because dev_pm_syscore_device(dev, true)
also skips genpd_suspend_noirq() on subsequent system sleeps, the audio pow=
er
domain stays on until a later successful runtime resume and suspend cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-upstream-m=
t8196-afe-v1-0-77616eb9d3d5@retsim.com?part=3D2
