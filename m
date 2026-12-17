Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525771;
	b=pChl+1qMWctK+jQ+gWcAiQPfUzCnPH43abgeNtgiY1VGhPzyKIV8N0RKoRnnDZlASCZe
	 KrtROu3bgv5VF3/uFceisYpO3MbU3lLYQ0c8HJDlqe8YH9kh+AqSaqbcRIQcS6Jk0yvtF
	 r0CwVygMgSJlR7jByVzt6ET9hHe1LpDknRom6QRC5988WahqVZizcd3b9oTsbJTEoFeN5
	 G6yq4hjZ5QJPceVDuFGhpMCYndEpK/kkWpvC0wpBmQFD971Ydo7iKwPtvqB0DmRcb6kqR
	 Ta7Cl9TamunyH1BglrQD7BBYZsANUvNHQtU8a6fDt6gsWIfwanudjZ40STCEr64Hl3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QL8TL1XooM1/uYwSFLvffKZccc+2bAz0Gu2DKmp9/Js=;
	b=c1WAT37Bl4ezFn8qYRnc+jnBNaqKUKXUrhO5sHZ7bLsP0+19l+wKtAnmbrsF5T9xEpdr
	 6qB3OiK2zU19j0JvmJZUDNdAJaDiEn8cZM+bLVkIEH6wiRrxab5gBcAr30/0zZ4T2Xbk+
	 C2YfuZGWCswjk8tu9fyQB5TIvT9qFKVvd9A7PL7E/U2Ho7Ig8z0UEJ3M0TqqulZZ5PXXP
	 feNnuOgAjfdLd8czI6Fk8bEVmg3UX6Dk3PDmqLRMhn/zc+vzLJ1vkezZix0Bx7ND1CTaU
	 Apcqb4tlpNR30T+7MmVJJAXQxFE5nmRCqwR24eFD7QSGf81rkjkwsVLX/7y692K4oOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guwdzfQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8082C606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 16:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guwdzfQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7581F000DA;
	Thu, 17 Dec 2026 16:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525771;
	bh=QL8TL1XooM1/uYwSFLvffKZccc+2bAz0Gu2DKmp9/Js=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=guwdzfQdC+0HScN5UU+BP8hOf8BJS5bEe/8nnVObwV5CU0tRFG72xL6oEmgvM51YJ
	 V3Wc7Sqwjp5SsKunIsUqVFUr5vQskjGrWuXCHDas2vFi8ywiFeaPhtxTPVLw9RCEX6
	 BYyVjgqwr8LDnrNUbi1wOP2thmRBC52t4tIXAlP3l/FMA7xS/x8ildwnLuROdm+Z5T
	 TtzqHToQVmM6Zc5uGbk6+KETjNCU6IAlvhsRpAbMTS5SFqbPWL6X5rZxgEjue2hrPd
	 ojm9cP42FAJZ82fTirPgA1WTMFaGe1o6bDlqiuHcJYSG1Cl3kMHBM0S7HFzyS90emI
	 zEAcSewWL7h/g==
Message-ID: <sashiko-outbox-275683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: Set up SoundWire and jack on DSP-less QAIF
 links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217162858.3227700-1-mohammad.rafi.shaik@oss.qualcomm.com>
References: <20261217162858.3227700-1-mohammad.rafi.shaik@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 16:42:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: missing Fixes trailers for DSP-bypass regressions
--

commit 6addaa199da7ffeff6d69fe79be6543360381861
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

> ASoC: qcom: Set up SoundWire and jack on DSP-less QAIF links
>
> Boards that do not route audio through the DSP describe their DAI links
> as plain CPU <-> codec links, without a platform node. For those links
> qcom_snd_setup_dai_link() leaves both no_pcm and dynamic at 0, so
> qcom_snd_is_dsp_bypass_link() reports them as DSP bypass links.
>
> That predicate only tells whether a link is a DPCM frontend or backend,
> it says nothing about which CPU driver backs the link. The id switches
> guarded by it, however, assume the lpass-cpu port numbering from
> dt-bindings/sound/qcom,lpass.h. The Shikra CQM EVK has no ADSP audio
> path and is driven directly by the QAIF controller, whose CPU DAIs are
> numbered from dt-bindings/sound/qcom,q6dsp-lpass-ports.h instead, so
> its ids never match:
>
>   qcom_snd_is_sdw_dai() takes the bypass branch and rejects
>   VA_CODEC_DMA_TX_1 (111) and RX_CODEC_DMA_RX_1 (115), which only lists
>   LPASS_CDC_DMA_TX3 (19), LPASS_CDC_DMA_RX0 (6) and
>   LPASS_CDC_DMA_WSA_RX0 (36). qcom_snd_sdw_startup() then returns early
>   without calling sdw_alloc_stream(), leaving the stream runtime NULL.
>   A subsequent hw_params on either headset PCM walks
>   pm4125_codec_hw_params() -> pm4125_sdw_hw_params() ->
>   sdw_stream_add_slave() -> sdw_master_rt_find() and dereferences it.
>
>   qcom_snd_wcd_jack_setup() takes the same branch and returns before
>   snd_soc_component_set_jack(), so the jack control is created but never
>   attached to the codec and headset detection never reports an event.
>
> Match the QAIF port ids in both bypass branches. The two id spaces do
> not collide: every QAIF codec DMA port is numbered well above the
> highest lpass-cpu port, so adding them cannot change the result for an
> lpass-cpu link. Only the SoundWire backed ports are added;
> VA_CODEC_DMA_TX_0 feeds the VA DMIC link, which has no SoundWire codec,
> matching its absence from the DPCM backend list.
>
> DPCM boards are unaffected: Shikra CQS and IQS reach the same codecs
> through q6apm with a platform node, so their links are backends and
> already take the non-bypass path.
>
> Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

[Severity: Low]
This fixes two regressions introduced when DSP bypass checks were added
to qcom_snd_is_sdw_dai() and qcom_snd_wcd_jack_setup().  Should this
include Fixes tags for the introducing commits?

  Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as sou=
ndwire dai")
  Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card=
 with lpass-cpu")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162858.3227=
700-1-mohammad.rafi.shaik@oss.qualcomm.com?part=3D1
