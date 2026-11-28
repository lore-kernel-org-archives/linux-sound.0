Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900667;
	b=OH1vC4go4TQAA4otZZUiNvc5g6r7o7yVM0GlaB8MH3cyyVU/b/JCvqdkkZQm/N74WCiM
	 0rsYFobhRIeML6SW8HOpIFNhLtrZ7Efw8F5i9x5T0rdYg5Jjv1SRKCeNfDpAE6xKTvvVK
	 +QHGQ6EmXBcywx4V0fR40jqNNfqjJbDvoWzuvcnXNEhLMOmpAjfGDIIhX5U2JlWD1u5lg
	 WItumLHvE2UpYwLdrwVgpI2R8y2Te/To3QHslE8+uPRibXtB0Aa/sDuubTOeC/FpZ8qRg
	 Tku7QiLW8kwHtkRT8kwETrMqFm/fc8o/Tav0MP8f+SOxkDgE1W0APXEzMeOKBcGPP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dUC/QGynM0bDmhUaDAgni+DJq/Ec6slAEcHSXvAJOpk=;
	b=zq6dBuVQqvq2N3CvYT058Dc2jEwoK5Hiq38zVPYXaoOhcVa6iw+lsQu8+XuLQvR/mcH4
	 YmwwRB7Ls40OCLOIyEasaBdwFAsFJf0wyZnEc90HuB8ntgBBsctn90G4+SUqO7IWzRxMK
	 9ZxNwYeULDPoXoyv3RrIBuP8oSF/CgQ/RAyH0aeNV5lmJjEri8aAB0FhQQp1EwIYj3SzK
	 8N/c/6Sb4rE9/1dkfwCvMQZ7QmS5o2jd4BviAiW8AiRNLd0MWD/KKvfpWWHJxklUaJo7S
	 0F4h571VcIJDajldoF4worqFJYsde+f4H0tOfalUlccM8+ymfjIijayD5U9lnhlcpGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJyt3Rqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E22606A31C
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 21:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJyt3Rqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A5F1F000C1;
	Sat, 28 Nov 2026 21:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795900667;
	bh=dUC/QGynM0bDmhUaDAgni+DJq/Ec6slAEcHSXvAJOpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJyt3RqmwFSsDdN7dJN9C+veLWi+KHVm4fgDtFniPp56IOzyE77dV/hK5yx5psgS7
	 nLTMyvyTs1v18rp5LWuhO8Z1VdHnBiPyKFcWtzVfpSWWf/K1+jr+kI1Hq0DPi7q0zx
	 il2AhrWIhUP7iqMPGnUbgLAEYzye5TLJ+OO+v+OBAHqbNuZ/Sq2pcOU2XUbWrDCl88
	 yZWfVritBtNFQzOsLbLtBegh8pfvRItExfPbn78gH2SYZTJi5Cb/GPyAu+czTeTFmP
	 IlBE5IO9XkQsZUlImvov2H+idWRpnHDMBMkYAtCtyUrkXwPPJweCO8zgz9sTAX9wcU
	 +om6CQJ0yq1sQ==
Message-ID: <sashiko-outbox-239038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion
 14-dv0xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Selishchev" <alexanderselishchev@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261128211455.6085-1-alexanderselishchev@gmail.com>
References: <20261128211455.6085-1-alexanderselishchev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 21:17:46 +0000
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
- [High] ALSA: hda/realtek: missing Signed-off-by trailer in commit
  message
--

commit 281aff97fc952074bf01c13cb8a20c46a3c58f39
Author: Alexander Selishchev <alexanderselishchev@gmail.com>

> ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx
>
> Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0087ur (PCI SSID 103c:87c9=
) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required for
the patch to be accepted under the Developer's Certificate of Origin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128211455.6085=
-1-alexanderselishchev@gmail.com?part=3D1
