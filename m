Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635217;
	b=ai9o7ZfTqT8+nOR9d87tPwWLIGRgLK1PVFLPLGTP6rR+m8rleBbLe6JfmNQOHTg5zk/Y
	 k5beY5QgZ8+0mN4ncpKWHMu8DsDqFhtfIPqhq4juHmeguppeXPXhW9SAsOWQvDAlIFOkB
	 ouZVbM1QSEZRtnPn/4tM3HirT2QXWdYGY5F+6TAHIpny5BPrznOZypI6p7DkOeFo/1vaR
	 v7Y2D+xdxd9scBulnThq9HMldbboGmWqnPX8s7504mN82s+oQN3GSTS3bTedZ08kxk6cm
	 hfnJdScIRqrkPM+/y2cV/4Hj749e/sLzsN/CNV7XkhXuEh4tKfXWcZDvPC8TdXmMYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FtWjxZPN3oXzGkyQupewPFwO5g3EdJreE8Ld1rtaWUw=;
	b=Sl6i+ZZKEebp56WsFPYpNOfdga6OoGCWEVNdMe6717DGWtHqb9u+p+vXyfoSjJtouQhv
	 fhj7pwzawqlTJXcSM3amvg4fVxYAG8iL1NeMD8IfaGeCv7g3cvtAG85kjHVOt/XKfGi5x
	 tD24AeWG7TPuTlp6DSDZJzKN8mxCTLCaDEKZ6lycEVfkWeofZoVXJ+pftn7wFEDM2AMlx
	 ioceWr7jjyf8Uhpv228mgKCK8fnTIbRlXs7nmgDgZcuY5MyjnN9LCBe+zND0KO5UUAdGW
	 askDz/p5rkDkhlDh1VeIxkf1l89iPyI4R4FN2LHM+F3rIxDPMCxdIPvqb0CRyFHK55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDwpIkJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ED8606A68C
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 23:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDwpIkJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2561F01555;
	Fri, 18 Dec 2026 23:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635216;
	bh=FtWjxZPN3oXzGkyQupewPFwO5g3EdJreE8Ld1rtaWUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDwpIkJHeGu5459IDuiz3bnrGFexTa4vcoMMA8mjFXUeZ/yB3kHJUiE62iccBxl+2
	 OsjLgej74pPqhgGUHRu7xLTBFc/9i2mITXdsk6fMEcxZODIKTFZuxfrEHEH561uZdY
	 ywN6913DDzPzSjYgrmn2/Y8dy9mEjeOPIzH/dSV8xBLN6UoODJ/B58VKFVMiLvL9Pg
	 wIOsUcaR0AUPVqq2BO7Og2YeAuU8f+HaOjPnGi+4mBUM/F5TluWOwnow4MsEl0NVPw
	 lnKoduGLqtJkRYMA0RfTlgLpHaOqb9vnPKJzKgW+n+MNgE0FKZ83E4GqTiGJoqVFDk
	 pK35E3kvq5sVQ==
Message-ID: <sashiko-outbox-278752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heorhii Yakovenko" <realbloodik@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218225909.8647-1-realbloodik@gmail.com>
References: <20261218225909.8647-1-realbloodik@gmail.com>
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
Date: Fri, 18 Dec 2026 23:06:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: amd: yc: Hewlett-Packard 8D22 quirk overlaps HP 255R G10
  entry
--

commit 2b072f563c12008b70b0d299b41edb22394f80c6
Author: Heorhii Yakovenko <realbloodik@gmail.com>

ASoC: amd: yc: Add DMI quirk for HP 255R G10

This commit adds a DMI quirk entry to yc_acp_quirk_table[] for
Hewlett-Packard board 8D22 so the acp6x machine driver enables its
internal digital microphone.

> diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
> index 13703f6fce1c5..22359180654a6 100644
> --- a/sound/soc/amd/yc/acp6x-mach.c
> +++ b/sound/soc/amd/yc/acp6x-mach.c
> @@ -1026,6 +1026,13 @@ static const struct dmi_system_id yc_acp_quirk_tab=
le[] =3D {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
>  		}
>  	},
> +	{
> +		.driver_data =3D &acp6x_card,
> +		.matches =3D {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
> +			DMI_MATCH(DMI_BOARD_NAME, "8D22"),
> +		}
> +	},

[Severity: Low]
Is this new entry in yc_acp_quirk_table[] redundant with the earlier
Hewlett-Packard HP 255R G10 entry?

Commit 00aef6b609bf ("ASoC: amd: yc: Add DMI entry for HP 255R G10 laptop")
already matches DMI_BOARD_VENDOR "Hewlett-Packard" and DMI_PRODUCT_NAME
"HP 255R 15.6 inch G10 Notebook PC", alongside commit b4378764a589
("ASoC: amd: yc: Add DMI quirk for HP 255R G10 (board 8D22)").

Because acp6x_probe() calls dmi_first_match(yc_acp_quirk_table), any
HP 255R 15.6 inch G10 Notebook PC reporting vendor "Hewlett-Packard"
matches the earlier entry first and never reaches this new one.

This patch was tested on kernel 7.0, which predates that earlier entry
(merged without Cc: stable).  If this machine already matches on mainline,
backporting it to stable avoids an overlapping entry; if it reports a
different DMI_PRODUCT_NAME, noting that would explain why this is needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225909.8647=
-1-realbloodik@gmail.com?part=3D1
