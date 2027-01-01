Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789233;
	b=46yV7ml/sHQQlSjEKQoWV4nWXBA6NBvGIKkWuBE4MqfLf6TOPFf3hbmY20IzHIv7VvO2
	 ZHsCYb25qlZjIqvNUW88I8dt0bmyFjEMHgt/e9DayVdXg8Q8W7eKd3Q+SAurl08SDkLpa
	 78HV5GKTDFtr/0Jh4/kU0vvTU6gyWRQVUOUi84dKd5FwWTsVi4SRSwKt9RRL3Cu8tHqXT
	 zd+6h6HHxxmkqlQ1YBPSUlU+1VBF4ZmyaS22kp+KhB8//aNcs9gXslZuv5Gezv4Q/gfMs
	 Krqk4GbiM5SidiI5V3+uc8TSFeMTW401+6m/vzIR1cGKWnK68+hwtMslOK1uidAXn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B1x3/i7HWVEtiAZaPaWEAdzf5jhDMGHoStQmxVCDNOI=;
	b=fUJ04dwcldsbt4rkdmTxhcdxIgh3IHXJ5WB3fBtZcacPTarx/RLdcs1xTeEs/JXT7s3M
	 CotAhhuDd8hAWffWh1tct4w9f5zU67SbFMvvPrysSqdSD/qpChL17YvKdsi4qAbaymzi6
	 1ITCsO3sWRLcwL/YADZdnB4fEzZ/xwdE1GDE+liQHl3uYqFE2zXRqh1XjJTIoXgbFqRmn
	 nsp4cC0Glbz1s2zYYUw2xq1GplqzJClsHYyGNkC5Rm7Me8qrYk2RHPU+icAIOSWiixgdx
	 YfOIWm2j4iNTBm2eEZP85H7gokFEk4H7IpFavbmvC8+cNI++ajsLSAM/nvE0CIBKAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckXKiW8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFA7606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 07:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckXKiW8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A231F000C4;
	Fri,  1 Jan 2027 07:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798789233;
	bh=B1x3/i7HWVEtiAZaPaWEAdzf5jhDMGHoStQmxVCDNOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ckXKiW8lSWktJp71Vn3YdOM1+FK03Wxwe3otyaRqZpBcw6Yo3vjm7lWSjHbOX9l/1
	 crqm1f/7o90FWwf4/xie7T9Qga97y5YUk62SDqoBJTGV9pWmm/I8MLqxau+QTYKCKo
	 yXjU+q8H1CHUBr9uVW5Awcm6xq1ppVLqkQBZEI7Gpwnsnr3s8lYCxhcQoYoQohnztl
	 EBETniLCsOn4EdgvKRzrJAPS0vmcvCv28Q2atAPStI4xa0MMpsH2QsjTA7k6lloxpX
	 u/A80HaQQdPaPfKP5dxEbTsDP/Z4G90N+pCqTCCF0ikqx2B3XWye+CVa9fzm6Sfz+L
	 035TqyQMdvDdg==
Message-ID: <sashiko-outbox-294549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: common: Handle a failed resume in
 mtk_afe_resume()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lewis Lakerink" <lewis@retsim.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20270101-upstream-mt8196-afe-v1-1-77616eb9d3d5@retsim.com>
References: <20270101-upstream-mt8196-afe-v1-0-77616eb9d3d5@retsim.com>
 <20270101-upstream-mt8196-afe-v1-1-77616eb9d3d5@retsim.com>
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
Date: Fri, 01 Jan 2027 07:40:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: mediatek: pm_runtime_set_suspended() in
  mtk_afe_resume() leaks genpd
- [Medium] ASoC: mediatek: mtk_afe_resume() pm_runtime toggle races with
  snd_pcm_open()
--

commit 5ea6a347ff86750dde60f90cc41e83811ad079e9
Author: Lewis Lakerink <lewis@retsim.com>

ASoC: mediatek: common: Handle a failed resume in mtk_afe_resume()

This commit checks the return value of afe->runtime_resume() in
mtk_afe_resume() and, on failure, marks the device as runtime suspended
via pm_runtime_disable(), pm_runtime_set_suspended(), and
pm_runtime_enable() before returning the error.

> diff --git a/sound/soc/mediatek/common/mtk-afe-fe-dai.c b/sound/soc/media=
tek/common/mtk-afe-fe-dai.c
> index 34a6990c4941b..4da3522ad485b 100644
> --- a/sound/soc/mediatek/common/mtk-afe-fe-dai.c
> +++ b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
> @@ -352,12 +352,21 @@ int mtk_afe_resume(struct snd_soc_component *compon=
ent)
>  	struct mtk_base_afe *afe =3D snd_soc_component_get_drvdata(component);
>  	struct device *dev =3D afe->dev;
>  	struct regmap *regmap =3D afe->regmap;
> -	int i;
> +	int i, ret;
> =20
>  	if (pm_runtime_status_suspended(dev) || !afe->suspended)
>  		return 0;
> =20
> -	afe->runtime_resume(dev);
> +	ret =3D afe->runtime_resume(dev);
> +	if (ret) {
> +		/* The AFE is off, so stop runtime PM from turning it off again */
> +		pm_runtime_disable(dev);
> +		pm_runtime_set_suspended(dev);
> +		pm_runtime_enable(dev);
> +
> +		afe->suspended =3D false;
> +		return ret;
> +	}

[Severity: Medium]
Does calling pm_runtime_set_suspended() here leak the generic PM domain
on drivers attached to a genpd, such as mt8173-afe-pcm?

When a stream stays open across system suspend, genpd_finish_resume()
powers the domain back on during resume_noirq.  Because snd_soc_resume()
defers mtk_afe_resume() to a workqueue, genpd_complete() can run first
while dev is still RPM_ACTIVE and leave the domain powered on.

Unlike pm_runtime_force_resume(), pm_runtime_set_suspended() does not
power off the genpd.  When the stream closes, pm_runtime_put_autosuspend()
sees RPM_SUSPENDED and skips genpd_runtime_suspend(), leaving the domain
powered on until another runtime resume/suspend cycle or system suspend.

[Severity: Medium]
Can toggling pm_runtime_disable() and pm_runtime_enable() here race with
a concurrent snd_pcm_open() on another stream?

snd_soc_resume() runs mtk_afe_resume() asynchronously on system_wq, so
userspace can thaw and enter snd_pcm_open() (which does not call
snd_power_wait()) while disable_depth is non-zero:

kworker                             CPU1
mtk_afe_resume()
  afe->runtime_resume() -> err
  pm_runtime_disable(dev)
  pm_runtime_set_suspended(dev)
                                    snd_pcm_open()
                                      ...
                                      pm_runtime_get_sync() -> -EACCES
                                      mtk_afe_fe_startup()
                                        mtk_regmap_update_bits()  <-- AFE o=
ff
  pm_runtime_enable(dev)

snd_soc_pcm_component_pm_runtime_get() ignores -EACCES (and treats 1
from the window before pm_runtime_set_suspended() as success), leaving
usage_count incremented while the AFE stays off and RPM_SUSPENDED.

On mt8173 and mt2701, mtk_afe_fe_startup() then issues unclocked MMIO
writes, and subsequent PCM ioctls run against a suspended AFE without
calling pm_runtime_get_sync() again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-upstream-m=
t8196-afe-v1-0-77616eb9d3d5@retsim.com?part=3D1
