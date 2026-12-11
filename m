Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991869;
	b=k+Zl3m5kwbGWalGVksNX/fBOzXoSs0CiVOY0ygpEUXAJC9CcUYmRC50he6IwFh+3DHSw
	 T7uQVLpF1Rifpu0YOH1QZgVL61lVdNDBzN2xbkC5ctmu5Q3Cr5DFH9EYFTiQweDT9AOIk
	 xZ8L7Cyf2XAZFjeU6IN027eM0BviEh3HmfyJ2ddzbQ5znYUIAp7d5BQN4IYfoj6dYcpZE
	 XQn4OX7B5vNtUStA7bSMhdIA34Pvh6Uo2tgJgfKbgocevW2LJNFHvJA2srE1FDh+cJ4bN
	 tfcze6dPIQzUQQL+vdiONjvUdueB4Hh5KpP7BtBBv+N7xWu/RFsmIHTmuJzKYY4WGyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1F5i2UUY1YgWBaVDQoEEEv6TfnVWkElXP7frhw6YHo=;
	b=5GsiwNl2u14dQEO51UueXh+HxEivy07Ay5zZ/4PCVs+C681/U+JuIvEG+Ljldyn/5/7l
	 Pvn+LxeH/D3qAfJPOxfeM9+21cAPJuXM9GVRLxVNodg6iOIqxDY0GDw+RNB/vTD8e4t5j
	 3aMS2Bs9pWVP2r18+tHi42wAD97H12UodC8ymbEExh/5k9Xh1j8F/MbCxmzWjR/2v25hj
	 aVOb5ZsuwHbT0p360ZFAwfko2hW2I6H7NmwrWA0nR1hUjU+fx681BFVQk4k5kPsc2XpQg
	 PzZIC8vmdjpeD811+Bmkt8/WRMfCqaM3hgnZ6R57x8wbcfDjOELQItkyyRtOoWoCRyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1OFdJ1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3799A606A32E
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 12:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1OFdJ1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F330C1F00A1B;
	Fri, 11 Dec 2026 12:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991869;
	bh=F1F5i2UUY1YgWBaVDQoEEEv6TfnVWkElXP7frhw6YHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1OFdJ1xJQcSeYAaDQLl5ngr4PIyQ6Y1J6K/AMxmCpszTjFh7KFvxce8HSSjHU8kd
	 SgnE7QAiq/CqJLlhAQqW/05C+Rrwo/I3dm56rJ15sbNwobiNdXLNCWOhaJLMu6mw1x
	 SigcHKwqyEWSgj6MjHlbRfrBG9yTnPnWpYki/yeLk5A/QVmeA3JdKb509NDGrW+fD8
	 Rj21DRI0nHiQ6hc3L8JpFtRyaiPUTL7rrsvTHTZ3dg55Z5l+QZ80BNuBKrrwqf3KxV
	 ZQXc9zngneGZU3yR1GRSue1Ojpy18t1qt7zzj9lUL9A0oeQzo4M8eYk25wkkHizuNn
	 AAivzSVm7IJBA==
Message-ID: <sashiko-outbox-263377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/15] ASoC: mediatek: mt8901: add SoundWire DAI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211100320.55882-12-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
 <20261211100320.55882-12-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 12:24:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: mediatek: mt8901: commit message claims SoundWire DAIs not
  in diff
--

commit e09fd76270b2ee1057cb1380252789e1997e60cf
Author: Trevor Wu <trevor.wu@mediatek.com>

> ASoC: mediatek: mt8901: add SoundWire DAI
>
> Add the DAIs that connect the MT8901 AFE memory interfaces to the
> SoundWire managers, together with their DAPM widgets and routes, and
> register them in the AFE driver.
>
> Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
> Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
> Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>

[Severity: Low]
Is the commit message accurate about adding SoundWire DAIs?

mt8901_dai_soundwire_register() leaves dai->dai_drivers NULL and
dai->num_dai_drivers 0, registering only the AFE interconnect DAPM
widgets and routes.  mt8901-afe-common.h also defines no SoundWire DAI
IDs, leaving MT8901_DAI_END equal to MT8901_AFE_MEMIF_END.

Since the SoundWire DAIs themselves come from the separate SoundWire
manager driver, the subject and description could be updated to state
that this patch adds only the SoundWire DAPM widgets and routes to the
AFE driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211100320.5588=
2-1-trevor.wu@mediatek.com?part=3D11
