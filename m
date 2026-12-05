Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476748;
	b=lMDDjoXdQKXeV3fpgZ9qvlFakBohJ1331skM8uOp0lWeKjz7BQq3D+H637LbNPqMipCM
	 dD51zBzq4NkNbQtOF0Pm6fg1k+vHb0Shz89u4OcB+NMzsEgwSlpaVcaCSnRzeesUKg7mP
	 sP0sSfHYPymk+0vWZ9tu7H/l2ddo7rpA8JNpdZWkxthUY4sKBWHkQF5cwPkxHtUdPpHFu
	 52S8vNV6O2JzlVoLcBd50ejPlP26WcBqQojbfpdhQf0dGyO4DIeI5uj/uELsnwqppLGlt
	 d+SjRqtzQu/32NETz7CFk3VuPfd5i/DVF3jdD28LGaLTVbeARqeCL8WykZ8Z+K8cp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oEd9u92hutXcQ75WBGre1kTr99wgqPxaMu+1Lq6G3Zo=;
	b=gtsvVSH0fk7xJ9IvTB45B/ayendjO7XbI+kcYFR0p24iKiFang/A/6Ih5uaeINJunJNz
	 T8AGZUDPwE2/Ien0Xe/k4N1qx+O+zdyKeMEDGCrZbhzKr478f4Ha/z+Niaq4Wzufhd1lD
	 9Y8i1VXm5iqmi3SI3oVnbfWuormbMbr6FTzEvtFRzz/h1/tUhCsk5iVGc1YNZ5YomSlmd
	 RO+1kE5GqrNuo07CnqgXy3mpukOhiC37Iy61ThIz7LROH71faWmYM4pIoddWr81Z4LYfr
	 janhGXZXRF6dOVuyI3mQ0R0j4ElHnS6rJ/pfco2Gzdusq5k3l2mxM8BHhGNy4FXklZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETSTD7xL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74048606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 13:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETSTD7xL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C5B1F0092B;
	Sat,  5 Dec 2026 13:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476748;
	bh=oEd9u92hutXcQ75WBGre1kTr99wgqPxaMu+1Lq6G3Zo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ETSTD7xLkFH9vjiVFKBV2s5aDkB0lwNjDGs52yXbUlGzW88XvyIk1BqJobk9Rcr5m
	 r5RZse262h0vKxa5j4V70KnOSx8W+Xp/Nb+AIaimk6/hBdm2p5ZIhy7C0rtHc22Xrg
	 w8gofPyKFzPXz//JmIm1il9GqlyDWvagxIpOfQxfk4IQcGGgUaCmpBtlJb6UDcssQY
	 M4Eu9ovXzo715Ol+FtqXnIsDpTp88UVN0Md6QUTPfM02Qb8g4ftxF0kWMo9U2yusAn
	 SV7MJPhdNHZEaacu8DYlLsi0IlK8mvaABb7n3vghGjtRG2kKH2PEzNOih//+vownr5
	 ZTAw+2SEkNMAA==
Message-ID: <sashiko-outbox-251560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Fix woofer bass on Dell Inspiron
 16 7640 2-in-1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Phil McSwiggan" <GitMcSwig@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261205-dell-7640-woofers-v2-1-0b6e8b61b71b@gmail.com>
References: <20261205-dell-7640-woofers-v2-1-0b6e8b61b71b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 13:19:07 +0000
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
- [Low] ALSA: hda/realtek: stale comment on
  alc295_fixup_dell_tas2781_bass_spk()
--

commit 3fac7d27865cccf2a56caef6b1502498f41a0517
Author: Phil McSwiggan <GitMcSwig@gmail.com>

ALSA: hda/realtek: Fix woofer bass on Dell Inspiron 16 7640 2-in-1

This commit adds a new ALC295 fixup for the Dell Inspiron 16 7640 2-in-1
(1028:0c96) that keeps the TAS2781 I2C binding while routing the woofers on
pin 0x17 to DAC 0x03 and the main speakers and headphone to DAC 0x02.

> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek=
/alc269.c
> index a4b4333878896..b6c36238d4c05 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -3952,6 +3952,34 @@ static void alc295_fixup_dell_inspiron_top_speaker=
s(struct hda_codec *codec,
>  	}
>  }
> =20
> +/*
> + * Main speakers on NID 0x14 share DAC 0x02 with the headphone; the woof=
ers
> + * behind the TAS2781 amps on NID 0x17 only get audio from DAC 0x03.
> + */

[Severity: Low]
Does this comment contradict the commit message?  The commit message notes
that the woofers on NID 0x17 also play on DAC 0x02, and that DAC 0x03 is
used to avoid bass loss when sharing DAC 0x02 with NID 0x14.  Updating the
comment would avoid misleading anyone working on similar ALC295 platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-dell-7640-=
woofers-v2-1-0b6e8b61b71b@gmail.com?part=3D1
