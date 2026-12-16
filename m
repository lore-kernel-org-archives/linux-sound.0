Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506739;
	b=THj9X3WWwTyWck9eBK3Biy8e2RmVPA9EHOk76XaXGFMja2fxS1dh6hX+K4N1/5R8aTER
	 wz3TwGtI2N3PtSMp6UBhpM5c+K4dcHGY7VQcropReNLbGKCm7JlLtUYrsTXY7Ef6pS4hZ
	 X1Te7WBTCn/oEhV9jxq9GNUqBFZY9y5bJJDFDxDQgngINtGGKfYg/TGfI9RyasakUxjcO
	 AT2xWV4NQHeCd2L3KSvwcRBkunbXnLUZaypSleda7CkgtKiwImignPgms6S4VorfeweHv
	 0/+C12fTki/PP7x+GdvTRsGSE6NyEw4rPT710I8SGx1JY1YIL86S6FL3em+4w/Had2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506739;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qltwpEZ5Xk7H+fWo94kSpiFur1htz0Bnj0uMEMI36aE=;
	b=Jja5ShRaaayS8mjOgYUW/uS9zmAqAjU3ElUeEi63rT1C2jAZ/gMudk8anu0rLta1zpkD
	 G+o0CyAyra+tVcqPT2knxm70ALHpimsmrF31gYCvC9SHhGx4+ZSMYATdsIWmI6M2vJKOy
	 7ReRXZsc0kPAggOK0RLEJ9VRq+mE6dQIw6Yyf+pNupwTEcyxXxTkX/BGI3wCbHTD/lTYK
	 /OZvIxzh4BeFVeOjRG+bUi6kWyjqv3KP9/z4omCgwFB6ukwGeBgWu6dJt/ucMlZiptNmF
	 IMZeDijSwLqo2/k3hPq3p5ft10wS5WCbhU2htP8eAJxBhF9fZRtaTpLPibaNT1l+NFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwnlOyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE2D606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwnlOyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503C21F00936;
	Thu, 17 Dec 2026 11:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506739;
	bh=qltwpEZ5Xk7H+fWo94kSpiFur1htz0Bnj0uMEMI36aE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bCwnlOyv3jkyjNfkH3D2tLGoQ7PaaArieGdl86+lDe7aYnZRpzCw0wT5YNMv+QgD8
	 N8lYbEHubL3+p7pRemVSYjmPzFiql/VcbWlAOR41HnSllGe3qHTKuJOM2aifLqStHr
	 8YqSWnucxx/74QHrot18BKYaU6mUEW/OjNCG87fOr+HofvvzPmG3SIYxNv3egtHqoB
	 DeJsbZWpTHVu2BRdh+Mq/PYh0UxChWpX4hvRNiNQ8TfyEXEf7oeUp4v4RcUO1O3v2V
	 gWo2j4Je4CPCAcC78VH05bYGQVNGWaI4C9DxvUfB1OK/kp+5jj58jQnHfs2wAgsVfi
	 PkoofzdDthb+A==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261216130130.3155711-1-shengjiu.wang@oss.nxp.com>
References: <20261216130130.3155711-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Restore cache-only mode on resume
 failure
Message-Id: <179742946100.5654.8016471363156454451.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:57:41 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1147; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JbD1+dcOo2sOQMt2yRYxbxWXb8ZsF2lPLqnyWNNfO2A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVj62/mVd+dqHUrBnZt4p3G93r22Ym+6iaWSyiK6RhR
 7Pfp436HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhI3U5GhmmPOvyiC2eHXLDS
 V711YDK7MPMFv4mB9heubvHO0jIzbWBkWL7XtTn4wIvWlVHzS9c9cY9+rHv9QwfzJaFL7VLi0wS
 3sAAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 21:01:30 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: Restore cache-only mode on resume failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: Restore cache-only mode on resume failure
      https://git.kernel.org/broonie/sound/c/a76172907c17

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

