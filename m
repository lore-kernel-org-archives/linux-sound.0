Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667537;
	b=gwg9OpWFoSEsXSCOgX8gluffsQmvL447m+PIsWpmr1Qd9NpMeC8GG2E+7+AzbqX/p6wC
	 xqplrwidvzp98rr7pv8nLWb4DW5pZ1XnqiMTMSFh1hnBr3MS7QHd+LeruJft+FN5brbeQ
	 5HiEVn89CBPNcuGVFir1Ac1+++ooeBKqKbXjNLcE0eKObR2yP4dyTZGNj8awnqndWh+05
	 028E9vreQbA1vhkbvKP9dTb3ebEh3XqCbcsCS16cx0T6obtaqEk7XtnSJuU13ZDLmx597
	 OCJqB497NJXoVdeaB3Zt16Tmj67Dl0gY9YFiDgMPRHmdI/JRRJdipcRf7efFZdetwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667537;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1znwYY4x3EWKz7Lt7gkJXoPfp6tNh9PQdONj1YaCEH4=;
	b=c9AjVYs96mKKf+LPpnpWgDpd17ZazPTd5u0cygUfBdSl3xU2re0bHB2pVIcb2xGfax0K
	 avUy6ikLvOBOfi4j+ESkSmbi8FmKF0rjBcR7FMO55VeAZzWf08E/82gcxYuHyGqtNbYRu
	 ShH7Ec4p8JzWnz7iRlQ2mFPNNDfH98ichLjyBUQRZA8FxZTass+8CPUd1IU5urneMsAZv
	 KYS7c8UURmCjGJgRHBnPGpCwz/5pXi+PW3XBNLmHbhp12ihwjc8XOiRuFkG2zOQn4hr31
	 9gdces20Y99vObRhqEMrG6S5qQfzmBmDh06vBqq+R+I6SLl1gTirXR3ryiIAjrmBycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRImzQVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81238606A697
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRImzQVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9731F00936;
	Mon,  7 Dec 2026 18:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667537;
	bh=1znwYY4x3EWKz7Lt7gkJXoPfp6tNh9PQdONj1YaCEH4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LRImzQVN+2UYXktIAg4zT0oK/fGILHnYQF0iztED/rZIDGjTnMU03fyUEl71MnPNY
	 5RjpxJLdw4/yUa1K39VNI8hydLxxbHdnBVP3VrtfVW8PhsW3y8MwcykSiT2YGvDTyn
	 OFtV99kxKe2EatpkCqKBslMYXEYPEnpAQEQUR3WAyG6a55FyK2T2N6nVXsUKo9K2Oa
	 2+TbKRfVCHCO5Rww8mu4tZmyT7/x03cKfY+3dVdHC9QTfS+OszqMt2atYKkSgMI1Fy
	 7+/+WxbBxwL3qmxeNnf8d/UcRjf7PXFjIwoUgInqlA//6w6o3b57EL9CipXFIHMRlk
	 V+sI+SmTFzKkw==
From: Mark Brown <broonie@kernel.org>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: linux-sound@vger.kernel.org, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
In-Reply-To: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
References: <87qzg1pwbc.wl-kuninori.morimoto.gx@renesas.com>
Subject: Re: [PATCH v2 00/11] ASoC: rename DAI/Component list name
Message-Id: <179665181571.222727.13247980867549711712.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:56:55 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2326; i=broonie@kernel.org;
 h=from:subject:message-id; bh=eoJdcX8rPDBkECBOwD0lCTGvI/BLm7xI1vFA0CQtO18=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFfvQdneamGJCec+WZpHJeiP4HqQN7yjmmSzVeW3QuO
 4I1wfFXRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZyppXhv6+HtaqF8/w19RnV
 EjxF3fEKb2fpbHsa/+T3q5NOrY9rnRj+V3R48Ow9sin/7W+VVKu42F1Ri0J3LGW8oddsIbJt442
 bfAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 02:30:00 +0000, Kuninori Morimoto wrote:
> ASoC: rename DAI/Component list name
> 
> 
> Hi Mark
> 
> This is v2 patch-set
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/11] ASoC: soc-dai: rename list to dai_list
        https://git.kernel.org/broonie/sound/c/2687df56421b
[02/11] ASoC: soc-component: rename card_aux_list to aux_list
        https://git.kernel.org/broonie/sound/c/91a54c5efe55
[03/11] ASoC: soc-component: rename list to component_total_list
        https://git.kernel.org/broonie/sound/c/e92b377e6d47
[04/11] ASoC: soc-component: rename card_list to component_list
        https://git.kernel.org/broonie/sound/c/ac45b0c50d56
[05/11] ASoC: soc-core: rename list to rtd_list
        https://git.kernel.org/broonie/sound/c/85ed11554aed
[06/11] ASoC: soc-core: rename list to unbound_list
        https://git.kernel.org/broonie/sound/c/a874278469f0
[07/11] ASoC: soc-dapm: rename list to dobj_list
        https://git.kernel.org/broonie/sound/c/fcd1dca70708
[08/11] ASoC: soc-dapm: rename list to widget_list
        https://git.kernel.org/broonie/sound/c/436511f5087d
[09/11] ASoC: soc-dapm: rename list to path_list
        https://git.kernel.org/broonie/sound/c/1f8678243c0f
[10/11] ASoC: soc-dapm: rename list to dapm_list
        https://git.kernel.org/broonie/sound/c/cce774a384c1
[11/11] ASoC: soc-dapm: rename dirty to dapm_dirty_list
        https://git.kernel.org/broonie/sound/c/37434b21bd86

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

