Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988423;
	b=TKz5qw+mJ2Ayo12qUNZjJGc7QtrNHXlaaARRllc6ZCwmXGhZt+Kzf6zpaX3gewn6/WoE
	 xcP9N3o3Ed8QHAz9NTB2obhzXIS+vY63xFu7/eiSDJsOnnTcVE03VgZEIWHCH3CBf13go
	 ndB++Lu3QCgP7DB2/PyGJ6IlNtG8bJOg3/LRbryC52IQIaUr5yAwsZ7yu6poY7TZBsan9
	 bdLAfep5+U17G4qhGW1LCxLo1jzmzBoYDBfHz+yrB0UVFHHHxz/XdPB0kr02pAkaNW/Kj
	 h5C4ffptxjVZ2O/QYzcQReECJBfvam396Z0UUTh+/HoqJY9wwoMGAPqMnJrrdTOHVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qlfb0x0BFhvGLt664tzA7xNI2oQPVOuEA6gGZ9FjTFM=;
	b=cQWWb6R3SIaZdTqkvkJlFsb6ebJcquWEhV9+XrFNqalP8hYGGzUIGcs0KtCcYvgtXmk7
	 sfpKnvWxO3skWJ1hI/Mr12/OX6U7pjmxSFnJIe8wXFUhSrChAO4gI1iMUQ30QwGjFejT/
	 dVXZ+aeNy14fC3LHZQ7xeCLXitkn2t+wZSIYj0rslRsgwGZNhJcYyR4w0pGmdorAriAd7
	 pR+HChFKRTPMzyuxJIb9kFI/wxdyfXCevWMkuYgzHq89WndSSBCV8F5bYYhm7wa9Nmuot
	 HIgap+f5/3vv1+L6IcjmqM93t6K9hyLrReh2min+jM2BHhEMLTLRiqcF8u69+VcHPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN87qdab;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D49F606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 11:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN87qdab
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144FE1F0093B;
	Fri, 11 Dec 2026 11:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988423;
	bh=qlfb0x0BFhvGLt664tzA7xNI2oQPVOuEA6gGZ9FjTFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BN87qdabonamC+PrVa8B5CqXIT1cuXpPlulm/A9jxTuo9yis8Y2D3aOBGSQB8wQJK
	 xt9tVeJ1bSzUAHMfTYq4/r6QrWozizSGoqUG4VpnNEzFUHE/PixRcKisdPDk09xEEB
	 ajlQsC1OlPtvI83ntvUFS7XqSCEZ6rBDpRUSt31M9CTA+Xt37UnlUu11T7HuvgPgLm
	 fb3r/tB4JBo7BUqJLoopH7ulwvjc6WEo6tIVSWbXextBaoZ+bXljA3dhk/boH7ZDKt
	 6nJjfKs9JGWQPf1BWXeS/K3pf+6gpgAu+cdAjfRXxhZQc6YaxdRDhbEpJDX4Fy9XWp
	 rmYm2qh+gZpHg==
Message-ID: <sashiko-outbox-263262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] soundwire: mediatek: add SoundWire top control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trevor Wu" <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211092750.47819-6-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
 <20261211092750.47819-6-trevor.wu@mediatek.com>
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
Date: Fri, 11 Dec 2026 11:27:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soundwire: mediatek: topcon_updatel() and toppdi_updatel()
  drop regmap errors
- [Low] soundwire: mediatek: mtk_field_prep() duplicates field_prep()
  using __bf_shf()
--

commit 0050b58eaaa75205ffaaf59c58e73dd4756cf52a
Author: Trevor Wu <trevor.wu@mediatek.com>

soundwire: mediatek: add SoundWire top control

This commit adds the MediaTek SoundWire top block control, including AFE
regmap register helpers, variant selection, delay and PDI configuration,
group sync allocation, and stream enable and disable routines.

> diff --git a/drivers/soundwire/mediatek/mtk-sdw-top.c b/drivers/soundwire=
/mediatek/mtk-sdw-top.c
> new file mode 100644
> index 0000000000000..b3177e50df26a
> --- /dev/null
> +++ b/drivers/soundwire/mediatek/mtk-sdw-top.c

[ ... ]

> +static void topcon_updatel(struct mtk_sdw_top *top, u32 off, u32 mask, u=
32 val)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write_bits(top->regmap, AFE_SDW_TOP_CON_REG_BASE + off,
> +				mask, val);
> +	if (ret)
> +		dev_err(top->dev, "failed to update top con reg 0x%x: %d\n",
> +			off, ret);
> +}
> +
> +static void toppdi_updatel(struct mtk_sdw_top *top, u32 off, u32 mask, u=
32 val)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write_bits(top->regmap, AFE_SDW_TOP_PDI_REG_BASE + off,
> +				mask, val);
> +	if (ret)
> +		dev_err(top->dev, "failed to update top pdi reg 0x%x: %d\n",
> +			off, ret);
> +}

[Severity: Medium]
Should topcon_updatel() and toppdi_updatel() return the error from
regmap_write_bits() instead of discarding it?

regmap_write_bits() on the shared AFE regmap can fail, for instance with
-EBUSY if cache_only is set while the AFE is suspended.  Because both
helpers return void, mtk_sdw_top_init() and mtk_sdw_top_enable_stream()
still return 0 even when delay, PDI, or group-sync writes fail.

Propagating the error from both helpers through mtk_sdw_top_init(),
mtk_sdw_top_configure_pdi(), and mtk_sdw_top_enable_stream() would avoid
leaving the hardware partially configured; mtk_sdw_top_disable_stream()
could either report failures or be made void.

> +
> +static inline u32 mtk_field_prep(u32 mask, u32 val)
> +{
> +	if (!mask)
> +		return 0;
> +	return (val << __bf_shf(mask)) & mask;
> +}

[Severity: Low]
Can mtk_field_prep() use field_prep() from linux/bitfield.h instead of
open-coding the shift with the internal __bf_shf() macro?

field_prep() already supports non-constant masks from register tables,
so keeping the !mask guard and calling field_prep(mask, val) avoids
duplicating that logic and depending on bitfield.h internals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092750.4781=
9-1-trevor.wu@mediatek.com?part=3D5
