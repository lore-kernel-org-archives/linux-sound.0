Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.241.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455708;
	b=PK4HGC0A78hipAGh0cNfy/o7AgETg57NuHhDQ3m5zuNH99W6vJV8JPoZFllLHNXuEZLZ
	 ko0JdWAcitq8Gsn0hsU3c/fjLF9qr4NDin+cqmcm4fpQyJY8Q7QX0ikOAn3r8orVfQSFu
	 fsJ2Ft/Ektczc3JEkX4tWHWSMSUk9D7o6FHaTh1zjvErQ4oR0yV/ZF2j3SBNBnrWoF0+b
	 TYQSUtL2AHfXb0uSQXqciM2CKqWovQSZhCPOuWYFlVcPb6s0Ic2iAIV6ZGsrfPpKRN6hX
	 /7qVAT3qmfMVOfmzBofQPly/emgS8N4MR7r4lnrm4fCAsl1Te7L9QoYdbkq4eN12Tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455708;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hZRGumFGvp72Jkzp6uaa4PkGqO0KlzPDDRIjpZ6JAA=;
	b=hhaN2Uv26MpONvpJpGoRMM+/VbnxDkJCAdza6zFzMdNovnYV/3dPLnNmBwU85YAR3c80
	 ff9BC04qtuSSdm9SvKHEQDLOaL3Mc3UQ4Q9ARf6KJKGLaIkrvffuMvIa4axwyeyboVFhe
	 BdUOBbDKz0NNm84wHc+/W8ydRHHh0vGUZqj2HoJDLm61MVjKlkHyEWnd0zkskOujb7HW6
	 IShrEdN0q1j93VSFhVpjdLM7EwHuen6YayAUcIN0TlBtTh9XLVpuMrrp4tJEUHHb2H1Yp
	 TV0a93CrD2GWYGqIg6sZ+l+DZczd3oKiHJJ+G/+WLLsp+HVPmbqCxWzP8V5S5T1onhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=g5RlQr4D;
	arc=none smtp.remote-ip=106.10.241.141
