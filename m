Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817062;
	b=uf940Oo5S1mlzdYHskzBNgLLA8nCsTtaddX73TRSrh8IFVssmlRUpCVPEqrKpKtqoW7E
	 XtEIM82UEWrYmx+1NVIOUS9TY97t8Ro741+AqGg7SECSpaDsDh9fyuH5pJAP4Hfm3p24z
	 su56faf/HzlXawYT4vx0MVWsbJ9orKExFEqQI81TmSj1+O8ofstRh3St2AlHizW5/4FK6
	 XTOgea/WCqtIf7kNXaEin441BqUtpyQb3Lo6K27wzM17OuHcWnncqhhvFOHADLA9BN+kS
	 M81RmZDzl+uph53C5x5gMiYKfGA44cDWQNEwVVt+rhq5LQbAWe2o9QUIwZPiedEYp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817062;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SQyUk6OZ1H86v+gF9NP4t64i1DNJz33HI4MW5wiU33g=;
	b=KyH2gYv5/Z+Fiib3+tTeZ9y4RvxvPhnKRYvknlaY9sPldaVGOfu6zJyeDIDy2erqvNAA
	 jIb0WsQwwYEB8Evfab7DtnZLBZLikeK047D526ltSwaf+HQ0PmHWC0ESMnl3tg7elcKI+
	 Sdv/rwriWMUt9ZNLf12kLZR7lt2RU1LQfJSjrXn1OwchDVYaAqh2NqEeZNGX/U2WAhWjs
	 kzEO5Am/sxdw+ChaLhcvqSrQlboRjMZA81RGrDJp8m37SwAvRFTDs3FMhYa6MdFb+0XML
	 EnzIn8Fzjvs2BWQ1ylroUDeiYQLtyPDkeSt3zOOX92pjPnigMatyn55ZMZnSjAMXtfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4EP1Kv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642FD606A32D;
	Wed,  9 Dec 2026 11:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4EP1Kv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0CF1F00936;
	Wed,  9 Dec 2026 11:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817061;
	bh=SQyUk6OZ1H86v+gF9NP4t64i1DNJz33HI4MW5wiU33g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m4EP1Kv+FqsUbci3sHiafZf2CQYKOS4UBDAqoBrz/iO8pLeO193/T6mjZy9vRSMqq
	 JjMXe5M+W9qGfHZEwP7QJnDhakYvm0Ui2Ignc0mPvKveya/dklWrfAojisYRkUKMbg
	 uoGST5aKaPRaPQPZm9vOGv0cztqdkjw18MQ9yIZjK15KdRvEGQ8S0ilSiGB05/zOpP
	 3ghbdPMn+iQ+twrzpR8GhSlYA+oN+ErMdtu4/PPE3+lr4zQIdEPLVJAMXUP5i50c0D
	 WeTVqV2Nbl5EE64vk8zcXvKdsa4iePItxMwH7TNQJWLwZmGGrbhmfenxKXI+VFPI40
	 7qp34+2Rcgs/A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Manuel Ebner <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261208180631.2363980-2-manuelebnerli@mailbox.org>
References: <20261208180631.2363980-2-manuelebnerli@mailbox.org>
Subject: Re: [PATCH v2] ASoC: codecs: nau8310: remove unused variable
Message-Id: <179675539363.6344.7447547801508534975.b4-ty@b4>
Date: Tue, 08 Dec 2026 18:43:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1108; i=broonie@kernel.org;
 h=from:subject:message-id; bh=suPJ2F679jQzuD1/VuqWCg/qg8bxMWS+Lz8MpfxoihI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHRb5TFx9ptmu72j9PRbeTDeThY/mbRXsK53BtV7Mp
 enSS0PljlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykdxojw/6DHzcETHd6ZG5Q
 JHV0b++1dg9mYbGYyMlHNy85/7xpnxzDX9mbPR+vT0kuYtfKuLf+SJv6uptnH9nnVHD7dRlOdtt
 zmwcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 19:06:31 +0100, Manuel Ebner wrote:
> ASoC: codecs: nau8310: remove unused variable

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: nau8310: remove unused variable
      https://git.kernel.org/broonie/sound/c/2f718e6985d8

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

