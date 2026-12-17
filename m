Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466987;
	b=2mBOEwvrOQD77IzHToVSHdNl0DHw6NXQ/ZTWWaNQZ/Y7wIe7+vAZGwy2sanpEEBI9PbK
	 m4uEAw2wImw9IRtmVDNPa67Jstow5gQI78TuI/dG5qV1r4xMKhmlkD6ijmh0pLpfrZrt4
	 8uBT3P6vnUDTMd2vnfjQlLeBPo1nU16PzNjN7GnN1ulW7UuzUuUrcB8m1qVAzohumf0Nc
	 SuZu5gvHsFf/cgdYdUrh/eKaC/g3C01P+a7IagF/qgvLwl+IoM2ia41ltQRd7UixK1BHc
	 K6tFLydzUs8TqYDdFq+NqM2o2Xyw715v0YlAtfThhiygvlvkSbZQ+Y+HyCrawqVsoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X6RayLTLOoXWsVgNgeCQEHJiSfHQUFkwURyDl7VsR7o=;
	b=S+4qQpW1HsGZ/TtT7/q8oSgnaHQF8KWX9tTaUzyy0UQl+nGUOYU65UpZY0ADOZuSyowD
	 M67qy7D6S8dgsgljnbJ6M35saTFk7lkV+uNHDSpx24nVCfpYfzdI/KZP3YvQVna1zyTfJ
	 ghRIWAN/nmpX/crmxXuMD3BFxNPVSvwNtL5gKKwfXozH1PgzE6DH9O36W7CcjGpa4n1I8
	 BekLE3gvFL8VvbWtdWMefIMRAZ3RRMRgMyUzeDbw3x5/AGj4ZVbJNHgoZ1oTPxWJhEE5C
	 i/9DAdbSAaANr3oJnxa6yas2KaeyXedWIBGF373CckK1WeO7RE14CuULvXRFLEvBN4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1c9MJ3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B323606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 00:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1c9MJ3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F5E1F00936;
	Thu, 17 Dec 2026 00:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466987;
	bh=X6RayLTLOoXWsVgNgeCQEHJiSfHQUFkwURyDl7VsR7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P1c9MJ3ADtepzs2mvmvgHK/2WpZCi1Qs4W4YGC9vZvJBkMbNx9UaxS4nsFFsQQfpQ
	 +Pu63DflwOWX6vgNhf2pJg1Gjd/3+AmDsTzxm0h5a5VU7z+8wB59uq5f+5NQAdqpPv
	 7Qhg4AH+MuDxaIbpvq3cO6OAAdjSdXNrRSuEIBH9HthvanaGJvvdgjI7HAIBgGtF06
	 BgtyGQTraFZr1ws45ShwRSre+YnbQ964niYH+pPeuKw0wUZ5WrcRa8h6eOjcgjKSmV
	 iKFi/MC8CbpUCNNSo14EGaZMgFEq1Ojmjfl7ivH/UmWTPG7KGHwg95rA10rqd+mMSE
	 pOAM6KcrSDyyQ==
Message-ID: <sashiko-outbox-274230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ilia Snezhkov" <iasnezhkov@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217000841.23794-2-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-2-iasnezhkov@gmail.com>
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
Date: Thu, 17 Dec 2026 00:23:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: mediatek: mtk-btcvsd initializes removed .pcm_construct
  callback
- [Medium] ASoC: mtk-btcvsd: unread vmalloc buffer discards silence and
  stalls NULL writei
--

commit b120d488fc27d7604791f5629b12bad1d9e074d2
Author: Ilia Snezhkov <iasnezhkov@gmail.com>

ASoC: mediatek: mtk-btcvsd: back PCM runtime with managed vmalloc buffer

This commit wires a PCM construct callback in mtk-btcvsd to set up a
managed vmalloc buffer for PCM substreams, drops the manual dma_bytes
assignment in hw_params, and removes SNDRV_PCM_INFO_MMAP.

> diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/=
common/mtk-btcvsd.c
> index 19329dd7c0d75..f7d59888d1765 100644
> --- a/sound/soc/mediatek/common/mtk-btcvsd.c
> +++ b/sound/soc/mediatek/common/mtk-btcvsd.c

[ ... ]

> @@ -1246,9 +1244,18 @@ static int mtk_btcvsd_snd_component_probe(struct s=
nd_soc_component *component)
>  		ARRAY_SIZE(mtk_btcvsd_snd_controls));
>  }
> =20
> +static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
> +				    struct snd_soc_pcm_runtime *rtd)
> +{
> +	snd_pcm_set_managed_buffer_all(rtd->pcm, SNDRV_DMA_TYPE_VMALLOC,
> +				       NULL, 0, 0);
> +	return 0;
> +}

[Severity: Medium]
Does backing the PCM with an unread vmalloc runtime->dma_area still leave
silence insertion and NULL playback writei broken?

mtk-btcvsd transfers audio exclusively through mtk_pcm_btcvsd_copy() and
never reads runtime->dma_area.  When userspace submits a NULL playback
buffer, __snd_pcm_lib_xfer() calls fill_silence(), which zeroes the unused
vmalloc buffer and advances appl_ptr without incrementing bt->tx->packet_w.

On BT IRQs, mtk_btcvsd_snd_irq_handler() then sees
packet_w - packet_r < buf_cnt_tx, sets bt->tx->xrun =3D 1, and skips
mtk_btcvsd_write_to_bt().  With bt->tx->packet_r stalled, hw_ptr freezes
and subsequent writei calls block until the -EIO timeout.

Silence inserted via sw_params.silence_size > 0 is similarly written only
to the unread vmalloc buffer instead of BT SRAM.  In addition,
snd_pcm_set_managed_buffer_all() allocates an unused buffer for capture
streams even though fill_silence() ignores non-playback streams.

>  static const struct snd_soc_component_driver mtk_btcvsd_snd_platform =3D=
 {
>  	.name		=3D BTCVSD_SND_NAME,
>  	.probe		=3D mtk_btcvsd_snd_component_probe,
> +	.pcm_construct	=3D mtk_btcvsd_pcm_construct,

[Severity: High]
Will this compile with .pcm_construct?

struct snd_soc_component_driver defines .pcm_new rather than
.pcm_construct, so this breaks the build whenever CONFIG_SND_SOC_MTK_BTCVSD
is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000841.2379=
4-1-iasnezhkov@gmail.com?part=3D1
