Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410109;
	b=Lwc0OLlcpl1gjans609i4b1HVEp+jiAfBBzcPOFbSjfTXiWmYI4Ep+KI821ONSjgNMcp
	 f3zHHQZp9uOMT8x5RdFfZTNVvGQ24OfqCSoCkOqCTE9I8w2Y4q79+Ul7r8YY+mEZcjmut
	 ShxjXG5mAzdGobHeImdmUbkUFqkcJEkKqq5UrGeCko1xyonov77EseHVE4aOsndY5tqzo
	 GnMAGfnRBXKKquhRt1i8OaglhMCpgQc1JszLG143n/d7Z1CXe35gId15X8kzCavsvKGMx
	 beKujUuG4nO6e95wOSDkEY07+xxsLtoVhHsMeWT1kZJs0CkKuzzSd3zMHtwnjpXUaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5+w5A+CjkzcuxjU5rWKHm9GY7k8cM/6Z1c8IpPoHnxs=;
	b=VnPJoLTIH8jNf0A3jfpu4Nl2eSnfZkGTYG882rsTG8WfdQy+U4fd+vmKi6AUfa/zaqR3
	 gpZkE7AQ2weoIS7c5p20EeGR76HAsd+PNdGSASnbSgEjuGdioGdE+MwZ2BMGMurFh8A/M
	 SuzEgtqxxVI0SOj8r02w9aoO0YpRGEUm4bxQ9MOhR2AAU/wqX/VsPfP84amev1Hl8UgsJ
	 m4oA0nbNXn6ZXqwq1UkMtaeXtBixbnslVrmBPJuVmxuKqRmyJUd4oi+Qxsqkv1vHpZv32
	 RRdyqnF2g1PfrEdyjU1m4sz0/jK9V0kGbYs5FUjwoupdZGeTnOhLmeRdRPuG/SYHw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI7tepjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87576606A321;
	Wed, 16 Dec 2026 08:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI7tepjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C7B1F01562;
	Wed, 16 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410109;
	bh=5+w5A+CjkzcuxjU5rWKHm9GY7k8cM/6Z1c8IpPoHnxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZI7tepjAjxmwVbtwVPQbeQDCqakmAmThsSx4yh9vg7/FL3CTsQTmsbW/TfWsIKNGO
	 hL/QyGPqkNfxZiW4s1RtDr4MYtvldDSPwSzRXgmWy/LmUYvtX0xcDakwO4P+Y+yxQC
	 0kQSSyPwePeoYql7YoKUcn3jZqvwL3DE9TAaUO5a8txGVtxLy+ZnnPAuFlYjANquOp
	 8NIcvM5LdHJcbNT1QlY12clgKt1pjkJkPvGn1Bk2N2ELyqfgriXt+7ECc/OIwyQ2gC
	 X9jm9MFI0DJCMDaZMDzUhbK7Kwq3RSflOnLBTjyGFG2YGyoBpMzK9Ij19SVJqmQJwi
	 GmV/lqyuMR6nQ==
Message-ID: <sashiko-outbox-272521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 21/25] ASoC: qcom: x1e80100: carry WSA VI feedback on
 the WSA Playback BE link
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-22-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-22-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:35:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: qcom: zero-port VI master registration leaks SoundWire
  m_rt_count
--

commit 497bfc090d7a30365fdee7d55b9914c5fb99eb23
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link

This commit enables multi_direction_codecs and installs a capture params
fixup on WSA and WSA2 playback backend links when they carry VI codec DAIs.

> diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
> index 4fe86ec062c40..582136b39fefa 100644
> --- a/sound/soc/qcom/x1e80100.c
> +++ b/sound/soc/qcom/x1e80100.c

[ ... ]

> @@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card =
*card)
>  			link->be_hw_params_fixup =3D x1e80100_be_hw_params_fixup;
>  			link->ops =3D &x1e80100_be_ops;
>  		}
> +
> +		/*
> +		 * WSA and WSA2 playback links also carry the VI codec DAIs
> +		 * when DT wires them in. Only advertise multi_direction_codecs
> +		 * then, so stock setups without VI feedback do not pay the
> +		 * extra TX startup/prepare path.
> +		 */
> +		if ((link->id =3D=3D WSA_CODEC_DMA_RX_0 || link->id =3D=3D WSA_CODEC_D=
MA_RX_1) &&
> +		    x1e80100_link_has_vi_codec(link)) {
> +			link->multi_direction_codecs =3D 1;
> +			link->multi_direction_params_fixup =3D
> +				x1e80100_wsa_vi_params_fixup;
> +		}
>  	}
>  }

[Severity: High]
Can enabling multi_direction_codecs here leak stream->m_rt_count on the VI
capture SoundWire stream when VISENSE Switch is off?

With VISENSE Switch off (its default state in wsa884x),
wsa884x_vi_hw_params() returns 0 without calling sdw_stream_add_slave().
Each qcom_swrm capture DAI on the controller still runs
qcom_swrm_stream_alloc_ports() -> sdw_stream_add_master() with nports =3D 0:

drivers/soundwire/stream.c:sdw_stream_add_master() {
	...
	if (!sdw_master_port_allocated(m_rt)) {
		ret =3D sdw_master_port_alloc(m_rt, num_ports);
		if (ret)
			goto alloc_error;

		stream->m_rt_count++;
	}
	...
}

Because num_ports =3D 0 leaves m_rt->port_list empty,
sdw_master_port_allocated(m_rt) stays false for the second capture DAI on
the same controller and increments stream->m_rt_count again for the same
m_rt.  On hw_free, sdw_stream_remove_master() frees that m_rt and
decrements stream->m_rt_count only once, leaking the extra count while the
PCM remains open.

On SWRM v2.0.0 and newer, bus->multi_link is true and
bus->hw_sync_min_links is 3, while qcom_swrm_ops has no .xfer_msg_defer.
Once stream->m_rt_count reaches 3 (after hw_free cycles, or on first
prepare when VISENSE Switch is off on one bus of a dual-bus setup),
sdw_bank_switch() calls sdw_transfer_defer() and returns -ENOTSUPP,
breaking speaker playback prepare until the PCM is closed and reopened.

Skipping sdw_stream_add_master() when nports is 0 in
qcom_swrm_stream_alloc_ports(), or incrementing stream->m_rt_count only
when allocating m_rt, would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D21
