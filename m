Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735502;
	b=vZ5gPQ3yGDZq+2GJyS1AfepD6qjYVAfFSTmnZ9QTz4j9YJxh6X9HLPM+zREHtOmXDxO/
	 7GqmSm7aHd1lDDvjd54sd7Q5oZFgIyw17fvYdDOmyfDSXpfzhu5p5noUNg5yPFMY02pxC
	 Eg8KU2VZCSj10eFsLcwsRZ+Ff7c2OwChmX6vsxUzDsoOMDD5pjks4vzkIs5NdhQZCR1mq
	 +L/aD8WGmNBRVKVn3qNH06kVZYuxAvrHM5e62E6Ac8Zc8uMH2+IUnhEd3Ii6Wl1HdqlE/
	 MoReqC6OJ8yDPkUIamo0iiBmvsP5O5uVBqCrWY/W8c2wEMdvUgkqbBgakkPH9s+E+9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JIhgPu4GFrR4Bp2X1lKMfSOAe2xEllF+Qc841U6s1N0=;
	b=HbI/mcwIAQwnObiMcUmN7ulqOpNoVJtfhRPeq3qYWcyHgbyvyJdeu0/zi4y9+LKhZipF
	 NduKNjfYAts4SayG0PLe9LtVS4kbVvKURDJiz5ii2SBVtX9XtGtgAoFuplTvlxEbp6YhL
	 gB7qTfq5UbErmkEwXblK/ZTbcNEfvXxeAyV2lPmEN6Lxv5UOxLuN8lcSvNBox0D8H1fhu
	 HSpgKx54kvITdLWHqBtMedGPqpP8XaO7wtX38Hn3/uHcW4Gq4G4DDSuv5uHvexv3OUVc3
	 +8wWd2IKXcXVZmyBhkRaNWu1CjeIX+ztpH7Pr74iUv/yMm8t6RE6c27W50W14OMj86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIXByEei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704CB606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIXByEei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019E31F0092B;
	Tue,  8 Dec 2026 13:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735502;
	bh=JIhgPu4GFrR4Bp2X1lKMfSOAe2xEllF+Qc841U6s1N0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nIXByEeiSD4g20V8y3lbHTn4eyK9il7IJGKV9MwSmPX1BC5LBlSVTtt6cKAKZoQM3
	 AJiTEsONrx8ptPRKuqYxoW7tNiCksLv9ukzpxd1HTuSzbIDJDUWNvGWSjp/Nb5bYDf
	 kHUxHN4iD9YNIobEnSvbBdswEqoruezToezonknK6KfPnptXUxd9IC+tSP+HuEmrtw
	 /PbBt4s9GOJFd1F3sU75o0ozoSSjI1C7fSzggTiKe4ArnTBBemwHvKPcB4f4ewspid
	 iogHfw2b7pN7X8n5VB1676jMfHDGmiG6D45BlGqu0L8THGjWf7uCsT64dibXO+v3lc
	 qBAxqdzGuE03A==
Message-ID: <sashiko-outbox-256591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing 2-byte registers
 to tac_sdca_mbq_size()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niranjan H Y" <niranjan.hy@ti.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261208125316.1322-1-niranjan.hy@ti.com>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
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
Date: Tue, 08 Dec 2026 13:11:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tac5xx2-sdw: tac_sdca_mbq_size() regresses init writes
  before patch 2
--

commit efd190c63e2f2d36f0a7e8c062123e85e278674f
Author: Niranjan H Y <niranjan.hy@ti.com>

ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()

This commit adds the missing 2-byte SDCA Volume, Gain, and Balance
registers for the SA, SM, and UAJ functions to tac_sdca_mbq_size() along
with their register definitions in tac5xx2.h.

> diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sd=
w.c
> index 43584bebdafee..6a658449decdf 100644
> --- a/sound/soc/codecs/tac5xx2-sdw.c
> +++ b/sound/soc/codecs/tac5xx2-sdw.c
> @@ -485,6 +485,11 @@ static bool tac_volatile_reg(struct device *dev, uns=
igned int reg)
>  static int tac_sdca_mbq_size(struct device *dev, unsigned int reg)
>  {
>  	switch (reg) {
> +	/* SA */
> +	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
> +			  TAC_SDCA_HORIZONTAL_BALANCE, 0):
> +	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
> +			  TAC_SDCA_VERTICAL_BALANCE, 0):

[Severity: Medium]
Does returning 2 here regress ACPI init-table writes for the newly added
registers at this commit?

At this point in the series, tac_io_init() still passes the cached MBQ
tac_dev->regmap to sdca_regmap_write_init(), which writes each 1-byte
init[i].val via regmap_write().

With tac_sdca_mbq_size() returning 2, regmap_sdw_mbq_write_impl() writes
0x00 to SDW_SDCA_MBQ_CTL(reg) before writing the low byte, clobbering the
preceding high-byte init write and corrupting Q7.8 gain, volume, and
balance defaults.

In addition, regcache_sync() in tac_update_status() replays reg before
SDW_SDCA_MBQ_CTL(reg) in ascending address order.

Commit "ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes"
later in the series fixes this, so the regression is hit during bisect or
if this patch is backported on its own.  Ordering that patch before this
one would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125316.1322=
-1-niranjan.hy@ti.com?part=3D1