Received: from sonic306-21.consmr.mail.sg3.yahoo.com (sonic306-21.consmr.mail.sg3.yahoo.com [106.10.241.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA15A606A686
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 21:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA15A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=g5RlQr4D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797455705; bh=5hZRGumFGvp72Jkzp6uaa4PkGqO0KlzPDDRIjpZ6JAA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=g5RlQr4DYFGRA3Vq5lvXnpuc/emhQYss47lQjnQ7TKHrHug9wmDMIGoWOfGBa2oa2fgVhPDtLG4
 pJGprwbiYX03hqb853oncJWfGzapdc5VgYsaTPDwgLSsPFx91O8Cn0cVbqM8fVl9GYuThl6wXTQY4
 G3MgMLsUe2Dc0SaI1YGmtXfQkSjL7g6sbWBfyb36udQV0vVngbeZDkOzGvQ9RvQC4aBSI9xRrqWuc
 0l5meijM+de7Y4dBrO+JnAy+2F5EdI2vOZEHRZ1CFkzDkCwL/+g+hNR2STBBmSTmY44LSWkTxgBW+
 WTnmpkQqKzUzO3hj8v0SF01M+1idPYyW8EgA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797455705; bh=LRKzW0l0MWByuem3i5SFtL0ho9ozP4hCuIoXnZgsXEH=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=n+AvA4ZkaXe7BllosUYW4LlETMt
 5TgAdSKIQ5xoryEZ3DEsTqt/Rhnwfp5RpQHQU/CxB9p6B1a+kNBwD+/x5X+32tvKQiMfJasodL6do
 AmlvQhHLyy25mbvsubhWimoZ0AD077uGKBaEBbEMxpQegA2/MH/fjjHz7utDwb5rWeO3zpOgybPnP
 Z70nU9PRmw1gCnMKCumq1Whz5R+Ky1dxx5OF59xafHQVnLLjTUiD0j7/DxhGF9OiDHzO1RmvA2pFv
 Wnf25ZC6RF8yqDLaHQGCmv3bHFjktfZ2nJaWsSdUC/wwj8mxidGQ6vGIwC3HLtWfCT1TW1iFre4HW
 Itp4Rtw==
X-YMail-OSG: x_6qQ6cVM1l7llUcbjfssyuS2ut82.3haI5LpVaQF8WtZnaBThNqqMMhllsLQhj
 o7YEW01KsBHWqXC7FziBi2it2T3SN.48EOms9mIAlTVsCyak0N5ifR2z9UGTh_NIcdnW9ey7jvj.
 Scur4hY9ajf8i.Wd8zgSVNqiuf9VvIG_QtsylglXr17ilbghgUfElSkWBwtpvaknZWahni08QyWk
 _LfUp8GlRcDzWHehquksdJlziVo.rw.p8DN8UgpRGhGjhmr1dm58cJatDkNH0vLEt1C8yVmay7eu
 CGN96TPbEqpdmTyAoR6jFJ7720Q904HZivkNAfmDaxiJDqS1Kc4d4tYEqDj7_6jo7q3WuuDrgsgQ
 wd0hVISlSbkA0u1l5Kau1e1.7yQhngl2wwtdT1FY_naMTf4q_vfRy0V3QH8yUk.lZa3TrHFlixvi
 KBURgkjfA8yUwCaLrfa5VdIM3X2_O3CdK0ipJy7JEFHceUnVMzkd_BRrZowwl.ZvpXh6DGr2OZ1Q
 nAeRU.nhrN6mGEjFhw0tnpYnh0miFZZ7rpf7AIQEzxVp1zfllNn.SSI73Ks9X3Sy4UCTvks8Po7l
 xIBAo0D0BihUdUix5_TuVZ1..IrjKVdfq_CkkoRWztXMktGeF_NQRzwQh3yAfO3P.KSU1xycU_AP
 jwo9_5yZFrctJhPTJVx.LmzlWpK7S.Pbw2cCBGLkQVF_aqsdUN4AQ._2U53FOyqGXthOwLyw49oA
 SqrHLIGla_O.jR5XIQgnIJsNPTh1XgD8M.kJRuTQg_QgEM6xVJqKnIb0zq.8OuLIN8Mx4X35PiYO
 kuU82R7Oh2WGCL3q_7pFJCaQ9q5JnYHGz55yQE.T89bayjp2KK042fW.sxtZb6tHl2qstYd5JAcb
 woJxJCZHq7fJg3g7ArcUUdGlJL_UDymotvl2QH1LFfJ8Y.HgquNwkWWKxR_KnH9JX4bum.XCWDne
 KHACpeM.4TG5ND0levi8NC5RBMeOoj1mdyCuAe9fIvrjlzBm9tTE_VmoykiI8.NJ4mYprntvfefY
 SLU8sUR1_SCAxabkjIHcKihxKOzYEYlVhIwhPheOGdiQsOZ97hfH29oGnYOFbzN2px9WJhqCIdGn
 fvgSvngnvvR_fo0epglCBJNFCVwWP9VgEkkE56T6JaA3CoxMXjVcMK7qXmiXiB6ZoTM8WAVARwA.
 X6oxe.EMVdJ315nR4JWNYjpavFXyn_KaD9XnSdhmg5ADwxRFZlpfyXwq92OxXKFe6KS96jBjjWR_
 CfHatyyN.eyXIYvyKFLMQ4eq1wFWRpnlin6LeuYZejxRHb5bQpuiQu5Sx2I2qm_idp4O6h3mBSw5
 WycQ.2LF4sBu0s8ixyjgaVlJAd.iXAaEv4cCj4xiNxHRd4AhZZ_74ZDbGzKdKxRouWRskaWPNGz.
 aaIKppFf_UcoyUSv3_7ZjL2BtBFmdWwE5ygqRUZv3ZKjkbljBK9jtxd1YlNsFEvtq9kMTFPfTV8f
 hbq8xSXlu8Nn.FxyYVDt8aKJFqG4_5aNHF52CTiGAYGQAjg1XezXue8ICxb6gb8II5uWuuczEQPU
 9UeQJk1PoVhedApoVBohRwdu7La9fMuJ8gwcf2Bwz4rb6v2Q8smCsZ.vGVWU97w_itukPR8Vs_99
 BYrHEpdrllnR0GRHNg_5cSE1n9N2egJN27DrHiCSaFqHMEp9Tx8UDuL7N2e6zUqP.TYZSBPUXh9r
 x3Kfk5q7EUR9yOqOLkkqe3VfxcPV3sEDZaWXrjInzGAKZeXrUKfUhEgA5rWgRKRhRoUSKU_67Oti
 yoj_LJrOBQvhBY9QcZuPPNxM6vgMvZRuqo6ka3y1WkwyOto5n9I0fJDesGQt5CHh1XWcwiKwJuw4
 FfFGxNnCcUrYwr17E0uSJVzNX_K_9O2qFrFsk3Z0TS7yf18WiIJkKDYDiiqCEh3HbNo2bE8wyBtT
 IaSLPYbaVZryhmXu11obSPVoFq8l6w7BfIQG25uRPZFba32BzWlvn3pEqp2KCu7KuOgYTOZueMT1
 3R1ojYsKLB3Rifo01_PYuhgdNGq5MsOvSNB5_qqJDFJnpo.g0G9aBT7miNP0jy_oDML1e7JHV3OO
 0gLJv2bVdtmXvhUqhid73z2houlMjlej0f0yDtMj4Q8u9Tb7DQvvD7DpbCfZGARDEQlOZTnbJ03P
 MhWUyyQj7P1uGtnlU9_D5FR8icdupGUesub.hP_TjyhW_DWrAeu_KayjpqbRTw_vr3VbrlYsh7aq
 pn0X0p3TpTLutFDelDqfAHzSH4w--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 44b46036-4850-4b3f-af14-a1029e6f6c7c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 21:15:05 +0000
Received: by hermes--production-sg3-5ff9d6888d-7dddj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID d455c8120faa65386463a231ee56d5f9;
          Wed, 16 Dec 2026 21:15:03 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: David Heidelberg <david@ixit.cz>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v3 15/16] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
Date: Thu, 17 Dec 2026 02:44:55 +0530
Message-ID: <20261216211456.1160778-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <558b4d7b-5b46-4219-8606-d28af8d76ad3@ixit.cz>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-15-d756b6ec56c3@yahoo.com> <558b4d7b-5b46-4219-8606-d28af8d76ad3@ixit.cz>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

On Wed, Dec 16, 2026 at 10:04:23PM +0100, David Heidelberg wrote:
> Please don't send another revision:
>
> 1. when you didn't addressed or replied to the comments (case of this patch)
> 2. when there wasn't enough time for a developers to review your code - please
> read [1].

I'm extremely sorry for spamming the lists with this series. When the
Sashiko findings on v2 came in, I couldn't stop myself from fixing them
and sent v3 right away, much too soon after v2. I'll wait for the
reviews of this version before sending another one.

I replied to your v2 comments here:
https://lore.kernel.org/all/20261216171035.337836-1-venkat.yadlapati@yahoo.com/

The file header names the family in v3, but the Kconfig prompt and
help text still list the chips. The next version will name the family
there too.

Thanks,
Venkat
