Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395319;
	b=hpMQSGu+iz2UyMsowL0nf1jq58w2fRgCrJW0jW0+GSeGnFizw48jG0t5U0C2XMevExXF
	 mLH+UMQxXQ89YoX2ia57qnpKwKt/Thpv7BkPEsJqwcc5g143fvEhW8/H91sfN4oqPswRO
	 aIJSZk+O3gHPmnyQAzyOeNuAGlm3XxuZ4FnF9cXkhdIat0swoQzP4AwMnEoK9MR1iBYFo
	 pT9RRFXw2/6DebBsQ0JWLGTMW4LEa516uJlI1PoSRFz+THe5o879fJA6Z2EyWZ7YU0OW3
	 5emEyuC5qgxKIg2b+dOvz3Zc37X3szz/FvQvmuYv90N/91oyPfKfNgvc/GpxM94ii1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395319;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vGdd4yYx5nLEvRkZ1YMitIp6UuIJMrVwhka91Ae7VyY=;
	b=HeHleeWpD6Y0wCW8Bb61eRMc6v93f37kakwThtuJUC5+M5XU8QYcyXvR0yivmJyrIKOC
	 Jkow/Y3USNj0F2tVQrR68/qqK76SijWvoRyopipF3aIXh/VQqWIAye5b2GCmBFTdtXSBt
	 SuqYk7aABV5zbClwYcsM4QVjXMCaSsIMOpDA5BpDNWN5mJ9D5JyU2Mv4PnfaooFbh+tpN
	 D0JkxwxaGtJvrYoIXZbQJ8pSBgcpizxxuwqrPMFNlvlNkUioMQh/xU8LvghbBsdblQfoK
	 AKQd7tLhX/MM/0AstRvlLeRPDxqZI/9gVySHFj4u+w+9qKLBkGHId8SWuX9K7C3Ij2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtrWygXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E77606A31F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 04:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtrWygXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33A51F01568;
	Wed, 16 Dec 2026 04:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395318;
	bh=vGdd4yYx5nLEvRkZ1YMitIp6UuIJMrVwhka91Ae7VyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LtrWygXmgjL3Xs5wOM0zYNARixRUSUfBojD7IYdutf4KFDqol3GAafXKLfYwk/90R
	 037us3GrGyjbQv4U0of7Or/fOzjHqoKaICZXXECDiY+mmJswfdfsLq+Hi/C+RX794x
	 WX8ewgTdugwVmtf7QrGSI99A41SevU0H5CaPhQQDaiZolvHkavEDYiJRM1vgw/2TsF
	 PA3pJpjjlw/BeyWxSWjIlEjv9X6VYzzTspM8LIcdQYsLK7n//5LjUfCGiN+d/5zKlH
	 ffEtlAqx84R3Z8TZNFL54NuU86cghNw0jwYi0PUBf4uRztgb7wmo6WV83Y3z944Gnd
	 o9EP3L8mD8eig==
Message-ID: <sashiko-outbox-272064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/26] ASoC: soc-card: add soc_card_to_num_rtd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87o6alzwip.wl-kuninori.morimoto.gx@renesas.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87o6alzwip.wl-kuninori.morimoto.gx@renesas.com>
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
Date: Wed, 16 Dec 2026 04:28:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: soc-card: commit message misnames
  snd_soc_card_to_num_rtd()
--

commit b2d553ec4af0be5f520529e74237e24b3d9fb163
Author: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

> ASoC: soc-card: add soc_card_to_num_rtd()
>
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
>
> This patch adds soc_card_to_num_rtd() to get card->num_rtd.
>
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

[Severity: Low]
Both the subject and body refer to soc_card_to_num_rtd(), whereas the
patch actually declares and exports snd_soc_card_to_num_rtd().  Should
the commit message use the full snd_soc_card_to_num_rtd() name so git
log searches find this commit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87v74tzwjs.wl-kunin=
ori.morimoto.gx@renesas.com?part=3D5
