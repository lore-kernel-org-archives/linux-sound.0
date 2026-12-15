Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348473;
	b=Dg6eMRn9aPeVkMYxwVZjRyhqrkFpczouc/d2nzXWrBydBu91Gu09TLmCCuSt9XJ1GJyU
	 63V9EiQuVClVmgrxz27W/dbhg8y/w15+xBBPAKlvvWTzS6YuRWEAs4YYYLD5SfEE+n9C+
	 q98wSLv2g9kC7ftMbXrlY+cxwSNg/Bz+uysFkv4XDpEt8QMZkEG5rjxD+JQf4NfG2ozJg
	 E+m7zUFJSgNf/2T698coq7GwlqH/26LSxG7Iqutq3k9iZZAsEIwAltBB5FW4FJxmxcf6c
	 imZFPM6l9wiupXy5mR8BLrvTFEHWs1uZe+yrah2NNITUY9bq6YB8AGIqXKeiFprzEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QAYNSZ9xtckPKIRfR/gdBA7bB4pk+pT0nbuo8Wj3j2A=;
	b=A0eVwcF5TObp5N75nCre2m1ul4Mf8h3XYEEZLlxaU3kGFmYgpAfNVyPMmOmXpGdO+7SR
	 W/LR7jzNFg1be9w6kj73NzmvpNkIf0EsrsYcyhQ9H4jlujI1VQ3CZO+HKZhMO/olPrwDM
	 gpzfJa2pV/j0bTMwMkRCaLP7Tl2qX71LvjlKK04zT8sd8F5FPlxVpezf5kPed1ZuLpBYL
	 0iCNSTdWQAltq+bm9vlF3pL7mYEzinDvMz8iiswHmt06Juzv9lt+l84K0b9+RDRvyVrCh
	 5v/KWjdgT/IbkZjV6STjScNIvMrLGgvmxTf92eTVBjA5hZr1aKuyP0mna4oGZcQvLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY4I1VjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F3F606A326
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY4I1VjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6194D1F01564;
	Tue, 15 Dec 2026 15:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348473;
	bh=QAYNSZ9xtckPKIRfR/gdBA7bB4pk+pT0nbuo8Wj3j2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AY4I1VjJxGyF68Dvnja54FgeWDqcjaMWRyOWuItU0Smdlfsabf2o3K0c6kFCNN3yi
	 L3ORdPxUCr4dRGQ4d5qqhwgLh4HPDiSADuHo/NWXZy5KFs5NKKkgcVEJnrH72L5EM2
	 sDXp5YtiPciquVIs22PorP47ppGuqJQDVt+SkTf7IbH7WXde3sJRloBk4YIR5b2Tui
	 V0c+tFIhZXxcGE8EuR0CWw6u8c7/Ehpb6yHI3N7Qfcbu0Et+YA+08xw1zy1J2VdI6x
	 EZgrSAl1XFKGRM5wvaB4+4dELoHVngwkYS4cxWjMrox6iIPyzLnq8WxP0aFG5d9bgN
	 WdI4N9tAZCyWg==
Message-ID: <sashiko-outbox-270952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: tas2781: Remove redundant ppc3_mapping_table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261215151524.954-1-shenghao-ding@ti.com>
References: <20261215151524.954-1-shenghao-ding@ti.com>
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
Date: Tue, 15 Dec 2026 15:27:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: tas2781: map_dev_idx() changes routing for 0x41..0x48
  blocks
--

commit 4c37059d95d63e6599672508a0259c5cd2ec150d
Author: Shenghao Ding <shenghao-ding@ti.com>

ASoC: tas2781: Remove redundant ppc3_mapping_table

This commit drops ppc3_mapping_table from tas2781-fmwlib.c and merges
the PPC3_VERSION_BASE <=3D ppcver < PPC3_VERSION_TAS2781_BASIC_MIN range
in map_dev_idx() into the ppc3_tas2781_mapping_table branch.

> diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781=
-fmwlib.c
> index ede0ecaed0026..81a78581406e7 100644
> --- a/sound/soc/codecs/tas2781-fmwlib.c
> +++ b/sound/soc/codecs/tas2781-fmwlib.c

[ ... ]

> @@ -434,12 +418,9 @@ static unsigned char map_dev_idx(struct tasdevice_fw=
 *tas_fmw,
>  	int i, n =3D ARRAY_SIZE(non_ppc3_mapping_table);
>  	unsigned char dev_idx =3D 0;
> =20
> -	if (fw_fixed_hdr->ppcver >=3D PPC3_VERSION_TAS2781_BASIC_MIN) {
> +	if (fw_fixed_hdr->ppcver >=3D PPC3_VERSION_BASE) {
>  		p =3D (struct blktyp_devidx_map *)ppc3_tas2781_mapping_table;
>  		n =3D ARRAY_SIZE(ppc3_tas2781_mapping_table);
> -	} else if (fw_fixed_hdr->ppcver >=3D PPC3_VERSION_BASE) {
> -		p =3D (struct blktyp_devidx_map *)ppc3_mapping_table;
> -		n =3D ARRAY_SIZE(ppc3_mapping_table);
>  	}

[Severity: Medium]
Does merging these branches change block routing for firmwares with
ppcver in [0x4100, 0x14600), contradicting "No functional change
intended"?

ppc3_tas2781_mapping_table adds eight entries absent from
ppc3_mapping_table for PRE/POST_SOFTWARE_RESET_DEVICE_{A..D}
(0x41..0x48 -> 0xC1..0xC4).  For firmwares in this range, such as
TAS2781 Alpha (0x4a00), those blocks previously returned dev_idx =3D 0.

In tasdevice_process_block(), dev_idx =3D 0 broadcasts writes to all ndev
I2C channels and skips cur_conf =3D -1 invalidation on write errors.
Returning 0xC1..0xC4 instead restricts writes to channel idx - 1 and
enables cur_conf =3D -1 invalidation on error.

If extending those reset-block mappings to older PPC3 versions is
intentional, should the commit message explain the behavioral change
instead of claiming no functional change?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215151524.954-=
1-shenghao-ding@ti.com?part=3D1
