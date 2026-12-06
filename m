Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576244;
	b=ofUvfAa0HM/uPIJShB3SIWF5htH0LntEc/tKiLYmWdf2enK/epi0hX+axWSFR/iA9Wcw
	 yo9r32X754/RV7kF6wajRDqAadpE8Nmx+/Hk521iEjVEsJbwHfGu28E06updhe+zUwtnC
	 QROX4KxNb0wx+LQ8L2ywTG6+aYag/YBydmebHNI03z02owenx2ByRmQMiQLWPe+zA8HSi
	 4EP9GbQvB63jah5KTyDtj3tjauwQhyEXIq0GahLYcxt53Si6R0Wolo24cE33A6O7o9fJ1
	 AT6sO/9iFJGuLB/tkaLA7gbDDfOa1nBn2PLg2o62Du9eLP14h0tQl8QBjf1h/9Lbcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4mrLEJzZM4QoBe12HINn1IjW3KvgQ3chWDu2rdvZQw8=;
	b=mlDugsiwwm02cIKUMV1SxLJejUQHHHz2evgL46Lu7B1uqeGxBsFE/vFUvvLaFGANHwVr
	 VqhQen8+SrUx6XoSVpBpgD3/eUcJL6qQITHjJMND4ZaUoqJlsf+FRIwqsD5C9R7XhS0Kz
	 DOzErx4w01W+DREQ17ZFaSHtnvGEeAXNw3N3urrUL+3Q26NUJTT4PuHLTbyIXO/nwVajj
	 jOpS+IsYbcg37vUZTjVLxRXctwU6e5z5E963eTwQT2ck+1vQQzeqolyCXHT7V372UT67B
	 p3xgiPinBngqGC1Y+nic/xnKB1kN1wfbO6b+a5TU1Ln2yiGtqJflUp3Kca32Rof0Uiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmXNul5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C385B606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmXNul5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE131F0093B;
	Sun,  6 Dec 2026 16:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576244;
	bh=4mrLEJzZM4QoBe12HINn1IjW3KvgQ3chWDu2rdvZQw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YmXNul5E1uTVAh4b/kJbQM/N6R1JNL0LLERAWFNcik2w/jRTWr4EoD3WTb5BUY7RP
	 iG5wojwJc1gOhUVvWNX90nRmpL/+4qKCwaL/sR9tEi1W6H0S6n8ZRXewiofgDNc/ZT
	 Oe+c9qUG2iIvwsNJ3tBJAJ7ahVeCjMXNA8qLqDHyHcXUPF3CP16UBbdtAGCF1KrQux
	 atjwZ4CY+ZmHi2HWeWSPspLHLrPZTIXvLN1B4n7zFDAOjz/hhPX4mdamctyTJeOoND
	 yS/dASHB+j2MY0j/hhfdBBcgq94pAYifzLpiE3vSK3GEwbJMO0GJV2LaroVPn+LfGE
	 +94zPDG3tp7Gw==
Message-ID: <sashiko-outbox-252575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/21] ALSA: rename mixer_evo to mixer_audient
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-6-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-6-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:57:23 +0000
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
- [Low] ALSA: usb-audio: commit message omits new maintainer and
  UAC2_CS_CUR change
--

commit e6cdb9f96b6f34dbb59556ce1aa28c88aaa5e6c9
Author: Christian Ruppert <arc@gmx.li>

> ALSA: rename mixer_evo to mixer_audient
>
> Rename mixer_evo files and functions to *_audient in preparation of a more
> generic driver for audient devices.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
Should the commit message also mention the non-rename changes in this patch?

In MAINTAINERS under AUDIENT MIXER DRIVER, the patch adds Will Porter as a
co-maintainer without noting that maintainership change in the changelog (or
splitting it into a separate patch).  In sound/usb/mixer_audient.c, it also
removes EVO_REQ_CUR and switches snd_audient_get_cur() and
snd_audient_set_cur() to UAC2_CS_CUR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D5
