Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988306;
	b=FAfpnj/1XjeL27pAPe5FbpifSdykYMWs1RPkRDLMLNCRkGBMBVCebP6rflTHuB99ke+p
	 n/y5IQJKZquWIVdwcdHrj9xYwoKnldFtvSpMNoP8YiWLr9uBJsenQO5ItLAyOoVelPwSi
	 YuoaUnS2XRYu50ilrpCFtdG5BvusqeULWgSejMBNEUnxuAT6rs1JnHEQWqpiyZXd9ywT6
	 WmbZryuAsHY9Bv8dFC0jM2je9lGbMNkLaRgyq7ax5fLBG7MJz0d+b3NSgQwDdALha6zez
	 n83zLXQiUHhOPur2k/OJYKQj5ulWoE4QM3/jObaIYEa/cGrMRGEuGNA8bxlR/+OnS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988306;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=pcQCpT3kygtFfnU0Uw2kYif0y9j8RU7JmWYLLL4bux0=;
	b=JVE9o7u1VxXPh/l17GxSYMXn2Iwp0xip0ZXBdbJLzTcKLEH+s8NP78wdRHgOuq7W5zko
	 YNcBSspJSt6BWX5RxhrYTIFvlq7IYfHXix8CeN23cztVFKkxyh7gT48eL2+4bOKzsrLiL
	 wTjJ3eDrvuEQKMJvIWy/ekdi/TbLmz4jOtfDq1DMb52FJwXZef5qVM4W12/cPajcHGrR1
	 omS+VcbdrUde8DkY67viE30Wtv5NvEv2wO+VAd0RKbcrTwqOZoy8rn8re3/m8Bq1Qz5iv
	 /VbASlLwy7Zkr1lpr7k6foZXga7KTT+9TQ2jK5Ki9nTNCULymFqqmARFSIWzhL4IRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkUJCHly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCEB606A681
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 01:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkUJCHly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7751F000DC;
	Wed, 23 Dec 2026 01:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988306;
	bh=pcQCpT3kygtFfnU0Uw2kYif0y9j8RU7JmWYLLL4bux0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hkUJCHly/JnRf83HTQaLEKpNTjksQzXbG9VjkUjDtHqRTGTnzbPPgHydeao4zCIPR
	 ILM63Y7XHGS3Os0kAg/bJFlSYR5DV0OCt56CvtKFQeeO8N6LawX7uBbVgfBG9e9GLQ
	 SMhiG2Ou12mrnd0+Juzc5gEOTYYBHrc9sT9nTPo2lAm0Z8154+MzjLCyV19HqRowjH
	 3pQtWOApo/e+Y6SPh09fF9Y855Ah4uSQ+F+nsu3KVM6iXzK9kibI+cF+Lvm8JOHH7f
	 kHDm81ysWUvG51nm7W2THW98Zsis7KhlEvu2GgTWvz1OMog0oBb7s9vtGfpeodmPbd
	 fKYJb1yRpvyLg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 4AE053AC632B;
	Wed, 23 Dec 2026 01:11:44 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
In-Reply-To: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
References: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
Subject: Re: [PATCH] ASoC: simple-card: Drop DAI node reference on parse
 errors
Message-Id: <179752974861.285774.2580595794373240869.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:49:08 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=I81VYEkf1lZ+deXrolEJKk6f+/jyrS4/xPlviMn/UL4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15S/U/U1TTVix/oGA0NVNTkYmn5U/vS0UN5nGr3PA+
 PnaZSEaHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIrRwjw8O7+pJvd7bMscqV
 vuBpbSzc2rXexu/446N26ndzd8Uo/Wdk6Fk+zbVgsSNng6u7uzZ/3RY+LoXJ10XWLlDkkthQ9CG
 EAQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 13:57:38 +0000, Minwoo Choi wrote:
> ASoC: simple-card: Drop DAI node reference on parse errors

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: simple-card: Drop DAI node reference on parse errors
      https://git.kernel.org/broonie/sound/c/a6f201f850b8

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

