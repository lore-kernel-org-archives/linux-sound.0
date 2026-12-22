Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937490;
	b=RbAHfRdO1FMxmW2nHYuJkTAEuxvHaCdHdiskKyIo+eGsoAb1c/ZW2zOogi6hbWjuFVSc
	 n1eKXmLQqBYqyvk6/a9GHpy9elYH6RNi+Zi5RQucnZTZZaybUjVtwWoBI+/Il0A4P4uOD
	 yYvKtJQDpnEs5D1WwRPxyDn/14ErtIvwi4Xz5xfpSfDgxXDIQm74uk9Tqe60v2D0CvMUM
	 ndkmEOdguKTePsCU0kf8eoRYHOKcDAIkbrQjTKNhtDpHTuEM37g2jIV1Ir19C+oZC5814
	 WRp/VNPYGAJklcH4UO2fYbKk+lvutObU/3sGMGaR/sKEWK+5zx0vEhLTx2V7x8hzPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6omLQHVK4H4U0lv8kdjc1MRbbcs9l+S/kjal7mv2qZQ=;
	b=Yuq7pPK6KFtnnwX+ffum9woZv92Kjgjdd4FZ2OQtBt5lKoJSVjQVO/Beqep+fjtHsXvL
	 LjEhCOKV+6lFOG7FSB3bCXTVWaT498o4JFSLTpmqFyo9paqaqcJQBhFJuypckX9hfrF7b
	 Hb98Sux6dusS8r7fZLE7LzsGEwiExgj2qdz9iy96hPfPAshgwsK9dbynO0S5ury4bR6ZV
	 H1rOr/o50lyzgt6CN26RqjU6g0BH2Yac1k5AxM44GuZ7Jm2133Y8DSA/m0wUU4DJVG5rN
	 uaVTLD5o0uwEhLFuUXkSajNSBp3VnTENSakJtwSi1baW7As5VhMg4PgqjtABT1RQyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diQJH+Jl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83951606A31A;
	Tue, 22 Dec 2026 11:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diQJH+Jl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5131F000D9;
	Tue, 22 Dec 2026 11:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937490;
	bh=6omLQHVK4H4U0lv8kdjc1MRbbcs9l+S/kjal7mv2qZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=diQJH+JldXV6I3ApqyqlAlesaWFu3WAUhC08DigEal18nnChGi8UIJrx4miIdh/ad
	 wPVUqQTxMpLECTGL/EXuTTCAnsL0gBkvc9GlbbbChh+F+OruAERB5FGS1aaxxT5bJA
	 xyGVMC2bnSrCbCiFxOcAEzFELtDVQmP0Fb0cwq1Dr017ILY3f+PMMWZ1fFCE/PgtOw
	 D98nlKeH3ihYGKCjYLibQYM1u0AhYPz6aC7UJ0ff3GxRFPL09J1O7IV8BzbHFqnEm0
	 VFf/lfgr3zYtboup/kgGNeQ98PbcgkxE71LmGj86il8TNBst9bWeji0TpkZmxvDHqr
	 oP9L1nMaxctLQ==
Message-ID: <sashiko-outbox-284176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out,
 invert-sync and data-delay to DSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephan Gerhold" <stephan.gerhold@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
References: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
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
Date: Tue, 22 Dec 2026 11:04:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: qcom: struct q6afe_dai_data growth causes order-4
  allocation in probe
--

commit 6fb332d8645a9903d70725f1addb49aad44c6314
Author: Stephan Gerhold <stephan.gerhold@linaro.org>

ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync and data-delay to =
DSP

This commit adds data_out_enable, invert_sync, and data_delay fields to
struct q6afe_tdm_cfg and propagates the parsed DT values from
q6tdm_hw_params() through q6afe_tdm_port_prepare() to the DSP.

> diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> index 1ac70eb628574..079fe28d10f34 100644
> --- a/sound/soc/qcom/qdsp6/q6afe.h
> +++ b/sound/soc/qcom/qdsp6/q6afe.h
> @@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
>  	u16	sync_mode;
>  	u16	sync_src;
>  	u16	nslots_per_frame;
> +	u16	data_out_enable;
> +	u16	invert_sync;
> +	u16	data_delay;
>  	u16	slot_width;
>  	u16	slot_mask;
>  	u32	data_align_type;

[Severity: Medium]
Does growing struct q6afe_tdm_cfg push q6afe_dai_dev_probe() into an order-4
allocation?

Adding these three u16 fields adds 4 net bytes to struct q6afe_tdm_cfg.
Because struct q6afe_port_config embeds all six port config structs by value
and struct q6afe_dai_data holds port_config[AFE_PORT_MAX] (205 entries),
struct q6afe_dai_data grows from 32192 to 33008 bytes on 64-bit kernels.

q6afe_dai_dev_probe() allocates dai_data via devm_kzalloc_obj(), so on
64-bit 4 KiB-page kernels this crosses 32 KiB into an order-4 (64 KiB)
allocation, exceeding PAGE_ALLOC_COSTLY_ORDER.  That wastes ~32 KiB per
probe and increases -ENOMEM risk under fragmentation during ADSP restart.

Converting struct q6afe_port_config to a union (matching union
afe_port_config in q6afe.c) would avoid the order-4 allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qdsp6-tdm-=
data-delay-v1-1-afa0e6c9617b@linaro.org?part=3D1
