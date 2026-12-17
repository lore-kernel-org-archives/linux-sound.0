Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506444;
	b=i1PFG5/rM7k+OVWMNHR3lO0vz0Qi2gVrzWVSmD7dt1GAJ9GQ1B8mrZWeu4CDyp2WpByB
	 AIj5fnGSAb3H6+vctmWdhxZTRCQ7lqE5m1bvDl0FX7a0hyRZaBRQnB7DtV9UCVxO3H89o
	 Tp4q0KA5Ki0QimV98hPCrcnT03IqQJ+eR1nJTNZssM4zSLCOcGqBRxsJSNwUsU9pXatGn
	 0eKWSLZJmniNht6yOjrb3Vv3y4XPKPIBBsdOXPiOvlv1BHyC/Jdb6Cd75FDae4o1Gk7D3
	 +3tySOlz1TWFRbIah5bwiYXhf2dbAH3oX7BkM8Ro2mPmmhJ131mu3yvEV1KIVRvPf0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a2a4aJbDJLbXJhiJ3V1v331EQT/pUuOJN0NeCCLo4Ww=;
	b=aPAlw1Jh8TlE9qW4sKHnTrlJJ8AqXtEcP+GHqCBLN7HUCx2w47JGPNdB5ZzknIoIbqmc
	 iYOWOKVV+qtkIp483J9lcXY3hKRdHhI1VpBJw0uWHyaBSGSOS9B8hzcRVrvYe0om9077B
	 PPvw5aFTQWJw0mzDFjWE2nMiw1WyrS5DB4LbuDSKr6y/etuoPclTekRZX0s2Zn5hKcxrs
	 LEAA4ikJ0BSf20KdUNA9cVUtEH6BhuQClmLSOD4bJDoJDLoFpJKgeJ7sqy43DoUwuBb5z
	 MpeKl954jkksWUH5r+V4IFg9qZ7FlGjSqCn0OS6q5pPo3VxsWZBmhOoXNQcuHDLocKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auGnfC5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D5C606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auGnfC5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBBD41F00936;
	Thu, 17 Dec 2026 11:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506443;
	bh=a2a4aJbDJLbXJhiJ3V1v331EQT/pUuOJN0NeCCLo4Ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auGnfC5APTjTnLcLtcEXLNuhqZUl8T8pHSIQhkiAjtWoCK7Nvp36CJ9axU3HN1nnL
	 eWKp62UAPCaQJdXDY/mpIgz4qW6kkz5MuOFu4DRte9wgKxvD3anMA3kvgioZt0DY/V
	 1n+ZQ0eNRqotqpj6gArbr/Zk6NIWi/elF0qtLiU27NR5iw8CuIq8eFbZf8ybSW1qno
	 3LaAoIaPMfMoVyCBLojfwLvK/VF1BbS+4BwsIpU+3vfdqIz/CeLY67DNhfokAVM4Ri
	 blN5l68N1hmdLr9vIRM/E9mY5dfXNV6gFJryiUs7njzn4Cg5PWFaPHu/6G8Zh8pwU1
	 +Wg0SgPvj3NuA==
Message-ID: <sashiko-outbox-275123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/23] soundwire: amd: add pad ctrl helpers for
 D0/D3 PM transitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-4-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-4-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:20:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: missing pad rollback on error in
  amd_resume_runtime()
--

commit 59f760a97660ab8573a9e97940326102a9cac0bc
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: add pad ctrl helpers for D0/D3 PM transitions

This commit adds pad control helpers (amd_sdw_pad_ctrl() and
amd_sdw_oe_ctrl()) for ACP 7.0/7.1/7.2 platforms and wires them into
amd_suspend(), amd_suspend_runtime(), and amd_resume_runtime() under
AMD_SDW_POWER_OFF_MODE.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index c80efcadfc6c9..3350541ede7b6 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c

[ ... ]

> @@ -1403,6 +1510,7 @@ static int __maybe_unused amd_resume_runtime(struct=
 device *dev)
>  				return ret;
>  		}
>  	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
> +		amd_sdw_pad_ctrl(amd_manager, true);
>  		writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->insta=
nce));
>  		if (amd_manager->acp_rev >=3D ACP70_PCI_REV_ID) {
>  			ret =3D amd_sdw_host_wake_enable(amd_manager, false);

[Severity: Medium]
Should the error paths in amd_resume_runtime() roll back the pad state
enabled by amd_sdw_pad_ctrl()?

If a subsequent step such as amd_enable_sdw_manager() times out,
amd_resume_runtime() returns early before transitioning
AMD_SDW_DEVICE_STATE to D0.  That leaves the pads actively driven in D0
state with OE enabled and pulldown cleared while the manager stays
disabled in D3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D3
