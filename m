Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230894;
	b=1bnAYSvP95k0hbio65cy+9N30jYQiXPLJnk7imGAcs0VaMDdrl/L6Le7dNGGI5HS04Nl
	 Jwlt8TiDmFJZ2Kwz1q3JqqBRdeHzsy7+pj35JmvNCRwJh+TUI51rddCcsv7bGIBLG793f
	 +z6AmB9c+9L8IthGpmL0jAgwUv71EEzA5KgX8ob4R71bqkyfFBQ3kyE5p6HssyrA1lh3T
	 vNGCjjctUE9qpwvImYqZaxAeZcN2HOvLnJNXt1JCMfttLd11C53aXsNnMeF90t1giskM+
	 NVTPNJTs4UoiYKFS5RBFfaADIKo60hKgAk+q+pK5tNbLGMVmDWXdiGejRfi2IP/Y07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JguBiSkWY1zFaXjpD9ixfH8H0gurHCt0MBIZU5pUaf0=;
	b=B6CYvh3r9joTzJ2CNlvDhyPXPEIhYgBs3zc9f7M1jlwwp6WgFu6wEhavrMSRn70AYHt6
	 N6Mr8NHu7cbIf6eD1DAIHHtyJ2e0pguk/p62K7zBOG9CaXjU+xd98HdQYkvpfucpwa6+5
	 0DlmBsTxpoCAZOx3boPrMnDrx6dKM/lsoK3mYALyzmhp/lM9LwyIPI5WTLiXeJHOjAgPu
	 NF0dHESmkSrNqGchGoOiWWHbMzxGiW3R+5+QtTDLFc6Dwm6/NBbnfV+2ZQSzfGNXjS/11
	 lFncCjBH48ohmwLZoxjJs2dgn7wL2FU3/sWJ74elOaA0te+HgUx6yPkjCEEu0yEBlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw8XTT4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D260606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 06:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw8XTT4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91A71F00936;
	Mon, 14 Dec 2026 06:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230893;
	bh=JguBiSkWY1zFaXjpD9ixfH8H0gurHCt0MBIZU5pUaf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fw8XTT4UgooBjpDPIFuxpGpVWupfnjJTPwlLHxSl44942LMzd7CBsjuOPh5BoEcfX
	 zXkBgd8quYNs1l9NLufM67X+YD7E9ekhpKefJ2PtgiV6GLhrL3pqCRRRzfvVKINfgp
	 ys7X8kj/7h/AWrSRxAupAtRI/okRSTfAGu1u23V++AJcV7wbN5mJFQghJVzYrXz5cp
	 Z4qdwx/sMfrTKvr0V/6+XwqH/kwr6JJdWBWbouvCs9pJu/ENQnJSmnQAlYws3b9EhX
	 6rVNi9jHb1pP1x5Rldb9VXEsXjbvf2qwYDkY7LZYmRi8xVbNARIIPKTJtZYw+HQ/e/
	 UiYrOgJcm2Wbg==
Message-ID: <sashiko-outbox-267934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: audioreach: Support legacy TDM playback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Golluscio" <gollusciolorenzo@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <179723013410.3394987.1771092584212065307.audioreach-legacy-tdm@b4>
References: <179723013410.3394987.1771092584212065307.audioreach-legacy-tdm@b4>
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
Date: Mon, 14 Dec 2026 06:48:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: audioreach: untranslated sync_mode enum for
  MODULE_ID_TDM_SINK
--

commit 8b1520e3ea4b7d97b8e6f9fa505246c5d3a8c737
Author: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

ASoC: qcom: audioreach: Support legacy TDM playback

This commit adds playback support for legacy MODULE_ID_TDM_SINK endpoints
by reusing the Audio IF topology loader and sending PARAM_ID_TDM_INTF_CFG,
hardware endpoint media format, and frame size factor before graph
preparation.

Link: https://github.com/AudioReach/audioreach-graphservices/blob/95230938e=
3bd32abb401ad54dd0d8f893d4210b6/spf/api/modules/pcm_tdm_api.h

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index d439e2ba3ae0a..1d5d232e71ea1 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

> +static int audioreach_tdm_set_media_format(struct q6apm_graph *graph,
> +					   const struct audioreach_module *module,
> +					   const struct audioreach_module_config *cfg)
> +{

[ ... ]

> +	intf_cfg->cfg.slot_mask =3D cpu_to_le32(slot_mask);
> +	intf_cfg->cfg.nslots_per_frame =3D cpu_to_le16(slots);
> +	intf_cfg->cfg.slot_width =3D cpu_to_le16(slot_width);
> +	intf_cfg->cfg.sync_mode =3D cpu_to_le16(module->sync_mode);
> +	intf_cfg->cfg.ctrl_invert_sync_pulse =3D cpu_to_le16(module->ctrl_inver=
t_sync_pulse);
> +	intf_cfg->cfg.ctrl_sync_data_delay =3D cpu_to_le16(module->ctrl_sync_da=
ta_delay);

[Severity: Medium]
Does writing module->sync_mode directly into intf_cfg->cfg.sync_mode swap
the one-slot and long TDM sync modes?

MODULE_ID_TDM_SINK reuses audioreach_widget_audio_if_module_load(), which
stores AR_TKN_U16_MODULE_SYNC_MODE verbatim.  In snd_ar_tokens.h,
AR_AUDIO_IF_FRAME_SYNC_MODE_ONE_SLOT is 1 and
AR_AUDIO_IF_FRAME_SYNC_MODE_LONG is 2.

Legacy PARAM_ID_TDM_INTF_CFG (like qcom,tdm-sync-mode in
qcom,q6dsp-lpass-ports.yaml) swaps those values: 1 is long sync mode and 2
is short sync slot mode.

Any topology requesting one-slot or long sync mode programs the opposite
mode into the DSP, breaking TDM frame synchronization, and unknown values
are not rejected.  Translating the UAPI enum to the legacy TDM values and
returning -EINVAL for unknown values would keep the token contract intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179723013410.339498=
7.1771092584212065307.audioreach-legacy-tdm@b4?part=3D1
