Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023264;
	b=MdcNmlzlgF8Ns2xv24Bib+lN2ZQeCHwq5v4mViIGXEI9gb+fMx9YHZvQ+kltCphNLFXy
	 aJKB2EzUIhQqMGwD8/tBqY7HII3SKuHcUSU6TgLSi3lK2XRr2G9NsDg68ySCtmNA4A5Yp
	 kFdaqQHP14RPOJ6lwUpG+DGA+7Cznm0cBIJjMHSyULAjCY1XOaeweGtr8GX4ecME+AGDb
	 ojjYuP894PYHltKrVSZ0vh0Jn3TpI/c/sMGVSwNGqA88Q3CFQOgoIEclHaX3P0giSp82a
	 OH3f9Rgs2c1FCHNHoonCsA0g1fD0I84QCrZ7G7q1BsIWfGK1iGcQJSLeHbvJu1yEWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9d8zgKIWNgzZsMIVIsESNzo8ZmqcgeKVLaxrhNSSBiY=;
	b=zOuLCzlGpjAKTGU3slhUjTtvR/DT3vZVKQvGIwCBsVqVR/8w/pkHOZA8MbJzBhUJCOUt
	 U+yZuDlB1+gzwROZ/mnY/R6bw0r8U5QSMHstTIGjo0+GNU1RBvwUOXk3NM6kqGKKO2uPV
	 V4jMPhdFTTNCl61TuMfjvJixKTBbbfancZGiaB/MOURQl67f0FgHpw7yNi+gaw9TFrC1m
	 E4GTvEW5dTmRcsYF2zcyalVA9ybdApMgT1VhDLRkKpRvyozMPps6NGEnT3cEIieD/Cn8E
	 D8B0PP99M6wfBD1FGwCWeEUl9K/SjDj9KOhyMckTDuovcpt2pXKtt0wm2RYQM7YSPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkEHIvI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48223606A31C;
	Mon, 30 Nov 2026 07:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkEHIvI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0201F00897;
	Mon, 30 Nov 2026 07:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796023263;
	bh=9d8zgKIWNgzZsMIVIsESNzo8ZmqcgeKVLaxrhNSSBiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QkEHIvI41Oym0nNFq0BH9S+sPHNNjzPCFsbl4d+PzIZ53e/2/GncuF4TvF3apNiV2
	 ImjjsWECgUK6iPaE5RdBHum5r4H0L+SK03CbyyXPAwbtgPAOW3BQG9nf+d/HBdhl7Z
	 E/v/BTpmHseXNFMR3dDFjWYLnJDW6yYT97GpI1CvSGOquYMsyK0PQilpPlUuzjrfKD
	 2cYLPzDnORCrhAznbRAzI0T/LLXFVjCUFkHF9qgE0U/qFfSjjBZLoeAO8nbiRMopff
	 WpolD3bODBnvTPYCUH5lkYB9bZRsD75wigMsYew0UK2/bmKm80BGTKRMFyx4x1YAmU
	 SVBGXflxUwkZA==
Message-ID: <sashiko-outbox-240582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] ASoC: dt-bindings: xlnx,audio-formatter: add the
 AXI4-Stream clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhanunjanrao Katta" <katta.dhanunjanrao@amd.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130071020.2144873-3-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-3-katta.dhanunjanrao@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:21:03 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: xlnx,audio-formatter: clock-names rejects
  S2MM-only designs
--

commit 27d6c8476c7f2e9ba0a71f9e4f217cd883f74f2b
Author: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>

ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks

This commit adds the m_axis_mm2s_aclk and s_axis_s2mm_aclk clocks to the
xlnx,audio-formatter binding schema and updates the descriptions of the two
existing clocks.

> diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter=
.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> index ca78ba7a53387..4e9ded5c12ef0 100644
> --- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> +++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
> @@ -38,12 +38,16 @@ properties:
>      items:
>        - const: s_axi_lite_aclk
>        - const: aud_mclk
> +      - const: m_axis_mm2s_aclk
> +      - const: s_axis_s2mm_aclk
> =20
>    clocks:
>      minItems: 1
>      items:
> -      - description: clock for the axi data stream
> -      - description: clock for the MEMS microphone data stream
> +      - description: AXI4-Lite control interface clock
> +      - description: audio master clock
> +      - description: AXI4-Stream clock of the MM2S data mover
> +      - description: AXI4-Stream clock of the S2MM data mover

[Severity: Low]
Does defining clock-names as a positional list of const items reject
capture-only designs built without the MM2S data mover?

In xlnx_formatter_pcm_probe(), the MM2S and S2MM data movers and their
clocks are checked independently via AUD_CFG_MM2S_MASK and
AUD_CFG_S2MM_MASK.  Because items is an ordered tuple, a design with the
S2MM mover but no MM2S mover cannot list s_axis_s2mm_aclk without also
listing m_axis_mm2s_aclk ahead of it, or schema validation fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130071020.2144=
873-1-katta.dhanunjanrao@amd.com?part=3D2
