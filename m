Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798778081;
	b=Hpd9Vm2PWEZh2pJuwwmHCaPA4nVAtp6otWEkthy2E81Xwea3Ch2YG+pFsEjMGuUZCC5y
	 hw9m5zkf+DBG9nLyPhzvLcPhEzQhQjjsqa7ecVErMgCNw0X24P4mPA8oCvvlmuOST4aI2
	 zKYzuk2flfRBph6oMY0/8jWsDfJkB8HFsSC6u14dhQjxdInsnSqnSWQS0Zol5qOp7CC7a
	 To6dh1IVuOFnzc2zY9lo6FlRj4MHCcus2vaLrp9yuBi2aDIqhvG8RQQre7GB75yOmUcfj
	 cTOBQLr8VfL1rpi+5lLXiJy8ekcwL6XW2k4ph0ktPKKV+aybNCM6dKjjWYX50CEnzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ltHXNR/NLCIl5ijMjKZ+1Wt7ijnnykjS3AiGn2wUtQw=;
	b=J/C7DHEblmrTjETbHYMclcAv8avDOlup2+oN0FuI02/v5Ixl1nHW75lciqJLqSm3355o
	 Z1Byqeqd3FwZIznkvdtNMEeeQIRRR/SxCQknTqBxKhd4UdBmmAkXX6LAdwLIOwMXh3DHl
	 6EoWxeRHbV/3Ep2cskiKrrumRypchxM+Pa5e5Z60fq5BtXfczk/5PncBV44P+qNoscOtI
	 S+tBwOl28Ni7qwJxnjoKdXi+l7/f8SwNSyicXm1+HWrxGbVzDoappQSd1i1+htygw0njj
	 LssbiamVElnGhPwm0EuBTs866qY+Rfosivd+Vr/R8a2NSZKp765fQ2pQyaopBrTfM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMorOY7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DF5606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 04:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMorOY7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DA891F000C4;
	Fri,  1 Jan 2027 04:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798778081;
	bh=ltHXNR/NLCIl5ijMjKZ+1Wt7ijnnykjS3AiGn2wUtQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SMorOY7qgbDaRDlEDhjru8mDm8UiAwA22nQlvA+n1Vao3KHIMb63W6+ywsVvwjPKY
	 YLSmrHoc/ncfYjOQWAzHvDtuaVGXKsmLnrT/HP/7Py7WQPJ3gCWPCvUAiXIJGzqR4l
	 Mh8WgihfIzr6mvCMb0IA88V6VrIMQY8guSr3+laxw9jurE39PntULOzqCrDRl/UHkx
	 VTTpnfir+EiT9IzdBoHWQJMcRHG56Ylx+NMXOCbUajtqat4sDWMeWx4xsrdfVRNaaN
	 5RtyvPyICNssfPinLZElkIrdALjAcBgJRh2ryiLmNkrajTDzcQuzUysZIosu9ZEnuy
	 93bct5ixSRVxA==
Message-ID: <sashiko-outbox-294501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: rt5682s: Register the DAI clocks in
 the i2c probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lewis Lakerink" <lewis@retsim.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-upstream-rt5682s-card-rebind-v1-1-795f0f015a4a@retsim.com>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
 <20270101-upstream-rt5682s-card-rebind-v1-1-795f0f015a4a@retsim.com>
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
Date: Fri, 01 Jan 2027 04:34:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: rt5682s: UAF of component in DAI clk_ops during devres
  teardown
- [Medium] ASoC: rt5682s: racy rt5682s->component load before
  rt5682s_clk_check()
--

commit a51132e7f06ab053d2b1eafa1634f3c7d629b4d9
Author: Lewis Lakerink <lewis@retsim.com>

ASoC: codecs: rt5682s: Register the DAI clocks in the i2c probe

This commit moves DAI clock registration from rt5682s_probe() into
rt5682s_i2c_probe() so the devm-managed clocks are only registered once
per i2c device.  It also updates rt5682s_bclk_recalc_rate() and
rt5682s_clk_check() to use rt5682s->regmap instead of rt5682s->component.

> diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
> index 136a0bffc7477..bace0ad463014 100644
> --- a/sound/soc/codecs/rt5682s.c
> +++ b/sound/soc/codecs/rt5682s.c

[ ... ]

> @@ -3306,6 +3304,10 @@ static int rt5682s_i2c_probe(struct i2c_client *i2=
c)
>  		break;
>  	}
> =20
> +	ret =3D rt5682s_dai_probe_clks(rt5682s, &i2c->dev);
> +	if (ret)
> +		return ret;
> +
>  	INIT_DELAYED_WORK(&rt5682s->jack_detect_work, rt5682s_jack_detect_handl=
er);
>  	INIT_DELAYED_WORK(&rt5682s->jd_check_work, rt5682s_jd_check_handler);

[Severity: Medium]
Can registering the DAI clocks before devm_snd_soc_register_component()
cause a use-after-free of rt5682s->component during device removal?

Because devres unwinds in reverse order on i2c unbind or module unload,
struct snd_soc_component is unregistered and freed before the DAI clocks
are unregistered, with free_irq() running in between.  Neither
rt5682s_i2c_remove() nor rt5682s_remove() clears component or master[].

CPU0                                CPU1
devres_release_all()
  devm_component_release()
    rt5682s_remove()
  devm frees component
  free_irq()
                                    rt5682s_wclk_prepare()
                                      rt5682s_clk_check() -> true
                                      snd_soc_component_update_bits(...)
                                        <-- use-after-free
  clk_hw_unregister()

If AIF1 was configured in provider mode (SND_SOC_DAIFMT_CBP_CFP), a
concurrent clock consumer or clk_summary read landing in that window
passes rt5682s_clk_check() and dereferences the freed component (for
example via snd_soc_component_update_bits() or component->dai_list_head).

Using rt5682s->regmap and the i2c device in the remaining clk_ops
callbacks, or registering the clocks after the component, would avoid a
dangling component pointer during teardown.

[Severity: Medium]
Does exposing the DAI clocks before rt5682s_probe() also allow a NULL
pointer dereference in the remaining component-using clk_ops callbacks?

All six callbacks (such as rt5682s_wclk_recalc_rate() and
rt5682s_wclk_prepare()) load rt5682s->component into a local variable
before calling rt5682s_clk_check(), with no lock or memory ordering
shared with rt5682s_probe() or rt5682s_set_dai_fmt().

CPU0                                CPU1
rt5682s_wclk_recalc_rate()
  component =3D rt5682s->component
    /* NULL */
                                    rt5682s_probe()
                                      rt5682s->component =3D component
                                    rt5682s_set_dai_fmt()
                                      rt5682s->master[RT5682S_AIF1] =3D 1
                                    rt5682s_hw_params()
                                      /* rate !=3D 44.1/48 kHz */
  rt5682s_clk_check() -> true
  dev_warn(component->dev, ...)
    <-- NULL pointer dereference

Because CLK_GET_RATE_NOCACHE is set, a debugfs clk_summary read can enter
rt5682s_wclk_recalc_rate() immediately after registration, cache a NULL
component, and dereference component->dev once the card binds.  The same
race affects the other five callbacks if a consumer calls them early.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-upstream-r=
t5682s-card-rebind-v1-0-795f0f015a4a@retsim.com?part=3D1
